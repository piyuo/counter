// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class LocalizationZh extends Localization {
  LocalizationZh([String locale = 'zh']) : super(locale);

  @override
  String get about_screen_app_version => '應用程式版本';

  @override
  String get about_screen_email_us => '寫信給我們';

  @override
  String get about_screen_platform => '平台';

  @override
  String get appear => '出現';

  @override
  String get appear_help =>
      '統計首次偵測位置位於此區域內的人員或車輛數量。\\n\\n可協助了解追蹤目標最初出現的位置。\\n\\n（主要提供進階使用者使用）';

  @override
  String get business_periods_screen_add => '新增時段';

  @override
  String get business_periods_screen_delete_confirm => '要刪除此營業時段嗎？';

  @override
  String get business_periods_screen_empty => '目前沒有營業時段';

  @override
  String get business_periods_screen_end_time => '結束時間';

  @override
  String get business_periods_screen_invalid_range => '結束時間必須晚於開始時間';

  @override
  String get business_periods_screen_name => '名稱';

  @override
  String get business_periods_screen_start_time => '開始時間';

  @override
  String get business_periods_screen_title => '營業時段';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter 使用您的相機與裝置端 AI 來計數人員。首先，讓我們確認您的裝置相容。';

  @override
  String get camera_test_screen_instruction => '將相機對準人群。應用程式會在偵測到的人員周圍畫出方框。';

  @override
  String get camera_test_screen_next => '點一下「下一步」以繼續。';

  @override
  String get camera_test_screen_start => '點一下「開始」。如果系統要求，請允許存取相機。';

  @override
  String get camera_test_screen_test_failed => '測試失敗！';

  @override
  String get camera_test_screen_test_passed => '測試成功！';

  @override
  String get camera_test_screen_title => 'AI 相機測試';

  @override
  String get camera_test_screen_wait => '等待 AI 偵測人員…';

  @override
  String get cta_screen_custom => '使用自己的伺服器';

  @override
  String get cta_screen_custom_destination => '您自己的伺服器';

  @override
  String get cta_screen_custom_destination_help => '將資料傳送至您自己的伺服器。';

  @override
  String get cta_screen_custom_help => '將流量資料直接傳送到您自己的後端或資料庫。';

  @override
  String get cta_screen_destination_intro => '選擇流量資料的儲存位置。';

  @override
  String get cta_screen_footer => '繼續操作即表示您同意服務條款、隱私權政策及資料處理協議。';

  @override
  String get cta_screen_invitation => '使用邀請碼';

  @override
  String get cta_screen_invitation_help => '使用管理員提供的邀請加入現有組織。';

  @override
  String get cta_screen_local => '僅限本機';

  @override
  String get cta_screen_local_destination_help => '將所有流量資料保存在此裝置上。';

  @override
  String get cta_screen_local_help => '僅將流量資料儲存在此裝置上。不會上傳任何資料。';

  @override
  String get cta_screen_piyuo => '使用 Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help => '將流量資料儲存在 Piyuo Cloud，並使用儀表板與商業洞察。';

  @override
  String get cta_screen_premium => '進階版';

  @override
  String get cta_screen_settings_reminder => '之後可隨時在「設定」中更改。';

  @override
  String get cta_screen_title =>
      'Piyuo Counter 每 5 分鐘建立一次匿名統計資料。\\n請選擇您要如何儲存及存取資料。';

  @override
  String get current_occupancy => '目前數量';

  @override
  String get current_occupancy_help =>
      '顯示目前此區域內的人員或車輛數量。\\n\\n此數字會即時更新，可協助確認 AI 偵測結果是否與畫面上看到的情況一致。此數值不會包含在上傳的遙測資料中。';

  @override
  String get custom_server_screen_bearer_saving_action => '儲存中...';

  @override
  String get custom_server_screen_server_url_label => '伺服器網址';

  @override
  String get detection_screen_confidence => '信心門檻';

  @override
  String get detection_screen_confidence_dialog =>
      '控制 AI 在計算行人或車輛之前需要有多確定。\\n數值較低\\n• 偵測更多物體\\n• 較適合遠處或部分遮蔽的物體\\n• 可能增加誤判\\n數值較高\\n• 僅計算高信心度的偵測\\n• 減少誤判\\n• 可能漏掉較小或較難辨識的物體\\n若應用程式漏掉行人或車輛，請調低數值。\\n若應用程式將陰影、反光或其他錯誤物體計入，請調高數值。';

  @override
  String get detection_screen_confidence_help => '物件偵測所需的最低信心值';

  @override
  String get detection_screen_confidence_max_label => '嚴格';

  @override
  String get detection_screen_confidence_min_label => '寬鬆';

  @override
  String get detection_screen_disappear => '消失逾時';

  @override
  String get detection_screen_disappear_dialog =>
      '決定物體不再被偵測到後，AI 要等多久才會將其標記為消失。\\n數值較短\\n• 更快將物體標記為消失\\n• 較適合快速流動的交通\\n• 可能將暫時被遮擋的物體誤標記為消失\\n數值較長\\n• 標記物體消失前等待更久\\n• 較適合物體短暫被阻擋或漏偵測的情況\\n• 延遲消失事件的判定';

  @override
  String get detection_screen_disappear_help => 'AI 在無法再偵測到物件後，等待多久才將其標記為已消失。';

  @override
  String get detection_screen_disappear_max_label => '慢';

  @override
  String get detection_screen_disappear_min_label => '快';

  @override
  String get detection_screen_memory_dialog =>
      '控制物體消失後，AI 會記住它多久。\\n如果行人或車輛經常被其他物體遮擋，請調高此數值。\\n如果物體離開畫面後被錯誤地連結，請調低此數值。';

  @override
  String get detection_screen_min_presence => '最短出現時間';

  @override
  String get detection_screen_min_presence_help =>
      '物件必須保持可見一段時間才會被計數。較長的時間有助於減少短暫的誤判。';

  @override
  String get detection_screen_min_presence_max_label => '較安全';

  @override
  String get detection_screen_min_presence_min_label => '較快';

  @override
  String get detection_screen_minimum_visible =>
      '物體必須持續顯示這麼長時間才會被計數。\\n調高此數值可忽略短暫的誤判。\\n若快速移動的行人或車輛被漏計，請調低此數值。';

  @override
  String get detection_screen_new_track => '新追蹤門檻';

  @override
  String get detection_screen_new_track_help =>
      '開始追蹤新物件所需的最低信心值。較低的值可能會產生重複追蹤。';

  @override
  String get detection_screen_new_track_max_label => '保守';

  @override
  String get detection_screen_new_track_min_label => '積極';

  @override
  String get detection_screen_reset => '重置';

  @override
  String get detection_screen_reset_content => '您確定要重置偵測設定嗎？';

  @override
  String get detection_screen_show_track_id => '顯示追蹤識別碼';

  @override
  String get detection_screen_show_track_id_help => '啟用此選項可顯示每個追蹤物體的唯一追蹤 ID。';

  @override
  String get detection_screen_stagnant => '停留門檻';

  @override
  String get detection_screen_stagnant_help => '物體必須在區域內停留的最短時間，達到後才會計入「停留」次數。';

  @override
  String get detection_screen_stagnant_max_label => '延後';

  @override
  String get detection_screen_stagnant_min_label => '立即';

  @override
  String get detection_screen_stagnant_threshold =>
      '決定物體何時計入「停留」計數。\\n數值較短\\n• 立即計入停留\\n• 較適合快速分析\\n數值較長\\n• 忽略短暫經過的流量\\n• 較適合佔用率測量';

  @override
  String get detection_screen_subtitle => '調整 AI 偵測與追蹤物件的方式';

  @override
  String get detection_screen_title => '追蹤與計數';

  @override
  String get detection_screen_track_dialog =>
      '控制新偵測到的物體何時成為新的追蹤軌跡。\\n數值較低\\n• 更快開始追蹤\\n• 較適合快速移動的物體\\n• 可能產生重複軌跡\\n數值較高\\n• 需要更強的證據才能建立新軌跡\\n• 減少重複軌跡\\n• 可能延遲追蹤新物體';

  @override
  String get detection_screen_track_memory => '追蹤記憶';

  @override
  String get detection_screen_track_memory_help =>
      '物件暫時消失後仍持續追蹤多久。較長的時間有助於在短暫遮擋後恢復追蹤。';

  @override
  String get detection_screen_track_memory_max_label => '長';

  @override
  String get detection_screen_track_memory_min_label => '短';

  @override
  String get detection_type_people => '人員';

  @override
  String get detection_type_people_help => '使用行人偵測統計人數';

  @override
  String get detection_type_screen_subtitle => '選擇要統計的對象';

  @override
  String get detection_type_vehicle => '車輛';

  @override
  String get detection_type_vehicle_help => '統計汽車和其他車輛';

  @override
  String get detection_type_vehicles => '車輛';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter 使用您的相機即時偵測行人與車輛。此裝置沒有可用的相機。';

  @override
  String get device_not_supported_screen_footer_hint => '請嘗試在您的手機上開啟此應用程式';

  @override
  String get device_not_supported_screen_requirement_camera => '具備相機的智慧型手機或平板';

  @override
  String get device_not_supported_screen_requirement_platform =>
      '建議使用 iOS 或 Android 裝置';

  @override
  String get device_not_supported_screen_requirements_title => '您需要什麼';

  @override
  String get device_not_supported_screen_title => '找不到相機';

  @override
  String get disappear => '消失';

  @override
  String get disappear_help =>
      '統計最後一次偵測位置仍在此區域內的人員或車輛數量。\\n\\n如果人員或車輛在設定的消失時間內沒有再次被偵測到，追蹤將結束。\\n\\n（主要提供進階使用者使用）';

  @override
  String get dpa => '資料處理協議';

  @override
  String durationDaysShort(Object value) {
    return '$value天';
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
  String get dwell_time_max => '已結束停留的最長時間';

  @override
  String get dwell_time_max_help =>
      '顯示目前計數期間內，人員或車輛在此區域停留的最長時間。\\n\\n可用來發現異常長時間停留或停車的情況。\\n\\n僅計入已結束的停留，不包含仍在進行中的停留。';

  @override
  String get dwell_time_mean => '已結束停留的平均時間';

  @override
  String get dwell_time_mean_help =>
      '顯示人員或車輛在此區域內的平均停留時間。\\n\\n較長的平均停留時間，可能表示顧客在此區域停留較久。\\n\\n僅計入已結束的停留，不包含仍在進行中的停留。';

  @override
  String get entry => '進入次數';

  @override
  String get entry_help =>
      '統計目前計數期間內進入此區域的人員或車輛數量。\\n\\n當人員或車輛從區域外移動到區域內時，會計為一次進入。';

  @override
  String get exit => '離開次數';

  @override
  String get exit_help =>
      '統計目前計數期間內離開此區域的人員或車輛數量。\\n\\n當人員或車輛從區域內移動到區域外時，會計為一次離開。';

  @override
  String get export_observations_action => '匯出';

  @override
  String get export_observations_empty => '這個日期範圍內沒有觀測資料。';

  @override
  String get export_observations_failed => '無法匯出觀測資料。請再試一次。';

  @override
  String get export_observations_format => '格式';

  @override
  String get export_observations_from => '開始日期';

  @override
  String get export_observations_subtitle =>
      '匯出原始流量資料，以便進行外部分析、製作自訂報告或搭配 AI 工具使用。';

  @override
  String get export_observations_title => '匯出觀測資料';

  @override
  String get export_observations_to => '結束日期';

  @override
  String get insight_average_short => '平均';

  @override
  String insight_based_on_min(Object min) {
    return '基于 $min 分钟 · 可能波动';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return '基于 $sec 秒 · 可能波动';
  }

  @override
  String get insight_chart_dwell_unit => '每 5 分鐘平均時間';

  @override
  String get insight_chart_event_unit => '每 5 分鐘事件數';

  @override
  String get insight_chart_hourly_breakdown => '每小時概覽';

  @override
  String get insight_chart_hourly_info => '顯示每個完整時段的已記錄數值。目前尚未完成的時段不會顯示。';

  @override
  String get insight_chart_info_description =>
      '以24小時制顯示這項指標全天的變化。每個資料點根據當天可用的觀測資料彙總過去一小時的數值。';

  @override
  String get insight_chart_info_title => '關於此圖表';

  @override
  String get insight_chart_info_units =>
      '對於流量速率，/hr 表示每小時，k 表示千。例如 1.5k/hr 代表每小時 1500。';

  @override
  String get insight_chart_live_rate => '即時';

  @override
  String get insight_chart_occupancy_unit => '每 5 分鐘平均物件數';

  @override
  String get insight_compare_with => '比較對象';

  @override
  String insight_comparison_period(Object period) {
    return '與$period相比';
  }

  @override
  String get insight_comparison_unavailable => '無法比較';

  @override
  String get insight_counting_paused => '計數已暫停';

  @override
  String get insight_counting_paused_last_recorded => '計數已暫停 · 最後記錄值';

  @override
  String get insight_dashboard_title => '流量分析';

  @override
  String get insight_error => '無法載入分析資料';

  @override
  String get insight_hourly_rate => '每小時比率';

  @override
  String get insight_objects_unit => '物件';

  @override
  String get insight_past_hour_label => '過去一小時';

  @override
  String get insight_peak => '最高值';

  @override
  String get insight_per_hour => '/小時';

  @override
  String get insight_period_breakfast => '早餐';

  @override
  String get insight_period_dinner => '晚餐';

  @override
  String get insight_period_in_progress => '進行中';

  @override
  String get insight_period_lunch => '午餐';

  @override
  String insight_today_chart(Object metric) {
    return '今日：$metric';
  }

  @override
  String get interest_areas_screen_add_area => '新增區域';

  @override
  String get interest_areas_screen_add_area_tip => '新增新區域';

  @override
  String get interest_areas_screen_add_point => '新增點';

  @override
  String get interest_areas_screen_add_point_tip => '新增區域點';

  @override
  String get interest_areas_screen_help => '繪製最多 2 個感興趣區域，以追蹤經過、進入和離開等活動。';

  @override
  String get interest_areas_screen_remove_area => '移除區域';

  @override
  String get interest_areas_screen_remove_area_tip => '移除所選區域';

  @override
  String get interest_areas_screen_remove_point => '移除點';

  @override
  String get interest_areas_screen_remove_point_tip => '移除所選點';

  @override
  String get interest_areas_screen_reset => '重置';

  @override
  String get interest_areas_screen_reset_confirm => '確定要移除所有感興趣區域嗎？';

  @override
  String get interest_areas_screen_reset_tip => '移除所有現有的興趣區域';

  @override
  String get language_screen_language => '語言';

  @override
  String get language_screen_subtitle => '選擇應用程式使用的語言。';

  @override
  String get local_only_screen_body =>
      '「僅限本機裝置」模式讓您可以在不上傳任何資料的情況下，試用 AI 攝影機偵測與追蹤功能。所有人流統計資料都只在此裝置上處理，非常適合在連接伺服器前先行測試。';

  @override
  String get local_only_screen_use_action => '僅使用本機';

  @override
  String get local_screen_text =>
      'Piyuo Counter 將完全在此裝置上運作。\\n流量統計資料只會儲存在此裝置上，不會上傳。\\n之後您可以在「設定」中連接 Piyuo Cloud 或自己的伺服器。';

  @override
  String get main_screen_about => '關於';

  @override
  String get main_screen_interest_area_empty => '新增';

  @override
  String get main_screen_interest_areas => '區域';

  @override
  String get main_screen_latest_upload => '最近一次上傳';

  @override
  String get main_screen_server_none => '資料僅儲存在此裝置上';

  @override
  String get main_screen_server_personal => '資料每小時上傳至';

  @override
  String get main_screen_settings => '設定';

  @override
  String get main_screen_target => '計數對象';

  @override
  String get main_screen_upload_logs => '上傳記錄';

  @override
  String get main_screen_video_sources => '視訊來源';

  @override
  String get metric_events => '事件';

  @override
  String get metric_live => '即時';

  @override
  String get metric_show_less => '顯示較少';

  @override
  String get metric_show_more => '顯示更多';

  @override
  String get metric_statistics => '統計';

  @override
  String get metrics_counting_all => '全部';

  @override
  String get metrics_counting_done => '完成';

  @override
  String get metrics_counting_in_progress => '進行中';

  @override
  String get metrics_counting_missing => '缺失';

  @override
  String get metrics_counting_window => '每 5 分鐘產生一次的統計資料';

  @override
  String get observation_screen_count => '數量';

  @override
  String get observation_screen_no_data => '無資料';

  @override
  String get observation_screen_no_observations => '無觀測資料';

  @override
  String get observation_screen_observed => '觀測';

  @override
  String get observation_screen_observed_count => '觀測數量';

  @override
  String get observation_screen_observed_time => '觀測時間';

  @override
  String get observation_screen_rate_calculation => '觀測數量 ÷ 觀測秒數 × 每小時秒數';

  @override
  String get observation_screen_subtotal => '小計';

  @override
  String get observation_screen_time => '時間';

  @override
  String get observation_screen_total => '總計';

  @override
  String get observation_status_interrupted => '暫時中斷';

  @override
  String get observation_status_interrupted_description => '攝影機影像中斷，計數可能會自動恢復';

  @override
  String get observation_status_live => '計數中';

  @override
  String get observation_status_live_description => '攝影機運作正常，正在進行計數';

  @override
  String get observation_status_stopped => '已停止';

  @override
  String get observation_status_stopped_description => '計數已停止';

  @override
  String get occupancy => '目前數量';

  @override
  String get occupancy_max => '最大數量';

  @override
  String get occupancy_max_help =>
      '顯示目前計數期間內，此區域同時存在的人員或車輛最高數量。\\n\\n可協助了解人流或車流的高峰時段。';

  @override
  String get occupancy_mean => '平均數量';

  @override
  String get occupancy_mean_help =>
      '顯示目前計數期間內，此區域中的人員或車輛平均數量。\\n\\n可協助了解此區域在整個計數期間內的繁忙程度。';

  @override
  String get onboarding_back_action => '返回';

  @override
  String get onboarding_cta_no_server => '不想上傳資料？';

  @override
  String get onboarding_cta_title => '您的資料要傳送到哪裡？';

  @override
  String get onboarding_free_no_account => '免費使用，無需註冊帳號。';

  @override
  String get onboarding_intro_text1 =>
      '一眼掌握人流與車流。\\n查看每小時流量，找出繁忙時段，並比較不同時期的交通模式。';

  @override
  String get onboarding_intro_text2 => '同時測量經過流量、停留流量、進入與離開人數、現場人數及停留時間。';

  @override
  String get onboarding_intro_text3 =>
      '只要將相機對準目標區域即可開始計數。\\nAI 會在你的裝置上即時自動偵測並追蹤人員和車輛。';

  @override
  String get onboarding_intro_text4 =>
      '使用「傳送資料」功能，自動將交通統計資料分享至 Piyuo Cloud 或你自己的伺服器，以進行深入分析。\\n分享的只有匿名統計資料。影片和影像不會離開你的裝置。';

  @override
  String get onboarding_intro_title1 => '即時交通洞察';

  @override
  String get onboarding_intro_title2 => '不只是計數';

  @override
  String get onboarding_intro_title3 => '由裝置端 AI 驅動';

  @override
  String get onboarding_intro_title4 => '不只在你的裝置上';

  @override
  String get onboarding_next_action => '下一步';

  @override
  String get onboarding_skip_action => '跳過介紹';

  @override
  String get onboarding_start_action => '開始';

  @override
  String get pass_by => '經過流量';

  @override
  String get pass_by_help =>
      '統計目前計數期間內經過此區域的人員或車輛數量。\\n\\n每位人員或每輛車每次經過此區域時，只會計數一次。';

  @override
  String get payloads_screen_area => '區域';

  @override
  String get payloads_screen_confidence => '信心度';

  @override
  String get payloads_screen_coverage => '涵蓋率';

  @override
  String get payloads_screen_delivered => '已送達';

  @override
  String get payloads_screen_dwell_time_group => '停留時間';

  @override
  String get payloads_screen_failed_load => '無法載入最近的觀測資料';

  @override
  String get payloads_screen_footer_period => '5 分鐘觀測';

  @override
  String get payloads_screen_frame_processed => '已處理影格';

  @override
  String get payloads_screen_hour_not_exists => '此小時已不存在。';

  @override
  String get payloads_screen_missing_time => '缺失時間';

  @override
  String get payloads_screen_no_payloads => '尚無觀測資料。';

  @override
  String get payloads_screen_observation_quality => '觀測品質';

  @override
  String get payloads_screen_occupancy_group => '佔用情況';

  @override
  String get payloads_screen_payload_not_exists => '此筆觀測資料已不存在。';

  @override
  String get payloads_screen_pending => '等待上傳';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count 筆等待上傳';
  }

  @override
  String get payloads_screen_process_fps => '處理 FPS';

  @override
  String get payloads_screen_report_title => '交通觀測報告';

  @override
  String get payloads_screen_resend => '重新傳送';

  @override
  String get payloads_screen_select_first => '請先選擇至少一筆觀測資料。';

  @override
  String get payloads_screen_traffic_group => '車流';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count 筆已上傳';
  }

  @override
  String get personal_custom_screen_api_documentation_action => 'API 文件';

  @override
  String get personal_custom_screen_build_server =>
      '需要協助設定自己的伺服器嗎？\\n請參閱我們的 API 文件與伺服器範例。';

  @override
  String get personal_custom_screen_help_action => '開啟 API 文件';

  @override
  String get personal_custom_screen_reset_action => '重新開始';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      '沒問題。Piyuo Counter 會持續嘗試傳送您的資料。';

  @override
  String get personal_custom_screen_server_not_ready_title => '伺服器還沒準備好？';

  @override
  String get personal_custom_screen_url_description => '流量資料會傳送至此網址。';

  @override
  String get personal_custom_success_screen_help => '點選下方的 Start 開始計數。';

  @override
  String get personal_custom_success_screen_help1 =>
      '流量統計資料會每小時自動上傳。\\n您也可以從「上傳記錄」畫面手動上傳。';

  @override
  String get personal_custom_success_screen_help2 =>
      '您的伺服器現在不需要上線。\\n您可以先開始計數，再慢慢建置與測試您的伺服器。流量統計資料會保留在此裝置上，直到成功上傳。';

  @override
  String get personal_custom_success_screen_send_to => '流量統計將傳送至';

  @override
  String get personal_custom_success_screen_title => '您的伺服器已準備就緒';

  @override
  String get piyuo_server_screen_cloud_url_label => '您的 Piyuo Cloud 網址';

  @override
  String get piyuo_server_screen_copy_action => '複製網址';

  @override
  String get piyuo_server_screen_copy_success => '已複製網址';

  @override
  String get piyuo_server_screen_saving_action => '儲存中...';

  @override
  String get piyuo_server_screen_start => '按下方「Start」開始計數。';

  @override
  String get piyuo_server_screen_url_help => '您的 Piyuo Cloud 專屬儀表板已可透過此網址使用。';

  @override
  String get piyuo_server_screen_url_remember => '請儲存此網址，以便從其他裝置存取您的流量儀表板。';

  @override
  String get piyuo_server_screen_use_action => '使用 Piyuo 雲端';

  @override
  String get privacy => '隱私權政策';

  @override
  String get product_copyright => '版權所有 © 2026';

  @override
  String get product_desc => 'AI 人員與車輛計數。';

  @override
  String get settings_screen_custom_subtitle => '將流量資料直接傳送到您自己的後端或資料庫。';

  @override
  String get settings_screen_custom_title => '使用自訂伺服器';

  @override
  String get settings_screen_data_server_label => '資料伺服器';

  @override
  String get settings_screen_delete_upload_logs => '刪除上傳記錄';

  @override
  String get settings_screen_delete_upload_logs_body =>
      '這只會永久刪除上傳記錄。佇列中的流量資料會保留。';

  @override
  String get settings_screen_delete_upload_logs_success => '已刪除上傳記錄。';

  @override
  String get settings_screen_language_title => '語言';

  @override
  String get settings_screen_local_subtitle => '僅將流量資料儲存在此裝置，不會上傳任何資料。';

  @override
  String get settings_screen_local_title => '僅限本機';

  @override
  String get settings_screen_misc_label => '其他';

  @override
  String get settings_screen_object_detection => '統計對象';

  @override
  String get settings_screen_piyuo_subtitle => '將流量資料儲存在 Piyuo 雲端，並使用儀表板與商業洞察。';

  @override
  String get settings_screen_piyuo_title => 'Piyuo 雲端';

  @override
  String get settings_screen_reset_all_data_body => '這將刪除所有資料並重新開始。此操作無法復原。';

  @override
  String get settings_screen_reset_all_data_title => '重設所有資料？';

  @override
  String get settings_screen_subscription_body => '管理您的訂閱與帳單資訊';

  @override
  String get settings_screen_subscription_title => '訂閱';

  @override
  String get stagnant => '停留';

  @override
  String get stagnant_help =>
      '統計在此區域內停留時間達到設定值的人員或車輛數量。\\n\\n預設停留時間為 15 秒，可在設定中修改。';

  @override
  String get telemetry_error_connection_refused =>
      '無法連線到伺服器。請確認伺服器位址正確且伺服器在線上，再試一次。';

  @override
  String get telemetry_error_connection_reset => '連線已重設，請檢查網路連線後再試一次。';

  @override
  String get telemetry_error_connection_timeout => '連線回應時間過長，請檢查網路連線後再試一次。';

  @override
  String get telemetry_error_database_error => '資料庫寫入失敗。';

  @override
  String get telemetry_error_dns_lookup_failed => '找不到伺服器位址，請檢查網路連線或伺服器網址。';

  @override
  String get telemetry_error_http_error_status => '伺服器拒絕了此請求，請稍後再試。';

  @override
  String get telemetry_error_http_unknown_error => '與伺服器通訊時發生未預期的錯誤。';

  @override
  String get telemetry_error_invalid_url => '伺服器位址無效，請檢查您的設定。';

  @override
  String get telemetry_error_network_error => '發生網路錯誤，請檢查網路連線後再試一次。';

  @override
  String get telemetry_error_socket_error => '發生網路連線問題，請檢查您的網路連線。';

  @override
  String get telemetry_error_transport_exception =>
      '無法傳送資料。請檢查網路連線和資料伺服器設定，再試一次。';

  @override
  String get telemetry_error_unknown_error => '發生未預期的錯誤。';

  @override
  String get terms => '服務條款';

  @override
  String get traffic_period_custom_day => '自訂日期';

  @override
  String get traffic_period_last_month => '上月平均';

  @override
  String get traffic_period_last_week => '上週同一天';

  @override
  String get traffic_period_last_year => '去年平均';

  @override
  String get traffic_period_live_today => '今日即時';

  @override
  String get traffic_period_today => '今日';

  @override
  String get traffic_period_yesterday => '昨天';

  @override
  String get upload_screen_attempt_time => '嘗試時間:';

  @override
  String get upload_screen_error => '錯誤:';

  @override
  String get upload_screen_failed => '失敗';

  @override
  String get upload_screen_load_error => '無法載入上傳紀錄。';

  @override
  String get upload_screen_log_not_exists => '上傳紀錄已不存在。';

  @override
  String get upload_screen_next => '下次上傳於 ...';

  @override
  String get upload_screen_next_upload_prefix => '下次上傳於 ';

  @override
  String get upload_screen_no_data_server => '請先設定資料伺服器。';

  @override
  String get upload_screen_no_logs => '尚未上傳。';

  @override
  String get upload_screen_payload_count => '觀測筆數';

  @override
  String get upload_screen_payload_count_label => '觀測筆數:';

  @override
  String get upload_screen_payload_size => '資料大小:';

  @override
  String get upload_screen_result => '結果:';

  @override
  String get upload_screen_retry => '重試次數:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => '成功';

  @override
  String get upload_screen_today => '今天';

  @override
  String get upload_screen_upload_now => '立即上傳';

  @override
  String get upload_screen_upload_success => '上傳成功。';

  @override
  String get upload_screen_uploading => '上傳中...';

  @override
  String get upload_screen_yesterday => '昨天';

  @override
  String get uploads_screen_subtitle => '觀測資料可在 7 天內上傳或重試。';

  @override
  String get uploads_screen_title => '上傳';

  @override
  String get url_screen_invalid_rtsp_error => 'RTSP URL 必須包含主機名稱。';

  @override
  String get url_screen_invalid_url_error => '請輸入使用支援通訊協定的有效 URL。';

  @override
  String get url_screen_subtitle => '請輸入即時串流網址';

  @override
  String get url_screen_title => '即時串流網址';

  @override
  String get url_screen_unsupported_scheme_error => 'Csak HTTP';

  @override
  String get url_screen_url => '網址';

  @override
  String get url_screen_url_empty_error => '請輸入直播 URL。';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream 或 rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => '後置鏡頭';

  @override
  String get video_sources_camera => '相機';

  @override
  String get video_sources_file => '檔案';

  @override
  String get video_sources_front_camera => '前置鏡頭';

  @override
  String get video_sources_live_stream => '直播串流網址';

  @override
  String get video_sources_screen_camera_not_found_message => '使用此功能需要相機權限。';

  @override
  String get video_sources_screen_camera_not_found_title => '找不到相機';

  @override
  String get video_sources_screen_import_error => '無法匯入影片檔案。';

  @override
  String get video_sources_screen_photos_denied_msg => '請前往設定並允許此應用程式的相片存取權限。';

  @override
  String get video_sources_screen_select_camera => '點選以選擇此攝影機';

  @override
  String get video_sources_screen_select_file => '點選以選擇檔案';

  @override
  String get video_sources_screen_select_live => '點選以設定直播串流網址';

  @override
  String get video_sources_webcam => '網路攝影機';
}

