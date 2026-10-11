// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class LocalizationKo extends Localization {
  LocalizationKo([String locale = 'ko']) : super(locale);

  @override
  String get about_screen_app_version => '앱 버전';

  @override
  String get about_screen_email_us => '이메일 문의';

  @override
  String get about_screen_platform => '플랫폼';

  @override
  String get appear => '나타남';

  @override
  String get appear_help =>
      '처음 감지된 위치가 이 영역 안이었던 사람이나 차량의 수를 계산합니다.\\n\\n추적이 어디에서 시작되었는지 이해하는 데 도움이 됩니다.\\n\\n(고급 사용자를 위한 기능입니다.)';

  @override
  String get business_periods_screen_add => 'Tambah tempoh';

  @override
  String get business_periods_screen_delete_confirm =>
      'Padam tempoh perniagaan ini?';

  @override
  String get business_periods_screen_empty => 'Tiada tempoh perniagaan lagi';

  @override
  String get business_periods_screen_end_time => 'Waktu tamat';

  @override
  String get business_periods_screen_invalid_range =>
      'Waktu tamat mestilah selepas waktu mula';

  @override
  String get business_periods_screen_name => 'Nama';

  @override
  String get business_periods_screen_start_time => 'Waktu mula';

  @override
  String get business_periods_screen_title => 'Tempoh perniagaan';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter는 카메라와 기기 내 AI를 사용해 사람을 계산합니다. 먼저 기기가 호환되는지 확인해 보겠습니다.';

  @override
  String get camera_test_screen_instruction =>
      '카메라를 사람에게 향하세요. 감지된 사람 주위에 상자가 표시됩니다.';

  @override
  String get camera_test_screen_next => '계속하려면 다음을 누르세요.';

  @override
  String get camera_test_screen_start => '시작을 누르세요. 요청되면 카메라 접근을 허용하세요.';

  @override
  String get camera_test_screen_test_failed => '테스트 실패!';

  @override
  String get camera_test_screen_test_passed => '테스트 통과!';

  @override
  String get camera_test_screen_title => 'AI 카메라 테스트';

  @override
  String get camera_test_screen_wait => 'AI가 사람을 감지하는 중…';

  @override
  String get cta_screen_custom => '자체 서버 사용';

  @override
  String get cta_screen_custom_destination => '나만의 서버';

  @override
  String get cta_screen_custom_destination_help => '내 서버로 데이터를 전송하세요.';

  @override
  String get cta_screen_custom_help => '통행 데이터를 자체 백엔드 또는 데이터베이스로 직접 전송합니다.';

  @override
  String get cta_screen_destination_intro => '트래픽 데이터를 저장할 위치를 선택하세요。';

  @override
  String get cta_screen_footer =>
      '계속 진행하면 서비스 약관, 개인정보 처리방침 및 데이터 처리 계약에 동의하는 것으로 간주됩니다.';

  @override
  String get cta_screen_invitation => '초대 코드 사용';

  @override
  String get cta_screen_invitation_help => '관리자의 초대를 사용하여 기존 조직에 참여하세요.';

  @override
  String get cta_screen_local => '이 기기만';

  @override
  String get cta_screen_local_destination_help => '모든 트래픽 데이터를 이 기기에 보관하세요。';

  @override
  String get cta_screen_local_help => '통행 데이터는 이 기기에만 저장됩니다. 업로드되지 않습니다.';

  @override
  String get cta_screen_piyuo => 'Piyuo Cloud 사용';

  @override
  String get cta_screen_piyuo_help =>
      'Piyuo Cloud에 통행 데이터를 저장하고 대시보드와 비즈니스 인사이트를 이용하세요.';

  @override
  String get cta_screen_premium => '프리미엄';

  @override
  String get cta_screen_settings_reminder => '설정에서 언제든지 변경할 수 있습니다.';

  @override
  String get cta_screen_title =>
      'Piyuo Counter는 5분마다 익명 통행 통계를 생성합니다.\\n데이터를 저장하고 확인하는 방법을 선택하세요.';

  @override
  String get current_occupancy => '현재 개수';

  @override
  String get current_occupancy_help =>
      '현재 이 영역 안에 있는 사람 또는 차량의 현재 개수를 표시합니다.\\n\\n이 수치는 실시간으로 업데이트되며 AI 감지가 화면에 보이는 내용과 일치하는지 확인하는 데 도움이 됩니다. 업로드되는 텔레메트리 데이터에는 포함되지 않습니다.';

  @override
  String get custom_server_screen_bearer_saving_action => '저장 중...';

  @override
  String get custom_server_screen_server_url_label => '서버 URL';

  @override
  String get detection_screen_confidence => '신뢰도 임계값';

  @override
  String get detection_screen_confidence_dialog =>
      '사람이나 차량을 세기 전에 AI가 얼마나 확신해야 하는지를 설정합니다.\\n낮은 값\\n• 더 많은 객체를 감지\\n• 멀리 있거나 일부 가려진 객체에 유리\\n• 잘못된 감지가 늘어날 수 있음\\n높은 값\\n• 신뢰도가 높은 감지만 계산\\n• 잘못된 감지를 줄임\\n• 작거나 어려운 객체를 놓칠 수 있음\\n앱이 사람이나 차량을 놓친다면 값을 낮추세요.\\n앱이 그림자, 반사 또는 다른 잘못된 물체를 세고 있다면 값을 높이세요.';

  @override
  String get detection_screen_confidence_help => '객체 감지에 필요한 최소 신뢰도입니다.';

  @override
  String get detection_screen_confidence_max_label => '엄격';

  @override
  String get detection_screen_confidence_min_label => '느슨함';

  @override
  String get detection_screen_disappear => '사라짐 시간 제한';

  @override
  String get detection_screen_disappear_dialog =>
      '객체가 더 이상 감지되지 않은 후 AI가 \\소실\\\"로 표시하기까지 기다리는 시간을 설정합니다.\\n짧은 값\\n• 객체를 더 빨리 소실로 표시\\n• 빠른 이동에 유리\\n• 일시적으로 가려진 객체를 잘못 소실로 표시할 수 있음\\n긴 값\\n• 소실로 표시하기 전에 더 오래 기다림\\n• 객체가 잠시 가려지거나 놓칠 때 유리\\n• 소실 이벤트가 지연됨\"';

  @override
  String get detection_screen_disappear_help =>
      'AI가 더 이상 객체를 감지하지 못한 후 사라진 것으로 표시하기까지 기다리는 시간입니다.';

  @override
  String get detection_screen_disappear_max_label => '느림';

  @override
  String get detection_screen_disappear_min_label => '빠름';

  @override
  String get detection_screen_memory_dialog =>
      '객체가 사라진 후 AI가 이를 얼마나 오래 기억하는지를 설정합니다.\\n사람이나 차량이 다른 물체 뒤에 자주 가려진다면 이 값을 높이세요.\\n장면을 벗어난 후 객체가 잘못 연결된다면 이 값을 낮추세요.';

  @override
  String get detection_screen_min_presence => '최소 표시 시간';

  @override
  String get detection_screen_min_presence_help =>
      '객체가 계산되기 전에 일정 시간 보이는 상태를 유지해야 합니다. 값을 높이면 짧은 오감지를 줄이는 데 도움이 됩니다.';

  @override
  String get detection_screen_min_presence_max_label => '더 안전함';

  @override
  String get detection_screen_min_presence_min_label => '더 빠름';

  @override
  String get detection_screen_minimum_visible =>
      '객체는 계산되기 전에 이 시간만큼 계속 보여야 합니다.\\n짧은 오탐지를 무시하려면 이 값을 높이세요.\\n빠르게 움직이는 사람이나 차량이 누락된다면 이 값을 낮추세요.';

  @override
  String get detection_screen_new_track => '새 추적 임계값';

  @override
  String get detection_screen_new_track_help =>
      '새 객체 추적을 시작하는 데 필요한 최소 신뢰도입니다. 낮은 값은 중복 추적을 만들 수 있습니다.';

  @override
  String get detection_screen_new_track_max_label => '보수적';

  @override
  String get detection_screen_new_track_min_label => '공격적';

  @override
  String get detection_screen_reset => '초기화';

  @override
  String get detection_screen_reset_content => '감지 설정을 초기화하시겠습니까?';

  @override
  String get detection_screen_show_track_id => '추적 ID 표시';

  @override
  String get detection_screen_show_track_id_help =>
      '이 옵션을 활성화하여 추적된 각 객체에 대한 고유한 추적 ID를 표시합니다.';

  @override
  String get detection_screen_stagnant => '머무름 기준 시간';

  @override
  String get detection_screen_stagnant_help =>
      '객체가 머무름으로 집계되기 위해 영역 안에 있어야 하는 최소 시간입니다.';

  @override
  String get detection_screen_stagnant_max_label => '지연';

  @override
  String get detection_screen_stagnant_min_label => '즉시';

  @override
  String get detection_screen_stagnant_threshold =>
      '객체가 언제 \\체류\\\" 카운트에 반영되는지를 결정합니다.\\n짧은 값\\n• 체류를 즉시 계산\\n• 빠른 분석에 유리\\n긴 값\\n• 짧은 통과 이동은 무시\\n• 점유율 측정에 유리\"';

  @override
  String get detection_screen_subtitle => 'AI가 객체를 감지하고 추적하는 방식을 조정합니다.';

  @override
  String get detection_screen_title => '추적 및 계수';

  @override
  String get detection_screen_track_dialog =>
      '새로 감지된 객체가 언제 새로운 트랙이 되는지를 설정합니다.\\n낮은 값\\n• 추적이 더 빨리 시작됨\\n• 빠르게 움직이는 객체에 유리\\n• 중복 트랙이 생길 수 있음\\n높은 값\\n• 새 트랙 생성 전에 더 강한 증거가 필요\\n• 중복 트랙을 줄임\\n• 새 객체 추적이 지연될 수 있음';

  @override
  String get detection_screen_track_memory => '추적 유지 시간';

  @override
  String get detection_screen_track_memory_help =>
      '객체를 일시적으로 놓친 후에도 추적을 유지하는 시간입니다. 값을 높이면 잠시 가려져도 다시 추적하기 쉽습니다.';

  @override
  String get detection_screen_track_memory_max_label => '김';

  @override
  String get detection_screen_track_memory_min_label => '짧음';

  @override
  String get detection_type_people => '사람';

  @override
  String get detection_type_people_help => '보행자 감지로 사람 수 세기';

  @override
  String get detection_type_screen_subtitle => '집계할 대상을 선택하세요';

  @override
  String get detection_type_vehicle => '차량';

  @override
  String get detection_type_vehicle_help => '자동차 및 기타 차량 수 세기';

  @override
  String get detection_type_vehicles => '차량';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter는 카메라를 사용하여 보행자와 차량을 실시간으로 감지합니다. 이 기기에서는 카메라를 사용할 수 없습니다.';

  @override
  String get device_not_supported_screen_footer_hint => '휴대폰에서 이 앱을 열어 보세요';

  @override
  String get device_not_supported_screen_requirement_camera =>
      '카메라가 있는 스마트폰 또는 태블릿';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'iOS 또는 Android 기기 권장';

  @override
  String get device_not_supported_screen_requirements_title => '필요한 것';

  @override
  String get device_not_supported_screen_title => '카메라를 찾을 수 없습니다';

  @override
  String get disappear => '사라짐';

  @override
  String get disappear_help =>
      '마지막으로 감지된 위치가 이 영역 안이었던 사람이나 차량의 수를 계산합니다.\\n\\n설정된 사라짐 시간이 지나도록 더 이상 감지되지 않으면 추적이 종료됩니다.\\n\\n(고급 사용자를 위한 기능입니다.)';

  @override
  String get dpa => '데이터 처리 계약';

  @override
  String durationDaysShort(Object value) {
    return '$value일';
  }

  @override
  String durationHoursShort(Object value) {
    return '$value시';
  }

  @override
  String durationMinutesShort(Object value) {
    return '$value분';
  }

  @override
  String durationSecondsShort(Object value) {
    return '$value초';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first$second';
  }

  @override
  String get dwell_time_max => '종료된 체류 중 최장 시간';

  @override
  String get dwell_time_max_help =>
      '현재 집계 시간 동안 사람이나 차량이 이 영역에 머문 가장 긴 시간을 표시합니다.\\n\\n비정상적으로 긴 체류나 정차를 확인하는 데 도움이 됩니다.\\n\\n종료된 체류만 집계하며, 진행 중인 체류는 제외합니다.';

  @override
  String get dwell_time_mean => '종료된 체류의 평균 시간';

  @override
  String get dwell_time_mean_help =>
      '이 영역에서 사람이나 차량이 머문 평균 시간을 표시합니다.\\n\\n평균 체류 시간이 길수록 고객이 이 영역에서 더 오래 머무는 것을 의미할 수 있습니다.\\n\\n종료된 체류만 집계하며, 진행 중인 체류는 제외합니다.';

  @override
  String get entry => '진입 횟수';

  @override
  String get entry_help =>
      '현재 집계 시간 동안 이 영역으로 들어온 사람이나 차량의 수를 계산합니다.\\n\\n사람이나 차량이 영역 밖에서 안으로 이동하면 한 번의 진입으로 계산됩니다.';

  @override
  String get exit => '이탈 횟수';

  @override
  String get exit_help =>
      '현재 집계 시간 동안 이 영역을 벗어난 사람이나 차량의 수를 계산합니다.\\n\\n사람이나 차량이 영역 안에서 밖으로 이동하면 한 번의 이탈로 계산됩니다.';

  @override
  String get export_observations_action => '내보내기';

  @override
  String get export_observations_empty => '이 기간의 관측 데이터가 없습니다.';

  @override
  String get export_observations_failed => '관측 데이터를 내보낼 수 없습니다. 다시 시도해 주세요.';

  @override
  String get export_observations_format => '형식';

  @override
  String get export_observations_from => '시작일';

  @override
  String get export_observations_subtitle =>
      '외부 분석, 맞춤 보고서 작성 또는 AI 도구 활용을 위해 원본 통행 데이터를 내보냅니다.';

  @override
  String get export_observations_title => '관측 데이터 내보내기';

  @override
  String get export_observations_to => '종료일';

  @override
  String get insight_average_short => '평균';

  @override
  String insight_based_on_min(Object min) {
    return '$min분 관측 기준 · 변동될 수 있음';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return '$sec초 관측 기준 · 변동될 수 있음';
  }

  @override
  String get insight_chart_dwell_unit => '5분당 평균 시간';

  @override
  String get insight_chart_event_unit => '5분당 이벤트';

  @override
  String get insight_chart_hourly_breakdown => '시간별 분석';

  @override
  String get insight_chart_hourly_info =>
      '완료된 각 시간대의 기록값을 표시합니다. 아직 끝나지 않은 현재 시간대는 표시하지 않습니다.';

  @override
  String get insight_chart_info_description =>
      '24시간 형식으로 하루 동안 지표가 어떻게 변하는지 보여줍니다. 각 지점은 해당 날짜의 사용 가능한 데이터만으로 직전 1시간을 요약합니다.';

  @override
  String get insight_chart_info_title => '이 차트 정보';

  @override
  String get insight_chart_info_units =>
      '통행량 비율에서 /hr는 시간당을 뜻하고 k는 천을 뜻합니다. 예를 들어 1.5k/hr는 시간당 1500을 의미합니다.';

  @override
  String get insight_chart_live_rate => '실시간';

  @override
  String get insight_chart_occupancy_unit => '5분당 평균 객체 수';

  @override
  String get insight_compare_with => '비교 대상';

  @override
  String insight_comparison_period(Object period) {
    return '$period 대비';
  }

  @override
  String get insight_comparison_unavailable => '비교 데이터 없음';

  @override
  String get insight_counting_paused => '집계 일시 중지';

  @override
  String get insight_counting_paused_last_recorded => '집계 일시 중지 · 마지막 기록';

  @override
  String get insight_dashboard_title => '이동 흐름 분석';

  @override
  String get insight_error => '분석 데이터를 불러올 수 없습니다';

  @override
  String get insight_hourly_rate => '시간당 비율';

  @override
  String get insight_objects_unit => '객체';

  @override
  String get insight_past_hour_label => '지난 1시간';

  @override
  String get insight_peak => '최대';

  @override
  String get insight_per_hour => '/시간';

  @override
  String get insight_period_breakfast => '아침';

  @override
  String get insight_period_dinner => '저녁';

  @override
  String get insight_period_in_progress => '진행 중';

  @override
  String get insight_period_lunch => '점심';

  @override
  String insight_today_chart(Object metric) {
    return '오늘: $metric';
  }

  @override
  String get interest_areas_screen_add_area => '영역 추가';

  @override
  String get interest_areas_screen_add_area_tip => '새 영역 추가';

  @override
  String get interest_areas_screen_add_point => '포인트 추가';

  @override
  String get interest_areas_screen_add_point_tip => '영역 포인트 추가';

  @override
  String get interest_areas_screen_help =>
      '최대 2개의 관심 영역을 그려 통과, 입장 및 퇴장과 같은 활동을 추적하세요.';

  @override
  String get interest_areas_screen_remove_area => '영역 제거';

  @override
  String get interest_areas_screen_remove_area_tip => '선택한 영역 제거';

  @override
  String get interest_areas_screen_remove_point => '포인트 제거';

  @override
  String get interest_areas_screen_remove_point_tip => '선택한 포인트 제거';

  @override
  String get interest_areas_screen_reset => '초기화';

  @override
  String get interest_areas_screen_reset_confirm => '모든 관심 영역을 제거하시겠습니까?';

  @override
  String get interest_areas_screen_reset_tip => '기존의 모든 관심 영역 제거';

  @override
  String get language_screen_language => '언어';

  @override
  String get language_screen_subtitle => '앱에서 사용할 언어를 선택하세요.';

  @override
  String get local_only_screen_body =>
      '\'로컬 기기 전용\' 모드에서는 데이터를 업로드하지 않고도 AI 카메라 감지와 추적을 체험할 수 있습니다. 모든 유동인구 통계는 이 기기에서만 처리됩니다. 서버에 연결하기 전에 테스트하기 좋습니다.';

  @override
  String get local_only_screen_use_action => '로컬 기기만 사용';

  @override
  String get local_screen_text =>
      'Piyuo Counter는 이 기기에서만 실행됩니다.\\n통행 통계는 이 기기에만 저장되며 업로드되지 않습니다.\\n나중에 설정에서 Piyuo Cloud 또는 자체 서버에 연결할 수 있습니다.';

  @override
  String get main_screen_about => '정보';

  @override
  String get main_screen_interest_area_empty => '추가';

  @override
  String get main_screen_interest_areas => '영역';

  @override
  String get main_screen_latest_upload => '최근 업로드';

  @override
  String get main_screen_server_none => '데이터는 이 기기에만 저장됩니다';

  @override
  String get main_screen_server_personal => '데이터가 매시간 다음으로 업로드됩니다';

  @override
  String get main_screen_settings => '설정';

  @override
  String get main_screen_target => '대상';

  @override
  String get main_screen_upload_logs => '로그 업로드';

  @override
  String get main_screen_video_sources => '비디오 소스';

  @override
  String get metric_events => '이벤트';

  @override
  String get metric_live => '실시간';

  @override
  String get metric_show_less => '간단히 보기';

  @override
  String get metric_show_more => '더 보기';

  @override
  String get metric_statistics => '통계';

  @override
  String get metrics_counting_all => '전체';

  @override
  String get metrics_counting_done => '완료';

  @override
  String get metrics_counting_in_progress => '진행 중';

  @override
  String get metrics_counting_missing => '누락';

  @override
  String get metrics_counting_window => '5분마다 생성되는 통계';

  @override
  String get observation_screen_count => '수';

  @override
  String get observation_screen_no_data => '데이터 없음';

  @override
  String get observation_screen_no_observations => '관측 데이터 없음';

  @override
  String get observation_screen_observed => '관측';

  @override
  String get observation_screen_observed_count => '관측 수';

  @override
  String get observation_screen_observed_time => '관측 시간';

  @override
  String get observation_screen_rate_calculation => '관측 수 ÷ 관측 초 × 시간당 초';

  @override
  String get observation_screen_subtotal => '소계';

  @override
  String get observation_screen_time => '시간';

  @override
  String get observation_screen_total => '합계';

  @override
  String get observation_status_interrupted => '일시 중단';

  @override
  String get observation_status_interrupted_description =>
      '카메라 영상이 중단되었습니다. 집계가 자동으로 재개될 수 있습니다.';

  @override
  String get observation_status_live => '집계 중';

  @override
  String get observation_status_live_description =>
      '카메라가 작동 중이며 집계가 진행되고 있습니다.';

  @override
  String get observation_status_stopped => '중지됨';

  @override
  String get observation_status_stopped_description => '집계가 중지되었습니다.';

  @override
  String get occupancy => '현재 개수';

  @override
  String get occupancy_max => '최대 수';

  @override
  String get occupancy_max_help =>
      '현재 집계 시간 동안 이 영역에 동시에 있었던 사람 또는 차량의 최대 수를 표시합니다.\\n\\n가장 혼잡했던 시간대를 확인하는 데 도움이 됩니다.';

  @override
  String get occupancy_mean => '평균 수';

  @override
  String get occupancy_mean_help =>
      '현재 집계 시간 동안 이 영역에 있었던 사람 또는 차량의 평균 수를 표시합니다.\\n\\n집계 시간 전체에 걸쳐 이 영역이 얼마나 혼잡했는지 확인하는 데 도움이 됩니다.';

  @override
  String get onboarding_back_action => '뒤로';

  @override
  String get onboarding_cta_no_server => '데이터를 업로드하지 않으시겠어요?';

  @override
  String get onboarding_cta_title => '데이터를 어디로 보낼까요?';

  @override
  String get onboarding_free_no_account => '무료로 사용할 수 있어요. 계정이 필요하지 않습니다.';

  @override
  String get onboarding_intro_text1 =>
      '사람과 차량의 흐름을 한눈에 파악하세요.\\n시간별 교통량을 확인하고 혼잡한 시간대를 찾아 시간에 따른 패턴을 비교하세요.';

  @override
  String get onboarding_intro_text2 =>
      '통과량과 머무름, 출입 인원, 현재 인원수와 체류 시간을 한 번에 측정하세요.';

  @override
  String get onboarding_intro_text3 =>
      '카메라를 비추고 바로 집계를 시작하세요.\\nAI가 기기에서 사람과 차량을 실시간으로 자동 감지하고 추적합니다.';

  @override
  String get onboarding_intro_text4 =>
      'Send Data를 사용하면 교통 통계를 Piyuo Cloud 또는 자체 서버와 자동으로 공유해 더 자세히 분석할 수 있어요.\\n익명 통계만 공유되며 동영상과 이미지는 기기 밖으로 전송되지 않습니다.';

  @override
  String get onboarding_intro_title1 => '실시간 교통 인사이트';

  @override
  String get onboarding_intro_title2 => '단순한 집계 그 이상';

  @override
  String get onboarding_intro_title3 => '온디바이스 AI 기반';

  @override
  String get onboarding_intro_title4 => '기기 너머로';

  @override
  String get onboarding_next_action => '다음';

  @override
  String get onboarding_skip_action => '소개 건너뛰기';

  @override
  String get onboarding_start_action => '시작';

  @override
  String get pass_by => '통과량';

  @override
  String get pass_by_help =>
      '현재 집계 시간 동안 이 영역을 통과한 사람이나 차량의 수를 계산합니다.\\n\\n사람이나 차량은 이 영역을 통과할 때마다 한 번만 계산됩니다.';

  @override
  String get payloads_screen_area => '영역';

  @override
  String get payloads_screen_confidence => '신뢰도';

  @override
  String get payloads_screen_coverage => '커버리지';

  @override
  String get payloads_screen_delivered => '전송 완료';

  @override
  String get payloads_screen_dwell_time_group => '체류 시간';

  @override
  String get payloads_screen_failed_load => '최근 관측 데이터를 불러오지 못했습니다';

  @override
  String get payloads_screen_footer_period => '5분 관측';

  @override
  String get payloads_screen_frame_processed => '처리된 프레임';

  @override
  String get payloads_screen_hour_not_exists => '이 시간은 더 이상 존재하지 않습니다.';

  @override
  String get payloads_screen_missing_time => '누락된 시간';

  @override
  String get payloads_screen_no_payloads => '아직 관측 데이터가 없습니다.';

  @override
  String get payloads_screen_observation_quality => '관측 품질';

  @override
  String get payloads_screen_occupancy_group => '점유';

  @override
  String get payloads_screen_payload_not_exists => '이 관측 데이터는 더 이상 존재하지 않습니다.';

  @override
  String get payloads_screen_pending => '업로드 대기 중';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count건 업로드 대기 중';
  }

  @override
  String get payloads_screen_process_fps => '처리 FPS';

  @override
  String get payloads_screen_report_title => '교통 관측';

  @override
  String get payloads_screen_resend => '다시 보내기';

  @override
  String get payloads_screen_select_first => '먼저 관측 데이터를 하나 이상 선택하세요.';

  @override
  String get payloads_screen_traffic_group => '교통';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count건 업로드 완료';
  }

  @override
  String get personal_custom_screen_api_documentation_action => 'API 문서';

  @override
  String get personal_custom_screen_build_server =>
      '자체 서버 설정에 도움이 필요하신가요?\\nAPI 문서와 서버 예제를 확인하세요.';

  @override
  String get personal_custom_screen_help_action => 'API 문서 열기';

  @override
  String get personal_custom_screen_reset_action => '처음부터 다시 시작';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      '문제없습니다. Piyuo Counter가 데이터를 계속 전송하려고 시도합니다.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      '서버가 아직 준비되지 않았나요?';

  @override
  String get personal_custom_screen_url_description => '트래픽 데이터가 이 URL로 전송됩니다.';

  @override
  String get personal_custom_success_screen_help => '아래의 Start를 눌러 계수를 시작하세요.';

  @override
  String get personal_custom_success_screen_help1 =>
      '통행 통계는 매시간 자동으로 업로드됩니다.\\n업로드 로그 화면에서 수동으로 업로드할 수도 있습니다.';

  @override
  String get personal_custom_success_screen_help2 =>
      '서버가 아직 온라인일 필요는 없습니다.\\n지금 바로 계수를 시작하세요. 서버 구축과 테스트는 나중에 진행할 수 있습니다. 통행 통계는 업로드가 성공할 때까지 이 기기에 보관됩니다.';

  @override
  String get personal_custom_success_screen_send_to => '트래픽 통계 전송 위치';

  @override
  String get personal_custom_success_screen_title => '서버 준비 완료';

  @override
  String get piyuo_server_screen_cloud_url_label => '내 Piyuo Cloud URL';

  @override
  String get piyuo_server_screen_copy_action => 'URL 복사';

  @override
  String get piyuo_server_screen_copy_success => 'URL이 복사되었습니다';

  @override
  String get piyuo_server_screen_saving_action => '저장 중...';

  @override
  String get piyuo_server_screen_start => '아래의 \"Start\"를 눌러 카운팅을 시작하세요.';

  @override
  String get piyuo_server_screen_url_help =>
      '개인 Piyuo Cloud 대시보드가 이 URL에서 준비되었습니다.';

  @override
  String get piyuo_server_screen_url_remember =>
      '다른 기기에서 트래픽 대시보드에 접속할 수 있도록 이 URL을 저장하세요.';

  @override
  String get piyuo_server_screen_use_action => 'Piyuo Cloud 사용';

  @override
  String get privacy => '개인정보 처리방침';

  @override
  String get product_copyright => 'Copyright © 2026';

  @override
  String get product_desc => 'AI 기반 사람 및 차량 카운팅.';

  @override
  String get settings_screen_custom_subtitle =>
      '트래픽 데이터를 자체 백엔드 또는 데이터베이스로 직접 전송합니다.';

  @override
  String get settings_screen_custom_title => '사용자 지정 서버 사용';

  @override
  String get settings_screen_data_server_label => '데이터 서버';

  @override
  String get settings_screen_delete_upload_logs => '업로드 기록 삭제';

  @override
  String get settings_screen_delete_upload_logs_body =>
      '업로드 기록만 영구적으로 삭제합니다. 대기열의 통행 데이터는 유지됩니다.';

  @override
  String get settings_screen_delete_upload_logs_success => '업로드 기록을 삭제했습니다.';

  @override
  String get settings_screen_language_title => '언어';

  @override
  String get settings_screen_local_subtitle =>
      '트래픽 데이터는 이 기기에만 저장됩니다. 업로드되지 않습니다.';

  @override
  String get settings_screen_local_title => '로컬 기기만';

  @override
  String get settings_screen_misc_label => '기타';

  @override
  String get settings_screen_object_detection => '집계 대상';

  @override
  String get settings_screen_piyuo_subtitle =>
      'Piyuo Cloud에 트래픽 데이터를 저장하고 대시보드와 비즈니스 인사이트를 활용하세요.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      '모든 데이터가 삭제되고 처음부터 다시 시작합니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get settings_screen_reset_all_data_title => '모든 데이터를 초기화할까요?';

  @override
  String get settings_screen_subscription_body => '구독 및 결제 정보를 관리하세요';

  @override
  String get settings_screen_subscription_title => '구독';

  @override
  String get stagnant => '머무름';

  @override
  String get stagnant_help =>
      '설정된 체류 시간 이상 이 영역에 머문 사람이나 차량의 수를 계산합니다.\\n\\n기본 체류 시간은 15초이며 설정에서 변경할 수 있습니다.';

  @override
  String get telemetry_error_connection_refused =>
      '서버에 연결할 수 없습니다. 서버 주소가 맞고 서버가 온라인 상태인지 확인한 후 다시 시도하세요.';

  @override
  String get telemetry_error_connection_reset =>
      '연결이 재설정되었습니다. 인터넷 연결을 확인한 후 다시 시도하세요.';

  @override
  String get telemetry_error_connection_timeout =>
      '연결 응답 시간이 너무 오래 걸렸습니다. 인터넷 연결을 확인한 후 다시 시도하세요.';

  @override
  String get telemetry_error_database_error => '데이터베이스 쓰기에 실패했습니다.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      '서버 주소를 찾을 수 없습니다. 인터넷 연결 또는 서버 URL을 확인하세요.';

  @override
  String get telemetry_error_http_error_status =>
      '서버가 요청을 거부했습니다. 나중에 다시 시도하세요.';

  @override
  String get telemetry_error_http_unknown_error =>
      '서버와 통신하는 중 예기치 않은 오류가 발생했습니다.';

  @override
  String get telemetry_error_invalid_url => '서버 주소가 잘못되었습니다. 설정을 확인하세요.';

  @override
  String get telemetry_error_network_error =>
      '네트워크 오류가 발생했습니다. 인터넷 연결을 확인한 후 다시 시도하세요.';

  @override
  String get telemetry_error_socket_error =>
      '네트워크 연결 문제가 발생했습니다. 인터넷 연결을 확인하세요.';

  @override
  String get telemetry_error_transport_exception =>
      '데이터를 전송할 수 없습니다. 네트워크 연결과 데이터 서버 설정을 확인한 후 다시 시도하세요.';

  @override
  String get telemetry_error_unknown_error => '예기치 않은 오류가 발생했습니다.';

  @override
  String get terms => '서비스 이용약관';

  @override
  String get traffic_period_custom_day => '선택한 날짜';

  @override
  String get traffic_period_last_month => '지난달 평균';

  @override
  String get traffic_period_last_week => '지난주 같은 요일';

  @override
  String get traffic_period_last_year => '작년 평균';

  @override
  String get traffic_period_live_today => '오늘 실시간';

  @override
  String get traffic_period_today => '오늘';

  @override
  String get traffic_period_yesterday => '어제';

  @override
  String get upload_screen_attempt_time => '시도 시간:';

  @override
  String get upload_screen_error => '오류:';

  @override
  String get upload_screen_failed => '실패';

  @override
  String get upload_screen_load_error => '업로드 기록을 불러올 수 없습니다.';

  @override
  String get upload_screen_log_not_exists => '업로드 기록을 더 이상 사용할 수 없습니다.';

  @override
  String get upload_screen_next => '다음 업로드 ...';

  @override
  String get upload_screen_next_upload_prefix => '다음 업로드 ';

  @override
  String get upload_screen_no_data_server => '먼저 데이터 서버를 설정하세요.';

  @override
  String get upload_screen_no_logs => '아직 업로드가 없습니다.';

  @override
  String get upload_screen_payload_count => '관측 건수';

  @override
  String get upload_screen_payload_count_label => '관측 건수:';

  @override
  String get upload_screen_payload_size => '데이터 크기:';

  @override
  String get upload_screen_result => '결과:';

  @override
  String get upload_screen_retry => '재시도 횟수:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => '성공';

  @override
  String get upload_screen_today => '오늘';

  @override
  String get upload_screen_upload_now => '지금 업로드';

  @override
  String get upload_screen_upload_success => '업로드되었습니다.';

  @override
  String get upload_screen_uploading => '업로드 중...';

  @override
  String get upload_screen_yesterday => '어제';

  @override
  String get uploads_screen_subtitle => '관측 데이터는 7일 동안 업로드하거나 다시 시도할 수 있습니다.';

  @override
  String get uploads_screen_title => '업로드';

  @override
  String get url_screen_invalid_rtsp_error => 'RTSP URL에는 호스트 이름이 포함되어야 합니다.';

  @override
  String get url_screen_invalid_url_error => '지원되는 스킴의 올바른 URL을 입력하세요.';

  @override
  String get url_screen_subtitle => '라이브 스트림 URL을 입력하세요';

  @override
  String get url_screen_title => '라이브 스트림 URL';

  @override
  String get url_screen_unsupported_scheme_error => 'Solo se admiten URL HTTP';

  @override
  String get url_screen_url => 'URL';

  @override
  String get url_screen_url_empty_error => '라이브 스트림 URL을 입력하세요.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream 또는 rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => '후면 카메라';

  @override
  String get video_sources_camera => '카메라';

  @override
  String get video_sources_file => '파일';

  @override
  String get video_sources_front_camera => '전면 카메라';

  @override
  String get video_sources_live_stream => '라이브 스트림 URL';

  @override
  String get video_sources_screen_camera_not_found_message =>
      '카메라를 사용하려면 카메라 권한이 필요합니다';

  @override
  String get video_sources_screen_camera_not_found_title => '카메라를 찾을 수 없음';

  @override
  String get video_sources_screen_import_error => '동영상 파일을 가져오지 못했습니다.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      '설정으로 이동하여 이 앱의 사진 접근 권한을 허용해 주세요.';

  @override
  String get video_sources_screen_select_camera => '이 카메라를 선택하려면 탭하세요';

  @override
  String get video_sources_screen_select_file => '파일을 선택하려면 탭하세요';

  @override
  String get video_sources_screen_select_live => '라이브 스트림 URL를 설정하려면 탭하세요';

  @override
  String get video_sources_webcam => '웹캠';
}
