// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class LocalizationMs extends Localization {
  LocalizationMs([String locale = 'ms']) : super(locale);

  @override
  String get about_screen_app_version => 'Versi Aplikasi';

  @override
  String get about_screen_email_us => 'E-mel kami';

  @override
  String get about_screen_platform => 'Platform';

  @override
  String get appear => 'Kemunculan';

  @override
  String get appear_help =>
      'Mengira bilangan orang atau kenderaan yang kedudukan pertama dikesan berada di dalam kawasan ini.\\n\\nMembantu memahami di mana penjejakan bermula.\\n\\n(Untuk pengguna lanjutan)';

  @override
  String get business_periods_screen_add => 'ကာလထည့်ရန်';

  @override
  String get business_periods_screen_delete_confirm =>
      'ဤလုပ်ငန်းအချိန်ကို ဖျက်မလား။';

  @override
  String get business_periods_screen_empty => 'လုပ်ငန်းအချိန်များ မရှိသေးပါ';

  @override
  String get business_periods_screen_end_time => 'ပြီးဆုံးချိန်';

  @override
  String get business_periods_screen_invalid_range =>
      'ပြီးဆုံးချိန်သည် စတင်ချိန်ထက် နောက်ကျရမည်';

  @override
  String get business_periods_screen_name => 'အမည်';

  @override
  String get business_periods_screen_start_time => 'စတင်ချိန်';

  @override
  String get business_periods_screen_title => 'လုပ်ငန်းအချိန်များ';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter menggunakan kamera dan AI pada peranti untuk mengira orang. Mula-mula, pastikan peranti anda serasi.';

  @override
  String get camera_test_screen_instruction =>
      'Halakan kamera ke arah orang. Aplikasi akan melukis kotak di sekeliling orang yang dikesan.';

  @override
  String get camera_test_screen_next => 'Ketik Seterusnya untuk meneruskan.';

  @override
  String get camera_test_screen_start =>
      'Ketik Mula. Jika diminta, benarkan akses kamera.';

  @override
  String get camera_test_screen_test_failed => 'Ujian gagal!';

  @override
  String get camera_test_screen_test_passed => 'Ujian berjaya!';

  @override
  String get camera_test_screen_title => 'Ujian Kamera AI';

  @override
  String get camera_test_screen_wait => 'Menunggu AI mengesan orang…';

  @override
  String get cta_screen_custom => 'Gunakan Pelayan Sendiri';

  @override
  String get cta_screen_custom_destination => 'Pelayan anda sendiri';

  @override
  String get cta_screen_custom_destination_help =>
      'Hantar data ke pelayan anda sendiri.';

  @override
  String get cta_screen_custom_help =>
      'Hantar data trafik terus ke backend atau pangkalan data anda.';

  @override
  String get cta_screen_destination_intro =>
      'Pilih tempat untuk menyimpan data trafik anda.';

  @override
  String get cta_screen_footer =>
      'Dengan meneruskan, anda bersetuju dengan Syarat Perkhidmatan, Dasar Privasi dan Perjanjian Pemprosesan Data.';

  @override
  String get cta_screen_invitation => 'Gunakan Kod Jemputan';

  @override
  String get cta_screen_invitation_help =>
      'Sertai organisasi sedia ada menggunakan jemputan daripada pentadbir.';

  @override
  String get cta_screen_local => 'Peranti Ini Sahaja';

  @override
  String get cta_screen_local_destination_help =>
      'Simpan semua data trafik pada peranti ini.';

  @override
  String get cta_screen_local_help =>
      'Simpan data trafik hanya pada peranti ini. Tiada data dimuat naik.';

  @override
  String get cta_screen_piyuo => 'Pilih Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help =>
      'Simpan data trafik di Piyuo Cloud dengan papan pemuka dan cerapan perniagaan.';

  @override
  String get cta_screen_premium => 'Premium';

  @override
  String get cta_screen_settings_reminder =>
      'Anda boleh mengubahnya pada bila-bila masa dalam Tetapan.';

  @override
  String get cta_screen_title =>
      'Piyuo Counter menghasilkan statistik trafik tanpa nama setiap 5 minit.\\nPilih cara anda mahu menyimpan dan mengakses data anda.';

  @override
  String get current_occupancy => 'Bilangan Semasa';

  @override
  String get current_occupancy_help =>
      'Menunjukkan bilangan semasa orang atau kenderaan di kawasan ini.\\n\\nNombor ini dikemas kini secara masa nyata dan membantu memastikan pengesanan AI sepadan dengan apa yang anda lihat pada skrin. Ia tidak disertakan dalam data telemetri yang dimuat naik.';

  @override
  String get custom_server_screen_bearer_saving_action => 'Menyimpan...';

  @override
  String get custom_server_screen_server_url_label => 'URL Pelayan';

  @override
  String get detection_screen_confidence => 'Ambang Keyakinan';

  @override
  String get detection_screen_confidence_dialog =>
      'Mengawal sejauh mana AI perlu yakin sebelum mengira seseorang atau kenderaan.\\nNilai lebih rendah\\n• Mengesan lebih banyak objek\\n• Lebih baik untuk objek jauh atau separa tersembunyi\\n• Boleh meningkatkan pengesanan palsu\\nNilai lebih tinggi\\n• Hanya mengira pengesanan keyakinan tinggi\\n• Mengurangkan pengesanan palsu\\n• Boleh terlepas objek kecil atau sukar\\nGunakan nilai lebih rendah jika apl terlepas orang atau kenderaan.\\nGunakan nilai lebih tinggi jika apl mengira bayangan, pantulan, atau objek palsu lain.';

  @override
  String get detection_screen_confidence_help =>
      'Keyakinan minimum yang diperlukan untuk mengesan objek.';

  @override
  String get detection_screen_confidence_max_label => 'Ketat';

  @override
  String get detection_screen_confidence_min_label => 'Longgar';

  @override
  String get detection_screen_disappear => 'Tempoh Tamat Hilang';

  @override
  String get detection_screen_disappear_dialog =>
      'Menentukan berapa lama AI menunggu sebelum menandakan objek sebagai hilang selepas ia tidak lagi dikesan.\\nNilai lebih pendek\\n• Menandakan objek hilang dengan lebih cepat\\n• Lebih baik untuk trafik pantas\\n• Boleh menandakan objek yang tersembunyi sementara sebagai hilang\\nNilai lebih panjang\\n• Menunggu lebih lama sebelum menandakan objek hilang\\n• Lebih baik apabila objek dihalang atau terlepas seketika\\n• Melewatkan peristiwa kehilangan';

  @override
  String get detection_screen_disappear_help =>
      'Berapa lama AI menunggu sebelum menandakan objek sebagai hilang selepas tidak lagi mengesannya.';

  @override
  String get detection_screen_disappear_max_label => 'Perlahan';

  @override
  String get detection_screen_disappear_min_label => 'Pantas';

  @override
  String get detection_screen_memory_dialog =>
      'Mengawal berapa lama AI mengingati objek selepas ia hilang.\\nTingkatkan nilai ini jika orang atau kenderaan kerap tersembunyi di belakang objek lain.\\nKurangkan nilai ini jika objek disambungkan secara salah selepas meninggalkan tempat kejadian.';

  @override
  String get detection_screen_min_presence => 'Tempoh Kehadiran Minimum';

  @override
  String get detection_screen_min_presence_help =>
      'Objek mesti kekal kelihatan sebelum dikira. Nilai lebih tinggi membantu mengurangkan pengesanan palsu yang singkat.';

  @override
  String get detection_screen_min_presence_max_label => 'Lebih Selamat';

  @override
  String get detection_screen_min_presence_min_label => 'Lebih Pantas';

  @override
  String get detection_screen_minimum_visible =>
      'Objek mesti kekal kelihatan selama tempoh ini sebelum dikira.\\nTingkatkan nilai ini untuk mengabaikan pengesanan palsu yang singkat.\\nKurangkan nilai ini jika orang atau kenderaan yang bergerak pantas terlepas.';

  @override
  String get detection_screen_new_track => 'Ambang Jejak Baharu';

  @override
  String get detection_screen_new_track_help =>
      'Keyakinan minimum untuk mula menjejak objek baharu. Nilai rendah boleh menghasilkan jejak pendua.';

  @override
  String get detection_screen_new_track_max_label => 'Konservatif';

  @override
  String get detection_screen_new_track_min_label => 'Agresif';

  @override
  String get detection_screen_reset => 'Set semula';

  @override
  String get detection_screen_reset_content =>
      'Adakah anda pasti mahu menetapkan semula tetapan pengesanan?';

  @override
  String get detection_screen_show_track_id => 'Tampilkan ID Penjejakan';

  @override
  String get detection_screen_show_track_id_help =>
      'Aktifkan pilihan ini untuk menampilkan ID penjejakan unik untuk setiap objek yang dijejaki.';

  @override
  String get detection_screen_stagnant => 'Ambang Tempoh Tinggal';

  @override
  String get detection_screen_stagnant_help =>
      'Tempoh minimum objek mesti berada di kawasan sebelum dikira sebagai tinggal.';

  @override
  String get detection_screen_stagnant_max_label => 'Ditunda';

  @override
  String get detection_screen_stagnant_min_label => 'Serta-merta';

  @override
  String get detection_screen_stagnant_threshold =>
      'Menentukan bila objek menyumbang kepada kiraan Stay (Tinggal).\\nNilai lebih pendek\\n• Mengira tinggal serta-merta\\n• Lebih baik untuk analisis pantas\\nNilai lebih panjang\\n• Mengabaikan lalu lintas laluan sekilas\\n• Lebih baik untuk pengukuran penghunian';

  @override
  String get detection_screen_subtitle =>
      'Laraskan cara AI mengesan dan menjejak objek.';

  @override
  String get detection_screen_title => 'Penjejakan & Pengiraan';

  @override
  String get detection_screen_track_dialog =>
      'Mengawal bila objek yang baru dikesan menjadi trek baharu.\\nNilai lebih rendah\\n• Penjejakan bermula lebih awal\\n• Lebih baik untuk objek yang bergerak pantas\\n• Boleh mencipta trek berganda\\nNilai lebih tinggi\\n• Memerlukan bukti lebih kukuh sebelum mencipta trek baharu\\n• Mengurangkan trek berganda\\n• Boleh melewatkan penjejakan objek baharu';

  @override
  String get detection_screen_track_memory => 'Memori Penjejakan';

  @override
  String get detection_screen_track_memory_help =>
      'Berapa lama objek terus dijejak selepas hilang sementara. Nilai lebih tinggi membantu memulihkan penjejakan selepas halangan singkat.';

  @override
  String get detection_screen_track_memory_max_label => 'Panjang';

  @override
  String get detection_screen_track_memory_min_label => 'Pendek';

  @override
  String get detection_type_people => 'Orang';

  @override
  String get detection_type_people_help =>
      'Kira orang dengan pengesanan pejalan kaki';

  @override
  String get detection_type_screen_subtitle => 'Pilih apa yang ingin dikira';

  @override
  String get detection_type_vehicle => 'Kenderaan';

  @override
  String get detection_type_vehicle_help => 'Kira kereta dan kenderaan lain';

  @override
  String get detection_type_vehicles => 'Kenderaan';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter menggunakan kamera anda untuk mengesan pejalan kaki dan kenderaan dalam masa nyata. Peranti ini tidak mempunyai kamera yang tersedia.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'Cuba buka aplikasi ini pada telefon anda';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'Telefon pintar atau tablet dengan kamera';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'Peranti iOS atau Android disyorkan';

  @override
  String get device_not_supported_screen_requirements_title =>
      'Apa yang anda perlukan';

  @override
  String get device_not_supported_screen_title => 'Kamera tidak ditemui';

  @override
  String get disappear => 'Kehilangan jejak';

  @override
  String get disappear_help =>
      'Mengira bilangan orang atau kenderaan yang kedudukan terakhir dikesan berada di dalam kawasan ini.\\n\\nPenjejakan berakhir selepas Tempoh Hilang yang ditetapkan jika orang atau kenderaan tidak lagi dikesan.\\n\\n(Untuk pengguna lanjutan)';

  @override
  String get dpa => 'Perjanjian Pemprosesan Data';

  @override
  String durationDaysShort(Object value) {
    return '${value}h';
  }

  @override
  String durationHoursShort(Object value) {
    return '${value}j';
  }

  @override
  String durationMinutesShort(Object value) {
    return '${value}m';
  }

  @override
  String durationSecondsShort(Object value) {
    return '${value}s';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first $second';
  }

  @override
  String get dwell_time_max => 'Tempoh Tinggal Selesai Paling Lama';

  @override
  String get dwell_time_max_help =>
      'Menunjukkan tempoh paling lama seseorang atau kenderaan berada di kawasan ini sepanjang tetingkap pengiraan semasa.\\n\\nBerguna untuk mengenal pasti lawatan atau hentian yang luar biasa lama.\\n\\nHanya tempoh tinggal yang telah selesai diambil kira; yang masih berlangsung tidak termasuk.';

  @override
  String get dwell_time_mean => 'Purata Tempoh Tinggal Selesai';

  @override
  String get dwell_time_mean_help =>
      'Menunjukkan purata tempoh orang atau kenderaan berada di kawasan ini.\\n\\nPurata tempoh yang lebih lama mungkin menunjukkan pelanggan meluangkan lebih banyak masa di kawasan ini.\\n\\nHanya tempoh tinggal yang telah selesai diambil kira; yang masih berlangsung tidak termasuk.';

  @override
  String get entry => 'Bilangan masuk';

  @override
  String get entry_help =>
      'Mengira bilangan orang atau kenderaan yang memasuki kawasan ini semasa tetingkap pengiraan semasa.\\n\\nSatu kemasukan dikira apabila seseorang atau kenderaan bergerak dari luar kawasan ke dalam kawasan.';

  @override
  String get exit => 'Bilangan keluar';

  @override
  String get exit_help =>
      'Mengira bilangan orang atau kenderaan yang keluar dari kawasan ini semasa tetingkap pengiraan semasa.\\n\\nSatu keluar dikira apabila seseorang atau kenderaan bergerak dari dalam kawasan ke luar kawasan.';

  @override
  String get export_observations_action => 'Eksport';

  @override
  String get export_observations_empty =>
      'Tiada pemerhatian dalam julat tarikh ini.';

  @override
  String get export_observations_failed =>
      'Pemerhatian tidak dapat dieksport. Cuba lagi.';

  @override
  String get export_observations_format => 'Format';

  @override
  String get export_observations_from => 'Dari';

  @override
  String get export_observations_subtitle =>
      'Eksport data trafik mentah untuk analisis luaran, laporan tersuai atau penggunaan dengan alat AI.';

  @override
  String get export_observations_title => 'Eksport pemerhatian';

  @override
  String get export_observations_to => 'Hingga';

  @override
  String get insight_average_short => 'purata';

  @override
  String insight_based_on_min(Object min) {
    return 'Berdasarkan $min min · Mungkin berubah';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return 'Berdasarkan $sec saat · Mungkin berubah';
  }

  @override
  String get insight_chart_dwell_unit => 'Purata tempoh setiap 5 min';

  @override
  String get insight_chart_event_unit => 'Peristiwa setiap 5 min';

  @override
  String get insight_chart_hourly_breakdown => 'Pecahan mengikut jam';

  @override
  String get insight_chart_hourly_info =>
      'Menunjukkan nilai yang direkodkan bagi setiap jam yang lengkap. Jam semasa yang belum lengkap tidak dipaparkan.';

  @override
  String get insight_chart_info_description =>
      'Menunjukkan perubahan metrik ini sepanjang hari dalam format 24 jam. Setiap titik merumuskan sejam sebelumnya berdasarkan data yang tersedia pada hari yang sama sahaja.';

  @override
  String get insight_chart_info_title => 'Tentang carta ini';

  @override
  String get insight_chart_info_units =>
      'Bagi kadar trafik /hr bermaksud sejam dan k bermaksud ribu. Contohnya 1.5k/hr bermaksud 1500 sejam.';

  @override
  String get insight_chart_live_rate => 'Langsung';

  @override
  String get insight_chart_occupancy_unit => 'Purata objek setiap 5 min';

  @override
  String get insight_compare_with => 'Bandingkan dengan';

  @override
  String insight_comparison_period(Object period) {
    return 'berbanding $period';
  }

  @override
  String get insight_comparison_unavailable => 'Perbandingan tiada';

  @override
  String get insight_counting_paused => 'Pengiraan dijeda';

  @override
  String get insight_counting_paused_last_recorded =>
      'Pengiraan dijeda · Bacaan terakhir';

  @override
  String get insight_dashboard_title => 'Analisis Pergerakan';

  @override
  String get insight_error => 'Gagal memuatkan data';

  @override
  String get insight_hourly_rate => 'Kadar sejam';

  @override
  String get insight_objects_unit => 'objek';

  @override
  String get insight_past_hour_label => 'Jam terakhir';

  @override
  String get insight_peak => 'Puncak';

  @override
  String get insight_per_hour => '/jam';

  @override
  String get insight_period_breakfast => 'Sarapan';

  @override
  String get insight_period_dinner => 'Makan malam';

  @override
  String get insight_period_in_progress => 'Sedang berlangsung';

  @override
  String get insight_period_lunch => 'Makan tengah hari';

  @override
  String insight_today_chart(Object metric) {
    return 'Hari ini: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'Tambah kawasan';

  @override
  String get interest_areas_screen_add_area_tip => 'Tambah kawasan baharu';

  @override
  String get interest_areas_screen_add_point => 'Tambah titik';

  @override
  String get interest_areas_screen_add_point_tip => 'Tambah titik kawasan';

  @override
  String get interest_areas_screen_help =>
      'Lukis sehingga 2 kawasan minat untuk menjejaki aktiviti seperti lalu-lalang, masuk dan keluar。';

  @override
  String get interest_areas_screen_remove_area => 'Buang kawasan';

  @override
  String get interest_areas_screen_remove_area_tip => 'Buang kawasan terpilih';

  @override
  String get interest_areas_screen_remove_point => 'Buang titik';

  @override
  String get interest_areas_screen_remove_point_tip => 'Buang titik terpilih';

  @override
  String get interest_areas_screen_reset => 'Set semula';

  @override
  String get interest_areas_screen_reset_confirm =>
      'Adakah anda pasti mahu membuang semua kawasan minat?';

  @override
  String get interest_areas_screen_reset_tip =>
      'Buang semua kawasan minat sedia ada';

  @override
  String get language_screen_language => 'Bahasa';

  @override
  String get language_screen_subtitle =>
      'Pilih bahasa yang digunakan dalam aplikasi.';

  @override
  String get local_only_screen_body =>
      'Mod Peranti Tempatan Sahaja membolehkan anda mencuba pengesanan dan penjejakan kamera AI tanpa memuat naik sebarang data. Semua statistik lalu lintas pejalan kaki diproses hanya pada peranti ini, sesuai untuk diuji sebelum menyambung ke pelayan.';

  @override
  String get local_only_screen_use_action => 'Gunakan Peranti Tempatan Sahaja';

  @override
  String get local_screen_text =>
      'Piyuo Counter akan berjalan sepenuhnya pada peranti ini.\\nStatistik trafik hanya disimpan pada peranti ini dan tidak akan dimuat naik.\\nAnda boleh menyambung ke Piyuo Cloud atau pelayan sendiri kemudian melalui Tetapan.';

  @override
  String get main_screen_about => 'Tentang';

  @override
  String get main_screen_interest_area_empty => 'Tambah';

  @override
  String get main_screen_interest_areas => 'Kawasan';

  @override
  String get main_screen_latest_upload => 'Muat naik terakhir';

  @override
  String get main_screen_server_none => 'Data disimpan pada peranti ini sahaja';

  @override
  String get main_screen_server_personal => 'Data dimuat naik setiap jam ke';

  @override
  String get main_screen_settings => 'Tetapan';

  @override
  String get main_screen_target => 'Objek';

  @override
  String get main_screen_upload_logs => 'Muat Naik Log';

  @override
  String get main_screen_video_sources => 'Sumber video';

  @override
  String get metric_events => 'Peristiwa';

  @override
  String get metric_live => 'Langsung';

  @override
  String get metric_show_less => 'Tunjuk kurang';

  @override
  String get metric_show_more => 'Tunjuk lagi';

  @override
  String get metric_statistics => 'Statistik';

  @override
  String get metrics_counting_all => 'Semua';

  @override
  String get metrics_counting_done => 'Selesai';

  @override
  String get metrics_counting_in_progress => 'Dalam Proses';

  @override
  String get metrics_counting_missing => 'Hilang';

  @override
  String get metrics_counting_window => 'Statistik bagi setiap tempoh 5 minit';

  @override
  String get observation_screen_count => 'Bilangan';

  @override
  String get observation_screen_no_data => 'Tiada data';

  @override
  String get observation_screen_no_observations => 'Tiada pemerhatian';

  @override
  String get observation_screen_observed => 'Diperhatikan';

  @override
  String get observation_screen_observed_count => 'Bilangan diperhatikan';

  @override
  String get observation_screen_observed_time => 'Masa pemerhatian';

  @override
  String get observation_screen_rate_calculation =>
      'Bilangan diperhatikan ÷ saat pemerhatian × saat sejam';

  @override
  String get observation_screen_subtotal => 'Subjumlah';

  @override
  String get observation_screen_time => 'Masa';

  @override
  String get observation_screen_total => 'Jumlah';

  @override
  String get observation_status_interrupted => 'Terganggu';

  @override
  String get observation_status_interrupted_description =>
      'Suapan kamera terganggu. Pengiraan mungkin disambung semula secara automatik.';

  @override
  String get observation_status_live => 'Aktif';

  @override
  String get observation_status_live_description =>
      'Kamera aktif dan pengiraan sedang dijalankan.';

  @override
  String get observation_status_stopped => 'Dihentikan';

  @override
  String get observation_status_stopped_description =>
      'Pengiraan telah dihentikan.';

  @override
  String get occupancy => 'Bilangan Semasa';

  @override
  String get occupancy_max => 'Bilangan maksimum';

  @override
  String get occupancy_max_help =>
      'Menunjukkan bilangan tertinggi orang atau kenderaan yang berada di kawasan ini pada masa yang sama sepanjang tetingkap pengiraan semasa.\\n\\nBerguna untuk mengenal pasti waktu paling sibuk.';

  @override
  String get occupancy_mean => 'Bilangan purata';

  @override
  String get occupancy_mean_help =>
      'Menunjukkan purata bilangan orang atau kenderaan di kawasan ini sepanjang tetingkap pengiraan semasa.\\n\\nIni membantu menunjukkan tahap kesibukan kawasan sepanjang tempoh pengiraan.';

  @override
  String get onboarding_back_action => 'Kembali';

  @override
  String get onboarding_cta_no_server => 'Tidak mahu memuat naik data?';

  @override
  String get onboarding_cta_title => 'Ke manakah data anda hendak dihantar?';

  @override
  String get onboarding_free_no_account =>
      'Percuma digunakan. Tiada akaun diperlukan.';

  @override
  String get onboarding_intro_text1 =>
      'Fahami aliran orang dan kenderaan sepintas lalu.\\nLihat kadar trafik setiap jam, kenal pasti waktu sibuk dan bandingkan coraknya dari semasa ke semasa.';

  @override
  String get onboarding_intro_text2 =>
      'Ukur aliran lalu lintas dan orang yang berhenti lama, jumlah masuk dan keluar, bilangan orang yang berada di lokasi serta tempoh mereka berada di situ secara serentak.';

  @override
  String get onboarding_intro_text3 =>
      'Halakan kamera dan mula mengira.\\nAI mengesan dan menjejak orang serta kenderaan secara automatik dalam masa nyata terus pada peranti anda.';

  @override
  String get onboarding_intro_text4 =>
      'Gunakan Hantar Data untuk berkongsi statistik trafik secara automatik dengan Piyuo Cloud atau pelayan anda sendiri bagi analisis yang lebih mendalam.\\nHanya statistik tanpa nama dikongsi. Video dan imej anda tidak akan meninggalkan peranti.';

  @override
  String get onboarding_intro_title1 => 'Wawasan Trafik Masa Nyata';

  @override
  String get onboarding_intro_title2 => 'Lebih Daripada Sekadar Mengira';

  @override
  String get onboarding_intro_title3 => 'Dikuasakan AI Pada Peranti';

  @override
  String get onboarding_intro_title4 => 'Melangkaui Peranti Anda';

  @override
  String get onboarding_next_action => 'Seterusnya';

  @override
  String get onboarding_skip_action => 'Langkau Pengenalan';

  @override
  String get onboarding_start_action => 'Mula';

  @override
  String get pass_by => 'Aliran lalu lintas';

  @override
  String get pass_by_help =>
      'Mengira bilangan orang atau kenderaan yang melalui kawasan ini semasa tetingkap pengiraan semasa.\\n\\nSetiap orang atau kenderaan dikira sekali sahaja bagi setiap kali melalui kawasan ini.';

  @override
  String get payloads_screen_area => 'Kawasan';

  @override
  String get payloads_screen_confidence => 'Tahap keyakinan';

  @override
  String get payloads_screen_coverage => 'Liputan';

  @override
  String get payloads_screen_delivered => 'Berjaya dihantar';

  @override
  String get payloads_screen_dwell_time_group => 'Tempoh Kunjungan';

  @override
  String get payloads_screen_failed_load =>
      'Gagal memuatkan pemerhatian terkini';

  @override
  String get payloads_screen_footer_period => 'Pemerhatian 5 minit';

  @override
  String get payloads_screen_frame_processed => 'Bingkai diproses';

  @override
  String get payloads_screen_hour_not_exists => 'Jam ini tidak lagi wujud.';

  @override
  String get payloads_screen_missing_time => 'Masa yang hilang';

  @override
  String get payloads_screen_no_payloads => 'Belum ada pemerhatian.';

  @override
  String get payloads_screen_observation_quality => 'Kualiti Pemerhatian';

  @override
  String get payloads_screen_occupancy_group => 'Penghunian';

  @override
  String get payloads_screen_payload_not_exists =>
      'Pemerhatian ini tidak lagi wujud.';

  @override
  String get payloads_screen_pending => 'Menunggu muat naik';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count menunggu muat naik';
  }

  @override
  String get payloads_screen_process_fps => 'FPS pemprosesan';

  @override
  String get payloads_screen_report_title => 'Pemerhatian Trafik';

  @override
  String get payloads_screen_resend => 'Hantar semula';

  @override
  String get payloads_screen_select_first =>
      'Pilih sekurang-kurangnya satu pemerhatian dahulu.';

  @override
  String get payloads_screen_traffic_group => 'Trafik';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count telah dimuat naik';
  }

  @override
  String get personal_custom_screen_api_documentation_action =>
      'Dokumentasi API';

  @override
  String get personal_custom_screen_build_server =>
      'Perlu bantuan menyediakan pelayan anda sendiri?\\nLihat dokumentasi API dan contoh pelayan kami.';

  @override
  String get personal_custom_screen_help_action => 'Buka Dokumentasi API';

  @override
  String get personal_custom_screen_reset_action => 'Mula Semula';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'Tiada masalah. Piyuo Counter akan terus cuba menghantar data anda.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'Pelayan belum bersedia?';

  @override
  String get personal_custom_screen_url_description =>
      'Data trafik akan dihantar ke URL ini.';

  @override
  String get personal_custom_success_screen_help =>
      'Ketik Start di bawah untuk mula mengira.';

  @override
  String get personal_custom_success_screen_help1 =>
      'Statistik trafik dimuat naik secara automatik setiap jam.\\nAnda juga boleh memuat naiknya secara manual daripada skrin Log Muat Naik.';

  @override
  String get personal_custom_success_screen_help2 =>
      'Pelayan anda belum perlu berada dalam talian.\\nMula mengira sekarang. Anda boleh menyiapkan dan menguji pelayan anda kemudian. Statistik trafik akan kekal pada peranti ini sehingga berjaya dimuat naik.';

  @override
  String get personal_custom_success_screen_send_to =>
      'Statistik trafik akan dihantar ke';

  @override
  String get personal_custom_success_screen_title => 'Pelayan Anda Sedia';

  @override
  String get piyuo_server_screen_cloud_url_label => 'URL Piyuo Cloud Anda';

  @override
  String get piyuo_server_screen_copy_action => 'Salin URL';

  @override
  String get piyuo_server_screen_copy_success => 'URL disalin';

  @override
  String get piyuo_server_screen_saving_action => 'Menyimpan...';

  @override
  String get piyuo_server_screen_start =>
      'Tekan \"Start\" di bawah untuk mula mengira.';

  @override
  String get piyuo_server_screen_url_help =>
      'Papan pemuka peribadi Piyuo Cloud anda tersedia di URL ini.';

  @override
  String get piyuo_server_screen_url_remember =>
      'Simpan URL ini untuk mengakses papan pemuka trafik anda daripada peranti lain.';

  @override
  String get piyuo_server_screen_use_action => 'Gunakan Piyuo Cloud';

  @override
  String get privacy => 'Dasar Privasi';

  @override
  String get product_copyright => 'Hak Cipta © 2026';

  @override
  String get product_desc => 'Pengiraan orang dan kenderaan berkuasa AI.';

  @override
  String get settings_screen_custom_subtitle =>
      'Hantar data trafik terus ke backend atau pangkalan data anda.';

  @override
  String get settings_screen_custom_title => 'Gunakan Pelayan Tersuai';

  @override
  String get settings_screen_data_server_label => 'Pelayan Data';

  @override
  String get settings_screen_delete_upload_logs => 'Padam log muat naik';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'Tindakan ini hanya memadam sejarah muat naik secara kekal. Data trafik dalam barisan akan dikekalkan.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'Log muat naik dipadamkan.';

  @override
  String get settings_screen_language_title => 'Bahasa';

  @override
  String get settings_screen_local_subtitle =>
      'Simpan data trafik pada peranti ini sahaja. Tiada apa-apa dimuat naik.';

  @override
  String get settings_screen_local_title => 'Hanya Peranti Tempatan';

  @override
  String get settings_screen_misc_label => 'Lain-lain';

  @override
  String get settings_screen_object_detection => 'Apa yang hendak dikira';

  @override
  String get settings_screen_piyuo_subtitle =>
      'Simpan data trafik di Piyuo Cloud dengan papan pemuka dan cerapan perniagaan.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'Ini akan memadam semua data dan bermula semula. Tindakan ini tidak boleh dibatalkan.';

  @override
  String get settings_screen_reset_all_data_title =>
      'Tetapkan semula semua data?';

  @override
  String get settings_screen_subscription_body =>
      'Urus langganan dan maklumat pengebilan anda';

  @override
  String get settings_screen_subscription_title => 'Langganan';

  @override
  String get stagnant => 'Berhenti lama';

  @override
  String get stagnant_help =>
      'Mengira bilangan orang atau kenderaan yang berada di kawasan ini sekurang-kurangnya selama Tempoh Tinggal yang ditetapkan.\\n\\nTempoh Tinggal lalai ialah 15 saat dan boleh diubah dalam Tetapan.';

  @override
  String get telemetry_error_connection_refused =>
      'Tidak dapat menyambung ke pelayan. Semak alamat pelayan dan pastikan pelayan dalam talian, kemudian cuba lagi.';

  @override
  String get telemetry_error_connection_reset =>
      'Sambungan telah ditetapkan semula. Sila semak sambungan internet anda dan cuba lagi.';

  @override
  String get telemetry_error_connection_timeout =>
      'Sambungan mengambil masa terlalu lama untuk bertindak balas. Sila semak sambungan internet anda dan cuba lagi.';

  @override
  String get telemetry_error_database_error =>
      'Gagal menulis ke pangkalan data.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'Alamat pelayan tidak dapat ditemui. Sila semak sambungan internet atau URL pelayan anda.';

  @override
  String get telemetry_error_http_error_status =>
      'Pelayan menolak permintaan tersebut. Sila cuba lagi kemudian.';

  @override
  String get telemetry_error_http_unknown_error =>
      'Ralat tidak dijangka berlaku semasa berkomunikasi dengan pelayan.';

  @override
  String get telemetry_error_invalid_url =>
      'Alamat pelayan tidak sah. Sila semak tetapan anda.';

  @override
  String get telemetry_error_network_error =>
      'Ralat rangkaian berlaku. Sila semak sambungan internet anda dan cuba lagi.';

  @override
  String get telemetry_error_socket_error =>
      'Berlaku masalah sambungan rangkaian. Sila semak sambungan internet anda.';

  @override
  String get telemetry_error_transport_exception =>
      'Data tidak dapat dihantar. Semak sambungan dan tetapan pelayan data, kemudian cuba lagi.';

  @override
  String get telemetry_error_unknown_error => 'Ralat tidak dijangka berlaku.';

  @override
  String get terms => 'Terma Perkhidmatan';

  @override
  String get traffic_period_custom_day => 'Hari Pilihan';

  @override
  String get traffic_period_last_month => 'Purata bulan lepas';

  @override
  String get traffic_period_last_week => 'Hari sama minggu lepas';

  @override
  String get traffic_period_last_year => 'Purata tahun lepas';

  @override
  String get traffic_period_live_today => 'Hari Ini Langsung';

  @override
  String get traffic_period_today => 'Hari ini';

  @override
  String get traffic_period_yesterday => 'Semalam';

  @override
  String get upload_screen_attempt_time => 'Masa percubaan:';

  @override
  String get upload_screen_error => 'Ralat:';

  @override
  String get upload_screen_failed => 'Gagal';

  @override
  String get upload_screen_load_error => 'Gagal memuat log muat naik.';

  @override
  String get upload_screen_log_not_exists =>
      'Log muat naik tidak lagi tersedia.';

  @override
  String get upload_screen_next => 'Muat naik seterusnya ...';

  @override
  String get upload_screen_next_upload_prefix => 'Muat naik seterusnya ';

  @override
  String get upload_screen_no_data_server =>
      'Sila tetapkan Pelayan Data terlebih dahulu.';

  @override
  String get upload_screen_no_logs => 'Belum ada muat naik.';

  @override
  String get upload_screen_payload_count => 'Bilangan pemerhatian';

  @override
  String get upload_screen_payload_count_label => 'Bilangan pemerhatian:';

  @override
  String get upload_screen_payload_size => 'Saiz data:';

  @override
  String get upload_screen_result => 'Keputusan:';

  @override
  String get upload_screen_retry => 'Bilangan cubaan semula:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => 'Berjaya';

  @override
  String get upload_screen_today => 'Hari Ini';

  @override
  String get upload_screen_upload_now => 'Muat naik sekarang';

  @override
  String get upload_screen_upload_success => 'Muat naik berjaya.';

  @override
  String get upload_screen_uploading => 'Sedang memuat naik...';

  @override
  String get upload_screen_yesterday => 'Semalam';

  @override
  String get uploads_screen_subtitle =>
      'Pemerhatian boleh dimuat naik dan percubaan boleh diulang dalam tempoh 7 hari.';

  @override
  String get uploads_screen_title => 'Muat naik';

  @override
  String get url_screen_invalid_rtsp_error =>
      'URL RTSP mesti mengandungi nama hos.';

  @override
  String get url_screen_invalid_url_error =>
      'Masukkan URL yang sah dengan skema yang disokong.';

  @override
  String get url_screen_subtitle => 'Sila masukkan URL strim langsung';

  @override
  String get url_screen_title => 'URL Strim Langsung';

  @override
  String get url_screen_unsupported_scheme_error => ' HTTPS';

  @override
  String get url_screen_url => 'URL';

  @override
  String get url_screen_url_empty_error => 'Masukkan URL siaran langsung.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream atau rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => 'Kamera belakang';

  @override
  String get video_sources_camera => 'Kamera';

  @override
  String get video_sources_file => 'Fail';

  @override
  String get video_sources_front_camera => 'Kamera hadapan';

  @override
  String get video_sources_live_stream => 'URL strim langsung';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'Perlu memberi kebenaran kamera untuk menggunakan kamera';

  @override
  String get video_sources_screen_camera_not_found_title =>
      'Kamera tidak dijumpai';

  @override
  String get video_sources_screen_import_error =>
      'Gagal mengimport fail video.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'Sila pergi ke tetapan dan benarkan kebenaran akses foto untuk aplikasi ini.';

  @override
  String get video_sources_screen_select_camera =>
      'Ketik untuk memilih kamera ini';

  @override
  String get video_sources_screen_select_file => 'Ketik untuk memilih fail';

  @override
  String get video_sources_screen_select_live =>
      'Ketik untuk menetapkan URL siaran langsung';

  @override
  String get video_sources_webcam => 'Kamera web';
}