/// The translations for Chinese, as used in China (`zh_CN`).
class LocalizationZhCn extends LocalizationZh {
  LocalizationZhCn() : super('zh_CN');

  @override
  String get about_screen_app_version => '应用程序版本';

  @override
  String get about_screen_email_us => '发邮件给我们';

  @override
  String get about_screen_platform => '平台';

  @override
  String get appear => '出现';

  @override
  String get appear_help =>
      '统计首次检测位置位于此区域内的人员或车辆数量。\\n\\n有助于了解跟踪从何处开始。\\n\\n（主要供高级用户使用）';

  @override
  String get business_periods_screen_add => '新增时段';

  @override
  String get business_periods_screen_delete_confirm => '删除此营业时段吗？';

  @override
  String get business_periods_screen_empty => '暂无营业时段。';

  @override
  String get business_periods_screen_end_time => '结束时间';

  @override
  String get business_periods_screen_invalid_range => '结束时间必须晚于开始时间';

  @override
  String get business_periods_screen_name => '名称';

  @override
  String get business_periods_screen_start_time => '开始时间';

  @override
  String get business_periods_screen_title => '营业时段';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter 使用您的摄像头和设备端 AI 来统计人数。首先，请确认您的设备兼容。';

  @override
  String get camera_test_screen_instruction => '将摄像头对准人群。应用会在检测到的人周围绘制方框。';

