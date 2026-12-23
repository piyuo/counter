// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class LocalizationFa extends Localization {
  LocalizationFa([String locale = 'fa']) : super(locale);

  @override
  String get about_screen_app_version => 'نسخه برنامه';

  @override
  String get about_screen_email_us => 'ایمیل به ما';

  @override
  String get about_screen_platform => 'پلتفرم';

  @override
  String get appear => 'ظهور';

  @override
  String get appear_help =>
      'تعداد افراد یا وسایل نقلیه‌ای را که اولین موقعیت شناسایی‌شده آن‌ها داخل این ناحیه بوده است محاسبه می‌کند.\\n\\nبرای درک محل شروع ردیابی مفید است.\\n\\n(عمدتاً برای کاربران پیشرفته)';

  @override
  String get business_periods_screen_add => 'افزودن دوره';

  @override
  String get business_periods_screen_delete_confirm => 'این دوره کاری حذف شود؟';

  @override
  String get business_periods_screen_empty => 'هنوز دوره کاری‌ای وجود ندارد';

  @override
  String get business_periods_screen_end_time => 'زمان پایان';

  @override
  String get business_periods_screen_invalid_range =>
      'زمان پایان باید بعد از زمان شروع باشد';

  @override
  String get business_periods_screen_name => 'نام';

  @override
  String get business_periods_screen_start_time => 'زمان شروع';

  @override
  String get business_periods_screen_title => 'دوره‌های کاری';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter از دوربین و هوش مصنوعی روی دستگاه برای شمارش افراد استفاده می‌کند. ابتدا مطمئن شویم دستگاه شما سازگار است.';

  @override
  String get camera_test_screen_instruction =>
      'دوربین را به سمت افراد بگیرید. برنامه دور هر فردی که تشخیص دهد کادر می‌کشد.';

  @override
  String get camera_test_screen_next => 'برای ادامه روی «بعدی» بزنید.';

  @override
  String get camera_test_screen_start =>
      'روی «شروع» بزنید. اگر از شما خواسته شد، دسترسی به دوربین را مجاز کنید.';

  @override
  String get camera_test_screen_test_failed => 'آزمایش ناموفق بود!';

  @override
  String get camera_test_screen_test_passed => 'آزمایش با موفقیت انجام شد!';

  @override
  String get camera_test_screen_title => 'آزمایش دوربین هوش مصنوعی';

  @override
  String get camera_test_screen_wait =>
      'در انتظار شناسایی افراد توسط هوش مصنوعی…';

  @override
  String get cta_screen_custom => 'استفاده از سرور خود';

  @override
  String get cta_screen_custom_destination => 'سرور خودتان';

  @override
  String get cta_screen_custom_destination_help =>
      'داده‌ها را به سرور خودتان بفرستید.';

  @override
  String get cta_screen_custom_help =>
      'داده‌های تردد را مستقیماً به بک‌اند یا پایگاه داده خود ارسال کنید.';

  @override
  String get cta_screen_destination_intro =>
      'محل ذخیره داده‌های تردد خود را انتخاب کنید。';

  @override
  String get cta_screen_footer =>
      'با ادامه، شما با شرایط استفاده، سیاست حفظ حریم خصوصی و توافق‌نامه پردازش داده‌ها موافقت می‌کنید.';

  @override
  String get cta_screen_invitation => 'استفاده از کد دعوت';

  @override
  String get cta_screen_invitation_help =>
      'با استفاده از دعوت‌نامه مدیر، به یک سازمان موجود بپیوندید.';

  @override
  String get cta_screen_local => 'فقط روی این دستگاه';

  @override
  String get cta_screen_local_destination_help =>
      'همه داده‌های تردد را در این دستگاه نگه دارید。';

  @override
  String get cta_screen_local_help =>
      'داده‌های تردد را فقط روی این دستگاه ذخیره کنید. هیچ داده‌ای بارگذاری نمی‌شود.';

  @override
  String get cta_screen_piyuo => 'استفاده از Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help =>
      'داده‌های تردد را در Piyuo Cloud همراه با داشبوردها و تحلیل‌های کسب‌وکار ذخیره کنید.';

  @override
  String get cta_screen_premium => 'پریمیوم';

  @override
  String get cta_screen_settings_reminder =>
      'هر زمان می‌توانید این مورد را در تنظیمات تغییر دهید。';

  @override
  String get cta_screen_title =>
      'Piyuo Counter هر ۵ دقیقه آمار ناشناس تردد ایجاد می‌کند.\\nانتخاب کنید چگونه داده‌های خود را ذخیره کرده و به آن‌ها دسترسی داشته باشید.';

  @override
  String get current_occupancy => 'تعداد فعلی';

  @override
  String get current_occupancy_help =>
      'تعداد فعلی افراد یا وسایل نقلیه در این ناحیه را نشان می‌دهد.\\n\\nاین عدد به‌صورت لحظه‌ای به‌روزرسانی می‌شود و برای بررسی مطابقت تشخیص هوش مصنوعی با آنچه روی صفحه می‌بینید مفید است. این مقدار در داده‌های تله‌متری ارسالی قرار نمی‌گیرد.';

  @override
  String get custom_server_screen_bearer_saving_action => 'در حال ذخیره...';

  @override
  String get custom_server_screen_server_url_label => 'آدرس سرور';

  @override
  String get detection_screen_confidence => 'آستانه اطمینان';

  @override
  String get detection_screen_confidence_dialog =>
      'مشخص می‌کند هوش مصنوعی قبل از شمارش یک فرد یا خودرو چقدر باید مطمئن باشد.\\nمقادیر پایین‌تر\\n• اشیای بیشتری را شناسایی می‌کند\\n• برای اشیای دور یا نیمه‌پنهان بهتر است\\n• ممکن است تشخیص‌های اشتباه را افزایش دهد\\nمقادیر بالاتر\\n• فقط تشخیص‌های با اطمینان بالا را می‌شمارد\\n• تشخیص‌های اشتباه را کاهش می‌دهد\\n• ممکن است اشیای کوچک یا دشوار را از دست بدهد\\nاگر برنامه افراد یا خودروها را تشخیص نمی‌دهد، مقدار پایین‌تری استفاده کنید.\\nاگر برنامه سایه، انعکاس یا اشیای اشتباه دیگر را می‌شمارد، مقدار بالاتری استفاده کنید.';

  @override
  String get detection_screen_confidence_help =>
      'حداقل اطمینان مورد نیاز برای تشخیص یک شیء.';

  @override
  String get detection_screen_confidence_max_label => 'سخت‌گیر';

  @override
  String get detection_screen_confidence_min_label => 'آسان‌گیر';

  @override
  String get detection_screen_disappear => 'مهلت ناپدید شدن';

  @override
  String get detection_screen_disappear_dialog =>
      'مشخص می‌کند هوش مصنوعی چه مدت صبر می‌کند قبل از اینکه یک شیء را پس از عدم شناسایی، ناپدید علامت‌گذاری کند.\\nمقادیر کوتاه‌تر\\n• اشیا را سریع‌تر ناپدید علامت می‌زند\\n• برای ترافیک سریع بهتر است\\n• ممکن است اشیای موقتاً پنهان را به اشتباه ناپدید علامت بزند\\nمقادیر طولانی‌تر\\n• قبل از علامت‌گذاری ناپدید، بیشتر صبر می‌کند\\n• زمانی که اشیا کوتاه‌مدت مسدود یا از دست می‌روند بهتر است\\n• رویدادهای ناپدید شدن را به تأخیر می‌اندازد';

  @override
  String get detection_screen_disappear_help =>
      'مدت زمانی که هوش مصنوعی پس از توقف تشخیص، پیش از علامت‌گذاری شیء به‌عنوان ناپدیدشده صبر می‌کند.';

  @override
  String get detection_screen_disappear_max_label => 'کند';

  @override
  String get detection_screen_disappear_min_label => 'سریع';

  @override
  String get detection_screen_memory_dialog =>
      'مشخص می‌کند هوش مصنوعی چه مدت یک شیء را پس از ناپدید شدن به خاطر می‌سپارد.\\nاگر افراد یا خودروها اغلب پشت اشیای دیگر پنهان می‌شوند، این مقدار را افزایش دهید.\\nاگر اشیا پس از ترک صحنه به‌اشتباه به هم متصل می‌شوند، این مقدار را کاهش دهید.';

  @override
  String get detection_screen_min_presence => 'حداقل زمان حضور';

  @override
  String get detection_screen_min_presence_help =>
      'یک شیء باید مدتی قابل مشاهده باشد تا شمارش شود. مقادیر بیشتر به کاهش تشخیص‌های اشتباه کوتاه‌مدت کمک می‌کنند.';

  @override
  String get detection_screen_min_presence_max_label => 'ایمن‌تر';

  @override
  String get detection_screen_min_presence_min_label => 'سریع‌تر';

  @override
  String get detection_screen_minimum_visible =>
      'اشیا باید به این مدت قابل مشاهده باقی بمانند تا شمارش شوند.\\nاین مقدار را افزایش دهید تا تشخیص‌های اشتباه کوتاه نادیده گرفته شوند.\\nاین مقدار را کاهش دهید اگر افراد یا خودروهای سریع‌الحرکت از دست می‌روند.';

  @override
  String get detection_screen_new_track => 'آستانه شروع ردیابی';

  @override
  String get detection_screen_new_track_help =>
      'حداقل اطمینان برای شروع ردیابی یک شیء جدید. مقادیر کمتر ممکن است ردیابی‌های تکراری ایجاد کنند.';

  @override
  String get detection_screen_new_track_max_label => 'محافظه‌کارانه';

  @override
  String get detection_screen_new_track_min_label => 'تهاجمی';

  @override
  String get detection_screen_reset => 'بازنشانی';

  @override
  String get detection_screen_reset_content =>
      'آیا مطمئن هستید که می‌خواهید تنظیمات تشخیص را بازنشانی کنید؟';

  @override
  String get detection_screen_show_track_id => 'نمایش شناسه تتبع';

  @override
  String get detection_screen_show_track_id_help =>
      'برای نمایش شناسه‌های تتبع منحصر به‌فرد برای هر کائنی که تتبع می‌شود، این گزینه را فعال کنید.';

  @override
  String get detection_screen_stagnant => 'آستانه ماندگاری';

  @override
  String get detection_screen_stagnant_help =>
      'حداقل زمانی که یک شیء باید در ناحیه بماند تا در شمارش ماندگاری لحاظ شود.';

  @override
  String get detection_screen_stagnant_max_label => 'با تأخیر';

  @override
  String get detection_screen_stagnant_min_label => 'فوری';

  @override
  String get detection_screen_stagnant_threshold =>
      'مشخص می‌کند یک شیء چه زمانی در شمارش «توقف» مؤثر است.\\nمقادیر کوتاه‌تر\\n• توقف را فوراً می‌شمارد\\n• برای تحلیل سریع بهتر است\\nمقادیر طولانی‌تر\\n• عبور کوتاه‌مدت را نادیده می‌گیرد\\n• برای اندازه‌گیری اشغال بهتر است';

  @override
  String get detection_screen_subtitle =>
      'نحوه تشخیص و دنبال کردن اشیا توسط هوش مصنوعی را تنظیم کنید';

  @override
  String get detection_screen_title => 'ردیابی و شمارش';

  @override
  String get detection_screen_track_dialog =>
      'مشخص می‌کند یک شیء تازه‌شناسایی‌شده چه زمانی به یک مسیر جدید تبدیل می‌شود.\\nمقادیر پایین‌تر\\n• ردیابی زودتر شروع می‌شود\\n• برای اشیای سریع‌الحرکت بهتر است\\n• ممکن است مسیرهای تکراری ایجاد کند\\nمقادیر بالاتر\\n• قبل از ایجاد مسیر جدید به شواهد قوی‌تری نیاز دارد\\n• مسیرهای تکراری را کاهش می‌دهد\\n• ممکن است ردیابی اشیای جدید را به تأخیر بیندازد';

  @override
  String get detection_screen_track_memory => 'حافظه ردیابی';

  @override
  String get detection_screen_track_memory_help =>
      'مدت زمانی که پس از گم شدن موقت، ردیابی یک شیء ادامه پیدا می‌کند. مقادیر بیشتر به بازیابی پس از پوشانده شدن کوتاه کمک می‌کنند.';

  @override
  String get detection_screen_track_memory_max_label => 'طولانی';

  @override
  String get detection_screen_track_memory_min_label => 'کوتاه';

  @override
  String get detection_type_people => 'افراد';

  @override
  String get detection_type_people_help => 'شمارش افراد با تشخیص عابران پیاده';

  @override
  String get detection_type_screen_subtitle => 'انتخاب کنید چه چیزی شمارش شود';

  @override
  String get detection_type_vehicle => 'وسیله نقلیه';

  @override
  String get detection_type_vehicle_help => 'شمارش خودروها و سایر وسایل نقلیه';

  @override
  String get detection_type_vehicles => 'وسایل نقلیه';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter از دوربین شما برای تشخیص عابران پیاده و وسایل نقلیه به‌صورت لحظه‌ای استفاده می‌کند. این دستگاه دوربین در دسترس ندارد.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'این برنامه را روی گوشی خود باز کنید';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'یک گوشی هوشمند یا تبلت با دوربین';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'دستگاه iOS یا Android توصیه می‌شود';

  @override
  String get device_not_supported_screen_requirements_title =>
      'آنچه نیاز دارید';

  @override
  String get device_not_supported_screen_title => 'دوربین یافت نشد';

  @override
  String get disappear => 'ناپدید شدن';

  @override
  String get disappear_help =>
      'تعداد افراد یا وسایل نقلیه‌ای را که آخرین موقعیت شناسایی‌شده آن‌ها داخل این ناحیه بوده است محاسبه می‌کند.\\n\\nاگر فرد یا وسیله نقلیه تا پایان زمان ناپدید شدن تنظیم‌شده دیگر شناسایی نشود، ردیابی پایان می‌یابد.\\n\\n(عمدتاً برای کاربران پیشرفته)';

  @override
  String get dpa => 'توافق‌نامه پردازش داده‌ها';

  @override
  String durationDaysShort(Object value) {
    return '$valueر';
  }

  @override
  String durationHoursShort(Object value) {
    return '$valueس';
  }

  @override
  String durationMinutesShort(Object value) {
    return '$valueد';
  }

  @override
  String durationSecondsShort(Object value) {
    return '$valueث';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first $second';
  }

  @override
  String get dwell_time_max => 'طولانی‌ترین اقامت پایان‌یافته';

  @override
  String get dwell_time_max_help =>
      'بیشترین مدت زمانی را که یک فرد یا وسیله نقلیه در این ناحیه طی پنجره شمارش فعلی مانده است نشان می‌دهد.\\n\\nبرای شناسایی توقف‌ها یا بازدیدهای غیرعادی طولانی مفید است.\\n\\nفقط مدت‌های ماندن پایان‌یافته محاسبه می‌شوند؛ موارد در حال انجام لحاظ نمی‌شوند.';

  @override
  String get dwell_time_mean => 'میانگین مدت اقامت‌های پایان‌یافته';

  @override
  String get dwell_time_mean_help =>
      'میانگین مدت زمانی را که افراد یا وسایل نقلیه در این ناحیه مانده‌اند نشان می‌دهد.\\n\\nمیانگین زمان بیشتر ممکن است نشان دهد که مشتریان زمان بیشتری را در این ناحیه سپری می‌کنند.\\n\\nفقط مدت‌های ماندن پایان‌یافته محاسبه می‌شوند؛ موارد در حال انجام لحاظ نمی‌شوند.';

  @override
  String get entry => 'ورودها';

  @override
  String get entry_help =>
      'تعداد افراد یا وسایل نقلیه‌ای را که در طول پنجره شمارش فعلی وارد این ناحیه شده‌اند محاسبه می‌کند.\\n\\nورود زمانی شمارش می‌شود که یک فرد یا وسیله نقلیه از خارج ناحیه به داخل آن حرکت کند.';

  @override
  String get exit => 'خروج‌ها';

  @override
  String get exit_help =>
      'تعداد افراد یا وسایل نقلیه‌ای را که در طول پنجره شمارش فعلی از این ناحیه خارج شده‌اند محاسبه می‌کند.\\n\\nخروج زمانی شمارش می‌شود که یک فرد یا وسیله نقلیه از داخل ناحیه به خارج آن حرکت کند.';

  @override
  String get export_observations_action => 'صدور';

  @override
  String get export_observations_empty =>
      'هیچ مشاهده‌ای در این بازهٔ زمانی یافت نشد.';

  @override
  String get export_observations_failed =>
      'داده‌های مشاهده صادر نشدند. دوباره تلاش کنید.';

  @override
  String get export_observations_format => 'قالب';

  @override
  String get export_observations_from => 'از';

  @override
  String get export_observations_subtitle =>
      'داده‌های خام تردد را برای تحلیل در ابزارهای دیگر، تهیهٔ گزارش‌های سفارشی یا استفاده با ابزارهای هوش مصنوعی صادر کنید.';

  @override
  String get export_observations_title => 'صدور داده‌های مشاهده';

  @override
  String get export_observations_to => 'تا';

  @override
  String get insight_average_short => 'میانگین';

  @override
  String insight_based_on_min(Object min) {
    return 'بر اساس $min دقیقه · ممکن است تغییر کند';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return 'بر اساس $sec ثانیه · ممکن است تغییر کند';
  }

  @override
  String get insight_chart_dwell_unit => 'میانگین مدت در هر ۵ دقیقه';

  @override
  String get insight_chart_event_unit => 'رویداد در هر ۵ دقیقه';

  @override
  String get insight_chart_hourly_breakdown => 'نمای کلی ساعتی';

  @override
  String get insight_chart_hourly_info =>
      'مقادیر ثبت‌شده برای هر ساعت کامل را نشان می‌دهد. ساعت جاری که هنوز کامل نشده نمایش داده نمی‌شود.';

  @override
  String get insight_chart_info_description =>
      'تغییرات این شاخص را در طول روز با ساعت ۲۴ ساعته نشان می‌دهد. هر نقطه ساعت گذشته را فقط بر اساس داده‌های موجود همان روز خلاصه می‌کند.';

  @override
  String get insight_chart_info_title => 'درباره این نمودار';

  @override
  String get insight_chart_info_units =>
      'در نرخ‌های تردد ‎/hr یعنی در ساعت و k یعنی هزار. برای مثال 1.5k/hr یعنی ۱۵۰۰ در ساعت.';

  @override
  String get insight_chart_live_rate => 'زنده';

  @override
  String get insight_chart_occupancy_unit => 'میانگین اشیا در هر ۵ دقیقه';

  @override
  String get insight_compare_with => 'مقایسه با';

  @override
  String insight_comparison_period(Object period) {
    return 'در مقایسه با $period';
  }

  @override
  String get insight_comparison_unavailable => 'مقایسه در دسترس نیست';

  @override
  String get insight_counting_paused => 'شمارش موقتاً متوقف شده';

  @override
  String get insight_counting_paused_last_recorded =>
      'شمارش متوقف شده · آخرین مقدار ثبت‌شده';

  @override
  String get insight_dashboard_title => 'تحلیل تردد';

  @override
  String get insight_error => 'بارگذاری داده‌ها ممکن نیست';

  @override
  String get insight_hourly_rate => 'نرخ ساعتی';

  @override
  String get insight_objects_unit => 'اشیا';

  @override
  String get insight_past_hour_label => 'یک ساعت گذشته';

  @override
  String get insight_peak => 'اوج';

  @override
  String get insight_per_hour => '/ساعت';

  @override
  String get insight_period_breakfast => 'صبحانه';

  @override
  String get insight_period_dinner => 'شام';

  @override
  String get insight_period_in_progress => 'در حال انجام';

  @override
  String get insight_period_lunch => 'ناهار';

  @override
  String insight_today_chart(Object metric) {
    return 'امروز: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'افزودن ناحیه';

  @override
  String get interest_areas_screen_add_area_tip => 'افزودن ناحیه جدید';

  @override
  String get interest_areas_screen_add_point => 'افزودن نقطه';

  @override
  String get interest_areas_screen_add_point_tip => 'افزودن نقطه به ناحیه';

  @override
  String get interest_areas_screen_help =>
      'حداکثر ۲ ناحیه مورد علاقه برای ردیابی فعالیت، مانند عبور، ورود و خروج، رسم کنید.';

  @override
  String get interest_areas_screen_remove_area => 'حذف ناحیه';

  @override
  String get interest_areas_screen_remove_area_tip => 'حذف ناحیه انتخاب‌شده';

  @override
  String get interest_areas_screen_remove_point => 'حذف نقطه';

  @override
  String get interest_areas_screen_remove_point_tip => 'حذف نقطه انتخاب‌شده';

  @override
  String get interest_areas_screen_reset => 'بازنشانی';

  @override
  String get interest_areas_screen_reset_confirm =>
      'آیا مطمئن هستید که می‌خواهید همه نواحی مورد علاقه را حذف کنید؟';

  @override
  String get interest_areas_screen_reset_tip =>
      'حذف همه مناطق مورد علاقه موجود';

  @override
  String get language_screen_language => 'زبان';

  @override
  String get language_screen_subtitle =>
      'زبان مورد استفاده در برنامه را انتخاب کنید.';

  @override
  String get local_only_screen_body =>
      'حالت «فقط دستگاه محلی» به شما امکان می‌دهد تشخیص و ردیابی دوربین با هوش مصنوعی را بدون آپلود هیچ داده‌ای امتحان کنید. همه آمار تردد افراد فقط روی همین دستگاه پردازش می‌شود، مناسب برای آزمایش قبل از اتصال به سرور.';

  @override
  String get local_only_screen_use_action => 'فقط از دستگاه محلی استفاده کنید';

  @override
  String get local_screen_text =>
      'Piyuo Counter به‌طور کامل روی این دستگاه اجرا می‌شود.\\nآمار تردد فقط روی این دستگاه ذخیره می‌شود و بارگذاری نخواهد شد.\\nبعداً می‌توانید از بخش تنظیمات به Piyuo Cloud یا سرور خود متصل شوید.';

  @override
  String get main_screen_about => 'درباره';

  @override
  String get main_screen_interest_area_empty => 'افزودن';

  @override
  String get main_screen_interest_areas => 'ناحیه‌ها';

  @override
  String get main_screen_latest_upload => 'آخرین بارگذاری';

  @override
  String get main_screen_server_none =>
      'داده‌ها فقط روی این دستگاه ذخیره می‌شوند';

  @override
  String get main_screen_server_personal =>
      'داده‌ها هر ساعت در این آدرس بارگذاری می‌شوند:';

  @override
  String get main_screen_settings => 'تنظیمات';

  @override
  String get main_screen_target => 'مورد';

  @override
  String get main_screen_upload_logs => 'بارگذاری گزارش‌ها';

  @override
  String get main_screen_video_sources => 'منبع ویدیو';

  @override
  String get metric_events => 'رویدادها';

  @override
  String get metric_live => 'زنده';

  @override
  String get metric_show_less => 'نمایش کمتر';

  @override
  String get metric_show_more => 'نمایش بیشتر';

  @override
  String get metric_statistics => 'آمار';

  @override
  String get metrics_counting_all => 'همه';

  @override
  String get metrics_counting_done => 'تکمیل‌شده';

  @override
  String get metrics_counting_in_progress => 'در حال انجام';

  @override
  String get metrics_counting_missing => 'مفقود';

  @override
  String get metrics_counting_window => 'آمار برای هر بازه ۵ دقیقه‌ای';

  @override
  String get observation_screen_count => 'تعداد';

  @override
  String get observation_screen_no_data => 'داده‌ای وجود ندارد';

  @override
  String get observation_screen_no_observations => 'هیچ مشاهده‌ای وجود ندارد';

  @override
  String get observation_screen_observed => 'مشاهده‌شده';

  @override
  String get observation_screen_observed_count => 'تعداد مشاهده‌شده';

  @override
  String get observation_screen_observed_time => 'زمان مشاهده';

  @override
  String get observation_screen_rate_calculation =>
      'تعداد مشاهده‌شده ÷ ثانیه‌های مشاهده‌شده × ثانیه در هر ساعت';

  @override
  String get observation_screen_subtotal => 'جمع فرعی';

  @override
  String get observation_screen_time => 'زمان';

  @override
  String get observation_screen_total => 'مجموع';

  @override
  String get observation_status_interrupted => 'مختل شده';

  @override
  String get observation_status_interrupted_description =>
      'تصویر دوربین قطع شده است. شمارش ممکن است به‌طور خودکار از سر گرفته شود.';

  @override
  String get observation_status_live => 'فعال';

  @override
  String get observation_status_live_description =>
      'دوربین فعال است و شمارش در حال انجام است.';

  @override
  String get observation_status_stopped => 'متوقف';

  @override
  String get observation_status_stopped_description => 'شمارش متوقف شده است.';

  @override
  String get occupancy => 'تعداد فعلی';

  @override
  String get occupancy_max => 'حداکثر تعداد';

  @override
  String get occupancy_max_help =>
      'بیشترین تعداد افراد یا وسایل نقلیه موجود در این ناحیه را به‌طور هم‌زمان در طول پنجره شمارش فعلی نشان می‌دهد.\\n\\nبرای شناسایی اوج شلوغی یا ترافیک مفید است.';

  @override
  String get occupancy_mean => 'میانگین تعداد';

  @override
  String get occupancy_mean_help =>
      'میانگین تعداد افراد یا وسایل نقلیه در این ناحیه را در طول پنجره شمارش فعلی نشان می‌دهد.\\n\\nاین مقدار نشان می‌دهد که این ناحیه در طول کل پنجره شمارش چقدر شلوغ بوده است.';

  @override
  String get onboarding_back_action => 'بازگشت';

  @override
  String get onboarding_cta_no_server =>
      'ترجیح می‌دهید داده‌ای بارگذاری نکنید؟';

  @override
  String get onboarding_cta_title => 'داده‌های شما به کجا ارسال شوند؟';

  @override
  String get onboarding_free_no_account =>
      'رایگان است. نیازی به حساب کاربری نیست.';

  @override
  String get onboarding_intro_text1 =>
      'تردد افراد و وسایل نقلیه را در یک نگاه درک کنید.\\nنرخ تردد ساعتی را ببینید، زمان‌های شلوغ را پیدا کنید و الگوها را در گذر زمان مقایسه کنید.';

  @override
  String get onboarding_intro_text2 =>
      'جریان عبوری و ماندن، ورود و خروج، تعداد افراد حاضر و مدت حضورشان را هم‌زمان اندازه بگیرید.';

  @override
  String get onboarding_intro_text3 =>
      'فقط دوربین را به سمت موردنظر بگیرید و شمارش را شروع کنید.\\nهوش مصنوعی افراد و وسایل نقلیه را به‌طور خودکار و در لحظه مستقیماً روی دستگاه شما شناسایی و دنبال می‌کند.';

  @override
  String get onboarding_intro_text4 =>
      'برای تحلیل دقیق‌تر، با قابلیت ارسال داده آمار تردد را به‌طور خودکار با Piyuo Cloud یا سرور خودتان به اشتراک بگذارید.\\nفقط آمار ناشناس به اشتراک گذاشته می‌شود. ویدیوها و تصاویر شما هرگز از دستگاه خارج نمی‌شوند.';

  @override
  String get onboarding_intro_title1 => 'بینش لحظه‌ای از تردد';

  @override
  String get onboarding_intro_title2 => 'فراتر از شمارش';

  @override
  String get onboarding_intro_title3 => 'با هوش مصنوعی روی دستگاه';

  @override
  String get onboarding_intro_title4 => 'فراتر از دستگاه شما';

  @override
  String get onboarding_next_action => 'بعدی';

  @override
  String get onboarding_skip_action => 'رد کردن معرفی';

  @override
  String get onboarding_start_action => 'شروع';

  @override
  String get pass_by => 'جریان عبوری';

  @override
  String get pass_by_help =>
      'تعداد افراد یا وسایل نقلیه‌ای را که در طول پنجره شمارش فعلی از این ناحیه عبور کرده‌اند محاسبه می‌کند.\\n\\nهر فرد یا وسیله نقلیه برای هر بار عبور از ناحیه فقط یک بار شمارش می‌شود.';

  @override
  String get payloads_screen_area => 'ناحیه';

  @override
  String get payloads_screen_confidence => 'اطمینان';

  @override
  String get payloads_screen_coverage => 'پوشش';

  @override
  String get payloads_screen_delivered => 'تحویل شد';

  @override
  String get payloads_screen_dwell_time_group => 'مدت ماندگاری';

  @override
  String get payloads_screen_failed_load => 'بارگیری مشاهده‌های اخیر ممکن نبود';

  @override
  String get payloads_screen_footer_period => 'مشاهده ۵ دقیقه‌ای';

  @override
  String get payloads_screen_frame_processed => 'فریم‌های پردازش‌شده';

  @override
  String get payloads_screen_hour_not_exists => 'این ساعت دیگر وجود ندارد.';

  @override
  String get payloads_screen_missing_time => 'زمان از دست‌رفته';

  @override
  String get payloads_screen_no_payloads => 'هنوز مشاهده‌ای وجود ندارد.';

  @override
  String get payloads_screen_observation_quality => 'کیفیت مشاهده';

  @override
  String get payloads_screen_occupancy_group => 'اشغال';

  @override
  String get payloads_screen_payload_not_exists =>
      'این مشاهده دیگر وجود ندارد.';

  @override
  String get payloads_screen_pending => 'در انتظار بارگذاری';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count در انتظار بارگذاری';
  }

  @override
  String get payloads_screen_process_fps => 'FPS پردازش';

  @override
  String get payloads_screen_report_title => 'گزارش مشاهده تردد';

  @override
  String get payloads_screen_resend => 'ارسال مجدد';

  @override
  String get payloads_screen_select_first =>
      'ابتدا دست‌کم یک مشاهده را انتخاب کنید.';

  @override
  String get payloads_screen_traffic_group => 'تردد';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count بارگذاری شده';
  }

  @override
  String get personal_custom_screen_api_documentation_action => 'مستندات API';

  @override
  String get personal_custom_screen_build_server =>
      'برای راه‌اندازی سرور خود به کمک نیاز دارید؟\\nمستندات API و نمونه‌های سرور ما را ببینید.';

  @override
  String get personal_custom_screen_help_action => 'باز کردن مستندات API';

  @override
  String get personal_custom_screen_reset_action => 'شروع دوباره';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'مشکلی نیست. Piyuo Counter همچنان برای ارسال داده‌های شما تلاش می‌کند.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'سرور هنوز آماده نیست؟';

  @override
  String get personal_custom_screen_url_description =>
      'داده‌های تردد به این نشانی ارسال می‌شوند.';

  @override
  String get personal_custom_success_screen_help =>
      'برای شروع شمارش، روی Start در پایین بزنید.';

  @override
  String get personal_custom_success_screen_help1 =>
      'آمار تردد هر ساعت به‌صورت خودکار بارگذاری می‌شود.\\nهمچنین می‌توانید از صفحه گزارش‌های بارگذاری آن‌ها را دستی ارسال کنید.';

  @override
  String get personal_custom_success_screen_help2 =>
      'سرور شما هنوز لازم نیست آنلاین باشد.\\nهمین حالا شمارش را شروع کنید. بعداً می‌توانید ساخت و آزمایش سرور خود را کامل کنید. آمار تردد تا زمان بارگذاری موفق روی این دستگاه باقی می‌ماند.';

  @override
  String get personal_custom_success_screen_send_to =>
      'آمار ترافیک به این آدرس ارسال خواهد شد';

  @override
  String get personal_custom_success_screen_title => 'سرور شما آماده است';

  @override
  String get piyuo_server_screen_cloud_url_label => 'آدرس Piyuo Cloud شما';

  @override
  String get piyuo_server_screen_copy_action => 'کپی URL';

  @override
  String get piyuo_server_screen_copy_success => 'URL کپی شد';

  @override
  String get piyuo_server_screen_saving_action => 'در حال ذخیره...';

  @override
  String get piyuo_server_screen_start =>
      'برای شروع شمارش، روی \"Start\" در پایین بزنید.';

  @override
  String get piyuo_server_screen_url_help =>
      'داشبورد شخصی Piyuo Cloud شما در این نشانی آماده است.';

  @override
  String get piyuo_server_screen_url_remember =>
      'این نشانی را ذخیره کنید تا از دستگاه دیگری به داشبورد تردد خود دسترسی داشته باشید.';

  @override
  String get piyuo_server_screen_use_action => 'استفاده از Piyuo Cloud';

  @override
  String get privacy => 'سیاست حفظ حریم خصوصی';

  @override
  String get product_copyright => 'حق نشر © ۲۰۲۶';

  @override
  String get product_desc => 'شمارش افراد و وسایل نقلیه با هوش مصنوعی.';

  @override
  String get settings_screen_custom_subtitle =>
      'داده‌های تردد را مستقیماً به سرور یا پایگاه داده خود ارسال کنید.';

  @override
  String get settings_screen_custom_title => 'استفاده از سرور سفارشی';

  @override
  String get settings_screen_data_server_label => 'سرور داده';

  @override
  String get settings_screen_delete_upload_logs => 'حذف گزارش‌های بارگذاری';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'این کار فقط سابقه بارگذاری را برای همیشه حذف می‌کند. داده‌های تردد در صف باقی می‌مانند.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'گزارش‌های بارگذاری حذف شدند.';

  @override
  String get settings_screen_language_title => 'زبان';

  @override
  String get settings_screen_local_subtitle =>
      'داده‌های تردد را فقط روی این دستگاه ذخیره کنید. چیزی بارگذاری نمی‌شود.';

  @override
  String get settings_screen_local_title => 'فقط دستگاه محلی';

  @override
  String get settings_screen_misc_label => 'متفرقه';

  @override
  String get settings_screen_object_detection => 'چه چیزی شمارش شود؟';

  @override
  String get settings_screen_piyuo_subtitle =>
      'داده‌های تردد را در Piyuo Cloud ذخیره کنید و از داشبوردها و تحلیل‌های کسب‌وکار بهره ببرید.';

  @override
  String get settings_screen_piyuo_title => 'ابر Piyuo';

  @override
  String get settings_screen_reset_all_data_body =>
      'با این کار همه داده‌ها پاک می‌شوند و همه چیز از ابتدا شروع می‌شود. این عمل قابل بازگشت نیست.';

  @override
  String get settings_screen_reset_all_data_title =>
      'همه داده‌ها بازنشانی شوند؟';

  @override
  String get settings_screen_subscription_body =>
      'اشتراک و اطلاعات صورتحساب خود را مدیریت کنید';

  @override
  String get settings_screen_subscription_title => 'اشتراک';

  @override
  String get stagnant => 'ماندن';

  @override
  String get stagnant_help =>
      'تعداد افراد یا وسایل نقلیه‌ای را که حداقل به مدت زمان ماندگاری تنظیم‌شده در این ناحیه باقی مانده‌اند محاسبه می‌کند.\\n\\nزمان ماندگاری پیش‌فرض ۱۵ ثانیه است و در تنظیمات قابل تغییر است.';

  @override
  String get telemetry_error_connection_refused =>
      'اتصال به سرور برقرار نشد. نشانی سرور را بررسی کنید و مطمئن شوید که سرور آنلاین است، سپس دوباره تلاش کنید.';

  @override
  String get telemetry_error_connection_reset =>
      'اتصال بازنشانی شد. لطفاً اتصال اینترنت خود را بررسی کرده و دوباره تلاش کنید.';

  @override
  String get telemetry_error_connection_timeout =>
      'پاسخ‌دهی اتصال بیش از حد طول کشید. لطفاً اتصال اینترنت خود را بررسی کرده و دوباره تلاش کنید.';

  @override
  String get telemetry_error_database_error =>
      'نوشتن در پایگاه داده ناموفق بود.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'آدرس سرور یافت نشد. لطفاً اتصال اینترنت یا آدرس سرور را بررسی کنید.';

  @override
  String get telemetry_error_http_error_status =>
      'سرور درخواست را رد کرد. لطفاً بعداً دوباره تلاش کنید.';

  @override
  String get telemetry_error_http_unknown_error =>
      'هنگام ارتباط با سرور خطای غیرمنتظره‌ای رخ داد.';

  @override
  String get telemetry_error_invalid_url =>
      'آدرس سرور نامعتبر است. لطفاً تنظیمات خود را بررسی کنید.';

  @override
  String get telemetry_error_network_error =>
      'خطای شبکه رخ داد. لطفاً اتصال اینترنت خود را بررسی کرده و دوباره تلاش کنید.';

  @override
  String get telemetry_error_socket_error =>
      'مشکلی در اتصال شبکه رخ داد. لطفاً اتصال اینترنت خود را بررسی کنید.';

  @override
  String get telemetry_error_transport_exception =>
      'ارسال داده‌ها انجام نشد. اتصال شبکه و تنظیمات سرور داده را بررسی کنید، سپس دوباره تلاش کنید.';

  @override
  String get telemetry_error_unknown_error => 'خطای غیرمنتظره‌ای رخ داد.';

  @override
  String get terms => 'شرایط استفاده از خدمات';

  @override
  String get traffic_period_custom_day => 'روز دلخواه';

  @override
  String get traffic_period_last_month => 'میانگین ماه گذشته';

  @override
  String get traffic_period_last_week => 'همان روز در هفته گذشته';

  @override
  String get traffic_period_last_year => 'میانگین سال گذشته';

  @override
  String get traffic_period_live_today => 'امروز زنده';

  @override
  String get traffic_period_today => 'امروز';

  @override
  String get traffic_period_yesterday => 'دیروز';

  @override
  String get upload_screen_attempt_time => 'زمان تلاش:';

  @override
  String get upload_screen_error => 'خطا:';

  @override
  String get upload_screen_failed => 'ناموفق';

  @override
  String get upload_screen_load_error =>
      'بارگیری گزارش‌های بارگذاری ناموفق بود.';

  @override
  String get upload_screen_log_not_exists =>
      'گزارش بارگذاری دیگر در دسترس نیست.';

  @override
  String get upload_screen_next => 'بارگذاری بعدی در ...';

  @override
  String get upload_screen_next_upload_prefix => 'بارگذاری بعدی در ';

  @override
  String get upload_screen_no_data_server =>
      'لطفاً ابتدا سرور داده را تنظیم کنید.';

  @override
  String get upload_screen_no_logs => 'هنوز بارگذاری‌ای وجود ندارد.';

  @override
  String get upload_screen_payload_count => 'تعداد مشاهده‌ها';

  @override
  String get upload_screen_payload_count_label => 'تعداد مشاهده‌ها:';

  @override
  String get upload_screen_payload_size => 'حجم داده‌ها:';

  @override
  String get upload_screen_result => 'نتیجه:';

  @override
  String get upload_screen_retry => 'تعداد تلاش‌های مجدد:';

  @override
  String get upload_screen_size_kb => 'کیلوبایت';

  @override
  String get upload_screen_success => 'موفق';

  @override
  String get upload_screen_today => 'امروز';

  @override
  String get upload_screen_upload_now => 'اکنون بارگذاری کنید';

  @override
  String get upload_screen_upload_success => 'بارگذاری موفق بود.';

  @override
  String get upload_screen_uploading => 'در حال بارگذاری...';

  @override
  String get upload_screen_yesterday => 'دیروز';

  @override
  String get uploads_screen_subtitle =>
      'مشاهده‌ها تا ۷ روز برای بارگذاری و تلاش مجدد در دسترس هستند.';

  @override
  String get uploads_screen_title => 'بارگذاری‌ها';

  @override
  String get url_screen_invalid_rtsp_error =>
      'نشانی RTSP باید شامل نام میزبان باشد.';

  @override
  String get url_screen_invalid_url_error =>
      'یک نشانی اینترنتی معتبر با پروتکل پشتیبانی‌شده وارد کنید.';

  @override
  String get url_screen_subtitle => 'لطفاً آدرس پخش زنده را وارد کنید';

  @override
  String get url_screen_title => 'آدرس پخش زنده';

  @override
  String get url_screen_unsupported_scheme_error =>
      ' RTSP- und RTSPS-URLs unterstützt.';

  @override
  String get url_screen_url => 'آدرس';

  @override
  String get url_screen_url_empty_error =>
      'لطفاً نشانی اینترنتی پخش زنده را وارد کنید.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream یا rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => 'دوربین عقب';

  @override
  String get video_sources_camera => 'دوربین';

  @override
  String get video_sources_file => 'فایل';

  @override
  String get video_sources_front_camera => 'دوربین جلو';

  @override
  String get video_sources_live_stream => 'آدرس پخش زنده';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'برای استفاده از دوربین نیاز به مجوز دسترسی دارید';

  @override
  String get video_sources_screen_camera_not_found_title => 'دوربین پیدا نشد';

  @override
  String get video_sources_screen_import_error =>
      'وارد کردن فایل ویدیو انجام نشد.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'لطفاً به تنظیمات بروید و دسترسی به تصاویر را برای این برنامه مجاز کنید.';

  @override
  String get video_sources_screen_select_camera =>
      'برای انتخاب این دوربین ضربه بزنید';

  @override
  String get video_sources_screen_select_file => 'برای انتخاب فایل ضربه بزنید';

  @override
  String get video_sources_screen_select_live =>
      'برای تنظیم نشانی پخش زنده ضربه بزنید';

  @override
  String get video_sources_webcam => 'وب‌کم';
}
