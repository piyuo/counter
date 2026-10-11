// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class LocalizationAr extends Localization {
  LocalizationAr([String locale = 'ar']) : super(locale);

  @override
  String get about_screen_app_version => 'إصدار التطبيق';

  @override
  String get about_screen_email_us => 'راسلنا عبر البريد الإلكتروني';

  @override
  String get about_screen_platform => 'المنصة';

  @override
  String get appear => 'ظهور';

  @override
  String get appear_help =>
      'يحسب عدد الأشخاص أو المركبات التي كان أول موضع تم اكتشافه لها داخل هذه المنطقة.\\n\\nيفيد في فهم مكان بدء التتبع.\\n\\n(مخصص بشكل أساسي للمستخدمين المتقدمين)';

  @override
  String get business_periods_screen_add => 'إضافة فترة';

  @override
  String get business_periods_screen_delete_confirm =>
      'هل تريد حذف فترة العمل هذه؟';

  @override
  String get business_periods_screen_empty => 'لا توجد فترات عمل بعد';

  @override
  String get business_periods_screen_end_time => 'وقت الانتهاء';

  @override
  String get business_periods_screen_invalid_range =>
      'يجب أن يكون وقت الانتهاء بعد وقت البدء';

  @override
  String get business_periods_screen_name => 'الاسم';

  @override
  String get business_periods_screen_start_time => 'وقت البدء';

  @override
  String get business_periods_screen_title => 'فترات العمل';

  @override
  String get camera_test_screen_help =>
      'يستخدم Piyuo Counter الكاميرا والذكاء الاصطناعي على الجهاز لعدّ الأشخاص. أولاً، لنتأكد من أن جهازك متوافق.';

  @override
  String get camera_test_screen_instruction =>
      'وجّه الكاميرا نحو الأشخاص. سيرسم التطبيق مربعات حول كل شخص يكتشفه.';

  @override
  String get camera_test_screen_next => 'اضغط على التالي للمتابعة.';

  @override
  String get camera_test_screen_start =>
      'اضغط على ابدأ. إذا طُلب منك، اسمح بالوصول إلى الكاميرا.';

  @override
  String get camera_test_screen_test_failed => 'فشل الاختبار!';

  @override
  String get camera_test_screen_test_passed => 'الاختبار ناجح!';

  @override
  String get camera_test_screen_title => 'اختبار كاميرا الذكاء الاصطناعي';

  @override
  String get camera_test_screen_wait => 'جارٍ انتظار AI لاكتشاف الأشخاص…';

  @override
  String get cta_screen_custom => 'استخدام خادمك الخاص';

  @override
  String get cta_screen_custom_destination => 'خادمك الخاص';

  @override
  String get cta_screen_custom_destination_help =>
      'أرسل البيانات إلى خادمك الخاص.';

  @override
  String get cta_screen_custom_help =>
      'أرسل بيانات الحركة مباشرة إلى الخادم الخلفي أو قاعدة البيانات الخاصة بك.';

  @override
  String get cta_screen_destination_intro =>
      'اختر مكان تخزين بيانات حركة المرور.';

  @override
  String get cta_screen_footer =>
      'بالمتابعة، فإنك توافق على شروط الخدمة وسياسة الخصوصية واتفاقية معالجة البيانات.';

  @override
  String get cta_screen_invitation => 'استخدام رمز الدعوة';

  @override
  String get cta_screen_invitation_help =>
      'انضم إلى مؤسسة موجودة باستخدام دعوة من المسؤول.';

  @override
  String get cta_screen_local => 'على هذا الجهاز فقط';

  @override
  String get cta_screen_local_destination_help =>
      'احتفظ بجميع بيانات حركة المرور على هذا الجهاز.';

  @override
  String get cta_screen_local_help =>
      'احفظ بيانات الحركة على هذا الجهاز فقط. لن يتم رفع أي بيانات.';

  @override
  String get cta_screen_piyuo => 'استخدام Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help =>
      'احفظ بيانات الحركة في Piyuo Cloud مع لوحات المعلومات ورؤى الأعمال.';

  @override
  String get cta_screen_premium => 'بريميوم';

  @override
  String get cta_screen_settings_reminder =>
      'يمكنك تغيير ذلك في أي وقت من الإعدادات.';

  @override
  String get cta_screen_title =>
      'ينشئ Piyuo Counter إحصاءات مرور مجهولة كل 5 دقائق.\\nاختر كيفية تخزين بياناتك والوصول إليها.';

  @override
  String get current_occupancy => 'العدد الحالي';

  @override
  String get current_occupancy_help =>
      'يعرض العدد الحالي للأشخاص أو المركبات داخل هذه المنطقة.\\n\\nيتم تحديث هذا العدد في الوقت الفعلي، ويمكن استخدامه للتحقق من أن اكتشاف الذكاء الاصطناعي يطابق ما تراه على الشاشة. ولا يتم تضمينه في بيانات القياس المرسلة.';

  @override
  String get custom_server_screen_bearer_saving_action => 'جارٍ الحفظ...';

  @override
  String get custom_server_screen_server_url_label => 'رابط الخادم';

  @override
  String get detection_screen_confidence => 'حد الثقة';

  @override
  String get detection_screen_confidence_dialog =>
      'يتحكم في مدى تأكد الذكاء الاصطناعي قبل عد شخص أو مركبة.\\nقيم أقل\\n• رصد المزيد من الكائنات\\n• أفضل للكائنات البعيدة أو المحجوبة جزئيًا\\n• قد يزيد من الرصد الخاطئ\\nقيم أعلى\\n• عد الكائنات عالية الثقة فقط\\n• تقليل الرصد الخاطئ\\n• قد يفوت كائنات صغيرة أو صعبة\\nاستخدم قيمة أقل إذا كان التطبيق لا يرصد بعض الأشخاص أو المركبات.\\nاستخدم قيمة أعلى إذا كان التطبيق يعد الظلال أو الانعكاسات أو كائنات وهمية أخرى.';

  @override
  String get detection_screen_confidence_help =>
      'الحد الأدنى من الثقة المطلوبة لاكتشاف عنصر.';

  @override
  String get detection_screen_confidence_max_label => 'صارم';

  @override
  String get detection_screen_confidence_min_label => 'مرن';

  @override
  String get detection_screen_disappear => 'مهلة الاختفاء';

  @override
  String get detection_screen_disappear_dialog =>
      'يحدد المدة التي ينتظرها الذكاء الاصطناعي قبل وسم كائن بأنه اختفى بعد أن لم يعد يُرصد.\\nقيم أقصر\\n• وسم الكائنات كمختفية بشكل أسرع\\n• أفضل لحركة المرور السريعة\\n• قد يسم الكائنات المخفية مؤقتًا بأنها اختفت\\nقيم أطول\\n• الانتظار لفترة أطول قبل وسم الكائنات كمختفية\\n• أفضل عندما تُحجب الكائنات أو تُفقد لفترة قصيرة\\n• تأخير أحداث الاختفاء';

  @override
  String get detection_screen_disappear_help =>
      'المدة التي ينتظرها الذكاء الاصطناعي قبل اعتبار العنصر مختفيًا بعد أن يتوقف عن اكتشافه.';

  @override
  String get detection_screen_disappear_max_label => 'بطيء';

  @override
  String get detection_screen_disappear_min_label => 'سريع';

  @override
  String get detection_screen_memory_dialog =>
      'يتحكم في المدة التي يتذكر فيها الذكاء الاصطناعي كائنًا بعد اختفائه.\\nزد هذه القيمة إذا كان الأشخاص أو المركبات يختفون بشكل متكرر خلف كائنات أخرى.\\nقلل هذه القيمة إذا تم ربط الكائنات بشكل خاطئ بعد مغادرتها المشهد.';

  @override
  String get detection_screen_min_presence => 'الحد الأدنى لوقت الظهور';

  @override
  String get detection_screen_min_presence_help =>
      'يجب أن يبقى الكائن مرئيًا قبل احتسابه. تساعد القيم الأطول على تقليل الاكتشافات الخاطئة القصيرة.';

  @override
  String get detection_screen_min_presence_max_label => 'أكثر أمانًا';

  @override
  String get detection_screen_min_presence_min_label => 'أسرع';

  @override
  String get detection_screen_minimum_visible =>
      'يجب أن تبقى الكائنات مرئية لهذه المدة قبل عدها.\\nزد هذه القيمة لتجاهل الرصد الخاطئ القصير.\\nقلل هذه القيمة إذا كان يتم تفويت الأشخاص أو المركبات سريعة الحركة.';

  @override
  String get detection_screen_new_track => 'عتبة بدء التتبع';

  @override
  String get detection_screen_new_track_help =>
      'الحد الأدنى من الثقة لبدء تتبع عنصر جديد. قد تؤدي القيم المنخفضة إلى إنشاء مسارات مكررة.';

  @override
  String get detection_screen_new_track_max_label => 'متحفظ';

  @override
  String get detection_screen_new_track_min_label => 'نشط';

  @override
  String get detection_screen_reset => 'إعادة تعيين';

  @override
  String get detection_screen_reset_content =>
      'هل أنت متأكد أنك تريد إعادة تعيين إعدادات الكشف؟';

  @override
  String get detection_screen_show_track_id => 'عرض معرّف التتبع';

  @override
  String get detection_screen_show_track_id_help =>
      'تفعيل هذا الخيار لإظهار معرّفات التتبع الفريدة لكل كائن يتم تتبعه.';

  @override
  String get detection_screen_stagnant => 'حدّ البقاء';

  @override
  String get detection_screen_stagnant_help =>
      'الحد الأدنى للوقت الذي يجب أن يبقى فيه جسم داخل المنطقة حتى يُحتسب ضمن عدد حالات البقاء.';

  @override
  String get detection_screen_stagnant_max_label => 'متأخر';

  @override
  String get detection_screen_stagnant_min_label => 'فوري';

  @override
  String get detection_screen_stagnant_threshold =>
      'يحدد متى يساهم كائن في عدد \\البقاء\\\".\\nقيم أقصر\\n• عد البقاء فورًا\\n• أفضل للتحليل السريع\\nقيم أطول\\n• تجاهل المرور العابر القصير\\n• أفضل لقياس الإشغال\"';

  @override
  String get detection_screen_subtitle =>
      'ضبط كيفية اكتشاف الذكاء الاصطناعي وتتبع العناصر';

  @override
  String get detection_screen_title => 'التتبع والعد';

  @override
  String get detection_screen_track_dialog =>
      'يتحكم في وقت تحول كائن مكتشف حديثًا إلى مسار جديد.\\nقيم أقل\\n• بدء التتبع بشكل أسرع\\n• أفضل للكائنات سريعة الحركة\\n• قد ينشئ مسارات مكررة\\nقيم أعلى\\n• يتطلب دليلاً أقوى قبل إنشاء مسار جديد\\n• تقليل المسارات المكررة\\n• قد يؤخر تتبع الكائنات الجديدة';

  @override
  String get detection_screen_track_memory => 'مدة الاحتفاظ بالتتبع';

  @override
  String get detection_screen_track_memory_help =>
      'المدة التي يستمر فيها تتبع العنصر بعد فقدانه مؤقتًا. تساعد القيم الأطول على استعادة التتبع بعد الحجب القصير.';

  @override
  String get detection_screen_track_memory_max_label => 'طويل';

  @override
  String get detection_screen_track_memory_min_label => 'قصير';

  @override
  String get detection_type_people => 'الأشخاص';

  @override
  String get detection_type_people_help => 'عدّ الأشخاص باستخدام كشف المشاة';

  @override
  String get detection_type_screen_subtitle => 'اختر ما تريد عده';

  @override
  String get detection_type_vehicle => 'مركبة';

  @override
  String get detection_type_vehicle_help => 'عدّ السيارات والمركبات الأخرى';

  @override
  String get detection_type_vehicles => 'مركبات';

  @override
  String get device_not_supported_screen_body =>
      'يستخدم Piyuo Counter الكاميرا لاكتشاف المشاة والمركبات في الوقت الفعلي. لا تتوفر كاميرا على هذا الجهاز.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'حاول فتح هذا التطبيق على هاتفك';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'هاتف ذكي أو جهاز لوحي مزود بكاميرا';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'يوصى باستخدام جهاز iOS أو Android';

  @override
  String get device_not_supported_screen_requirements_title => 'ما تحتاجه';

  @override
  String get device_not_supported_screen_title => 'لم يتم العثور على كاميرا';

  @override
  String get disappear => 'اختفاء';

  @override
  String get disappear_help =>
      'يحسب عدد الأشخاص أو المركبات التي كان آخر موضع تم اكتشافه لها داخل هذه المنطقة.\\n\\nينتهي التتبع بعد انتهاء مدة الاختفاء المحددة إذا لم يعد يتم اكتشاف الشخص أو المركبة.\\n\\n(مخصص بشكل أساسي للمستخدمين المتقدمين)';

  @override
  String get dpa => 'اتفاقية معالجة البيانات';

  @override
  String durationDaysShort(Object value) {
    return '$valueي';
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
  String get dwell_time_max => 'أطول مدة إقامة مكتملة';

  @override
  String get dwell_time_max_help =>
      'يعرض أطول مدة بقي فيها شخص أو مركبة داخل هذه المنطقة خلال نافذة العد الحالية.\\n\\nمفيد لتحديد الزيارات أو التوقفات الطويلة بشكل غير معتاد.\\n\\nتُحتسب فترات البقاء المكتملة فقط، ولا تُحتسب الفترات المستمرة.';

  @override
  String get dwell_time_mean => 'متوسط مدة الإقامة المكتملة';

  @override
  String get dwell_time_mean_help =>
      'يعرض متوسط مدة بقاء الأشخاص أو المركبات في هذه المنطقة.\\n\\nقد يشير متوسط مدة البقاء الأطول إلى أن العملاء يقضون وقتًا أطول في هذه المنطقة.\\n\\nتُحتسب فترات البقاء المكتملة فقط، ولا تُحتسب الفترات المستمرة.';

  @override
  String get entry => 'مرات الدخول';

  @override
  String get entry_help =>
      'يحسب عدد الأشخاص أو المركبات التي دخلت هذه المنطقة خلال نافذة العد الحالية.\\n\\nيتم احتساب الدخول عندما ينتقل شخص أو مركبة من خارج المنطقة إلى داخلها.';

  @override
  String get exit => 'مرات الخروج';

  @override
  String get exit_help =>
      'يحسب عدد الأشخاص أو المركبات التي غادرت هذه المنطقة خلال نافذة العد الحالية.\\n\\nيتم احتساب الخروج عندما ينتقل شخص أو مركبة من داخل المنطقة إلى خارجها.';

  @override
  String get export_observations_action => 'تصدير';

  @override
  String get export_observations_empty => 'لا توجد بيانات رصد في هذه الفترة.';

  @override
  String get export_observations_failed =>
      'تعذر تصدير بيانات الرصد. حاول مرة أخرى.';

  @override
  String get export_observations_format => 'التنسيق';

  @override
  String get export_observations_from => 'من';

  @override
  String get export_observations_subtitle =>
      'صدّر بيانات الحركة الخام لتحليلها خارجيًا أو إعداد تقارير مخصصة أو استخدامها مع أدوات الذكاء الاصطناعي.';

  @override
  String get export_observations_title => 'تصدير بيانات الرصد';

  @override
  String get export_observations_to => 'إلى';

  @override
  String get insight_average_short => 'متوسط';

  @override
  String insight_based_on_min(Object min) {
    return 'بناءً على $min دقيقة · قد يتغير';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return 'بناءً على $sec ثانية · قد يتغير';
  }

  @override
  String get insight_chart_dwell_unit => 'متوسط المدة كل 5 دقائق';

  @override
  String get insight_chart_event_unit => 'الأحداث كل 5 دقائق';

  @override
  String get insight_chart_hourly_breakdown => 'ملخص كل ساعة';

  @override
  String get insight_chart_hourly_info =>
      'يعرض القيم المسجلة لكل ساعة مكتملة. لا تُعرض الساعة الحالية غير المكتملة.';

  @override
  String get insight_chart_info_description =>
      'يوضح كيف يتغير هذا المقياس خلال اليوم باستخدام نظام 24 ساعة. تلخص كل نقطة الساعة السابقة باستخدام البيانات المتاحة من اليوم نفسه فقط.';

  @override
  String get insight_chart_info_title => 'حول هذا الرسم البياني';

  @override
  String get insight_chart_info_units =>
      'بالنسبة لمعدلات الحركة تعني ‎/hr لكل ساعة وتعني k ألفًا. مثلًا 1.5k/hr تعني 1500 في الساعة.';

  @override
  String get insight_chart_live_rate => 'مباشر';

  @override
  String get insight_chart_occupancy_unit => 'متوسط العناصر كل 5 دقائق';

  @override
  String get insight_compare_with => 'قارن مع';

  @override
  String insight_comparison_period(Object period) {
    return 'مقارنةً بـ $period';
  }

  @override
  String get insight_comparison_unavailable => 'المقارنة غير متاحة';

  @override
  String get insight_counting_paused => 'توقف العد مؤقتًا';

  @override
  String get insight_counting_paused_last_recorded =>
      'العد متوقف مؤقتًا · آخر قيمة مسجلة';

  @override
  String get insight_dashboard_title => 'تحليلات الحركة';

  @override
  String get insight_error => 'تعذّر تحميل البيانات';

  @override
  String get insight_hourly_rate => 'المعدل بالساعة';

  @override
  String get insight_objects_unit => 'عناصر';

  @override
  String get insight_past_hour_label => 'آخر ساعة';

  @override
  String get insight_peak => 'الذروة';

  @override
  String get insight_per_hour => '/ساعة';

  @override
  String get insight_period_breakfast => 'الإفطار';

  @override
  String get insight_period_dinner => 'العشاء';

  @override
  String get insight_period_in_progress => 'جارٍ';

  @override
  String get insight_period_lunch => 'الغداء';

  @override
  String insight_today_chart(Object metric) {
    return 'اليوم: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'إضافة منطقة';

  @override
  String get interest_areas_screen_add_area_tip => 'إضافة منطقة جديدة';

  @override
  String get interest_areas_screen_add_point => 'إضافة نقطة';

  @override
  String get interest_areas_screen_add_point_tip => 'إضافة نقطة للمنطقة';

  @override
  String get interest_areas_screen_help =>
      'ارسم ما يصل إلى منطقتين للاهتمام لتتبع النشاط، مثل المرور والدخول والخروج.';

  @override
  String get interest_areas_screen_remove_area => 'إزالة منطقة';

  @override
  String get interest_areas_screen_remove_area_tip => 'إزالة المنطقة المحددة';

  @override
  String get interest_areas_screen_remove_point => 'إزالة نقطة';

  @override
  String get interest_areas_screen_remove_point_tip => 'إزالة النقطة المحددة';

  @override
  String get interest_areas_screen_reset => 'إعادة تعيين';

  @override
  String get interest_areas_screen_reset_confirm =>
      'هل أنت متأكد من رغبتك في إزالة جميع مناطق الاهتمام؟';

  @override
  String get interest_areas_screen_reset_tip =>
      'إزالة جميع مناطق الاهتمام الحالية';

  @override
  String get language_screen_language => 'اللغة';

  @override
  String get language_screen_subtitle => 'اختر اللغة المستخدمة في التطبيق.';

  @override
  String get local_only_screen_body =>
      'وضع الجهاز المحلي فقط يتيح لك تجربة كشف وتتبع الكاميرا بالذكاء الاصطناعي دون رفع أي بيانات. تتم معالجة جميع إحصاءات حركة المرور على هذا الجهاز فقط، وهو مثالي لتجربة الكاميرا قبل الاتصال بخادم.';

  @override
  String get local_only_screen_use_action => 'استخدام الجهاز المحلي فقط';

  @override
  String get local_screen_text =>
      'سيعمل Piyuo Counter بالكامل على هذا الجهاز.\\nسيتم حفظ إحصاءات الحركة على هذا الجهاز فقط ولن يتم رفعها.\\nيمكنك الاتصال بـ Piyuo Cloud أو بخادمك الخاص لاحقًا من الإعدادات.';

  @override
  String get main_screen_about => 'حول';

  @override
  String get main_screen_interest_area_empty => 'إضافة';

  @override
  String get main_screen_interest_areas => 'المناطق';

  @override
  String get main_screen_latest_upload => 'آخر رفع';

  @override
  String get main_screen_server_none => 'تُحفظ البيانات على هذا الجهاز فقط';

  @override
  String get main_screen_server_personal => 'يتم رفع البيانات كل ساعة إلى';

  @override
  String get main_screen_settings => 'الإعدادات';

  @override
  String get main_screen_target => 'العنصر';

  @override
  String get main_screen_upload_logs => 'رفع السجلات';

  @override
  String get main_screen_video_sources => 'مصدر الفيديو';

  @override
  String get metric_events => 'أحداث';

  @override
  String get metric_live => 'مباشر';

  @override
  String get metric_show_less => 'عرض أقل';

  @override
  String get metric_show_more => 'عرض المزيد';

  @override
  String get metric_statistics => 'إحصائيات';

  @override
  String get metrics_counting_all => 'الكل';

  @override
  String get metrics_counting_done => 'مكتمل';

  @override
  String get metrics_counting_in_progress => 'قيد التقدم';

  @override
  String get metrics_counting_missing => 'مفقود';

  @override
  String get metrics_counting_window => 'إحصاءات لكل فترة مدتها 5 دقائق';

  @override
  String get observation_screen_count => 'العدد';

  @override
  String get observation_screen_no_data => 'لا توجد بيانات';

  @override
  String get observation_screen_no_observations => 'لا توجد مشاهدات';

  @override
  String get observation_screen_observed => 'مرصود';

  @override
  String get observation_screen_observed_count => 'العدد المرصود';

  @override
  String get observation_screen_observed_time => 'وقت الرصد';

  @override
  String get observation_screen_rate_calculation =>
      'العدد المرصود ÷ ثواني الرصد × الثواني في الساعة';

  @override
  String get observation_screen_subtotal => 'المجموع الفرعي';

  @override
  String get observation_screen_time => 'الوقت';

  @override
  String get observation_screen_total => 'الإجمالي';

  @override
  String get observation_status_interrupted => 'انقطاع مؤقت';

  @override
  String get observation_status_interrupted_description =>
      'انقطع بث الكاميرا. قد يُستأنف العد تلقائيًا.';

  @override
  String get observation_status_live => 'نشط';

  @override
  String get observation_status_live_description => 'الكاميرا تعمل والعد جارٍ';

  @override
  String get observation_status_stopped => 'متوقف';

  @override
  String get observation_status_stopped_description => 'توقف العد.';

  @override
  String get occupancy => 'العدد الحالي';

  @override
  String get occupancy_max => 'العدد الأقصى';

  @override
  String get occupancy_max_help =>
      'يعرض أكبر عدد من الأشخاص أو المركبات الموجودين في هذه المنطقة في الوقت نفسه خلال نافذة العد الحالية.\\n\\nمفيد لتحديد أوقات الذروة أو أعلى كثافة لحركة المرور.';

  @override
  String get occupancy_mean => 'متوسط العدد';

  @override
  String get occupancy_mean_help =>
      'يعرض متوسط عدد الأشخاص أو المركبات داخل هذه المنطقة خلال نافذة العد الحالية.\\n\\nيساعد ذلك على قياس مدى ازدحام المنطقة طوال نافذة العد.';

  @override
  String get onboarding_back_action => 'رجوع';

  @override
  String get onboarding_cta_no_server => 'لا تريد تحميل البيانات؟';

  @override
  String get onboarding_cta_title => 'إلى أين يجب إرسال بياناتك؟';

  @override
  String get onboarding_free_no_account => 'مجاني للاستخدام. لا حاجة إلى حساب.';

  @override
  String get onboarding_intro_text1 =>
      'افهم حركة الأشخاص والمركبات بنظرة سريعة.\\nاطّلع على معدلات الحركة كل ساعة واكتشف أوقات الذروة وقارن الأنماط مع مرور الوقت.';

  @override
  String get onboarding_intro_text2 =>
      'قِس حركة المرور العابرة والبقاء والدخول والخروج وعدد الموجودين ومدة بقائهم في الوقت نفسه.';

  @override
  String get onboarding_intro_text3 =>
      'وجّه الكاميرا وابدأ العد.\\nيكتشف الذكاء الاصطناعي الأشخاص والمركبات ويتتبعهم تلقائيًا في الوقت الفعلي مباشرة على جهازك.';

  @override
  String get onboarding_intro_text4 =>
      'استخدم ميزة إرسال البيانات لمشاركة إحصاءات الحركة تلقائيًا مع Piyuo Cloud أو خادمك لتحليل أعمق.\\nتتم مشاركة الإحصاءات المجهولة فقط. لا تغادر مقاطع الفيديو والصور جهازك أبدًا.';

  @override
  String get onboarding_intro_title1 => 'رؤى حركة المرور الفورية';

  @override
  String get onboarding_intro_title2 => 'أكثر من مجرد عدّ';

  @override
  String get onboarding_intro_title3 => 'مدعوم بالذكاء الاصطناعي على الجهاز';

  @override
  String get onboarding_intro_title4 => 'تجاوز حدود جهازك';

  @override
  String get onboarding_next_action => 'التالي';

  @override
  String get onboarding_skip_action => 'تخطي المقدمة';

  @override
  String get onboarding_start_action => 'ابدأ';

  @override
  String get pass_by => 'حركة المرور العابرة';

  @override
  String get pass_by_help =>
      'يحسب عدد الأشخاص أو المركبات التي مرت عبر هذه المنطقة خلال نافذة العد الحالية.\\n\\nيتم احتساب كل شخص أو مركبة مرة واحدة فقط في كل مرة يمر فيها عبر المنطقة.';

  @override
  String get payloads_screen_area => 'المنطقة';

  @override
  String get payloads_screen_confidence => 'الثقة';

  @override
  String get payloads_screen_coverage => 'التغطية';

  @override
  String get payloads_screen_delivered => 'تم التسليم';

  @override
  String get payloads_screen_dwell_time_group => 'مدة الإقامة';

  @override
  String get payloads_screen_failed_load => 'تعذر تحميل المشاهدات الأخيرة';

  @override
  String get payloads_screen_footer_period => 'رصد لمدة 5 دقائق';

  @override
  String get payloads_screen_frame_processed => 'الإطارات المعالجة';

  @override
  String get payloads_screen_hour_not_exists => 'هذه الساعة لم تعد موجودة。';

  @override
  String get payloads_screen_missing_time => 'الوقت المفقود';

  @override
  String get payloads_screen_no_payloads => 'لا توجد مشاهدات بعد.';

  @override
  String get payloads_screen_observation_quality => 'جودة الرصد';

  @override
  String get payloads_screen_occupancy_group => 'الإشغال';

  @override
  String get payloads_screen_payload_not_exists =>
      'هذه المشاهدة لم تعد موجودة.';

  @override
  String get payloads_screen_pending => 'بانتظار الرفع';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count بانتظار الرفع';
  }

  @override
  String get payloads_screen_process_fps => 'معدل المعالجة FPS';

  @override
  String get payloads_screen_report_title => 'تقرير رصد الحركة';

  @override
  String get payloads_screen_resend => 'إعادة الإرسال';

  @override
  String get payloads_screen_select_first =>
      'يرجى اختيار مشاهدة واحدة على الأقل أولًا.';

  @override
  String get payloads_screen_traffic_group => 'حركة المرور';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return 'تم رفع $count';
  }

  @override
  String get personal_custom_screen_api_documentation_action => 'وثائق API';

  @override
  String get personal_custom_screen_build_server =>
      'هل تحتاج إلى مساعدة لإعداد خادمك؟\\nاطلع على وثائق API وأمثلة الخوادم.';

  @override
  String get personal_custom_screen_help_action => 'افتح وثائق API';

  @override
  String get personal_custom_screen_reset_action => 'البدء من جديد';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'لا مشكلة. سيواصل Piyuo Counter محاولة إرسال بياناتك.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'هل الخادم غير جاهز بعد؟';

  @override
  String get personal_custom_screen_url_description =>
      'ستُرسل بيانات الحركة إلى هذا الرابط.';

  @override
  String get personal_custom_success_screen_help =>
      'اضغط على زر ابدأ أدناه لبدء العد.';

  @override
  String get personal_custom_success_screen_help1 =>
      'يتم رفع إحصاءات الحركة تلقائيًا كل ساعة.\\nيمكنك أيضًا رفعها يدويًا من شاشة سجلات الرفع.';

  @override
  String get personal_custom_success_screen_help2 =>
      'لا يحتاج خادمك إلى أن يكون متصلاً الآن.\\nابدأ العد الآن. يمكنك إكمال بناء خادمك واختباره لاحقًا. ستبقى إحصاءات الحركة على هذا الجهاز حتى يتم رفعها بنجاح.';

  @override
  String get personal_custom_success_screen_send_to =>
      'سيتم إرسال إحصائيات حركة المرور إلى';

  @override
  String get personal_custom_success_screen_title => 'الخادم جاهز';

  @override
  String get piyuo_server_screen_cloud_url_label => 'رابط Piyuo Cloud الخاص بك';

  @override
  String get piyuo_server_screen_copy_action => 'نسخ الرابط';

  @override
  String get piyuo_server_screen_copy_success => 'تم نسخ الرابط';

  @override
  String get piyuo_server_screen_saving_action => 'جارٍ الحفظ...';

  @override
  String get piyuo_server_screen_start => 'اضغط على \"ابدأ\" أدناه لبدء العد.';

  @override
  String get piyuo_server_screen_url_help =>
      'لوحة معلومات Piyuo Cloud الخاصة بك جاهزة على هذا الرابط.';

  @override
  String get piyuo_server_screen_url_remember =>
      'احفظ هذا الرابط للوصول إلى لوحة معلومات حركة الزوار من جهاز آخر.';

  @override
  String get piyuo_server_screen_use_action => 'استخدام Piyuo Cloud';

  @override
  String get privacy => 'سياسة الخصوصية';

  @override
  String get product_copyright => 'حقوق النشر © 2026';

  @override
  String get product_desc => 'عدّ الأشخاص والمركبات بالذكاء الاصطناعي.';

  @override
  String get settings_screen_custom_subtitle =>
      'أرسل بيانات حركة الزوار مباشرة إلى خادمك أو قاعدة بياناتك.';

  @override
  String get settings_screen_custom_title => 'استخدام خادم مخصص';

  @override
  String get settings_screen_data_server_label => 'خادم البيانات';

  @override
  String get settings_screen_delete_upload_logs => 'حذف سجلات الرفع';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'سيؤدي هذا إلى حذف سجل الرفع نهائيًا فقط. ستبقى بيانات المرور في قائمة الانتظار.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'تم حذف سجلات الرفع.';

  @override
  String get settings_screen_language_title => 'اللغة';

  @override
  String get settings_screen_local_subtitle =>
      'خزّن بيانات حركة الزوار على هذا الجهاز فقط. لن يتم رفع أي بيانات.';

  @override
  String get settings_screen_local_title => 'الجهاز المحلي فقط';

  @override
  String get settings_screen_misc_label => '其他';

  @override
  String get settings_screen_object_detection => 'ما الذي تريد عده؟';

  @override
  String get settings_screen_piyuo_subtitle =>
      'احفظ بيانات حركة الزوار في سحابة Piyuo مع لوحات معلومات ورؤى للأعمال.';

  @override
  String get settings_screen_piyuo_title => 'سحابة Piyuo';

  @override
  String get settings_screen_reset_all_data_body =>
      'سيؤدي هذا إلى حذف جميع البيانات والبدء من جديد. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get settings_screen_reset_all_data_title =>
      'إعادة تعيين جميع البيانات؟';

  @override
  String get settings_screen_subscription_body =>
      'إدارة الاشتراك وتفاصيل الفوترة';

  @override
  String get settings_screen_subscription_title => 'الاشتراك';

  @override
  String get stagnant => 'البقاء';

  @override
  String get stagnant_help =>
      'يحسب عدد الأشخاص أو المركبات التي بقيت داخل هذه المنطقة لمدة لا تقل عن مدة البقاء المحددة.\\n\\nمدة البقاء الافتراضية هي 15 ثانية ويمكن تغييرها في الإعدادات.';

  @override
  String get telemetry_error_connection_refused =>
      'تعذر الاتصال بالخادم. تحقق من عنوان الخادم وتأكد من أنه متصل، ثم حاول مرة أخرى.';

  @override
  String get telemetry_error_connection_reset =>
      'تمت إعادة تعيين الاتصال. تحقق من اتصال الإنترنت وحاول مرة أخرى.';

  @override
  String get telemetry_error_connection_timeout =>
      'استغرق الاتصال وقتاً طويلاً للاستجابة. تحقق من اتصال الإنترنت وحاول مرة أخرى.';

  @override
  String get telemetry_error_database_error =>
      'فشلت عملية الكتابة في قاعدة البيانات.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'تعذر العثور على عنوان الخادم. تحقق من اتصال الإنترنت أو رابط الخادم.';

  @override
  String get telemetry_error_http_error_status =>
      'رفض الخادم الطلب. حاول مرة أخرى لاحقاً.';

  @override
  String get telemetry_error_http_unknown_error =>
      'حدث خطأ غير متوقع أثناء الاتصال بالخادم.';

  @override
  String get telemetry_error_invalid_url =>
      'عنوان الخادم غير صالح. تحقق من الإعدادات.';

  @override
  String get telemetry_error_network_error =>
      'حدث خطأ في الشبكة. تحقق من اتصال الإنترنت وحاول مرة أخرى.';

  @override
  String get telemetry_error_socket_error =>
      'حدثت مشكلة في اتصال الشبكة. تحقق من اتصال الإنترنت لديك.';

  @override
  String get telemetry_error_transport_exception =>
      'تعذر إرسال البيانات. تحقق من اتصالك بالشبكة وإعدادات خادم البيانات، ثم حاول مرة أخرى.';

  @override
  String get telemetry_error_unknown_error => 'حدث خطأ غير متوقع.';

  @override
  String get terms => 'شروط الخدمة';

  @override
  String get traffic_period_custom_day => 'يوم مخصص';

  @override
  String get traffic_period_last_month => 'متوسط الشهر الماضي';

  @override
  String get traffic_period_last_week => 'نفس اليوم من الأسبوع الماضي';

  @override
  String get traffic_period_last_year => 'متوسط العام الماضي';

  @override
  String get traffic_period_live_today => 'اليوم مباشر';

  @override
  String get traffic_period_today => 'اليوم';

  @override
  String get traffic_period_yesterday => 'أمس';

  @override
  String get upload_screen_attempt_time => 'وقت المحاولة:';

  @override
  String get upload_screen_error => 'الخطأ:';

  @override
  String get upload_screen_failed => 'فشل';

  @override
  String get upload_screen_load_error => 'تعذر تحميل سجلات الرفع.';

  @override
  String get upload_screen_log_not_exists => 'لم يعد سجل الرفع متاحًا.';

  @override
  String get upload_screen_next => 'الرفع التالي في ...';

  @override
  String get upload_screen_next_upload_prefix => 'الرفع التالي في ';

  @override
  String get upload_screen_no_data_server => 'يرجى تعيين خادم البيانات أولاً.';

  @override
  String get upload_screen_no_logs => 'لا توجد عمليات رفع بعد.';

  @override
  String get upload_screen_payload_count => 'عدد المشاهدات';

  @override
  String get upload_screen_payload_count_label => 'عدد المشاهدات:';

  @override
  String get upload_screen_payload_size => 'حجم البيانات:';

  @override
  String get upload_screen_result => 'النتيجة:';

  @override
  String get upload_screen_retry => 'عدد المحاولات:';

  @override
  String get upload_screen_size_kb => 'ك.ب.';

  @override
  String get upload_screen_success => 'نجاح';

  @override
  String get upload_screen_today => 'اليوم';

  @override
  String get upload_screen_upload_now => 'رفع الآن';

  @override
  String get upload_screen_upload_success => 'تم الرفع بنجاح.';

  @override
  String get upload_screen_uploading => 'جارٍ الرفع...';

  @override
  String get upload_screen_yesterday => 'أمس';

  @override
  String get uploads_screen_subtitle =>
      'يمكن رفع المشاهدات وإعادة محاولة رفعها خلال 7 أيام.';

  @override
  String get uploads_screen_title => 'عمليات الرفع';

  @override
  String get url_screen_invalid_rtsp_error =>
      'يجب أن يتضمن رابط RTSP اسم المضيف.';

  @override
  String get url_screen_invalid_url_error =>
      'أدخل رابطًا صالحًا ببروتوكول مدعوم.';

  @override
  String get url_screen_subtitle => 'الرجاء إدخال رابط البث المباشر';

  @override
  String get url_screen_title => 'رابط البث المباشر';

  @override
  String get url_screen_unsupported_scheme_error =>
      'يتم دعم روابط HTTP وHTTPS وRTSP وRTSPS فقط.';

  @override
  String get url_screen_url => 'الرابط';

  @override
  String get url_screen_url_empty_error => 'يرجى إدخال رابط البث المباشر.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream أو rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => 'الكاميرا الخلفية';

  @override
  String get video_sources_camera => 'الكاميرا';

  @override
  String get video_sources_file => 'ملف';

  @override
  String get video_sources_front_camera => 'الكاميرا الأمامية';

  @override
  String get video_sources_live_stream => 'رابط البث المباشر';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'يجب منح إذن استخدام الكاميرا لاستخدامها';

  @override
  String get video_sources_screen_camera_not_found_title =>
      'الكاميرا غير موجودة';

  @override
  String get video_sources_screen_import_error => 'تعذر استيراد ملف الفيديو.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'الرجاء الذهاب إلى الإعدادات والسماح بإذن الوصول للصور لهذا التطبيق.';

  @override
  String get video_sources_screen_select_camera => 'اضغط لتحديد هذه الكاميرا';

  @override
  String get video_sources_screen_select_file => 'اضغط لاختيار ملف';

  @override
  String get video_sources_screen_select_live =>
      'اضغط لتعيين رابط البث المباشر';

  @override
  String get video_sources_webcam => 'كاميرا الويب';
}