  @override
  String get camera_test_screen_next => '点击“下一步”继续。';

  @override
  String get camera_test_screen_start => '点击“开始”。如果系统提示，请允许访问摄像头。';

  @override
  String get camera_test_screen_test_failed => '测试失败！';

  @override
  String get camera_test_screen_test_passed => '测试通过！';

  @override
  String get camera_test_screen_title => 'AI 摄像头测试';

  @override
  String get camera_test_screen_wait => '正在等待 AI 检测人员…';

  @override
  String get cta_screen_custom => '使用自己的服务器';

  @override
  String get cta_screen_custom_destination => '您自己的服务器';

  @override
  String get cta_screen_custom_destination_help => '将数据发送到您自己的服务器。';

  @override
  String get cta_screen_custom_help => '将流量数据直接发送到您自己的后端或数据库。';

  @override
  String get cta_screen_destination_intro => '选择流量数据的存储位置。';

  @override
  String get cta_screen_footer => '继续操作即表示您同意服务条款、隐私政策及数据处理协议。';

  @override
  String get cta_screen_invitation => '使用邀请码';

  @override
  String get cta_screen_invitation_help => '使用管理员提供的邀请加入现有组织。';

  @override
  String get cta_screen_local => '仅限本机';

  @override
  String get cta_screen_local_destination_help => '在此设备上保存所有流量数据。';

