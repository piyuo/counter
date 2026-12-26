import 'package:core_domain/core_domain.dart' as core_domain;
import 'package:core_runtime/observation/interest_area_notifier.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _entry = core_domain.InterestArea(
  id: 10,
  name: 'Entry',
  points: [
    core_domain.PointData(),
    core_domain.PointData(dx: 8),
    core_domain.PointData(dx: 8, dy: 2),
    core_domain.PointData(dy: 2),
  ],
);
const _exit = core_domain.InterestArea(
  id: 11,
  name: 'Exit',
  points: [core_domain.PointData(), core_domain.PointData(dx: 6), core_domain.PointData(dy: 3)],
);

void main() {
  late ProviderContainer container;
  late InterestAreaNotifier notifier;
  late List<List<core_domain.InterestArea>> writes;

  core_domain.InterestAreaState state() => container.read(interestAreaProvider);

  void edit() => notifier.startEditing(videoWidth: 640, videoHeight: 480);

  void run(void Function(FakeAsync) body) {
    fakeAsync((async) {
      container = ProviderContainer();
      notifier = container.read(interestAreaProvider.notifier);
      writes = [];
      notifier.start([_entry, _exit], onPersist: writes.add);
      try {
        body(async);
      } finally {
        container.dispose();
      }
    });
  }

  test('loads configured areas and keeps the active session alive without listeners', () {
    run((async) {
      async.elapse(Duration.zero);
      notifier.start([], onPersist: (_) => fail('An active session keeps its original callback'));

      expect(container.read(interestAreaProvider.notifier), same(notifier));
      expect(state().areas, [_entry, _exit]);
      expect(state().isEditing, isFalse);
      expect(state().selectedAreaId, isNull);
      expect(state().selectedPointIndex, isNull);
      expect(writes, isEmpty);

      edit();
      notifier.updateSelectedAreaName('Entrance');
      notifier.stop();
      notifier.stop();
      expect(writes.single, [_entry.copyWith(name: 'Entrance'), _exit]);

      final restartedWrites = <List<core_domain.InterestArea>>[];
      notifier.start([_exit], onPersist: restartedWrites.add);
      expect(state().areas, [_exit]);
      expect(state().isEditing, isFalse);
      edit();
      notifier.updateSelectedAreaName('Side exit');
      notifier.flushPersist();
      async.elapse(const Duration(seconds: 1));
      expect(restartedWrites.single, [_exit.copyWith(name: 'Side exit')]);
      expect(writes, hasLength(1));
    });
  });

  test('applies edits immediately and writes only the latest state after 400 ms of inactivity', () {
    run((async) {
      edit();
      expect(state().selectedAreaId, _entry.id);
      expect(state().selectedPointIndex, 0);
      const delta = core_domain.PointData(dx: 3, dy: -2);
      notifier.moveSelectedArea(delta);
      final moved = _entry.copyWith(points: _entry.points.map((point) => point + delta).toList());
      expect(state().areas, [moved, _exit]);

      async.elapse(const Duration(milliseconds: 300));
      notifier.selectPoint(_entry.id, 1);
      notifier.moveSelectedPoint(delta);
      final points = [...moved.points];
      points[1] = points[1] + delta;
      final resized = moved.copyWith(points: points);
      expect(state().areas, [resized, _exit]);

      async.elapse(const Duration(milliseconds: 399));
      expect(writes, isEmpty);
      async.elapse(const Duration(milliseconds: 1));
      expect(writes.single, [resized, _exit]);
      async.elapse(const Duration(seconds: 1));
      expect(writes, hasLength(1));
    });
  });

  test('finishEditing clears selection and flushes edits once', () {
    run((async) {
      edit();
      notifier.updateAreaName(_exit.id, 'Side exit');
      expect(state().selectedAreaId, _entry.id);
      final areas = [_entry, _exit.copyWith(name: 'Side exit')];

      expect(notifier.finishEditing(), areas);
      expect(state().isEditing, isFalse);
      expect(state().selectedAreaId, isNull);
      expect(state().selectedPointIndex, isNull);
      expect(writes.single, areas);
      notifier.flushPersist();
      async.elapse(const Duration(seconds: 1));
      expect(writes, hasLength(1));
    });
  });

  test('caps labels before persisting an area rename without splitting a character', () {
    run((async) {
      final label = '界' * (core_domain.InterestArea.maxNameLength - 1);
      edit();
      notifier.updateSelectedAreaName('${label}e\u0301');

      expect(notifier.finishEditing().first.name, label);
      expect(writes.single.first.name, label);
    });
  });

  test('caps labels when loading, replacing, or adding configured areas', () {
    run((async) {
      final label = '🚶' * (core_domain.InterestArea.maxNameLength ~/ 2);
      final longEntry = _entry.copyWith(name: '${label}x');
      notifier.stop();
      notifier.start([longEntry], onPersist: writes.add);
      expect(state().areas.single.name, label);
      expect(writes, isEmpty);

      notifier.setAreas([longEntry]);
      expect(state().areas.single.name, label);

      notifier.addArea(_exit.copyWith(name: '${label}y'));
      expect(state().areas.last.name, label);
      notifier.flushPersist();
      expect(writes.single.map((area) => area.name), [label, label]);
    });
  });

  test('replacing or clearing areas cancels pending edits', () {
    run((async) {
      edit();
      notifier.updateSelectedAreaName('Unsent edit');
      final incoming = [_exit];
      notifier.setAreas(incoming);
      incoming.clear();
      expect(state().areas, [_exit]);
      expect(state().selectedAreaId, isNull);
      expect(state().selectedPointIndex, isNull);
      async.elapse(const Duration(seconds: 1));
      expect(writes, isEmpty);

      notifier.selectArea(_exit.id);
      notifier.updateSelectedAreaName('Another unsent edit');
      notifier.clearAreas();
      expect(state().areas, isEmpty);
      expect(state().selectedAreaId, isNull);
      expect(state().selectedPointIndex, isNull);
      async.elapse(const Duration(seconds: 1));
      expect(writes, isEmpty);
    });
  });

  test('resetAreas writes an empty list immediately and supersedes a pending edit', () {
    run((async) {
      edit();
      notifier.updateSelectedAreaName('Unsent edit');
      notifier.resetAreas();

      expect(state().areas, isEmpty);
      expect(state().isEditing, isTrue);
      expect(state().selectedAreaId, isNull);
      expect(state().selectedPointIndex, isNull);
      expect(writes.single, isEmpty);
      async.elapse(const Duration(seconds: 1));
      expect(writes, hasLength(1));
    });
  });

  test('reset opens an empty editor and restarts area numbering', () {
    run((async) {
      edit();
      notifier.removeSelectedArea();
      expect(state().areas, [_exit]);
      expect(state().selectedAreaId, isNull);
      notifier.newArea(640, 480);
      expect(state().areas.last.id, 1);

      notifier.reset();
      expect(state().areas, isEmpty);
      expect(state().isEditing, isTrue);
      expect(state().selectedAreaId, isNull);
      notifier.newArea(640, 480);
      final area = state().areas.single;
      expect(area.id, 1);
      expect(area.name, 'Area 1');
      expect(area.savedColor, isNot(0));
      expect(area.points, hasLength(4));
      expect(area.bounds.width, closeTo(144, 0.001));
      expect(area.bounds.height, closeTo(144, 0.001));
      expect(state().selectedAreaId, area.id);
      expect(state().selectedPointIndex, 0);
      async.elapse(const Duration(milliseconds: 400));
      expect(writes.single, [area]);
    });
  });

  test('adds an area with its supplied color up to the editing limit', () {
    run((async) {
      notifier.clearAreas();
      edit();
      expect(state().selectedAreaId, isNull);
      expect(state().selectedPointIndex, isNull);
      final custom = _entry.copyWith(savedColor: 0xFF123456);
      notifier.addArea(custom);
      notifier.addArea(_exit);
      notifier.addArea(_entry.copyWith(id: 12));

      expect(state().areas.map((area) => area.id), [_entry.id, _exit.id]);
      expect(state().areas.first.savedColor, custom.savedColor);
      expect(state().areas.last.savedColor, isNot(0));
      async.elapse(const Duration(milliseconds: 400));
      expect(writes.single, state().areas);
    });
  });

  test('adds a vertex on the longest edge and removes areas with fewer than three vertices', () {
    run((async) {
      edit();
      expect(notifier.addPointToArea(), isTrue);
      final expanded = _entry.copyWith(
        points: [_entry.points.first, const core_domain.PointData(dx: 4), ..._entry.points.skip(1)],
      );
      expect(state().areas, [expanded, _exit]);
      expect(state().selectedPointIndex, 1);

      notifier.removeSelectedPoint();
      expect(state().areas, [_entry, _exit]);
      notifier.selectPoint(_entry.id, 3);
      notifier.removeSelectedPoint();
      expect(state().selectedPointIndex, 2);
      expect(state().areas.first.points, _entry.points.take(3));

      notifier.selectArea(_exit.id);
      notifier.removeSelectedPoint();
      expect(state().areas.single.id, _entry.id);
      expect(state().selectedAreaId, isNull);
      expect(state().selectedPointIndex, isNull);
      notifier.flushPersist();
      expect(writes.single, state().areas);
    });
  });

  test('editing gestures leave areas unchanged outside editing or with invalid selection', () {
    run((async) {
      const delta = core_domain.PointData(dx: 1);
      notifier.selectPoint(_entry.id, 0);
      notifier.moveSelectedPoint(delta);
      notifier.moveSelectedArea(delta);
      notifier.updateSelectedAreaName('Ignored');
      notifier.removeSelectedPoint();
      notifier.removeSelectedArea();
      notifier.newArea(640, 480);
      expect(notifier.addPointToArea(), isFalse);

      edit();
      notifier.selectPoint(_entry.id, 3);
      notifier.selectArea(_exit.id);
      expect(state().selectedPointIndex, 0);
      notifier.selectPoint(_exit.id, -1);
      notifier.moveSelectedPoint(delta);
      notifier.removeSelectedPoint();
      notifier.selectArea(null);
      expect(notifier.addPointToArea(), isFalse);
      notifier.moveSelectedArea(delta);
      notifier.moveSelectedPoint(delta);
      notifier.removeSelectedPoint();
      notifier.removeSelectedArea();
      notifier.updateSelectedAreaName('Ignored');

      notifier.selectPoint(999, 0);
      expect(notifier.addPointToArea(), isFalse);
      notifier.moveSelectedArea(delta);
      notifier.moveSelectedPoint(delta);
      notifier.removeSelectedPoint();
      notifier.updateSelectedAreaName('Ignored');
      expect(state().areas, [_entry, _exit]);
      async.elapse(const Duration(seconds: 1));
      expect(writes, isEmpty);
    });
  });

  test('disposing the provider flushes an edit before its timer fires', () {
    fakeAsync((async) {
      final container = ProviderContainer();
      final notifier = container.read(interestAreaProvider.notifier);
      final writes = <List<core_domain.InterestArea>>[];
      notifier.start([_entry], onPersist: writes.add);
      notifier.startEditing(videoWidth: 640, videoHeight: 480);
      notifier.updateSelectedAreaName('Entrance');

      container.dispose();
      async.elapse(const Duration(seconds: 1));
      expect(writes.single, [_entry.copyWith(name: 'Entrance')]);
    });
  });
}
