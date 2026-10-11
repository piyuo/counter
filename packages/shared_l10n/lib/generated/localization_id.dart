// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class LocalizationId extends Localization {
  LocalizationId([String locale = 'id']) : super(locale);

  @override
  String get about_screen_app_version => 'Versi Aplikasi';

  @override
  String get about_screen_email_us => 'Email kami';

  @override
  String get about_screen_platform => 'Platform';

  @override
  String get appear => 'Kemunculan';

  @override
  String get appear_help =>
      'Menghitung orang atau kendaraan yang posisi terdeteksi pertamanya berada di dalam area ini.\\n\\nBerguna untuk memahami di mana pelacakan dimulai.\\n\\n(Terutama untuk pengguna tingkat lanjut)';

  @override
  String get business_periods_screen_add => 'Tambah periode';

  @override
  String get business_periods_screen_delete_confirm =>
      'Hapus periode bisnis ini?';

  @override
  String get business_periods_screen_empty => 'Belum ada periode bisnis';

  @override
  String get business_periods_screen_end_time => 'Waktu selesai';

  @override
  String get business_periods_screen_invalid_range =>
      'Waktu selesai harus setelah waktu mulai';

  @override
  String get business_periods_screen_name => 'Nama';

  @override
  String get business_periods_screen_start_time => 'Waktu mulai';

  @override
  String get business_periods_screen_title => 'Periode bisnis';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter menggunakan kamera dan AI di perangkat untuk menghitung orang. Pertama, mari pastikan perangkat Anda kompatibel.';

  @override
  String get camera_test_screen_instruction =>
      'Arahkan kamera ke orang. Aplikasi akan menggambar kotak di sekitar setiap orang yang terdeteksi.';

  @override
  String get camera_test_screen_next => 'Ketuk Berikutnya untuk melanjutkan.';

  @override
  String get camera_test_screen_start =>
      'Ketuk Mulai. Jika diminta, izinkan akses kamera.';

  @override
  String get camera_test_screen_test_failed => 'Tes gagal!';

  @override
  String get camera_test_screen_test_passed => 'Tes berhasil!';

  @override
  String get camera_test_screen_title => 'Ujian Kamera AI';

  @override
  String get camera_test_screen_wait => 'Menunggu AI mendeteksi orang…';

  @override
  String get cta_screen_custom => 'Gunakan Server Sendiri';

  @override
  String get cta_screen_custom_destination => 'Server Anda sendiri';

  @override
  String get cta_screen_custom_destination_help =>
      'Kirim data ke server Anda sendiri.';

  @override
  String get cta_screen_custom_help =>
      'Kirim data lalu lintas langsung ke backend atau database Anda.';

  @override
  String get cta_screen_destination_intro =>
      'Pilih tempat menyimpan data lalu lintas Anda.';

  @override
  String get cta_screen_footer =>
      'Dengan melanjutkan, Anda menyetujui Ketentuan Layanan, Kebijakan Privasi, dan Perjanjian Pemrosesan Data.';

  @override
  String get cta_screen_invitation => 'Gunakan Kode Undangan';

  @override
  String get cta_screen_invitation_help =>
      'Bergabung dengan organisasi yang sudah ada menggunakan undangan dari administrator.';

  @override
  String get cta_screen_local => 'Hanya Perangkat Ini';

  @override
  String get cta_screen_local_destination_help =>
      'Simpan semua data lalu lintas di perangkat ini.';

  @override
  String get cta_screen_local_help =>
      'Simpan data lalu lintas hanya di perangkat ini. Tidak ada data yang diunggah.';

  @override
  String get cta_screen_piyuo => 'Gunakan Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help =>
      'Simpan data lalu lintas di Piyuo Cloud dengan dasbor dan wawasan bisnis.';

  @override
  String get cta_screen_premium => 'Premium';

  @override
  String get cta_screen_settings_reminder =>
      'Anda dapat mengubahnya kapan saja di Pengaturan.';

  @override
  String get cta_screen_title =>
      'Piyuo Counter membuat statistik lalu lintas anonim setiap 5 menit.\\nPilih cara menyimpan dan mengakses data Anda.';

  @override
  String get current_occupancy => 'Jumlah Saat Ini';

  @override
  String get current_occupancy_help =>
      'Menampilkan jumlah orang atau kendaraan saat ini di area ini.\\n\\nAngka ini diperbarui secara real-time dan membantu memastikan deteksi AI sesuai dengan yang terlihat di layar. Nilai ini tidak disertakan dalam data telemetri yang diunggah.';

  @override
  String get custom_server_screen_bearer_saving_action => 'Menyimpan...';

  @override
  String get custom_server_screen_server_url_label => 'URL Server';

  @override
  String get detection_screen_confidence => 'Ambang Kepercayaan';

  @override
  String get detection_screen_confidence_dialog =>
      'Mengontrol seberapa yakin AI harus sebelum menghitung orang atau kendaraan.\\nNilai lebih rendah\\n• Mendeteksi lebih banyak objek\\n• Lebih baik untuk objek jauh atau sebagian tersembunyi\\n• Dapat meningkatkan deteksi palsu\\nNilai lebih tinggi\\n• Hanya menghitung deteksi dengan keyakinan tinggi\\n• Mengurangi deteksi palsu\\n• Dapat melewatkan objek kecil atau sulit\\nGunakan nilai lebih rendah jika aplikasi melewatkan orang atau kendaraan.\\nGunakan nilai lebih tinggi jika aplikasi menghitung bayangan, pantulan, atau objek palsu lainnya.';

  @override
  String get detection_screen_confidence_help =>
      'Keyakinan minimum yang diperlukan untuk mendeteksi objek.';

  @override
  String get detection_screen_confidence_max_label => 'Ketat';

  @override
  String get detection_screen_confidence_min_label => 'Longgar';

  @override
  String get detection_screen_disappear => 'Batas Waktu Hilang';

  @override
  String get detection_screen_disappear_dialog =>
      'Menentukan berapa lama AI menunggu sebelum menandai objek sebagai menghilang setelah tidak lagi terdeteksi.\\nNilai lebih pendek\\n• Menandai objek menghilang lebih cepat\\n• Lebih baik untuk lalu lintas cepat\\n• Dapat menandai objek yang tersembunyi sementara sebagai menghilang\\nNilai lebih panjang\\n• Menunggu lebih lama sebelum menandai objek menghilang\\n• Lebih baik saat objek terhalang atau terlewat sebentar\\n• Menunda peristiwa menghilang';

  @override
  String get detection_screen_disappear_help =>
      'Berapa lama AI menunggu sebelum menandai objek sebagai hilang setelah tidak lagi mendeteksinya.';

  @override
  String get detection_screen_disappear_max_label => 'Lambat';

  @override
  String get detection_screen_disappear_min_label => 'Cepat';

  @override
  String get detection_screen_memory_dialog =>
      'Mengontrol berapa lama AI mengingat objek setelah menghilang.\\nTingkatkan nilai ini jika orang atau kendaraan sering tersembunyi di belakang objek lain.\\nKurangi nilai ini jika objek salah terhubung setelah meninggalkan area.';

  @override
  String get detection_screen_min_presence => 'Waktu Kehadiran Minimum';

  @override
  String get detection_screen_min_presence_help =>
      'Objek harus tetap terlihat sebelum dihitung. Nilai lebih tinggi membantu mengurangi deteksi palsu yang singkat.';

  @override
  String get detection_screen_min_presence_max_label => 'Lebih Aman';

  @override
  String get detection_screen_min_presence_min_label => 'Lebih Cepat';

  @override
  String get detection_screen_minimum_visible =>
      'Objek harus tetap terlihat selama waktu ini sebelum dihitung.\\nTingkatkan nilai ini untuk mengabaikan deteksi palsu singkat.\\nKurangi nilai ini jika orang atau kendaraan yang bergerak cepat terlewat.';

  @override
  String get detection_screen_new_track => 'Ambang Pelacakan Baru';

  @override
  String get detection_screen_new_track_help =>
      'Keyakinan minimum untuk mulai melacak objek baru. Nilai rendah dapat membuat pelacakan ganda.';

  @override
  String get detection_screen_new_track_max_label => 'Konservatif';

  @override
  String get detection_screen_new_track_min_label => 'Agresif';

  @override
  String get detection_screen_reset => 'Reset';

  @override
  String get detection_screen_reset_content =>
      'Apakah Anda yakin ingin mereset pengaturan deteksi?';

  @override
  String get detection_screen_show_track_id => 'Tampilkan ID Pelacakan';

  @override
  String get detection_screen_show_track_id_help =>
      'Aktifkan opsi ini untuk menampilkan ID pelacakan unik untuk setiap objek yang dilacak.';

  @override
  String get detection_screen_stagnant => 'Ambang Waktu Tinggal';

  @override
  String get detection_screen_stagnant_help =>
      'Waktu minimum suatu objek harus berada di area sebelum dihitung sebagai tinggal.';

  @override
  String get detection_screen_stagnant_max_label => 'Tertunda';

  @override
  String get detection_screen_stagnant_min_label => 'Instan';

  @override
  String get detection_screen_stagnant_threshold =>
      'Menentukan kapan objek berkontribusi pada hitungan Stay (Tinggal).\\nNilai lebih pendek\\n• Menghitung tinggal segera\\n• Lebih baik untuk analisis cepat\\nNilai lebih panjang\\n• Mengabaikan lalu lintas lewat sekilas\\n• Lebih baik untuk pengukuran okupansi';

  @override
  String get detection_screen_subtitle =>
      'Atur cara AI mendeteksi dan melacak objek.';

  @override
  String get detection_screen_title => 'Pelacakan & Penghitungan';

  @override
  String get detection_screen_track_dialog =>
      'Mengontrol kapan objek yang baru terdeteksi menjadi track baru.\\nNilai lebih rendah\\n• Pelacakan dimulai lebih cepat\\n• Lebih baik untuk objek yang bergerak cepat\\n• Dapat membuat track duplikat\\nNilai lebih tinggi\\n• Membutuhkan bukti lebih kuat sebelum membuat track baru\\n• Mengurangi track duplikat\\n• Dapat menunda pelacakan objek baru';

  @override
  String get detection_screen_track_memory => 'Memori Pelacakan';

  @override
  String get detection_screen_track_memory_help =>
      'Berapa lama objek tetap dilacak setelah hilang sementara. Nilai lebih tinggi membantu memulihkan pelacakan setelah terhalang sebentar.';

  @override
  String get detection_screen_track_memory_max_label => 'Panjang';

  @override
  String get detection_screen_track_memory_min_label => 'Pendek';

  @override
  String get detection_type_people => 'Orang';

  @override
  String get detection_type_people_help =>
      'Hitung orang dengan deteksi pejalan kaki';

  @override
  String get detection_type_screen_subtitle => 'Pilih apa yang ingin dihitung';

  @override
  String get detection_type_vehicle => 'Kendaraan';

  @override
  String get detection_type_vehicle_help =>
      'Hitung mobil dan kendaraan lainnya';

  @override
  String get detection_type_vehicles => 'Kendaraan';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter menggunakan kamera Anda untuk mendeteksi pejalan kaki dan kendaraan secara real time. Perangkat ini tidak memiliki kamera yang tersedia.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'Coba buka aplikasi ini di ponsel Anda';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'Smartphone atau tablet dengan kamera';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'Disarankan perangkat iOS atau Android';

  @override
  String get device_not_supported_screen_requirements_title =>
      'Yang Anda perlukan';

  @override
  String get device_not_supported_screen_title => 'Kamera tidak ditemukan';

  @override
  String get disappear => 'Menghilang';

  @override
  String get disappear_help =>
      'Menghitung orang atau kendaraan yang posisi terdeteksi terakhirnya berada di dalam area ini.\\n\\nPelacakan berakhir setelah Waktu Hilang yang ditentukan jika orang atau kendaraan tidak lagi terdeteksi.\\n\\n(Terutama untuk pengguna tingkat lanjut)';

  @override
  String get dpa => 'Perjanjian Pemrosesan Data';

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
    return '${value}d';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first $second';
  }

  @override
  String get dwell_time_max => 'Durasi Tinggal Selesai Terlama';

  @override
  String get dwell_time_max_help =>
      'Menampilkan waktu terlama seseorang atau kendaraan berada di area ini selama jendela penghitungan saat ini.\\n\\nBerguna untuk mengetahui kunjungan atau berhenti yang sangat lama.\\n\\nHanya durasi tinggal yang sudah selesai yang dihitung; yang masih berlangsung tidak termasuk.';

  @override
  String get dwell_time_mean => 'Rata-rata Durasi Tinggal Selesai';

  @override
  String get dwell_time_mean_help =>
      'Menampilkan rata-rata lama orang atau kendaraan berada di area ini.\\n\\nRata-rata waktu yang lebih lama dapat menunjukkan pelanggan menghabiskan lebih banyak waktu di area ini.\\n\\nHanya durasi tinggal yang sudah selesai yang dihitung; yang masih berlangsung tidak termasuk.';

  @override
  String get entry => 'Jumlah masuk';

  @override
  String get entry_help =>
      'Menghitung orang atau kendaraan yang memasuki area ini selama jendela penghitungan saat ini.\\n\\nSatu masuk dihitung saat seseorang atau kendaraan berpindah dari luar area ke dalam area.';

  @override
  String get exit => 'Jumlah keluar';

  @override
  String get exit_help =>
      'Menghitung orang atau kendaraan yang keluar dari area ini selama jendela penghitungan saat ini.\\n\\nSatu keluar dihitung saat seseorang atau kendaraan berpindah dari dalam area ke luar area.';

  @override
  String get export_observations_action => 'Ekspor';

  @override
  String get export_observations_empty =>
      'Tidak ada pengamatan dalam rentang tanggal ini.';

  @override
  String get export_observations_failed =>
      'Pengamatan tidak dapat diekspor. Coba lagi.';

  @override
  String get export_observations_format => 'Format';

  @override
  String get export_observations_from => 'Dari';

  @override
  String get export_observations_subtitle =>
      'Ekspor data lalu lintas mentah untuk analisis eksternal, laporan khusus, atau untuk digunakan dengan alat AI.';

  @override
  String get export_observations_title => 'Ekspor pengamatan';

  @override
  String get export_observations_to => 'Hingga';

  @override
  String get insight_average_short => 'rata-rata';

  @override
  String insight_based_on_min(Object min) {
    return 'Berdasarkan $min menit · Bisa berubah';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return 'Berdasarkan $sec detik · Bisa berubah';
  }

  @override
  String get insight_chart_dwell_unit => 'Rata-rata durasi per 5 menit';

  @override
  String get insight_chart_event_unit => 'Kejadian per 5 menit';

  @override
  String get insight_chart_hourly_breakdown => 'Rincian per jam';

  @override
  String get insight_chart_hourly_info =>
      'Menampilkan nilai yang tercatat untuk setiap jam penuh. Jam saat ini yang belum selesai tidak ditampilkan.';

  @override
  String get insight_chart_info_description =>
      'Menampilkan perubahan metrik ini sepanjang hari dalam format 24 jam. Setiap titik merangkum satu jam sebelumnya berdasarkan data yang tersedia pada hari itu saja.';

  @override
  String get insight_chart_info_title => 'Tentang grafik ini';

  @override
  String get insight_chart_info_units =>
      'Untuk laju lalu lintas /hr berarti per jam dan k berarti ribu. Contohnya 1.5k/hr berarti 1500 per jam.';

  @override
  String get insight_chart_live_rate => 'Langsung';

  @override
  String get insight_chart_occupancy_unit => 'Rata-rata objek per 5 menit';

  @override
  String get insight_compare_with => 'Bandingkan dengan';

  @override
  String insight_comparison_period(Object period) {
    return 'dibanding $period';
  }

  @override
  String get insight_comparison_unavailable => 'Perbandingan tidak tersedia';

  @override
  String get insight_counting_paused => 'Penghitungan dijeda';

  @override
  String get insight_counting_paused_last_recorded =>
      'Penghitungan dijeda · Nilai terakhir';

  @override
  String get insight_dashboard_title => 'Analisis Pergerakan';

  @override
  String get insight_error => 'Gagal memuat data';

  @override
  String get insight_hourly_rate => 'Tingkat per jam';

  @override
  String get insight_objects_unit => 'objek';

  @override
  String get insight_past_hour_label => '1 jam terakhir';

  @override
  String get insight_peak => 'Puncak';

  @override
  String get insight_per_hour => '/jam';

  @override
  String get insight_period_breakfast => 'Sarapan';

  @override
  String get insight_period_dinner => 'Makan malam';

  @override
  String get insight_period_in_progress => 'Berlangsung';

  @override
  String get insight_period_lunch => 'Makan siang';

  @override
  String insight_today_chart(Object metric) {
    return 'Hari ini: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'Tambah area';

  @override
  String get interest_areas_screen_add_area_tip => 'Tambah area baru';

  @override
  String get interest_areas_screen_add_point => 'Tambah titik';

  @override
  String get interest_areas_screen_add_point_tip => 'Tambah titik area';

  @override
  String get interest_areas_screen_help =>
      'Gambar hingga 2 area minat untuk melacak aktivitas, seperti orang yang lewat, masuk, dan keluar.';

  @override
  String get interest_areas_screen_remove_area => 'Hapus area';

  @override
  String get interest_areas_screen_remove_area_tip => 'Hapus area yang dipilih';

  @override
  String get interest_areas_screen_remove_point => 'Hapus titik';

  @override
  String get interest_areas_screen_remove_point_tip =>
      'Hapus titik yang dipilih';

  @override
  String get interest_areas_screen_reset => 'Atur ulang';

  @override
  String get interest_areas_screen_reset_confirm =>
      'Anda yakin ingin menghapus semua area minat?';

  @override
  String get interest_areas_screen_reset_tip =>
      'Hapus semua area minat yang ada';

  @override
  String get language_screen_language => 'Bahasa';

  @override
  String get language_screen_subtitle =>
      'Pilih bahasa yang digunakan dalam aplikasi.';

  @override
  String get local_only_screen_body =>
      'Mode Hanya Perangkat Lokal memungkinkan Anda mencoba deteksi dan pelacakan kamera AI tanpa mengunggah data apa pun. Semua statistik lalu lintas pejalan kaki diproses hanya di perangkat ini, cocok untuk uji coba sebelum terhubung ke server.';

  @override
  String get local_only_screen_use_action => 'Gunakan Perangkat Lokal Saja';

  @override
  String get local_screen_text =>
      'Piyuo Counter akan berjalan sepenuhnya di perangkat ini.\\nStatistik lalu lintas hanya akan disimpan di perangkat ini dan tidak akan diunggah.\\nNanti Anda dapat menghubungkan Piyuo Cloud atau server Anda sendiri melalui Pengaturan.';

  @override
  String get main_screen_about => 'Tentang';

  @override
  String get main_screen_interest_area_empty => 'Tambah';

  @override
  String get main_screen_interest_areas => 'Area';

  @override
  String get main_screen_latest_upload => 'Unggahan terakhir';

  @override
  String get main_screen_server_none => 'Data hanya disimpan di perangkat ini';

  @override
  String get main_screen_server_personal => 'Data diunggah setiap jam ke';

  @override
  String get main_screen_settings => 'Pengaturan';

  @override
  String get main_screen_target => 'Objek';

  @override
  String get main_screen_upload_logs => 'Unggah Log';

  @override
  String get main_screen_video_sources => 'Sumber video';

  @override
  String get metric_events => 'Peristiwa';

  @override
  String get metric_live => 'Langsung';

  @override
  String get metric_show_less => 'Tampilkan lebih sedikit';

  @override
  String get metric_show_more => 'Tampilkan lebih banyak';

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
  String get metrics_counting_window =>
      'Statistik untuk setiap periode 5 menit';

  @override
  String get observation_screen_count => 'Jumlah';

  @override
  String get observation_screen_no_data => 'Tidak ada data';

  @override
  String get observation_screen_no_observations => 'Tidak ada pengamatan';

  @override
  String get observation_screen_observed => 'Teramati';

  @override
  String get observation_screen_observed_count => 'Jumlah teramati';

  @override
  String get observation_screen_observed_time => 'Waktu pengamatan';

  @override
  String get observation_screen_rate_calculation =>
      'Jumlah teramati ÷ detik pengamatan × detik per jam';

  @override
  String get observation_screen_subtotal => 'Subtotal';

  @override
  String get observation_screen_time => 'Waktu';

  @override
  String get observation_screen_total => 'Total';

  @override
  String get observation_status_interrupted => 'Terputus';

  @override
  String get observation_status_interrupted_description =>
      'Tayangan kamera terputus. Penghitungan mungkin dilanjutkan secara otomatis.';

  @override
  String get observation_status_live => 'Aktif';

  @override
  String get observation_status_live_description =>
      'Kamera aktif dan penghitungan sedang berlangsung.';

  @override
  String get observation_status_stopped => 'Berhenti';

  @override
  String get observation_status_stopped_description =>
      'Penghitungan telah berhenti.';

  @override
  String get occupancy => 'Jumlah Semasa';

  @override
  String get occupancy_max => 'Jumlah maksimum';

  @override
  String get occupancy_max_help =>
      'Menampilkan jumlah orang atau kendaraan terbanyak yang berada di area ini pada saat yang sama selama jendela penghitungan saat ini.\\n\\nBerguna untuk mengetahui waktu paling ramai.';

  @override
  String get occupancy_mean => 'Jumlah rata-rata';

  @override
  String get occupancy_mean_help =>
      'Menampilkan rata-rata jumlah orang atau kendaraan di area ini selama jendela penghitungan saat ini.\\n\\nMembantu menunjukkan seberapa ramai area ini selama seluruh periode penghitungan.';

  @override
  String get onboarding_back_action => 'Kembali';

  @override
  String get onboarding_cta_no_server => 'Tidak ingin mengunggah data?';

  @override
  String get onboarding_cta_title => 'Ke mana data Anda akan dikirim?';

  @override
  String get onboarding_free_no_account =>
      'Gratis digunakan. Tidak perlu akun.';

  @override
  String get onboarding_intro_text1 =>
      'Pahami arus orang dan kendaraan sekilas.\\nLihat tingkat lalu lintas per jam, temukan waktu ramai, dan bandingkan polanya dari waktu ke waktu.';

  @override
  String get onboarding_intro_text2 =>
      'Ukur arus melintas dan orang yang berdiam, jumlah masuk dan keluar, orang yang hadir serta lama mereka berada di lokasi secara bersamaan.';

  @override
  String get onboarding_intro_text3 =>
      'Arahkan kamera lalu mulai menghitung.\\nAI secara otomatis mendeteksi dan melacak orang serta kendaraan secara real-time langsung di perangkat Anda.';

  @override
  String get onboarding_intro_text4 =>
      'Gunakan Kirim Data untuk membagikan statistik lalu lintas secara otomatis ke Piyuo Cloud atau server Anda sendiri agar dapat dianalisis lebih mendalam.\\nHanya statistik anonim yang dibagikan. Video dan gambar Anda tidak pernah meninggalkan perangkat.';

  @override
  String get onboarding_intro_title1 => 'Wawasan Lalu Lintas Real-Time';

  @override
  String get onboarding_intro_title2 => 'Lebih dari Sekadar Menghitung';

  @override
  String get onboarding_intro_title3 => 'Didukung AI di Perangkat';

  @override
  String get onboarding_intro_title4 => 'Lebih dari Perangkat Anda';

  @override
  String get onboarding_next_action => 'Berikutnya';

  @override
  String get onboarding_skip_action => 'Lewati Pengenalan';

  @override
  String get onboarding_start_action => 'Mulai';

  @override
  String get pass_by => 'Arus melintas';

  @override
  String get pass_by_help =>
      'Menghitung orang atau kendaraan yang melewati area ini selama jendela penghitungan saat ini.\\n\\nSetiap orang atau kendaraan dihitung satu kali untuk setiap kali melewati area.';

  @override
  String get payloads_screen_area => 'Area';

  @override
  String get payloads_screen_confidence => 'Kepercayaan';

  @override
  String get payloads_screen_coverage => 'Cakupan';

  @override
  String get payloads_screen_delivered => 'Terkirim';

  @override
  String get payloads_screen_dwell_time_group => 'Waktu Tinggal';

  @override
  String get payloads_screen_failed_load => 'Gagal memuat pengamatan terbaru';

  @override
  String get payloads_screen_footer_period => 'Observasi 5 Menit';

  @override
  String get payloads_screen_frame_processed => 'Frame diproses';

  @override
  String get payloads_screen_hour_not_exists => 'Jam ini sudah tidak tersedia.';

  @override
  String get payloads_screen_missing_time => 'Waktu yang hilang';

  @override
  String get payloads_screen_no_payloads => 'Belum ada pengamatan.';

  @override
  String get payloads_screen_observation_quality => 'Kualitas Observasi';

  @override
  String get payloads_screen_occupancy_group => 'Okupansi';

  @override
  String get payloads_screen_payload_not_exists =>
      'Pengamatan ini sudah tidak ada.';

  @override
  String get payloads_screen_pending => 'Menunggu unggahan';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count menunggu unggahan';
  }

  @override
  String get payloads_screen_process_fps => 'FPS pemrosesan';

  @override
  String get payloads_screen_report_title => 'Observasi Lalu Lintas';

  @override
  String get payloads_screen_resend => 'Kirim ulang';

  @override
  String get payloads_screen_select_first =>
      'Pilih setidaknya satu pengamatan terlebih dahulu.';

  @override
  String get payloads_screen_traffic_group => 'Lalu Lintas';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count telah diunggah';
  }

  @override
  String get personal_custom_screen_api_documentation_action =>
      'Dokumentasi API';

  @override
  String get personal_custom_screen_build_server =>
      'Perlu bantuan menyiapkan server Anda sendiri?\\nLihat dokumentasi API dan contoh server kami.';

  @override
  String get personal_custom_screen_help_action => 'Buka Dokumentasi API';

  @override
  String get personal_custom_screen_reset_action => 'Mulai Lagi';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'Tidak masalah. Piyuo Counter akan terus mencoba mengirim data Anda.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'Server belum siap?';

  @override
  String get personal_custom_screen_url_description =>
      'Data lalu lintas akan dikirim ke URL ini.';

  @override
  String get personal_custom_success_screen_help =>
      'Ketuk Start di bawah untuk mulai menghitung.';

  @override
  String get personal_custom_success_screen_help1 =>
      'Statistik lalu lintas diunggah otomatis setiap jam.\\nAnda juga dapat mengunggahnya secara manual dari layar Upload Logs.';

  @override
  String get personal_custom_success_screen_help2 =>
      'Server Anda belum harus online.\\nMulai menghitung sekarang. Anda dapat menyelesaikan pembuatan dan pengujian server nanti. Statistik lalu lintas akan tetap berada di perangkat ini hingga berhasil diunggah.';

  @override
  String get personal_custom_success_screen_send_to =>
      'Statistik lalu lintas akan dikirim ke';

  @override
  String get personal_custom_success_screen_title => 'Server Anda Siap';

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
      'Tekan \"Start\" di bawah untuk mulai menghitung.';

  @override
  String get piyuo_server_screen_url_help =>
      'Dasbor pribadi Piyuo Cloud Anda siap di URL ini.';

  @override
  String get piyuo_server_screen_url_remember =>
      'Simpan URL ini untuk mengakses dasbor lalu lintas Anda dari perangkat lain.';

  @override
  String get piyuo_server_screen_use_action => 'Gunakan Piyuo Cloud';

  @override
  String get privacy => 'Kebijakan Privasi';

  @override
  String get product_copyright => 'Hak Cipta © 2026';

  @override
  String get product_desc => 'Penghitungan orang dan kendaraan berbasis AI.';

  @override
  String get settings_screen_custom_subtitle =>
      'Kirim data lalu lintas langsung ke backend atau database Anda.';

  @override
  String get settings_screen_custom_title => 'Gunakan Server Kustom';

  @override
  String get settings_screen_data_server_label => 'Server Data';

  @override
  String get settings_screen_delete_upload_logs => 'Hapus log unggahan';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'Ini hanya akan menghapus riwayat unggahan secara permanen. Data lalu lintas dalam antrean akan tetap ada.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'Log unggahan dihapus.';

  @override
  String get settings_screen_language_title => 'Bahasa';

  @override
  String get settings_screen_local_subtitle =>
      'Simpan data lalu lintas hanya di perangkat ini. Tidak ada yang diunggah.';

  @override
  String get settings_screen_local_title => 'Hanya Perangkat Lokal';

  @override
  String get settings_screen_misc_label => 'Lainnya';

  @override
  String get settings_screen_object_detection => 'Apa yang dihitung';

  @override
  String get settings_screen_piyuo_subtitle =>
      'Simpan data lalu lintas di Piyuo Cloud dengan dasbor dan wawasan bisnis.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'Ini akan menghapus semua data dan memulai dari awal. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get settings_screen_reset_all_data_title => 'Reset semua data?';

  @override
  String get settings_screen_subscription_body =>
      'Kelola langganan dan informasi penagihan';

  @override
  String get settings_screen_subscription_title => 'Langganan';

  @override
  String get stagnant => 'Berdiam';

  @override
  String get stagnant_help =>
      'Menghitung orang atau kendaraan yang tetap berada di area ini setidaknya selama Waktu Tinggal yang ditentukan.\\n\\nWaktu Tinggal bawaan adalah 15 detik dan dapat diubah di Pengaturan.';

  @override
  String get telemetry_error_connection_refused =>
      'Tidak dapat terhubung ke server. Periksa alamat server dan pastikan server aktif, lalu coba lagi.';

  @override
  String get telemetry_error_connection_reset =>
      'Koneksi telah direset. Periksa koneksi internet Anda dan coba lagi.';

  @override
  String get telemetry_error_connection_timeout =>
      'Koneksi memerlukan waktu terlalu lama untuk merespons. Periksa koneksi internet Anda dan coba lagi.';

  @override
  String get telemetry_error_database_error => 'Gagal menulis ke database.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'Alamat server tidak ditemukan. Periksa koneksi internet atau URL server Anda.';

  @override
  String get telemetry_error_http_error_status =>
      'Server menolak permintaan tersebut. Silakan coba lagi nanti.';

  @override
  String get telemetry_error_http_unknown_error =>
      'Terjadi kesalahan tak terduga saat berkomunikasi dengan server.';

  @override
  String get telemetry_error_invalid_url =>
      'Alamat server tidak valid. Periksa pengaturan Anda.';

  @override
  String get telemetry_error_network_error =>
      'Terjadi kesalahan jaringan. Periksa koneksi internet Anda dan coba lagi.';

  @override
  String get telemetry_error_socket_error =>
      'Terjadi masalah koneksi jaringan. Periksa koneksi internet Anda.';

  @override
  String get telemetry_error_transport_exception =>
      'Data tidak dapat dikirim. Periksa koneksi dan pengaturan server data, lalu coba lagi.';

  @override
  String get telemetry_error_unknown_error => 'Terjadi kesalahan tak terduga.';

  @override
  String get terms => 'Syarat Layanan';

  @override
  String get traffic_period_custom_day => 'Hari Pilihan';

  @override
  String get traffic_period_last_month => 'Rata-rata bulan lalu';

  @override
  String get traffic_period_last_week => 'Hari yang sama minggu lalu';

  @override
  String get traffic_period_last_year => 'Rata-rata tahun lalu';

  @override
  String get traffic_period_live_today => 'Hari Ini Langsung';

  @override
  String get traffic_period_today => 'Hari ini';

  @override
  String get traffic_period_yesterday => 'Kemarin';

  @override
  String get upload_screen_attempt_time => 'Waktu percobaan:';

  @override
  String get upload_screen_error => 'Kesalahan:';

  @override
  String get upload_screen_failed => 'Gagal';

  @override
  String get upload_screen_load_error => 'Gagal memuat log unggahan.';

  @override
  String get upload_screen_log_not_exists =>
      'Log unggahan tidak lagi tersedia.';

  @override
  String get upload_screen_next => 'Unggahan berikutnya ...';

  @override
  String get upload_screen_next_upload_prefix => 'Unggahan berikutnya ';

  @override
  String get upload_screen_no_data_server =>
      'Silakan atur Server Data terlebih dahulu.';

  @override
  String get upload_screen_no_logs => 'Belum ada unggahan.';

  @override
  String get upload_screen_payload_count => 'Jumlah pengamatan';

  @override
  String get upload_screen_payload_count_label => 'Jumlah pengamatan:';

  @override
  String get upload_screen_payload_size => 'Ukuran data:';

  @override
  String get upload_screen_result => 'Hasil:';

  @override
  String get upload_screen_retry => 'Jumlah percobaan ulang:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => 'Berhasil';

  @override
  String get upload_screen_today => 'Hari Ini';

  @override
  String get upload_screen_upload_now => 'Unggah sekarang';

  @override
  String get upload_screen_upload_success => 'Berhasil diunggah.';

  @override
  String get upload_screen_uploading => 'Mengunggah...';

  @override
  String get upload_screen_yesterday => 'Kemarin';

  @override
  String get uploads_screen_subtitle =>
      'Pengamatan dapat diunggah dan dicoba ulang selama 7 hari.';

  @override
  String get uploads_screen_title => 'Unggahan';

  @override
  String get url_screen_invalid_rtsp_error =>
      'URL RTSP harus menyertakan nama host.';

  @override
  String get url_screen_invalid_url_error =>
      'Masukkan URL yang valid dengan skema yang didukung.';

  @override
  String get url_screen_subtitle => 'Silakan masukkan URL siaran langsung';

  @override
  String get url_screen_title => 'URL siaran langsung';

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
  String get video_sources_file => 'File';

  @override
  String get video_sources_front_camera => 'Kamera depan';

  @override
  String get video_sources_live_stream => 'URL siaran langsung';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'Perlu memberikan izin kamera untuk menggunakan kamera';

  @override
  String get video_sources_screen_camera_not_found_title =>
      'Kamera tidak ditemukan';

  @override
  String get video_sources_screen_import_error => 'Gagal mengimpor file video.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'Buka pengaturan dan izinkan akses foto untuk aplikasi ini.';

  @override
  String get video_sources_screen_select_camera =>
      'Ketuk untuk memilih kamera ini';

  @override
  String get video_sources_screen_select_file => 'Ketuk untuk memilih file';

  @override
  String get video_sources_screen_select_live =>
      'Ketuk untuk mengatur URL siaran langsung';

  @override
  String get video_sources_webcam => 'Webcam';
}