  @override
  String get cta_screen_local_help => '仅将流量数据保存在此设备上。不会上传任何数据。';

  @override
  String get cta_screen_piyuo => '使用 Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help => '将流量数据存储到 Piyuo Cloud，并使用仪表板和商业洞察。';

  @override
  String get cta_screen_premium => '高级版';

  @override
  String get cta_screen_settings_reminder => '您可以随时在设置中更改。';

  @override
  String get cta_screen_title =>
      'Piyuo Counter 每 5 分钟生成一次匿名统计数据。\\n请选择您希望如何存储和访问数据。';

  @override
  String get current_occupancy => '当前数量';

  @override
  String get current_occupancy_help =>
      '显示此区域内人员或车辆的当前数量。\\n\\n此数字会实时更新，可帮助您确认 AI 检测结果是否与屏幕上看到的情况一致。此数值不会包含在上传的遥测数据中。';

  @override
  String get custom_server_screen_bearer_saving_action => '正在保存...';

  @override
  String get custom_server_screen_server_url_label => '服务器地址';

  @override
  String get detection_screen_confidence => '置信度阈值';

  @override
  String get detection_screen_confidence_dialog =>
      '控制 AI 在计数行人或车辆之前需要有多确定。\\n数值较低\\n• 检测更多物体\\n• 更适合远处或部分遮挡的物体\\n• 可能增加误检\\n数值较高\\n• 仅计数高置信度的检测\\n• 减少误检\\n• 可能漏掉较小或较难识别的物体\\n如果应用程序漏掉行人或车辆，请调低数值。\\n如果应用程序将阴影、反光或其他错误物体计入，请调高数值。';

