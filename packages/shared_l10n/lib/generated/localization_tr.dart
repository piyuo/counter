// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class LocalizationTr extends Localization {
  LocalizationTr([String locale = 'tr']) : super(locale);

  @override
  String get about_screen_app_version => 'Uygulama Sürümü';

  @override
  String get about_screen_email_us => 'Bize e-posta gönderin';

  @override
  String get about_screen_platform => 'Platform';

  @override
  String get appear => 'Görünmeler';

  @override
  String get appear_help =>
      'İlk algılanan konumu bu alanın içinde olan kişi veya araçları sayar.\\n\\nTakibin nerede başladığını anlamaya yardımcı olur.\\n\\n(Temel olarak ileri düzey kullanıcılar içindir)';

  @override
  String get business_periods_screen_add => 'Додати період';

  @override
  String get business_periods_screen_delete_confirm =>
      'Видалити цей період роботи?';

  @override
  String get business_periods_screen_empty => 'Періодів роботи ще немає';

  @override
  String get business_periods_screen_end_time => 'Час завершення';

  @override
  String get business_periods_screen_invalid_range =>
      'Час завершення має бути пізніше за час початку';

  @override
  String get business_periods_screen_name => 'Назва';

  @override
  String get business_periods_screen_start_time => 'Час початку';

  @override
  String get business_periods_screen_title => 'Періоди роботи';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter, kameranızı ve cihaz üzerindeki yapay zekâyı kullanarak insanları sayar. Önce cihazınızın uyumlu olduğundan emin olalım.';

  @override
  String get camera_test_screen_instruction =>
      'Kamerayı insanlara doğrultun. Uygulama algıladığı kişilerin etrafına kutular çizer.';

  @override
  String get camera_test_screen_next => 'Devam etmek için İleri\'ye dokunun.';

  @override
  String get camera_test_screen_start =>
      'Başlat\'a dokunun. İstenirse kamera erişimine izin verin.';

  @override
  String get camera_test_screen_test_failed => 'Test başarısız!';

  @override
  String get camera_test_screen_test_passed => 'Test başarılı!';

  @override
  String get camera_test_screen_title => 'Yapay Zekâ Kamera Testi';

  @override
  String get camera_test_screen_wait =>
      'Yapay zekânın insanları algılaması bekleniyor…';

  @override
  String get cta_screen_custom => 'Kendi Sunucunuzu Kullanın';

  @override
  String get cta_screen_custom_destination => 'Kendi sunucunuz';

  @override
  String get cta_screen_custom_destination_help =>
      'Kendi sunucunuza veri gönderin.';

  @override
  String get cta_screen_custom_help =>
      'Trafik verilerini doğrudan kendi arka ucunuza veya veritabanınıza gönderin.';

  @override
  String get cta_screen_destination_intro =>
      'Trafik verilerinizi nerede saklayacağınızı seçin.';

  @override
  String get cta_screen_footer =>
      'Devam ederek Hizmet Şartları, Gizlilik Politikası ve Veri İşleme Sözleşmesini kabul etmiş olursunuz.';

  @override
  String get cta_screen_invitation => 'Davet Kodunu Kullan';

  @override
  String get cta_screen_invitation_help =>
      'Yöneticinizden aldığınız davetle mevcut bir kuruluşa katılın.';

  @override
  String get cta_screen_local => 'Yalnızca Bu Cihaz';

  @override
  String get cta_screen_local_destination_help =>
      'Tüm trafik verilerini bu cihazda saklayın.';

  @override
  String get cta_screen_local_help =>
      'Yalnızca bu cihazda trafik verilerini saklayın. Hiçbir veri yüklenmez.';

  @override
  String get cta_screen_piyuo => 'Piyuo Cloud\'u Kullan';

  @override
  String get cta_screen_piyuo_help =>
      'Trafik verilerini Piyuo Cloud\'da saklayın; panolar ve iş analizlerinden yararlanın.';

  @override
  String get cta_screen_premium => 'Premium';

  @override
  String get cta_screen_settings_reminder =>
      'Bunu istediğiniz zaman Ayarlar\'dan değiştirebilirsiniz.';

  @override
  String get cta_screen_title =>
      'Piyuo Counter her 5 dakikada anonim trafik istatistikleri oluşturur.\\nVerilerinizi nasıl saklamak ve erişmek istediğinizi seçin.';

  @override
  String get current_occupancy => 'Güncel Sayı';

  @override
  String get current_occupancy_help =>
      'Bu alandaki kişi veya araçların güncel sayısını gösterir.\\n\\nBu sayı gerçek zamanlı olarak güncellenir ve AI algılamasının ekranda gördüğünüzle eşleşip eşleşmediğini kontrol etmenize yardımcı olur. Yüklenen telemetri verilerine dahil edilmez.';

  @override
  String get custom_server_screen_bearer_saving_action => 'Kaydediliyor...';

  @override
  String get custom_server_screen_server_url_label => 'Sunucu URL\'si';

  @override
  String get detection_screen_confidence => 'Güven Eşiği';

  @override
  String get detection_screen_confidence_dialog =>
      'Bir kişiyi veya aracı saymadan önce yapay zekanın ne kadar emin olması gerektiğini kontrol eder.\\nDaha düşük değerler\\n• Daha fazla nesne algılar\\n• Uzak veya kısmen gizli nesneler için daha iyidir\\n• Yanlış algılamaları artırabilir\\nDaha yüksek değerler\\n• Yalnızca yüksek güvenilirlikli algılamaları sayar\\n• Yanlış algılamaları azaltır\\n• Küçük veya zor nesneleri kaçırabilir\\nUygulama insanları veya araçları kaçırıyorsa daha düşük bir değer kullanın.\\nUygulama gölgeleri, yansımaları veya diğer yanlış nesneleri sayıyorsa daha yüksek bir değer kullanın.';

  @override
  String get detection_screen_confidence_help =>
      'Bir nesneyi algılamak için gereken minimum güven seviyesi.';

  @override
  String get detection_screen_confidence_max_label => 'Sıkı';

  @override
  String get detection_screen_confidence_min_label => 'Gevşek';

  @override
  String get detection_screen_disappear => 'Kaybolma Zaman Aşımı';

  @override
  String get detection_screen_disappear_dialog =>
      'Bir nesne artık algılanmadıktan sonra yapay zekanın onu kayboldu olarak işaretlemeden önce ne kadar beklediğini belirler.\\nDaha kısa değerler\\n• Nesneleri daha erken kayboldu olarak işaretler\\n• Hızlı trafik için daha iyidir\\n• Geçici olarak gizlenen nesneleri yanlışlıkla kayboldu olarak işaretleyebilir\\nDaha uzun değerler\\n• Nesneleri kayboldu olarak işaretlemeden önce daha uzun bekler\\n• Nesneler kısa süreliğine engellendiğinde veya kaçırıldığında daha iyidir\\n• Kayboluş olaylarını geciktirir';

  @override
  String get detection_screen_disappear_help =>
      'Yapay zekânın artık algılayamadığı bir nesneyi kaybolmuş olarak işaretlemeden önce ne kadar bekleyeceğini belirler.';

  @override
  String get detection_screen_disappear_max_label => 'Yavaş';

  @override
  String get detection_screen_disappear_min_label => 'Hızlı';

  @override
  String get detection_screen_memory_dialog =>
      'Bir nesne kaybolduktan sonra yapay zekanın onu ne kadar süre hatırladığını kontrol eder.\\nİnsanlar veya araçlar sık sık diğer nesnelerin arkasında gizleniyorsa bu değeri artırın.\\nNesneler sahneden ayrıldıktan sonra yanlış bağlanıyorsa bu değeri azaltın.';

  @override
  String get detection_screen_min_presence => 'Minimum Görünme Süresi';

  @override
  String get detection_screen_min_presence_help =>
      'Bir nesne sayılmadan önce görünür kalmalıdır. Daha yüksek değerler kısa süreli yanlış algılamaları azaltmaya yardımcı olur.';

  @override
  String get detection_screen_min_presence_max_label => 'Daha Güvenli';

  @override
  String get detection_screen_min_presence_min_label => 'Daha Hızlı';

  @override
  String get detection_screen_minimum_visible =>
      'Nesneler sayılmadan önce bu kadar süre görünür kalmalıdır.\\nKısa süreli yanlış algılamaları göz ardı etmek için bu değeri artırın.\\nHızlı hareket eden insanlar veya araçlar kaçırılıyorsa bu değeri azaltın.';

  @override
  String get detection_screen_new_track => 'Yeni İzleme Eşiği';

  @override
  String get detection_screen_new_track_help =>
      'Yeni bir nesneyi izlemeye başlamak için gereken minimum güven seviyesi. Düşük değerler yinelenen izler oluşturabilir.';

  @override
  String get detection_screen_new_track_max_label => 'Muhafazakâr';

  @override
  String get detection_screen_new_track_min_label => 'Agresif';

  @override
  String get detection_screen_reset => 'Sıfırla';

  @override
  String get detection_screen_reset_content =>
      'Algılama ayarlarını sıfırlamak istediğinizden emin misiniz?';

  @override
  String get detection_screen_show_track_id => 'Track ID\'sini Göster';

  @override
  String get detection_screen_show_track_id_help =>
      'Bu seçeneği etkinleştirerek, izlenen her nesne için benzersiz track ID\'lerini görüntüleyin.';

  @override
  String get detection_screen_stagnant => 'Oyalanma Eşiği';

  @override
  String get detection_screen_stagnant_help =>
      'Bir nesnenin oyalanma olarak sayılması için alanda kalması gereken en kısa süre.';

  @override
  String get detection_screen_stagnant_max_label => 'Gecikmeli';

  @override
  String get detection_screen_stagnant_min_label => 'Anında';

  @override
  String get detection_screen_stagnant_threshold =>
      'Bir nesnenin ne zaman Kalış sayımına katkıda bulunduğunu belirler.\\nDaha kısa değerler\\n• Kalışı hemen sayar\\n• Hızlı analiz için daha iyidir\\nDaha uzun değerler\\n• Kısa geçiş trafiğini yok sayar\\n• Doluluk ölçümü için daha iyidir';

  @override
  String get detection_screen_subtitle =>
      'Yapay zekânın nesneleri algılama ve takip etme şeklini ayarlayın.';

  @override
  String get detection_screen_title => 'Takip ve Sayma';

  @override
  String get detection_screen_track_dialog =>
      'Yeni algılanan bir nesnenin ne zaman yeni bir iz haline geldiğini kontrol eder.\\nDaha düşük değerler\\n• İzleme daha erken başlar\\n• Hızlı hareket eden nesneler için daha iyidir\\n• Yinelenen izler oluşturabilir\\nDaha yüksek değerler\\n• Yeni bir iz oluşturmadan önce daha güçlü kanıt gerektirir\\n• Yinelenen izleri azaltır\\n• Yeni nesnelerin izlenmesini geciktirebilir';

  @override
  String get detection_screen_track_memory => 'İzleme Belleği';

  @override
  String get detection_screen_track_memory_help =>
      'Bir nesne geçici olarak kaybolduktan sonra izlemenin ne kadar sürdürüleceğini belirler. Daha yüksek değerler kısa süreli engellerden sonra takibi geri kazanmaya yardımcı olur.';

  @override
  String get detection_screen_track_memory_max_label => 'Uzun';

  @override
  String get detection_screen_track_memory_min_label => 'Kısa';

  @override
  String get detection_type_people => 'İnsanlar';

  @override
  String get detection_type_people_help => 'Yaya algılamayla insanları sayın';

  @override
  String get detection_type_screen_subtitle => 'Neyi saymak istediğinizi seçin';

  @override
  String get detection_type_vehicle => 'Araç';

  @override
  String get detection_type_vehicle_help =>
      'Otomobilleri ve diğer araçları sayın';

  @override
  String get detection_type_vehicles => 'Araçlar';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter, yayaları ve araçları gerçek zamanlı algılamak için kameranızı kullanır. Bu cihazda kullanılabilir bir kamera yok.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'Bu uygulamayı telefonunuzda açmayı deneyin';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'Kameralı bir akıllı telefon veya tablet';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'iOS veya Android cihaz önerilir';

  @override
  String get device_not_supported_screen_requirements_title =>
      'İhtiyacınız olanlar';

  @override
  String get device_not_supported_screen_title => 'Kamera bulunamadı';

  @override
  String get disappear => 'Kaybolmalar';

  @override
  String get disappear_help =>
      'Son algılanan konumu bu alanın içinde olan kişi veya araçları sayar.\\n\\nKişi veya araç artık algılanmazsa, izleme ayarlanan Kaybolma Süresi sonunda sona erer.\\n\\n(Temel olarak ileri düzey kullanıcılar içindir)';

  @override
  String get dpa => 'Veri İşleme Sözleşmesi';

  @override
  String durationDaysShort(Object value) {
    return '${value}g';
  }

  @override
  String durationHoursShort(Object value) {
    return '${value}sa';
  }

  @override
  String durationMinutesShort(Object value) {
    return '${value}dk';
  }

  @override
  String durationSecondsShort(Object value) {
    return '${value}sn';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first $second';
  }

  @override
  String get dwell_time_max => 'En Uzun Tamamlanan Kalış';

  @override
  String get dwell_time_max_help =>
      'Geçerli sayım penceresi sırasında bir kişi veya aracın bu alanda kaldığı en uzun süreyi gösterir.\\n\\nOlağan dışı uzun ziyaretleri veya duraklamaları belirlemek için kullanışlıdır.\\n\\nYalnızca tamamlanan kalışlar hesaba katılır; devam edenler hariç tutulur.';

  @override
  String get dwell_time_mean => 'Tamamlanan Kalışların Ortalama Süresi';

  @override
  String get dwell_time_mean_help =>
      'Bu alanda kişi veya araçların ortalama kalış süresini gösterir.\\n\\nDaha uzun ortalama kalış süresi, müşterilerin bu alanda daha fazla zaman geçirdiğini gösterebilir.\\n\\nYalnızca tamamlanan kalışlar hesaba katılır; devam edenler hariç tutulur.';

  @override
  String get entry => 'Girişler';

  @override
  String get entry_help =>
      'Geçerli sayım penceresi sırasında bu alana giren kişi veya araçları sayar.\\n\\nBir kişi veya araç alanın dışından içine geçtiğinde bir giriş sayılır.';

  @override
  String get exit => 'Çıkışlar';

  @override
  String get exit_help =>
      'Bu alandan geçerli sayım penceresi sırasında çıkan kişi veya araçları sayar.\\n\\nBir kişi veya araç alanın içinden dışına geçtiğinde bir çıkış sayılır.';

  @override
  String get export_observations_action => 'Dışa aktar';

  @override
  String get export_observations_empty =>
      'Bu tarih aralığında gözlem bulunamadı.';

  @override
  String get export_observations_failed =>
      'Gözlemler dışa aktarılamadı. Tekrar deneyin.';

  @override
  String get export_observations_format => 'Biçim';

  @override
  String get export_observations_from => 'Başlangıç tarihi';

  @override
  String get export_observations_subtitle =>
      'Ham trafik verilerini harici analiz, özel raporlar veya yapay zekâ araçlarıyla kullanım için dışa aktarın.';

  @override
  String get export_observations_title => 'Gözlemleri dışa aktar';

  @override
  String get export_observations_to => 'Bitiş tarihi';

  @override
  String get insight_average_short => 'ort.';

  @override
  String insight_based_on_min(Object min) {
    return '$min dk veriye dayanır · Değişebilir';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return '$sec sn veriye dayanır · Değişebilir';
  }

  @override
  String get insight_chart_dwell_unit => '5 dk. başına ort. süre';

  @override
  String get insight_chart_event_unit => '5 dk. başına olay';

  @override
  String get insight_chart_hourly_breakdown => 'Saatlik döküm';

  @override
  String get insight_chart_hourly_info =>
      'Tamamlanan her saat için kaydedilen değerleri gösterir. Henüz tamamlanmamış olan mevcut saat gösterilmez.';

  @override
  String get insight_chart_info_description =>
      'Bu ölçümün gün boyunca 24 saatlik biçimde nasıl değiştiğini gösterir. Her nokta yalnızca aynı günün mevcut verileriyle önceki bir saati özetler.';

  @override
  String get insight_chart_info_title => 'Bu grafik hakkında';

  @override
  String get insight_chart_info_units =>
      'Trafik oranlarında /hr saat başına anlamına gelir ve k bin demektir. Örneğin 1.5k/hr saatte 1500 anlamına gelir.';

  @override
  String get insight_chart_live_rate => 'Canlı';

  @override
  String get insight_chart_occupancy_unit => '5 dk. başına ort. nesne';

  @override
  String get insight_compare_with => 'Şununla karşılaştır';

  @override
  String insight_comparison_period(Object period) {
    return '$period ile karşılaştırıldığında';
  }

  @override
  String get insight_comparison_unavailable => 'Karşılaştırma yok';

  @override
  String get insight_counting_paused => 'Sayım duraklatıldı';

  @override
  String get insight_counting_paused_last_recorded =>
      'Sayım duraklatıldı · Son kaydedilen değer';

  @override
  String get insight_dashboard_title => 'Hareket Analizi';

  @override
  String get insight_error => 'Veriler yüklenemedi';

  @override
  String get insight_hourly_rate => 'Saatlik oran';

  @override
  String get insight_objects_unit => 'nesne';

  @override
  String get insight_past_hour_label => 'Son 1 saat';

  @override
  String get insight_peak => 'En yüksek';

  @override
  String get insight_per_hour => '/sa.';

  @override
  String get insight_period_breakfast => 'Kahvaltı';

  @override
  String get insight_period_dinner => 'Akşam yemeği';

  @override
  String get insight_period_in_progress => 'Devam ediyor';

  @override
  String get insight_period_lunch => 'Öğle yemeği';

  @override
  String insight_today_chart(Object metric) {
    return 'Bugün: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'Alan ekle';

  @override
  String get interest_areas_screen_add_area_tip => 'Yeni alan ekle';

  @override
  String get interest_areas_screen_add_point => 'Nokta ekle';

  @override
  String get interest_areas_screen_add_point_tip => 'Alan noktası ekle';

  @override
  String get interest_areas_screen_help =>
      'En fazla 2 ilgi alanı çizerek geçiş, giriş ve çıkış gibi aktiviteleri takip edin.';

  @override
  String get interest_areas_screen_remove_area => 'Alanı kaldır';

  @override
  String get interest_areas_screen_remove_area_tip => 'Seçili alanı kaldır';

  @override
  String get interest_areas_screen_remove_point => 'Noktayı kaldır';

  @override
  String get interest_areas_screen_remove_point_tip => 'Seçili noktayı kaldır';

  @override
  String get interest_areas_screen_reset => 'Sıfırla';

  @override
  String get interest_areas_screen_reset_confirm =>
      'Tüm ilgi alanlarını kaldırmak istediğinizden emin misiniz?';

  @override
  String get interest_areas_screen_reset_tip =>
      'Mevcut tüm ilgi alanlarını kaldır';

  @override
  String get language_screen_language => 'Dil';

  @override
  String get language_screen_subtitle => 'Uygulamada kullanılacak dili seçin.';

  @override
  String get local_only_screen_body =>
      '\'Yalnızca Yerel Cihaz\' modu, herhangi bir veri yüklemeden AI kamera algılama ve izlemeyi denemenizi sağlar. Tüm yaya trafiği istatistikleri yalnızca bu cihazda işlenir, sunucuya bağlanmadan önce test etmek için idealdir.';

  @override
  String get local_only_screen_use_action => 'Yalnızca Yerel Cihazı Kullan';

  @override
  String get local_screen_text =>
      'Piyuo Counter tamamen bu cihazda çalışacaktır.\\nTrafik istatistikleri yalnızca bu cihazda saklanacak ve yüklenmeyecektir.\\nDaha sonra Ayarlar\'dan Piyuo Cloud veya kendi sunucunuza bağlanabilirsiniz.';

  @override
  String get main_screen_about => 'Hakkında';

  @override
  String get main_screen_interest_area_empty => 'Ekle';

  @override
  String get main_screen_interest_areas => 'Alanlar';

  @override
  String get main_screen_latest_upload => 'Son yükleme';

  @override
  String get main_screen_server_none => 'Veriler yalnızca bu cihazda saklanır';

  @override
  String get main_screen_server_personal =>
      'Veriler her saat şu adrese yüklenir';

  @override
  String get main_screen_settings => 'Ayarlar';

  @override
  String get main_screen_target => 'Tür';

  @override
  String get main_screen_upload_logs => 'Bağlantı günlüklerini yükle';

  @override
  String get main_screen_video_sources => 'Video kaynağı';

  @override
  String get metric_events => 'Olaylar';

  @override
  String get metric_live => 'Canlı';

  @override
  String get metric_show_less => 'Daha az göster';

  @override
  String get metric_show_more => 'Daha fazla göster';

  @override
  String get metric_statistics => 'İstatistikler';

  @override
  String get metrics_counting_all => 'Tümü';

  @override
  String get metrics_counting_done => 'Tamamlandı';

  @override
  String get metrics_counting_in_progress => 'Sürüyor';

  @override
  String get metrics_counting_missing => 'Eksik';

  @override
  String get metrics_counting_window =>
      'Her 5 dakikalık dönem için istatistikler';

  @override
  String get observation_screen_count => 'Sayı';

  @override
  String get observation_screen_no_data => 'Veri yok';

  @override
  String get observation_screen_no_observations => 'Gözlem yok';

  @override
  String get observation_screen_observed => 'Gözlemlenen';

  @override
  String get observation_screen_observed_count => 'Gözlemlenen sayı';

  @override
  String get observation_screen_observed_time => 'Gözlem süresi';

  @override
  String get observation_screen_rate_calculation =>
      'Gözlemlenen sayı ÷ gözlem saniyesi × saatteki saniye';

  @override
  String get observation_screen_subtotal => 'Alt toplam';

  @override
  String get observation_screen_time => 'Saat';

  @override
  String get observation_screen_total => 'Toplam';

  @override
  String get observation_status_interrupted => 'Kesintiye uğradı';

  @override
  String get observation_status_interrupted_description =>
      'Kamera görüntüsü kesildi. Sayım otomatik olarak devam edebilir.';

  @override
  String get observation_status_live => 'Aktif';

  @override
  String get observation_status_live_description =>
      'Kamera etkin ve sayım devam ediyor.';

  @override
  String get observation_status_stopped => 'Durduruldu';

  @override
  String get observation_status_stopped_description => 'Sayım durduruldu.';

  @override
  String get occupancy => 'Güncel Sayı';

  @override
  String get occupancy_max => 'Maksimum sayı';

  @override
  String get occupancy_max_help =>
      'Geçerli sayım penceresi sırasında aynı anda bu alanda bulunan en yüksek kişi veya araç sayısını gösterir.\\n\\nEn yoğun kalabalık veya trafik seviyelerini belirlemek için kullanışlıdır.';

  @override
  String get occupancy_mean => 'Ortalama sayı';

  @override
  String get occupancy_mean_help =>
      'Geçerli sayım penceresi boyunca bu alandaki ortalama kişi veya araç sayısını gösterir.\\n\\nBu, alanın tüm sayım süresi boyunca ne kadar yoğun olduğunu anlamanıza yardımcı olur.';

  @override
  String get onboarding_back_action => 'Geri';

  @override
  String get onboarding_cta_no_server => 'Veri yüklemek istemiyor musunuz?';

  @override
  String get onboarding_cta_title => 'Verileriniz nereye gönderilsin?';

  @override
  String get onboarding_free_no_account => 'Ücretsiz kullanım. Hesap gerekmez.';

  @override
  String get onboarding_intro_text1 =>
      'İnsan ve araç trafiğini bir bakışta anlayın.\\nSaatlik trafik yoğunluğunu görün, yoğun dönemleri keşfedin ve zaman içindeki örüntüleri karşılaştırın.';

  @override
  String get onboarding_intro_text2 =>
      'Aynı anda geçiş trafiğini ve oyalanmayı, giriş çıkış sayılarını, içerideki kişi sayısını ve kalış süresini ölçün.';

  @override
  String get onboarding_intro_text3 =>
      'Kameranızı yöneltip saymaya başlayın.\\nYapay zekâ insanları ve araçları doğrudan cihazınızda gerçek zamanlı olarak otomatik algılar ve takip eder.';

  @override
  String get onboarding_intro_text4 =>
      'Derinlemesine analiz için trafik istatistiklerini Piyuo Cloud veya kendi sunucunuzla otomatik olarak paylaşmak üzere Veri Gönder özelliğini kullanın.\\nYalnızca anonim istatistikler paylaşılır. Videolarınız ve görselleriniz cihazınızdan hiçbir zaman ayrılmaz.';

  @override
  String get onboarding_intro_title1 => 'Gerçek Zamanlı Trafik Analizleri';

  @override
  String get onboarding_intro_title2 => 'Saymaktan Daha Fazlası';

  @override
  String get onboarding_intro_title3 => 'Cihaz Üzerinde Yapay Zekâ ile';

  @override
  String get onboarding_intro_title4 => 'Cihazınızın Ötesine';

  @override
  String get onboarding_next_action => 'İleri';

  @override
  String get onboarding_skip_action => 'Girişi Atla';

  @override
  String get onboarding_start_action => 'Başlat';

  @override
  String get pass_by => 'Geçiş trafiği';

  @override
  String get pass_by_help =>
      'Geçerli sayım penceresi sırasında bu alandan geçen kişi veya araçları sayar.\\n\\nHer kişi veya araç, alandan her geçişinde yalnızca bir kez sayılır.';

  @override
  String get payloads_screen_area => 'Alan';

  @override
  String get payloads_screen_confidence => 'Güven';

  @override
  String get payloads_screen_coverage => 'Kapsam';

  @override
  String get payloads_screen_delivered => 'Teslim edildi';

  @override
  String get payloads_screen_dwell_time_group => 'Kalma Süresi';

  @override
  String get payloads_screen_failed_load => 'Son gözlemler yüklenemedi';

  @override
  String get payloads_screen_footer_period => '5 dakikalık gözlem';

  @override
  String get payloads_screen_frame_processed => 'İşlenen kareler';

  @override
  String get payloads_screen_hour_not_exists => 'Bu saat artık mevcut değil.';

  @override
  String get payloads_screen_missing_time => 'Eksik süre';

  @override
  String get payloads_screen_no_payloads => 'Henüz gözlem yok.';

  @override
  String get payloads_screen_observation_quality => 'Gözlem Kalitesi';

  @override
  String get payloads_screen_occupancy_group => 'Doluluk';

  @override
  String get payloads_screen_payload_not_exists =>
      'Bu gözlem artık mevcut değil.';

  @override
  String get payloads_screen_pending => 'Yükleme bekleniyor';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count yükleme bekliyor';
  }

  @override
  String get payloads_screen_process_fps => 'İşleme FPS';

  @override
  String get payloads_screen_report_title => 'Trafik Gözlemi';

  @override
  String get payloads_screen_resend => 'Yeniden gönder';

  @override
  String get payloads_screen_select_first => 'Önce en az bir gözlem seçin.';

  @override
  String get payloads_screen_traffic_group => 'Trafik';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count yüklendi';
  }

  @override
  String get personal_custom_screen_api_documentation_action => 'API Belgeleri';

  @override
  String get personal_custom_screen_build_server =>
      'Kendi sunucunuzu kurmak için yardıma mı ihtiyacınız var?\\nAPI belgelerimizi ve sunucu örneklerini inceleyin.';

  @override
  String get personal_custom_screen_help_action => 'API Belgelerini Aç';

  @override
  String get personal_custom_screen_reset_action => 'Baştan Başla';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'Sorun değil. Piyuo Counter verilerinizi göndermeyi denemeye devam edecek.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'Sunucu henüz hazır değil mi?';

  @override
  String get personal_custom_screen_url_description =>
      'Trafik verileri bu URL\'ye gönderilecek.';

  @override
  String get personal_custom_success_screen_help =>
      'Saymaya başlamak için aşağıdaki Start düğmesine dokunun.';

  @override
  String get personal_custom_success_screen_help1 =>
      'Trafik istatistikleri her saat otomatik olarak yüklenir.\\nİsterseniz bunları Yükleme Günlükleri ekranından manuel olarak da yükleyebilirsiniz.';

  @override
  String get personal_custom_success_screen_help2 =>
      'Sunucunuzun henüz çevrimiçi olması gerekmez.\\nSaymaya hemen başlayın. Sunucunuzu daha sonra tamamlayıp test edebilirsiniz. Trafik istatistikleri başarıyla yüklenene kadar bu cihazda tutulacaktır.';

  @override
  String get personal_custom_success_screen_send_to =>
      'Trafik istatistikleri şuraya gönderilecek';

  @override
  String get personal_custom_success_screen_title => 'Sunucunuz Hazır';

  @override
  String get piyuo_server_screen_cloud_url_label => 'Piyuo Cloud URL\'niz';

  @override
  String get piyuo_server_screen_copy_action => 'URL\'yi kopyala';

  @override
  String get piyuo_server_screen_copy_success => 'URL kopyalandı';

  @override
  String get piyuo_server_screen_saving_action => 'Kaydediliyor...';

  @override
  String get piyuo_server_screen_start =>
      'Sayımı başlatmak için aşağıdaki \"Start\" düğmesine basın.';

  @override
  String get piyuo_server_screen_url_help =>
      'Kişisel Piyuo Cloud kontrol paneliniz bu URL\'de hazır.';

  @override
  String get piyuo_server_screen_url_remember =>
      'Bu URL\'yi kaydedin, böylece trafik kontrol panelinize başka bir cihazdan erişebilirsiniz.';

  @override
  String get piyuo_server_screen_use_action => 'Piyuo Cloud\'u Kullan';

  @override
  String get privacy => 'Gizlilik Politikası';

  @override
  String get product_copyright => 'Telif Hakkı © 2026';

  @override
  String get product_desc => 'Yapay zekâ destekli insan ve araç sayımı.';

  @override
  String get settings_screen_custom_subtitle =>
      'Gönderileri doğrudan kendi arka ucunuza veya veritabanınıza gönderin.';

  @override
  String get settings_screen_custom_title => 'Özel Sunucu Kullan';

  @override
  String get settings_screen_data_server_label => 'Veri Sunucusu';

  @override
  String get settings_screen_delete_upload_logs => 'Yükleme kayıtlarını sil';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'Yalnızca yükleme geçmişi kalıcı olarak silinir. Kuyruktaki trafik verileri korunur.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'Yükleme kayıtları silindi.';

  @override
  String get settings_screen_language_title => 'Dil';

  @override
  String get settings_screen_local_subtitle =>
      'Trafik verilerini yalnızca bu cihazda saklayın. Hiçbir şey yüklenmez.';

  @override
  String get settings_screen_local_title => 'Yalnızca Yerel Cihaz';

  @override
  String get settings_screen_misc_label => 'Diğer';

  @override
  String get settings_screen_object_detection => 'Ne sayılacak?';

  @override
  String get settings_screen_piyuo_subtitle =>
      'Trafik verilerinizi Piyuo Cloud\'da saklayın; gösterge panoları ve iş analizlerinden yararlanın.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'Bu işlem tüm verileri silecek ve yeniden başlayacaktır. Bu işlem geri alınamaz.';

  @override
  String get settings_screen_reset_all_data_title =>
      'Tüm veriler sıfırlansın mı?';

  @override
  String get settings_screen_subscription_body =>
      'Aboneliğinizi ve fatura bilgilerinizi yönetin';

  @override
  String get settings_screen_subscription_title => 'Abonelik';

  @override
  String get stagnant => 'Oyalanma';

  @override
  String get stagnant_help =>
      'Bu alanda en az ayarlanan Bekleme Süresi kadar kalan kişi veya araçları sayar.\\n\\nVarsayılan Bekleme Süresi 15 saniyedir ve Ayarlar\'dan değiştirilebilir.';

  @override
  String get telemetry_error_connection_refused =>
      'Sunucuya bağlanılamadı. Sunucu adresini kontrol edin ve sunucunun çevrimiçi olduğundan emin olun, ardından tekrar deneyin.';

  @override
  String get telemetry_error_connection_reset =>
      'Bağlantı sıfırlandı. Lütfen internet bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get telemetry_error_connection_timeout =>
      'Bağlantının yanıt vermesi çok uzun sürdü. Lütfen internet bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get telemetry_error_database_error =>
      'Veritabanına yazma işlemi başarısız oldu.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'Sunucu adresi bulunamadı. Lütfen internet bağlantınızı veya sunucu URL\'sini kontrol edin.';

  @override
  String get telemetry_error_http_error_status =>
      'Sunucu isteği reddetti. Lütfen daha sonra tekrar deneyin.';

  @override
  String get telemetry_error_http_unknown_error =>
      'Sunucuyla iletişim kurulurken beklenmeyen bir hata oluştu.';

  @override
  String get telemetry_error_invalid_url =>
      'Sunucu adresi geçersiz. Lütfen ayarlarınızı kontrol edin.';

  @override
  String get telemetry_error_network_error =>
      'Bir ağ hatası oluştu. Lütfen internet bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get telemetry_error_socket_error =>
      'Bir ağ bağlantısı sorunu oluştu. Lütfen internet bağlantınızı kontrol edin.';

  @override
  String get telemetry_error_transport_exception =>
      'Veriler gönderilemedi. Bağlantınızı ve veri sunucusu ayarlarını kontrol edin, ardından tekrar deneyin.';

  @override
  String get telemetry_error_unknown_error => 'Beklenmeyen bir hata oluştu.';

  @override
  String get terms => 'Hizmet Koşulları';

  @override
  String get traffic_period_custom_day => 'Özel gün';

  @override
  String get traffic_period_last_month => 'Geçen ayın ortalaması';

  @override
  String get traffic_period_last_week => 'Geçen haftanın aynı günü';

  @override
  String get traffic_period_last_year => 'Geçen yılın ortalaması';

  @override
  String get traffic_period_live_today => 'Bugün canlı';

  @override
  String get traffic_period_today => 'Bugün';

  @override
  String get traffic_period_yesterday => 'Dün';

  @override
  String get upload_screen_attempt_time => 'Deneme zamanı:';

  @override
  String get upload_screen_error => 'Hata:';

  @override
  String get upload_screen_failed => 'Başarısız';

  @override
  String get upload_screen_load_error => 'Yükleme kayıtları yüklenemedi.';

  @override
  String get upload_screen_log_not_exists =>
      'Yükleme kaydı artık kullanılamıyor.';

  @override
  String get upload_screen_next => 'Sonraki yükleme ...';

  @override
  String get upload_screen_next_upload_prefix => 'Sonraki yükleme ';

  @override
  String get upload_screen_no_data_server =>
      'Lütfen önce Veri Sunucusunu ayarlayın.';

  @override
  String get upload_screen_no_logs => 'Henüz yükleme yok.';

  @override
  String get upload_screen_payload_count => 'Gözlem sayısı';

  @override
  String get upload_screen_payload_count_label => 'Gözlem sayısı:';

  @override
  String get upload_screen_payload_size => 'Veri boyutu:';

  @override
  String get upload_screen_result => 'Sonuç:';

  @override
  String get upload_screen_retry => 'Yeniden deneme sayısı:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => 'Başarılı';

  @override
  String get upload_screen_today => 'Bugün';

  @override
  String get upload_screen_upload_now => 'Şimdi yükle';

  @override
  String get upload_screen_upload_success => 'Yükleme başarılı.';

  @override
  String get upload_screen_uploading => 'Yükleniyor...';

  @override
  String get upload_screen_yesterday => 'Dün';

  @override
  String get uploads_screen_subtitle =>
      'Gözlemler 7 gün boyunca yüklenebilir ve başarısız yüklemeler yeniden denenebilir.';

  @override
  String get uploads_screen_title => 'Yüklemeler';

  @override
  String get url_screen_invalid_rtsp_error =>
      'RTSP URL\'leri bir ana bilgisayar adı içermelidir.';

  @override
  String get url_screen_invalid_url_error =>
      'Desteklenen bir şemaya sahip geçerli bir URL girin.';

  @override
  String get url_screen_subtitle => 'Lütfen canlı yayın URL\'sini girin';

  @override
  String get url_screen_title => 'Canlı yayın URL\'si';

  @override
  String get url_screen_unsupported_scheme_error => 'केवल HTTP';

  @override
  String get url_screen_url => 'URL';

  @override
  String get url_screen_url_empty_error =>
      'Lütfen bir canlı yayın URL\'si girin.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream veya rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => 'Arka kamera';

  @override
  String get video_sources_camera => 'Kamera';

  @override
  String get video_sources_file => 'Dosya';

  @override
  String get video_sources_front_camera => 'Ön kamera';

  @override
  String get video_sources_live_stream => 'Canlı yayın URL\'si';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'Kamerayı kullanmak için kamera izni vermeniz gerekiyor';

  @override
  String get video_sources_screen_camera_not_found_title => 'Kamera bulunamadı';

  @override
  String get video_sources_screen_import_error =>
      'Video dosyası içe aktarılamadı.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'Lütfen ayarlara gidin ve bu uygulama için fotoğraflara erişim izni verin.';

  @override
  String get video_sources_screen_select_camera =>
      'Bu kamerayı seçmek için dokunun';

  @override
  String get video_sources_screen_select_file => 'Dosya seçmek için dokunun';

  @override
  String get video_sources_screen_select_live =>
      'Canlı yayın URL\'sini ayarlamak için dokunun';

  @override
  String get video_sources_webcam => 'Web Kamerası';
}
