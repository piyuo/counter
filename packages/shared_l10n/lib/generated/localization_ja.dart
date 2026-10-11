// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class LocalizationJa extends Localization {
  LocalizationJa([String locale = 'ja']) : super(locale);

  @override
  String get about_screen_app_version => 'アプリバージョン';

  @override
  String get about_screen_email_us => 'メールでのお問い合わせ';

  @override
  String get about_screen_platform => 'プラットフォーム';

  @override
  String get appear => '出現';

  @override
  String get appear_help =>
      '最初に検出された位置がこのエリア内だった人や車両をカウントします。\\n\\nトラッキングがどこから始まったかを確認するのに役立ちます。\\n\\n（主に上級ユーザー向け）';

  @override
  String get business_periods_screen_add => '기간 추가';

  @override
  String get business_periods_screen_delete_confirm => '이 영업 시간을 삭제할까요?';

  @override
  String get business_periods_screen_empty => '아직 영업 시간이 없습니다';

  @override
  String get business_periods_screen_end_time => '종료 시간';

  @override
  String get business_periods_screen_invalid_range => '종료 시간은 시작 시간보다 늦어야 합니다';

  @override
  String get business_periods_screen_name => '이름';

  @override
  String get business_periods_screen_start_time => '시작 시간';

  @override
  String get business_periods_screen_title => '영업 시간';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter はカメラとデバイス上のAIを使用して人をカウントします。まず、お使いの端末が対応しているか確認しましょう。';

  @override
  String get camera_test_screen_instruction =>
      'カメラを人に向けてください。検出した人の周りに枠が表示されます。';

  @override
  String get camera_test_screen_next => '続けるには［次へ］をタップしてください。';

  @override
  String get camera_test_screen_start =>
      '［開始］をタップしてください。求められた場合はカメラへのアクセスを許可してください。';

  @override
  String get camera_test_screen_test_failed => 'テストに失敗しました！';

  @override
  String get camera_test_screen_test_passed => 'テストに合格しました！';

  @override
  String get camera_test_screen_title => 'AIカメラテスト';

  @override
  String get camera_test_screen_wait => 'AIが人を検出するのを待っています…';

  @override
  String get cta_screen_custom => '自分のサーバーを使用';

  @override
  String get cta_screen_custom_destination => '自分のサーバー';

  @override
  String get cta_screen_custom_destination_help => 'データを自分のサーバーに送信します。';

  @override
  String get cta_screen_custom_help => '交通データを自分のバックエンドまたはデータベースへ直接送信します。';

  @override
  String get cta_screen_destination_intro => 'トラフィックデータの保存先を選択してください。';

  @override
  String get cta_screen_footer =>
      '続行することで、利用規約、プライバシーポリシー、およびデータ処理契約に同意したものとみなされます。';

  @override
  String get cta_screen_invitation => '招待コードを使用';

  @override
  String get cta_screen_invitation_help => '管理者からの招待を使って既存の組織に参加します。';

  @override
  String get cta_screen_local => 'この端末のみ';

  @override
  String get cta_screen_local_destination_help => 'すべてのトラフィックデータをこの端末に保存します。';

  @override
  String get cta_screen_local_help => '交通データはこの端末のみに保存されます。データはアップロードされません。';

  @override
  String get cta_screen_piyuo => 'Piyuo Cloud を使用';

  @override
  String get cta_screen_piyuo_help =>
      'Piyuo Cloud に交通データを保存し、ダッシュボードやビジネス分析を利用できます。';

  @override
  String get cta_screen_premium => 'プレミアム';

  @override
  String get cta_screen_settings_reminder => '設定画面からいつでも変更できます。';

  @override
  String get cta_screen_title =>
      'Piyuo Counter は5分ごとに匿名の交通統計データを作成します。\\nデータの保存方法とアクセス方法を選択してください。';

  @override
  String get current_occupancy => '現在の数';

  @override
  String get current_occupancy_help =>
      'このエリア内の人や車両の現在の数を表示します。\\n\\nこの数値はリアルタイムで更新され、AI検出が画面に表示されている内容と一致しているか確認するのに役立ちます。この数値はアップロードされるテレメトリデータには含まれません。';

  @override
  String get custom_server_screen_bearer_saving_action => '保存中...';

  @override
  String get custom_server_screen_server_url_label => 'サーバーURL';

  @override
  String get detection_screen_confidence => '信頼度しきい値';

  @override
  String get detection_screen_confidence_dialog =>
      '人や車両をカウントする前に、AIがどれだけ確信を持つ必要があるかを設定します。\\n値を低くすると\\n• より多くの物体を検出\\n• 遠くや一部隠れた物体に有効\\n• 誤検出が増える場合がある\\n値を高くすると\\n• 信頼度の高い検出のみカウント\\n• 誤検出を減らす\\n• 小さい物体や難しい物体を見逃す場合がある\\n人や車両を見逃す場合は、値を低くしてください。\\n影や反射などの誤検出が多い場合は、値を高くしてください。';

  @override
  String get detection_screen_confidence_help => '物体を検出するために必要な最小信頼度。';

  @override
  String get detection_screen_confidence_max_label => '厳格';

  @override
  String get detection_screen_confidence_min_label => '緩い';

  @override
  String get detection_screen_disappear => '消失タイムアウト';

  @override
  String get detection_screen_disappear_dialog =>
      '物体が検出されなくなってから、AIが「消失」と判断するまでの待機時間を設定します。\\n値を短くすると\\n• 物体をより早く消失と判断\\n• 速い交通に有効\\n• 一時的に隠れた物体を誤って消失と判断する場合がある\\n値を長くすると\\n• 消失と判断するまで長く待機\\n• 物体が短時間遮られたり見逃されたりする場合に有効\\n• 消失イベントが遅延';

  @override
  String get detection_screen_disappear_help =>
      'AIが物体を検出できなくなってから、消失と判断するまでの待機時間です。';

  @override
  String get detection_screen_disappear_max_label => '遅い';

  @override
  String get detection_screen_disappear_min_label => '速い';

  @override
  String get detection_screen_memory_dialog =>
      '物体が消えた後、AIがどれくらいの時間それを覚えているかを設定します。\\n人や車両が他の物体の後ろに隠れることが多い場合は、この値を上げてください。\\nシーンを離れた後に物体が誤って結び付けられる場合は、この値を下げてください。';

  @override
  String get detection_screen_min_presence => '最小表示時間';

  @override
  String get detection_screen_min_presence_help =>
      '物体は一定時間見えてからカウントされます。長い値ほど一時的な誤検出を減らせます。';

  @override
  String get detection_screen_min_presence_max_label => '安全重視';

  @override
  String get detection_screen_min_presence_min_label => '速い';

  @override
  String get detection_screen_minimum_visible =>
      '物体はカウントされる前に、この時間だけ表示され続ける必要があります。\\n短い誤検出を無視するには、この値を上げてください。\\n速く動く人や車両が見逃される場合は、この値を下げてください。';

  @override
  String get detection_screen_new_track => '新しい追跡のしきい値';

  @override
  String get detection_screen_new_track_help =>
      '新しい物体の追跡を開始するために必要な最小信頼度です。低い値では重複した追跡が作成される場合があります。';

  @override
  String get detection_screen_new_track_max_label => '慎重';

  @override
  String get detection_screen_new_track_min_label => '積極的';

  @override
  String get detection_screen_reset => 'リセット';

  @override
  String get detection_screen_reset_content => '検出設定をリセットしてもよろしいですか？';

  @override
  String get detection_screen_show_track_id => 'トラック ID を表示';

  @override
  String get detection_screen_show_track_id_help =>
      'このオプションを有効にして、追跡される各オブジェクトの一意なトラック ID を表示します。';

  @override
  String get detection_screen_stagnant => '滞留判定時間';

  @override
  String get detection_screen_stagnant_help =>
      '物体がエリア内にとどまり、滞留としてカウントされるまでに必要な最短時間。';

  @override
  String get detection_screen_stagnant_max_label => '遅延';

  @override
  String get detection_screen_stagnant_min_label => '即時';

  @override
  String get detection_screen_stagnant_threshold =>
      '物体が「滞在」カウントに寄与するタイミングを決定します。\\n値を短くすると\\n• 滞在をすぐにカウント\\n• 迅速な分析に有効\\n値を長くすると\\n• 短時間の通過を無視\\n• 滞在人数の測定に有効';

  @override
  String get detection_screen_subtitle => 'AIが物体を検出・追跡する方法を調整します。';

  @override
  String get detection_screen_title => '追跡とカウント';

  @override
  String get detection_screen_track_dialog =>
      '新しく検出された物体がいつ新しいトラックになるかを設定します。\\n値を低くすると\\n• 追跡がより早く始まる\\n• 速く動く物体に有効\\n• 重複したトラックが発生する場合がある\\n値を高くすると\\n• 新しいトラック作成前により強い証拠が必要\\n• 重複トラックを減らす\\n• 新しい物体の追跡が遅れる場合がある';

  @override
  String get detection_screen_track_memory => '追跡保持時間';

  @override
  String get detection_screen_track_memory_help =>
      '一時的に見失った後も、どれくらい追跡を維持するかを設定します。長いほど短時間の遮蔽から復帰しやすくなります。';

  @override
  String get detection_screen_track_memory_max_label => '長い';

  @override
  String get detection_screen_track_memory_min_label => '短い';

  @override
  String get detection_type_people => '人';

  @override
  String get detection_type_people_help => '歩行者検出で人数をカウント';

  @override
  String get detection_type_screen_subtitle => 'カウントする対象を選択';

  @override
  String get detection_type_vehicle => '車両';

  @override
  String get detection_type_vehicle_help => '車やその他の車両をカウント';

  @override
  String get detection_type_vehicles => '車両';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter はカメラを使用して歩行者や車両をリアルタイムで検出します。このデバイスではカメラを利用できません。';

  @override
  String get device_not_supported_screen_footer_hint =>
      'お使いのスマートフォンでこのアプリを開いてみてください';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'カメラ付きのスマートフォンまたはタブレット';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'iOSまたはAndroid端末を推奨';

  @override
  String get device_not_supported_screen_requirements_title => '必要なもの';

  @override
  String get device_not_supported_screen_title => 'カメラが見つかりません';

  @override
  String get disappear => '消失';

  @override
  String get disappear_help =>
      '最後に検出された位置がこのエリア内だった人や車両をカウントします。\\n\\n設定された消失時間を過ぎても検出されない場合、トラッキングは終了します。\\n\\n（主に上級ユーザー向け）';

  @override
  String get dpa => 'データ処理契約';

  @override
  String durationDaysShort(Object value) {
    return '$value日';
  }

  @override
  String durationHoursShort(Object value) {
    return '$value時';
  }

  @override
  String durationMinutesShort(Object value) {
    return '$value分';
  }

  @override
  String durationSecondsShort(Object value) {
    return '$value秒';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first$second';
  }

  @override
  String get dwell_time_max => '終了した滞在の最長時間';

  @override
  String get dwell_time_max_help =>
      '現在の集計時間内で、このエリア内に人や車両が滞在した最長時間を表示します。\\n\\n通常より長い滞在や停止を把握するのに役立ちます。\\n\\n終了した滞在のみを集計し、継続中の滞在は含みません。';

  @override
  String get dwell_time_mean => '終了した滞在の平均時間';

  @override
  String get dwell_time_mean_help =>
      'このエリア内に人や車両が滞在した平均時間を表示します。\\n\\n平均滞在時間が長いほど、利用者がこのエリアでより長く過ごしていることを示す場合があります。\\n\\n終了した滞在のみを集計し、継続中の滞在は含みません。';

  @override
  String get entry => '進入数';

  @override
  String get entry_help =>
      '現在の集計時間内にこのエリアへ入った人や車両をカウントします。\\n\\n人や車両がエリアの外から内へ移動したときに1回カウントされます。';

  @override
  String get exit => '退出数';

  @override
  String get exit_help =>
      '現在の集計時間内にこのエリアから出た人や車両をカウントします。\\n\\n人や車両がエリア内から外へ移動したときに1回カウントされます。';

  @override
  String get export_observations_action => 'エクスポート';

  @override
  String get export_observations_empty => 'この期間の観測データはありません。';

  @override
  String get export_observations_failed => '観測データをエクスポートできませんでした。もう一度お試しください。';

  @override
  String get export_observations_format => '形式';

  @override
  String get export_observations_from => '開始日';

  @override
  String get export_observations_subtitle =>
      '外部での分析、カスタムレポートの作成、AI ツールでの利用のために、未加工の通行データをエクスポートできます。';

  @override
  String get export_observations_title => '観測データをエクスポート';

  @override
  String get export_observations_to => '終了日';

  @override
  String get insight_average_short => '平均';

  @override
  String insight_based_on_min(Object min) {
    return '観測時間 $min 分 · 変動する場合があります';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return '観測時間 $sec 秒 · 変動する場合があります';
  }

  @override
  String get insight_chart_dwell_unit => '5分ごとの平均時間';

  @override
  String get insight_chart_event_unit => '5分ごとのイベント数';

  @override
  String get insight_chart_hourly_breakdown => '時間別の内訳';

  @override
  String get insight_chart_hourly_info =>
      '各時間帯の記録値を表示します。現在進行中の未完了の時間帯は表示されません。';

  @override
  String get insight_chart_info_description =>
      '24時間表記で一日を通した指標の変化を示します。各点はその日の利用可能なデータから直前1時間の値をまとめたものです。';

  @override
  String get insight_chart_info_title => 'このグラフについて';

  @override
  String get insight_chart_info_units =>
      '通行量の割合では /hr は1時間あたりを表し、k は千を表します。例えば 1.5k/hr は1時間あたり1500を意味します。';

  @override
  String get insight_chart_live_rate => 'ライブ';

  @override
  String get insight_chart_occupancy_unit => '5分ごとの平均物体数';

  @override
  String get insight_compare_with => '比較対象';

  @override
  String insight_comparison_period(Object period) {
    return '$periodとの比較';
  }

  @override
  String get insight_comparison_unavailable => '比較データなし';

  @override
  String get insight_counting_paused => 'カウント一時停止';

  @override
  String get insight_counting_paused_last_recorded => 'カウント停止中 · 最後の記録';

  @override
  String get insight_dashboard_title => '通行分析';

  @override
  String get insight_error => '分析データを読み込めません';

  @override
  String get insight_hourly_rate => '1時間あたりの値';

  @override
  String get insight_objects_unit => '物体';

  @override
  String get insight_past_hour_label => '過去1時間';

  @override
  String get insight_peak => '最大';

  @override
  String get insight_per_hour => '/時';

  @override
  String get insight_period_breakfast => '朝食';

  @override
  String get insight_period_dinner => '夕食';

  @override
  String get insight_period_in_progress => '進行中';

  @override
  String get insight_period_lunch => '昼食';

  @override
  String insight_today_chart(Object metric) {
    return '今日：$metric';
  }

  @override
  String get interest_areas_screen_add_area => 'エリア追加';

  @override
  String get interest_areas_screen_add_area_tip => '新しいエリアを追加';

  @override
  String get interest_areas_screen_add_point => 'ポイント追加';

  @override
  String get interest_areas_screen_add_point_tip => 'エリアポイントを追加';

  @override
  String get interest_areas_screen_help =>
      '最大2つの関心エリアを描画して、通過、入場、退出などのアクティビティを追跡できます。';

  @override
  String get interest_areas_screen_remove_area => 'エリア削除';

  @override
  String get interest_areas_screen_remove_area_tip => '選択したエリアを削除';

  @override
  String get interest_areas_screen_remove_point => 'ポイント削除';

  @override
  String get interest_areas_screen_remove_point_tip => '選択したポイントを削除';

  @override
  String get interest_areas_screen_reset => 'リセット';

  @override
  String get interest_areas_screen_reset_confirm => 'すべての関心エリアを削除してもよろしいですか？';

  @override
  String get interest_areas_screen_reset_tip => '既存のすべての関心エリアを削除';

  @override
  String get language_screen_language => '言語';

  @override
  String get language_screen_subtitle => 'アプリで使用する言語を選択します。';

  @override
  String get local_only_screen_body =>
      '「ローカルデバイスのみ」モードでは、データをアップロードせずにAIカメラの検出・追跡を試せます。来訪者統計はすべてこの端末内だけで処理されます。サーバーに接続する前のお試しに最適です。';

  @override
  String get local_only_screen_use_action => 'この端末のみ使用';

  @override
  String get local_screen_text =>
      'Piyuo Counter はこの端末だけで動作します。\\n交通統計データはこの端末のみに保存され、アップロードされません。\\n後から設定で Piyuo Cloud またはご自身のサーバーに接続できます。';

  @override
  String get main_screen_about => 'アプリについて';

  @override
  String get main_screen_interest_area_empty => '追加';

  @override
  String get main_screen_interest_areas => 'エリア';

  @override
  String get main_screen_latest_upload => '前回のアップロード';

  @override
  String get main_screen_server_none => 'データはこの端末にのみ保存されます';

  @override
  String get main_screen_server_personal => 'データは1時間ごとにアップロードされます';

  @override
  String get main_screen_settings => '設定';

  @override
  String get main_screen_target => '対象';

  @override
  String get main_screen_upload_logs => 'ログをアップロード';

  @override
  String get main_screen_video_sources => 'ビデオソース';

  @override
  String get metric_events => 'イベント';

  @override
  String get metric_live => 'ライブ';

  @override
  String get metric_show_less => '表示を減らす';

  @override
  String get metric_show_more => 'もっと表示';

  @override
  String get metric_statistics => '統計';

  @override
  String get metrics_counting_all => 'すべて';

  @override
  String get metrics_counting_done => '完了';

  @override
  String get metrics_counting_in_progress => '進行中';

  @override
  String get metrics_counting_missing => '欠落';

  @override
  String get metrics_counting_window => '5分ごとの統計データ';

  @override
  String get observation_screen_count => '数';

  @override
  String get observation_screen_no_data => 'データなし';

  @override
  String get observation_screen_no_observations => '観測データなし';

  @override
  String get observation_screen_observed => '観測';

  @override
  String get observation_screen_observed_count => '観測数';

  @override
  String get observation_screen_observed_time => '観測時間';

  @override
  String get observation_screen_rate_calculation => '観測数 ÷ 観測秒数 × 1時間あたりの秒数';

  @override
  String get observation_screen_subtotal => '小計';

  @override
  String get observation_screen_time => '時間';

  @override
  String get observation_screen_total => '合計';

  @override
  String get observation_status_interrupted => '一時中断';

  @override
  String get observation_status_interrupted_description =>
      'カメラ映像が途切れました。計測は自動的に再開する場合があります。';

  @override
  String get observation_status_live => '計測中';

  @override
  String get observation_status_live_description => 'カメラは動作中で、計測を行っています。';

  @override
  String get observation_status_stopped => '停止';

  @override
  String get observation_status_stopped_description => '計測が停止しました。';

  @override
  String get occupancy => '現在の数';

  @override
  String get occupancy_max => '最大数';

  @override
  String get occupancy_max_help =>
      '現在の集計時間内で、このエリア内に同時に存在した人や車両の最大数を表示します。\\n\\n混雑や交通量のピークを把握するのに役立ちます。';

  @override
  String get occupancy_mean => '平均数';

  @override
  String get occupancy_mean_help =>
      '現在の集計時間における、このエリア内の平均人数または車両数を表示します。\\n\\n集計時間全体を通して、このエリアがどれくらい混雑していたかを把握できます。';

  @override
  String get onboarding_back_action => '戻る';

  @override
  String get onboarding_cta_no_server => 'データをアップロードしたくないですか？';

  @override
  String get onboarding_cta_title => 'データの送信先を選んでください';

  @override
  String get onboarding_free_no_account => '無料で利用できます。アカウント登録は不要です。';

  @override
  String get onboarding_intro_text1 =>
      '人と車の通行状況をひと目で把握できます。\\n時間ごとの交通量や混雑する時間帯を確認し、時間の経過によるパターンを比較できます.';

  @override
  String get onboarding_intro_text2 => '通過量や滞留、入場・退出、現在の人数、滞在時間を同時に計測できます。';

  @override
  String get onboarding_intro_text3 =>
      'カメラを向けるだけで、すぐに計測を開始できます。\\nAIが端末上で人や車両をリアルタイムに自動検出して追跡します。';

  @override
  String get onboarding_intro_text4 =>
      'データ送信を使うと、交通統計をPiyuo Cloudまたは自分のサーバーに自動共有して、より詳しく分析できます。\\n共有されるのは匿名の統計情報のみです。動画や画像が端末の外に送信されることはありません。';

  @override
  String get onboarding_intro_title1 => 'リアルタイム交通インサイト';

  @override
  String get onboarding_intro_title2 => '数えるだけではありません';

  @override
  String get onboarding_intro_title3 => '端末内AIで実現';

  @override
  String get onboarding_intro_title4 => '端末の先へ';

  @override
  String get onboarding_next_action => '次へ';

  @override
  String get onboarding_skip_action => 'イントロをスキップ';

  @override
  String get onboarding_start_action => '開始';

  @override
  String get pass_by => '通過量';

  @override
  String get pass_by_help =>
      '現在の集計時間内にこのエリアを通過した人や車両をカウントします。\\n\\n人や車両は、このエリアを通過するたびに1回だけカウントされます。';

  @override
  String get payloads_screen_area => 'エリア';

  @override
  String get payloads_screen_confidence => '信頼度';

  @override
  String get payloads_screen_coverage => 'カバー率';

  @override
  String get payloads_screen_delivered => '配信済み';

  @override
  String get payloads_screen_dwell_time_group => '滞在時間';

  @override
  String get payloads_screen_failed_load => '最近の観測データを読み込めませんでした';

  @override
  String get payloads_screen_footer_period => '5分間の観測';

  @override
  String get payloads_screen_frame_processed => '処理済みフレーム';

  @override
  String get payloads_screen_hour_not_exists => 'この時間は存在しません。';

  @override
  String get payloads_screen_missing_time => '不足時間';

  @override
  String get payloads_screen_no_payloads => '観測データはまだありません。';

  @override
  String get payloads_screen_observation_quality => '観測品質';

  @override
  String get payloads_screen_occupancy_group => '在場状況';

  @override
  String get payloads_screen_payload_not_exists => 'この観測データはもう存在しません。';

  @override
  String get payloads_screen_pending => 'アップロード待ち';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count 件がアップロード待ち';
  }

  @override
  String get payloads_screen_process_fps => '処理FPS';

  @override
  String get payloads_screen_report_title => '交通観測';

  @override
  String get payloads_screen_resend => '再送信';

  @override
  String get payloads_screen_select_first => '先に観測データを1件以上選択してください。';

  @override
  String get payloads_screen_traffic_group => '交通';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count 件をアップロード済み';
  }

  @override
  String get personal_custom_screen_api_documentation_action => 'APIドキュメント';

  @override
  String get personal_custom_screen_build_server =>
      '独自サーバーの設定でお困りですか？\\nAPIドキュメントとサーバーのサンプルをご覧ください。';

  @override
  String get personal_custom_screen_help_action => 'APIドキュメントを開く';

  @override
  String get personal_custom_screen_reset_action => '最初からやり直す';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      '問題ありません。Piyuo Counterはデータの送信を引き続き試みます。';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'サーバーの準備がまだできていませんか？';

  @override
  String get personal_custom_screen_url_description => '交通データはこのURLに送信されます。';

  @override
  String get personal_custom_success_screen_help => '下の Start をタップして計測を開始します。';

  @override
  String get personal_custom_success_screen_help1 =>
      '交通統計データは1時間ごとに自動送信されます。\\nアップロードログ画面から手動送信することもできます。';

  @override
  String get personal_custom_success_screen_help2 =>
      'サーバーはまだオンラインである必要はありません。\\n今すぐ計測を開始できます。サーバーの構築やテストは後から行えます。交通統計データはアップロードが成功するまで、この端末に保存されます。';

  @override
  String get personal_custom_success_screen_send_to => 'トラフィック統計の送信先';

  @override
  String get personal_custom_success_screen_title => 'サーバーの準備ができました';

  @override
  String get piyuo_server_screen_cloud_url_label => 'あなたのPiyuo Cloud URL';

  @override
  String get piyuo_server_screen_copy_action => 'URLをコピー';

  @override
  String get piyuo_server_screen_copy_success => 'URLをコピーしました';

  @override
  String get piyuo_server_screen_saving_action => '保存中...';

  @override
  String get piyuo_server_screen_start => '下の「Start」を押してカウントを開始してください。';

  @override
  String get piyuo_server_screen_url_help =>
      'あなた専用の Piyuo Cloud ダッシュボードはこちらのURLで利用できます。';

  @override
  String get piyuo_server_screen_url_remember =>
      '別のデバイスからダッシュボードにアクセスできるよう、このURLを保存してください。';

  @override
  String get piyuo_server_screen_use_action => 'Piyuo Cloudを使用';

  @override
  String get privacy => 'プライバシーポリシー';

  @override
  String get product_copyright => 'Copyright © 2026';

  @override
  String get product_desc => 'AIによる人物・車両カウント.';

  @override
  String get settings_screen_custom_subtitle =>
      'トラフィックデータを独自のバックエンドまたはデータベースへ直接送信します。';

  @override
  String get settings_screen_custom_title => 'カスタムサーバーを使用';

  @override
  String get settings_screen_data_server_label => 'データサーバー';

  @override
  String get settings_screen_delete_upload_logs => 'アップロード履歴を削除';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'アップロード履歴のみを完全に削除します。キュー内の交通データは保持されます。';

  @override
  String get settings_screen_delete_upload_logs_success => 'アップロード履歴を削除しました。';

  @override
  String get settings_screen_language_title => '言語';

  @override
  String get settings_screen_local_subtitle =>
      'トラフィックデータはこの端末のみに保存されます。アップロードは行われません。';

  @override
  String get settings_screen_local_title => 'この端末のみ';

  @override
  String get settings_screen_misc_label => 'その他';

  @override
  String get settings_screen_object_detection => 'カウント対象';

  @override
  String get settings_screen_piyuo_subtitle =>
      'トラフィックデータをPiyuo Cloudに保存し、ダッシュボードやビジネス分析を利用できます。';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'すべてのデータが削除され、最初からやり直します。この操作は元に戻せません。';

  @override
  String get settings_screen_reset_all_data_title => 'すべてのデータをリセットしますか？';

  @override
  String get settings_screen_subscription_body => 'サブスクリプションと請求情報を管理します';

  @override
  String get settings_screen_subscription_title => 'サブスクリプション';

  @override
  String get stagnant => '滞留';

  @override
  String get stagnant_help =>
      '設定された滞在時間以上、このエリア内にとどまった人や車両をカウントします。\\n\\n初期設定の滞在時間は15秒で、設定から変更できます。';

  @override
  String get telemetry_error_connection_refused =>
      'サーバーに接続できませんでした。サーバーのアドレスと稼働状況を確認し、もう一度お試しください。';

  @override
  String get telemetry_error_connection_reset =>
      '接続がリセットされました。インターネット接続を確認して、もう一度お試しください。';

  @override
  String get telemetry_error_connection_timeout =>
      '接続の応答に時間がかかりすぎました。インターネット接続を確認して、もう一度お試しください。';

  @override
  String get telemetry_error_database_error => 'データベースへの書き込みに失敗しました。';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'サーバーのアドレスが見つかりませんでした。インターネット接続またはサーバーURLを確認してください。';

  @override
  String get telemetry_error_http_error_status =>
      'サーバーがリクエストを拒否しました。しばらくしてからもう一度お試しください。';

  @override
  String get telemetry_error_http_unknown_error => 'サーバーとの通信中に予期しないエラーが発生しました。';

  @override
  String get telemetry_error_invalid_url => 'サーバーのアドレスが無効です。設定を確認してください。';

  @override
  String get telemetry_error_network_error =>
      'ネットワークエラーが発生しました。インターネット接続を確認して、もう一度お試しください。';

  @override
  String get telemetry_error_socket_error =>
      'ネットワーク接続の問題が発生しました。インターネット接続を確認してください。';

  @override
  String get telemetry_error_transport_exception =>
      'データを送信できませんでした。ネットワーク接続とデータサーバーの設定を確認し、もう一度お試しください。';

  @override
  String get telemetry_error_unknown_error => '予期しないエラーが発生しました。';

  @override
  String get terms => '利用規約';

  @override
  String get traffic_period_custom_day => '指定した日';

  @override
  String get traffic_period_last_month => '先月の平均';

  @override
  String get traffic_period_last_week => '先週の同じ曜日';

  @override
  String get traffic_period_last_year => '昨年の平均';

  @override
  String get traffic_period_live_today => '今日のライブ';

  @override
  String get traffic_period_today => '今日';

  @override
  String get traffic_period_yesterday => '昨日';

  @override
  String get upload_screen_attempt_time => '試行時刻:';

  @override
  String get upload_screen_error => 'エラー:';

  @override
  String get upload_screen_failed => '失敗';

  @override
  String get upload_screen_load_error => 'アップロード履歴を読み込めませんでした。';

  @override
  String get upload_screen_log_not_exists => 'アップロード履歴は利用できません。';

  @override
  String get upload_screen_next => '次回アップロード ...';

  @override
  String get upload_screen_next_upload_prefix => '次回アップロード ';

  @override
  String get upload_screen_no_data_server => '先にデータサーバーを設定してください。';

  @override
  String get upload_screen_no_logs => 'アップロードはまだありません。';

  @override
  String get upload_screen_payload_count => '観測件数';

  @override
  String get upload_screen_payload_count_label => '観測件数:';

  @override
  String get upload_screen_payload_size => 'データサイズ:';

  @override
  String get upload_screen_result => '結果:';

  @override
  String get upload_screen_retry => '再試行回数:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => '成功';

  @override
  String get upload_screen_today => '今日';

  @override
  String get upload_screen_upload_now => '今すぐアップロード';

  @override
  String get upload_screen_upload_success => 'アップロードしました。';

  @override
  String get upload_screen_uploading => 'アップロード中...';

  @override
  String get upload_screen_yesterday => '昨日';

  @override
  String get uploads_screen_subtitle => '観測データは7日間、アップロードや再試行ができます。';

  @override
  String get uploads_screen_title => 'アップロード';

  @override
  String get url_screen_invalid_rtsp_error => 'RTSP URLにはホスト名が必要です。';

  @override
  String get url_screen_invalid_url_error => 'サポートされているスキームの有効なURLを入力してください。';

  @override
  String get url_screen_subtitle => 'ライブストリームURLを入力してください';

  @override
  String get url_screen_title => 'ライブストリームURL';

  @override
  String get url_screen_unsupported_scheme_error =>
      ' and RTSPS URLs are supported.';

  @override
  String get url_screen_url => 'URL';

  @override
  String get url_screen_url_empty_error => 'ライブ配信URLを入力してください。';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream または rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => '背面カメラ';

  @override
  String get video_sources_camera => 'カメラ';

  @override
  String get video_sources_file => 'ファイル';

  @override
  String get video_sources_front_camera => 'フロントカメラ';

  @override
  String get video_sources_live_stream => 'ライブストリームURL';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'カメラを使用するには権限の許可が必要です';

  @override
  String get video_sources_screen_camera_not_found_title => 'カメラが見つかりません';

  @override
  String get video_sources_screen_import_error => '動画ファイルをインポートできませんでした。';

  @override
  String get video_sources_screen_photos_denied_msg =>
      '設定に移動して、このアプリの写真へのアクセスを許可してください。';

  @override
  String get video_sources_screen_select_camera => 'このカメラを選択';

  @override
  String get video_sources_screen_select_file => 'ファイルを選択';

  @override
  String get video_sources_screen_select_live => 'ライブ配信URLを設定';

  @override
  String get video_sources_webcam => 'ウェブカメラ';
}