  @override
  String get detection_screen_confidence_help => '检测对象所需的最低置信度';

  @override
  String get detection_screen_confidence_max_label => '严格';

  @override
  String get detection_screen_confidence_min_label => '宽松';

  @override
  String get detection_screen_disappear => '消失超时';

  @override
  String get detection_screen_disappear_dialog =>
      '决定物体不再被检测到后，AI 要等多久才会将其标记为消失。\\n数值较短\\n• 更快将物体标记为消失\\n• 更适合快速流动的交通\\n• 可能将暂时被遮挡的物体误标记为消失\\n数值较长\\n• 标记物体消失前等待更久\\n• 更适合物体短暂被阻挡或漏检测的情况\\n• 延迟消失事件的判定';

  @override
  String get detection_screen_disappear_help => 'AI 在无法再检测到对象后，等待多久才将其标记为已消失。';

  @override
  String get detection_screen_disappear_max_label => '慢';

  @override
  String get detection_screen_disappear_min_label => '快';

  @override
  String get detection_screen_memory_dialog =>
      '控制物体消失后，AI 会记住它多久。\\n如果行人或车辆经常被其他物体遮挡，请调高此数值。\\n如果物体离开画面后被错误地连结，请调低此数值。';

  @override
  String get detection_screen_min_presence => '最短出现时间';

  @override
  String get detection_screen_min_presence_help =>
      '对象必须保持可见一段时间才会被计数。较长的时间有助于减少短暂的误检测。';

  @override
  String get detection_screen_min_presence_max_label => '更安全';

  @override
  String get detection_screen_min_presence_min_label => '更快';

  @override
  String get detection_screen_minimum_visible =>
      '物体必须持续显示这么长时间才会被计数。\\n调高此数值可忽略短暂的误判。\\n若快速移动的行人或车辆被漏计，请调低此数值。';

  @override
  String get detection_screen_new_track => '新跟踪阈值';

  @override
  String get detection_screen_new_track_help =>
      '开始跟踪新对象所需的最低置信度。较低的值可能会产生重复跟踪。';

  @override
  String get detection_screen_new_track_max_label => '保守';

  @override
  String get detection_screen_new_track_min_label => '激进';

  @override
  String get detection_screen_reset => '重置';

  @override
  String get detection_screen_reset_content => '您确定要重置检测设置吗？';

  @override
  String get detection_screen_show_track_id => '显示跟踪ID';

  @override
  String get detection_screen_show_track_id_help => '启用此选项以显示每个被跟踪对象的唯一跟踪 ID。';

  @override
  String get detection_screen_stagnant => '停留门槛';

  @override
  String get detection_screen_stagnant_help => '对象必须在区域内停留的最短时间，达到后才计入“停留”次数。';

  @override
  String get detection_screen_stagnant_max_label => '延迟';

  @override
  String get detection_screen_stagnant_min_label => '立即';

  @override
  String get detection_screen_stagnant_threshold =>
      '决定物体何时计入“停留”计数。\\n数值较短\\n• 立即计入停留\\n• 更适合快速分析\\n数值较长\\n• 忽略短暂经过的流量\\n• 更适合占用率测量';

  @override
  String get detection_screen_subtitle => '调整 AI 检测和跟踪对象的方式';

  @override
  String get detection_screen_title => '追踪与计数';

  @override
  String get detection_screen_track_dialog =>
      '控制新检测到的物体何时成为新的追踪轨迹。\\n数值较低\\n• 更快开始追踪\\n• 更适合快速移动的物体\\n• 可能产生重复轨迹\\n数值较高\\n• 需要更强的证据才能建立新轨迹\\n• 减少重复轨迹\\n• 可能延迟追踪新物体';

  @override
  String get detection_screen_track_memory => '跟踪记忆';

  @override
  String get detection_screen_track_memory_help =>
      '对象暂时丢失后继续跟踪的时间。较长的时间有助于在短暂遮挡后恢复跟踪。';

  @override
  String get detection_screen_track_memory_max_label => '长';

  @override
  String get detection_screen_track_memory_min_label => '短';

  @override
  String get detection_type_people => '人员';

  @override
  String get detection_type_people_help => '使用行人检测统计人数';

  @override
  String get detection_type_screen_subtitle => '选择要统计的对象';

  @override
  String get detection_type_vehicle => '车辆';

  @override
  String get detection_type_vehicle_help => '统计汽车和其他车辆';

  @override
  String get detection_type_vehicles => '车辆';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter 使用您的摄像头实时检测行人和车辆。此设备没有可用的摄像头。';

  @override
  String get device_not_supported_screen_footer_hint => '请在您的手机上打开此应用';

  @override
  String get device_not_supported_screen_requirement_camera => '带摄像头的智能手机或平板';

  @override
  String get device_not_supported_screen_requirement_platform =>
      '建议使用 iOS 或 Android 设备';

  @override
  String get device_not_supported_screen_requirements_title => '您需要什么';

  @override
  String get device_not_supported_screen_title => '找不到摄像头';

  @override
  String get disappear => '消失';

  @override
  String get disappear_help =>
      '统计最后一次检测位置位于此区域内的人员或车辆数量。\\n\\n如果人员或车辆在设定的消失时间内未再次被检测到，则跟踪结束。\\n\\n（主要供高级用户使用）';

  @override
  String get dpa => '数据处理协议';

  @override
  String durationDaysShort(Object value) {
    return '$value天';
  }

  @override
  String durationHoursShort(Object value) {
    return '$value时';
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
  String get dwell_time_max => '已结束停留的最长时长';

  @override
  String get dwell_time_max_help =>
      '显示当前计数窗口期间人员或车辆在此区域内停留的最长时间。\\n\\n有助于识别异常长时间的停留或停车。\\n\\n仅计入已结束的停留，不包含仍在进行中的停留。';

  @override
  String get dwell_time_mean => '已结束停留的平均时长';

  @override
  String get dwell_time_mean_help =>
      '显示人员或车辆在此区域内的平均停留时间。\\n\\n较长的平均停留时间可能表示顾客在该区域停留更久。\\n\\n仅计入已结束的停留，不包含仍在进行中的停留。';

  @override
  String get entry => '进入次数';

  @override
  String get entry_help =>
      '统计当前计数窗口期间进入此区域的人员或车辆数量。\\n\\n当人员或车辆从区域外移动到区域内时，计为一次进入。';

  @override
  String get exit => '离开次数';

  @override
  String get exit_help =>
      '统计当前计数窗口期间离开此区域的人员或车辆数量。\\n\\n当人员或车辆从区域内移动到区域外时，计为一次离开。';

  @override
  String get export_observations_action => '导出';

  @override
  String get export_observations_empty => '此日期范围内没有观测数据。';

  @override
  String get export_observations_failed => '无法导出观测数据。请重试。';

  @override
  String get export_observations_format => '格式';

  @override
  String get export_observations_from => '开始日期';

  @override
  String get export_observations_subtitle =>
      '导出原始流量数据，用于外部分析、制作自定义报告或搭配 AI 工具使用。';

  @override
  String get export_observations_title => '导出观测数据';

  @override
  String get export_observations_to => '结束日期';

  @override
  String get insight_average_short => '平均';

  @override
  String insight_based_on_min(Object min) {
    return '基于 $min 分钟 · 可能波动';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return '基于 $sec 秒 · 可能波动';
  }

  @override
  String get insight_chart_dwell_unit => '每 5 分钟平均时长';

  @override
  String get insight_chart_event_unit => '每 5 分钟事件数';

  @override
  String get insight_chart_hourly_breakdown => '每小时明细';

  @override
  String get insight_chart_hourly_info => '显示每个完整小时的记录值。当前尚未结束的小时不会显示。';

  @override
  String get insight_chart_info_description =>
      '以24小时制显示这项指标全天的变化。每个数据点根据当天可用的观测数据汇总过去一小时的数值。';

  @override
  String get insight_chart_info_title => '关于此图表';

  @override
  String get insight_chart_info_units =>
      '对于流量速率，/hr 表示每小时，k 表示千。例如 1.5k/hr 代表每小时 1500。';

  @override
  String get insight_chart_live_rate => '实时';

  @override
  String get insight_chart_occupancy_unit => '每 5 分钟平均物体数';

  @override
  String get insight_compare_with => '比较对象';

  @override
  String insight_comparison_period(Object period) {
    return '与$period相比';
  }

  @override
  String get insight_comparison_unavailable => '暂无对比数据';

  @override
  String get insight_counting_paused => '计数已暂停';

  @override
  String get insight_counting_paused_last_recorded => '计数已暂停 · 最后记录值';

  @override
  String get insight_dashboard_title => '流量分析';

  @override
  String get insight_error => '无法加载分析数据';

  @override
  String get insight_hourly_rate => '每小时比率';

  @override
  String get insight_objects_unit => '物体';

  @override
  String get insight_past_hour_label => '过去一小时';

  @override
  String get insight_peak => '峰值';

  @override
  String get insight_per_hour => '/小时';

  @override
  String get insight_period_breakfast => '早餐';

  @override
  String get insight_period_dinner => '晚餐';

  @override
  String get insight_period_in_progress => '进行中';

  @override
  String get insight_period_lunch => '午餐';

  @override
  String insight_today_chart(Object metric) {
    return '今日：$metric';
  }

  @override
  String get interest_areas_screen_add_area => '新增区域';

  @override
  String get interest_areas_screen_add_area_tip => '新增新区域';

  @override
  String get interest_areas_screen_add_point => '新增点';

  @override
  String get interest_areas_screen_add_point_tip => '新增区域点';

  @override
  String get interest_areas_screen_help => '绘制最多 2 个感兴趣区域，以跟踪经过、进入和离开等活动。';

  @override
  String get interest_areas_screen_remove_area => '移除区域';

  @override
  String get interest_areas_screen_remove_area_tip => '移除所选区域';

  @override
  String get interest_areas_screen_remove_point => '移除点';

  @override
  String get interest_areas_screen_remove_point_tip => '移除所选点';

  @override
  String get interest_areas_screen_reset => '重置';

  @override
  String get interest_areas_screen_reset_confirm => '确定要移除所有感兴趣区域吗？';

  @override
  String get interest_areas_screen_reset_tip => '移除所有现有的兴趣区域';

  @override
  String get language_screen_language => '语言';

  @override
  String get language_screen_subtitle => '选择应用使用的语言。';

  @override
  String get local_only_screen_body =>
      '\'仅限本机设备\'模式让你无需上传任何数据即可试用 AI 摄像头检测与追踪功能。所有客流统计数据都只在本设备上处理，非常适合在连接服务器之前先测试一下。';

  @override
  String get local_only_screen_use_action => '仅使用本机';

  @override
  String get local_screen_text =>
      'Piyuo Counter 将完全在此设备上运行。\\n流量统计数据只会保存在此设备上，不会上传。\\n之后您可以在“设置”中连接 Piyuo Cloud 或自己的服务器。';

  @override
  String get main_screen_about => '关于';

  @override
  String get main_screen_interest_area_empty => '添加';

  @override
  String get main_screen_interest_areas => '区域';

  @override
  String get main_screen_latest_upload => '最近一次上传';

  @override
  String get main_screen_server_none => '数据仅保存在此设备上';

  @override
  String get main_screen_server_personal => '数据每小时上传至';

  @override
  String get main_screen_settings => '设置';

  @override
  String get main_screen_target => '计数对象';

  @override
  String get main_screen_upload_logs => '上传日志';

  @override
  String get main_screen_video_sources => '视频来源';

  @override
  String get metric_events => '事件';

  @override
  String get metric_live => '实时';

  @override
  String get metric_show_less => '显示较少';

  @override
  String get metric_show_more => '显示更多';

  @override
  String get metric_statistics => '统计';

  @override
  String get metrics_counting_all => '全部';

  @override
  String get metrics_counting_done => '完成';

  @override
  String get metrics_counting_in_progress => '进行中';

  @override
  String get metrics_counting_missing => '缺失';

  @override
  String get metrics_counting_window => '每 5 分钟生成一次的统计数据';

  @override
  String get observation_screen_count => '数量';

  @override
  String get observation_screen_no_data => '无数据';

  @override
  String get observation_screen_no_observations => '无观测数据';

  @override
  String get observation_screen_observed => '观测';

  @override
  String get observation_screen_observed_count => '观测数量';

  @override
  String get observation_screen_observed_time => '观测时间';

  @override
  String get observation_screen_rate_calculation => '观测数量 ÷ 观测秒数 × 每小时秒数';

  @override
  String get observation_screen_subtotal => '小计';

  @override
  String get observation_screen_time => '时间';

  @override
  String get observation_screen_total => '总计';

  @override
  String get observation_status_interrupted => '暂时中断';

  @override
  String get observation_status_interrupted_description => '摄像头画面中断，计数可能会自动恢复';

  @override
  String get observation_status_live => '计数中';

  @override
  String get observation_status_live_description => '摄像头运行正常，正在进行计数';

  @override
  String get observation_status_stopped => '已停止';

  @override
  String get observation_status_stopped_description => '计数已停止';

  @override
  String get occupancy => '当前数量';

  @override
  String get occupancy_max => '最大数量';

  @override
  String get occupancy_max_help =>
      '显示当前计数窗口期间此区域内同时存在的最高人员或车辆数量。\\n\\n有助于识别人流或车流高峰。';

  @override
  String get occupancy_mean => '平均数量';

  @override
  String get occupancy_mean_help =>
      '显示当前计数窗口期间此区域内人员或车辆的平均数量。\\n\\n有助于了解该区域在整个计数窗口内的繁忙程度。';

  @override
  String get onboarding_back_action => '返回';

  @override
  String get onboarding_cta_no_server => '不想上传数据？';

  @override
  String get onboarding_cta_title => '您的数据要发送到哪里？';

  @override
  String get onboarding_free_no_account => '免费使用，无需注册账号。';

  @override
  String get onboarding_intro_text1 =>
      '一眼了解人流与车流。\\n查看每小时流量，找出繁忙时段，并比较不同时间的交通模式。';

  @override
  String get onboarding_intro_text2 => '同时测量经过流量、停留流量、进入与离开人数、现场人数及停留时间。';

  @override
  String get onboarding_intro_text3 =>
      '只需对准摄像头即可开始计数。\\nAI 会直接在你的设备上实时自动检测并追踪人员和车辆。';

  @override
  String get onboarding_intro_text4 =>
      '使用“发送数据”功能，可自动将交通统计信息分享至 Piyuo Cloud 或你自己的服务器，以便深入分析。\\n分享的仅是匿名统计信息。视频和图片绝不会离开你的设备。';

  @override
  String get onboarding_intro_title1 => '实时交通洞察';

  @override
  String get onboarding_intro_title2 => '不只是计数';

  @override
  String get onboarding_intro_title3 => '由设备端 AI 驱动';

  @override
  String get onboarding_intro_title4 => '超越设备本身';

  @override
  String get onboarding_next_action => '下一步';

  @override
  String get onboarding_skip_action => '跳过介绍';

  @override
  String get onboarding_start_action => '开始';

  @override
  String get pass_by => '经过流量';

  @override
  String get pass_by_help =>
      '统计当前计数窗口期间经过此区域的人员或车辆数量。\\n\\n每位人员或每辆车辆每次经过该区域时只会计数一次。';

  @override
  String get payloads_screen_area => '区域';

  @override
  String get payloads_screen_confidence => '置信度';

  @override
  String get payloads_screen_coverage => '覆盖率';

  @override
  String get payloads_screen_delivered => '已送达';

  @override
  String get payloads_screen_dwell_time_group => '停留时间';

  @override
  String get payloads_screen_failed_load => '无法加载最近的观测数据';

  @override
  String get payloads_screen_footer_period => '5分钟观察';

  @override
  String get payloads_screen_frame_processed => '已处理帧';

  @override
  String get payloads_screen_hour_not_exists => '此小时已不存在。';

  @override
  String get payloads_screen_missing_time => '缺失时间';

  @override
  String get payloads_screen_no_payloads => '暂无观测数据。';

  @override
  String get payloads_screen_observation_quality => '观察质量';

  @override
  String get payloads_screen_occupancy_group => '占用情况';

  @override
  String get payloads_screen_payload_not_exists => '此条观测记录已不存在。';

  @override
  String get payloads_screen_pending => '等待上传';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count 条等待上传';
  }

  @override
  String get payloads_screen_process_fps => '处理 FPS';

  @override
  String get payloads_screen_report_title => '交通观察报告';

  @override
  String get payloads_screen_resend => '重新发送';

  @override
  String get payloads_screen_select_first => '请先选择至少一条观测记录。';

  @override
  String get payloads_screen_traffic_group => '交通';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count 条已上传';
  }

  @override
  String get personal_custom_screen_api_documentation_action => 'API 文档';

  @override
  String get personal_custom_screen_build_server =>
      '需要帮助设置自己的服务器吗？\\n请查看我们的 API 文档和服务器示例。';

  @override
  String get personal_custom_screen_help_action => '打开 API 文档';

  @override
  String get personal_custom_screen_reset_action => '重新开始';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      '没问题。Piyuo Counter 会继续尝试发送您的数据。';

  @override
  String get personal_custom_screen_server_not_ready_title => '服务器还没准备好吗？';

  @override
  String get personal_custom_screen_url_description => '流量数据将发送到此 URL。';

  @override
  String get personal_custom_success_screen_help => '点击下方的 Start 开始计数。';

  @override
  String get personal_custom_success_screen_help1 =>
      '流量统计数据会每小时自动上传。\\n您也可以在“上传记录”页面手动上传。';

  @override
  String get personal_custom_success_screen_help2 =>
      '您的服务器现在无需在线。\\n您可以先开始计数，再慢慢搭建和测试您的服务器。流量统计数据会保留在此设备上，直到成功上传。';

  @override
  String get personal_custom_success_screen_send_to => '流量统计将发送至';

  @override
  String get personal_custom_success_screen_title => '您的服务器已准备就绪';

  @override
  String get piyuo_server_screen_cloud_url_label => '您的 Piyuo Cloud 地址';

  @override
  String get piyuo_server_screen_copy_action => '复制地址';

  @override
  String get piyuo_server_screen_copy_success => '已复制地址';

  @override
  String get piyuo_server_screen_saving_action => '正在保存...';

  @override
  String get piyuo_server_screen_start => '点击下方“Start”开始计数。';

  @override
  String get piyuo_server_screen_url_help => '您的 Piyuo Cloud 专属仪表板已可通过此网址使用。';

  @override
  String get piyuo_server_screen_url_remember => '请保存此网址，以便从其他设备访问您的流量仪表板。';

  @override
  String get piyuo_server_screen_use_action => '使用 Piyuo 云端';

  @override
  String get privacy => '隐私政策';

  @override
  String get product_copyright => '版权所有 © 2026';

  @override
  String get product_desc => 'AI 人员与车辆计数。';

  @override
  String get settings_screen_custom_subtitle => '将流量数据直接发送到您自己的后端或数据库。';

  @override
  String get settings_screen_custom_title => '使用自定义服务器';

  @override
  String get settings_screen_data_server_label => '数据服务器';

  @override
  String get settings_screen_delete_upload_logs => '删除上传记录';

  @override
  String get settings_screen_delete_upload_logs_body =>
      '此操作只会永久删除上传历史。队列中的流量数据将保留。';

  @override
  String get settings_screen_delete_upload_logs_success => '已删除上传记录。';

  @override
  String get settings_screen_language_title => '语言';

  @override
  String get settings_screen_local_subtitle => '仅将流量数据存储在此设备，不会上传任何数据。';

  @override
  String get settings_screen_local_title => '仅限本机';

  @override
  String get settings_screen_misc_label => '其他';

  @override
  String get settings_screen_object_detection => '统计对象';

  @override
  String get settings_screen_piyuo_subtitle => '将流量数据存储到 Piyuo 云端，并使用仪表板和商业洞察。';

  @override
  String get settings_screen_piyuo_title => 'Piyuo 云端';

  @override
  String get settings_screen_reset_all_data_body => '这将删除所有数据并重新开始。此操作无法撤销。';

  @override
  String get settings_screen_reset_all_data_title => '重置所有数据？';

  @override
  String get settings_screen_subscription_body => '管理您的订阅和账单信息';

  @override
  String get settings_screen_subscription_title => '订阅';

  @override
  String get stagnant => '停留';

  @override
  String get stagnant_help =>
      '统计在此区域内停留时间达到设定停留时间的人员或车辆数量。\\n\\n默认停留时间为15秒，可在设置中修改。';

  @override
  String get telemetry_error_connection_refused =>
      '无法连接到服务器。请确认服务器地址正确且服务器在线，然后重试。';

  @override
  String get telemetry_error_connection_reset => '连接已重置，请检查网络连接后重试。';

  @override
  String get telemetry_error_connection_timeout => '连接响应时间过长，请检查网络连接后重试。';

  @override
  String get telemetry_error_database_error => '数据库写入失败。';

  @override
  String get telemetry_error_dns_lookup_failed => '找不到服务器地址，请检查网络连接或服务器网址。';

  @override
  String get telemetry_error_http_error_status => '服务器拒绝了此请求，请稍后重试。';

  @override
  String get telemetry_error_http_unknown_error => '与服务器通信时发生意外错误。';

  @override
  String get telemetry_error_invalid_url => '服务器地址无效，请检查您的设置。';

  @override
  String get telemetry_error_network_error => '发生网络错误，请检查网络连接后重试。';

  @override
  String get telemetry_error_socket_error => '发生网络连接问题，请检查您的网络连接。';

  @override
  String get telemetry_error_transport_exception =>
      '无法发送数据。请检查网络连接和数据服务器设置，然后重试。';

  @override
  String get telemetry_error_unknown_error => '发生意外错误。';

  @override
  String get terms => '服务条款';

  @override
  String get traffic_period_custom_day => '自定义日期';

  @override
  String get traffic_period_last_month => '上月平均';

  @override
  String get traffic_period_last_week => '上周同一天';

  @override
  String get traffic_period_last_year => '去年平均';

  @override
  String get traffic_period_live_today => '今日实时';

  @override
  String get traffic_period_today => '今日';

  @override
  String get traffic_period_yesterday => '昨天';

  @override
  String get upload_screen_attempt_time => '尝试时间:';

  @override
  String get upload_screen_error => '错误:';

  @override
  String get upload_screen_failed => '失败';

  @override
  String get upload_screen_load_error => '无法加载上传记录。';

  @override
  String get upload_screen_log_not_exists => '上传记录已不存在。';

  @override
  String get upload_screen_next => '下次上传于 ...';

  @override
  String get upload_screen_next_upload_prefix => '下次上传于';

  @override
  String get upload_screen_no_data_server => '请先设置数据服务器。';

  @override
  String get upload_screen_no_logs => '尚未上传。';

  @override
  String get upload_screen_payload_count => '观测条数';

  @override
  String get upload_screen_payload_count_label => '观测条数:';

  @override
  String get upload_screen_payload_size => '数据大小:';

  @override
  String get upload_screen_result => '结果:';

  @override
  String get upload_screen_retry => '重试次数:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => '成功';

  @override
  String get upload_screen_today => '今天';

  @override
  String get upload_screen_upload_now => '立即上传';

  @override
  String get upload_screen_upload_success => '上传成功。';

  @override
  String get upload_screen_uploading => '上传中...';

  @override
  String get upload_screen_yesterday => '昨天';

  @override
  String get uploads_screen_subtitle => '观测数据可在 7 天内上传或重试。';

  @override
  String get uploads_screen_title => '上传';

  @override
  String get url_screen_invalid_rtsp_error => 'RTSP URL 必须包含主机名。';

  @override
  String get url_screen_invalid_url_error => '请输入使用受支持协议的有效 URL。';

  @override
  String get url_screen_subtitle => '请输入直播流网址';

  @override
  String get url_screen_title => '直播流网址';

  @override
  String get url_screen_unsupported_scheme_error => ' HTTPS';

  @override
  String get url_screen_url => '网址';

  @override
  String get url_screen_url_empty_error => '请输入直播 URL。';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream 或 rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => '后置摄像头';

  @override
  String get video_sources_camera => '相机';

  @override
  String get video_sources_file => '文件';

  @override
  String get video_sources_front_camera => '前置摄像头';

  @override
  String get video_sources_live_stream => '直播流网址';

  @override
  String get video_sources_screen_camera_not_found_message => '使用此功能需要相机权限。';

  @override
  String get video_sources_screen_camera_not_found_title => '找不到相机';

  @override
  String get video_sources_screen_import_error => '无法导入视频文件。';

  @override
  String get video_sources_screen_photos_denied_msg => '请前往设置并允许此应用的照片访问权限。';

  @override
  String get video_sources_screen_select_camera => '点击选择此摄像头';

  @override
  String get video_sources_screen_select_file => '点击选择文件';

  @override
  String get video_sources_screen_select_live => '点击设置直播流 URL';

  @override
  String get video_sources_webcam => '网络摄像头';
}
