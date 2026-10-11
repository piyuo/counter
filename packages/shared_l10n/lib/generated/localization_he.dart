// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class LocalizationHe extends Localization {
  LocalizationHe([String locale = 'he']) : super(locale);

  @override
  String get about_screen_app_version => 'גרסת אפליקציה';

  @override
  String get about_screen_email_us => 'שלח לנו אימייל';

  @override
  String get about_screen_platform => 'פלטפורמה';

  @override
  String get appear => 'הופעות';

  @override
  String get appear_help =>
      'סופר אנשים או כלי רכב שהמיקום הראשון שזוהה עבורם היה בתוך אזור זה.\\n\\nמסייע להבין היכן מתחיל המעקב.\\n\\n(מיועד בעיקר למשתמשים מתקדמים)';

  @override
  String get business_periods_screen_add => 'הוסף תקופה';

  @override
  String get business_periods_screen_delete_confirm =>
      'למחוק את שעות הפעילות האלה?';

  @override
  String get business_periods_screen_empty => 'עדיין אין שעות פעילות';

  @override
  String get business_periods_screen_end_time => 'שעת סיום';

  @override
  String get business_periods_screen_invalid_range =>
      'שעת הסיום חייבת להיות אחרי שעת ההתחלה';

  @override
  String get business_periods_screen_name => 'שם';

  @override
  String get business_periods_screen_start_time => 'שעת התחלה';

  @override
  String get business_periods_screen_title => 'עסקים שעות';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter משתמש במצלמה וב-AI שפועל במכשיר כדי לספור אנשים. תחילה נוודא שהמכשיר שלך תואם.';

  @override
  String get camera_test_screen_instruction =>
      'כוונו את המצלמה לעבר אנשים. האפליקציה תציג מסגרות סביב כל אדם שתזהה.';

  @override
  String get camera_test_screen_next => 'הקישו על הבא כדי להמשיך.';

  @override
  String get camera_test_screen_start =>
      'הקישו על התחל. אם תתבקשו, אפשרו גישה למצלמה.';

  @override
  String get camera_test_screen_test_failed => 'הבדיקה נכשלה!';

  @override
  String get camera_test_screen_test_passed => 'הבדיקה הצליחה!';

  @override
  String get camera_test_screen_title => 'בדיקת מצלמת AI';

  @override
  String get camera_test_screen_wait => 'ממתין ל-AI שיזהה אנשים…';

  @override
  String get cta_screen_custom => 'השתמש בשרת שלך';

  @override
  String get cta_screen_custom_destination => 'השרת שלך';

  @override
  String get cta_screen_custom_destination_help => 'שלח נתונים לשרת שלך.';

  @override
  String get cta_screen_custom_help =>
      'שלח נתוני תנועה ישירות לשרת או למסד הנתונים שלך.';

  @override
  String get cta_screen_destination_intro =>
      'בחר היכן לשמור את נתוני התנועה שלך.';

  @override
  String get cta_screen_footer =>
      'בהמשך, אתה מסכים לתנאי השירות, למדיניות הפרטיות ולהסכם עיבוד הנתונים.';

  @override
  String get cta_screen_invitation => 'השתמש בקוד הזמנה';

  @override
  String get cta_screen_invitation_help =>
      'הצטרפו לארגון קיים באמצעות הזמנה מהמנהל.';

  @override
  String get cta_screen_local => 'במכשיר זה בלבד';

  @override
  String get cta_screen_local_destination_help =>
      'שמור את כל נתוני התנועה במכשיר הזה.';

  @override
  String get cta_screen_local_help =>
      'שמור את נתוני התנועה רק במכשיר זה. שום דבר לא מועלה.';

  @override
  String get cta_screen_piyuo => 'השתמש ב-Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help =>
      'שמור נתוני תנועה ב-Piyuo Cloud עם לוחות מחוונים ותובנות עסקיות.';

  @override
  String get cta_screen_premium => 'פרימיום';

  @override
  String get cta_screen_settings_reminder => 'אפשר לשנות זאת בכל עת בהגדרות.';

  @override
  String get cta_screen_title =>
      'Piyuo Counter יוצר סטטיסטיקות תנועה אנונימיות כל 5 דקות.\\nבחר כיצד ברצונך לשמור ולגשת לנתונים שלך.';

  @override
  String get current_occupancy => 'מספר נוכחי';

  @override
  String get current_occupancy_help =>
      'מציג את המספר הנוכחי של אנשים או כלי רכב באזור זה.\\n\\nהמספר מתעדכן בזמן אמת ומסייע לוודא שזיהוי ה-AI תואם למה שמופיע על המסך. הוא אינו נכלל בנתוני הטלמטריה הנשלחים.';

  @override
  String get custom_server_screen_bearer_saving_action => 'שומר...';

  @override
  String get custom_server_screen_server_url_label => 'כתובת השרת';

  @override
  String get detection_screen_confidence => 'סף ביטחון';

  @override
  String get detection_screen_confidence_dialog =>
      'קובע עד כמה הבינה המלאכותית צריכה להיות בטוחה לפני ספירת אדם או רכב.\\nערכים נמוכים יותר\\n• מזהים יותר אובייקטים\\n• טובים יותר לאובייקטים רחוקים או חלקית מוסתרים\\n• עלולים להגביר זיהויים שגויים\\nערכים גבוהים יותר\\n• סופרים רק זיהויים בביטחון גבוה\\n• מפחיתים זיהויים שגויים\\n• עלולים לפספס אובייקטים קטנים או קשים\\nהשתמש בערך נמוך יותר אם האפליקציה מפספסת אנשים או רכבים.\\nהשתמש בערך גבוה יותר אם האפליקציה סופרת צללים, השתקפויות או אובייקטים שגויים אחרים.';

  @override
  String get detection_screen_confidence_help =>
      'רמת הביטחון המינימלית הנדרשת לזיהוי אובייקט.';

  @override
  String get detection_screen_confidence_max_label => 'מחמיר';

  @override
  String get detection_screen_confidence_min_label => 'גמיש';

  @override
  String get detection_screen_disappear => 'פסק זמן להיעלמות';

  @override
  String get detection_screen_disappear_dialog =>
      'קובע כמה זמן הבינה המלאכותית ממתינה לפני סימון אובייקט כנעלם לאחר שהוא כבר לא מזוהה.\\nערכים קצרים יותר\\n• מסמנים אובייקטים כנעלמים מהר יותר\\n• טובים יותר לתנועה מהירה\\n• עלולים לסמן אובייקטים שהוסתרו זמנית כנעלמים\\nערכים ארוכים יותר\\n• ממתינים זמן רב יותר לפני סימון אובייקטים כנעלמים\\n• טובים יותר כשאובייקטים חסומים או מפוספסים לזמן קצר\\n• מעכבים אירועי היעלמות';

  @override
  String get detection_screen_disappear_help =>
      'משך הזמן שה-AI ממתין לפני סימון אובייקט כנעלם לאחר שהוא מפסיק לזהות אותו.';

  @override
  String get detection_screen_disappear_max_label => 'איטי';

  @override
  String get detection_screen_disappear_min_label => 'מהיר';

  @override
  String get detection_screen_memory_dialog =>
      'קובע כמה זמן הבינה המלאכותית זוכרת אובייקט לאחר שהוא נעלם.\\nהגדל ערך זה אם אנשים או רכבים מוסתרים לעיתים קרובות מאחורי אובייקטים אחרים.\\nהקטן ערך זה אם אובייקטים מקושרים בטעות לאחר עזיבת הזירה.';

  @override
  String get detection_screen_min_presence => 'זמן נוכחות מינימלי';

  @override
  String get detection_screen_min_presence_help =>
      'אובייקט חייב להישאר גלוי לפני שייספר. ערכים גבוהים יותר מסייעים להפחית זיהויים שגויים קצרים.';

  @override
  String get detection_screen_min_presence_max_label => 'בטוח יותר';

  @override
  String get detection_screen_min_presence_min_label => 'מהיר יותר';

  @override
  String get detection_screen_minimum_visible =>
      'אובייקטים חייבים להישאר גלויים למשך זמן זה לפני שהם נספרים.\\nהגדל ערך זה כדי להתעלם מזיהויים שגויים קצרים.\\nהקטן ערך זה אם אנשים או רכבים נעים במהירות מפוספסים.';

  @override
  String get detection_screen_new_track => 'סף התחלת מעקב';

  @override
  String get detection_screen_new_track_help =>
      'רמת הביטחון המינימלית להתחלת מעקב אחר אובייקט חדש. ערכים נמוכים עלולים ליצור מעקבים כפולים.';

  @override
  String get detection_screen_new_track_max_label => 'שמרני';

  @override
  String get detection_screen_new_track_min_label => 'אגרסיבי';

  @override
  String get detection_screen_reset => 'איפוס';

  @override
  String get detection_screen_reset_content =>
      'האם אתה בטוח שברצונך לאפס את הגדרות הזיהוי?';

  @override
  String get detection_screen_show_track_id => 'הצג את ID המעקב';

  @override
  String get detection_screen_show_track_id_help =>
      'הפעל אפשרות זו כדי להציג מזהי עקיבה ייחודיים לכל אובייקט שעוקב אחריו.';

  @override
  String get detection_screen_stagnant => 'סף שהייה';

  @override
  String get detection_screen_stagnant_help =>
      'משך הזמן המינימלי שעצם חייב להישאר באזור כדי להיספר כשהייה.';

  @override
  String get detection_screen_stagnant_max_label => 'מושהה';

  @override
  String get detection_screen_stagnant_min_label => 'מיידי';

  @override
  String get detection_screen_stagnant_threshold =>
      'קובע מתי אובייקט תורם לספירת \\שהייה\\\".\\nערכים קצרים יותר\\n• סופרים שהייה מיד\\n• טובים יותר לניתוח מהיר\\nערכים ארוכים יותר\\n• מתעלמים ממעבר קצר\\n• טובים יותר למדידת תפוסה\"';

  @override
  String get detection_screen_subtitle =>
      'כוון כיצד הבינה המלאכותית מזהה ועוקבת אחר אובייקטים';

  @override
  String get detection_screen_title => 'מעקב וספירה';

  @override
  String get detection_screen_track_dialog =>
      'קובע מתי אובייקט שזוהה לאחרונה הופך למסלול מעקב חדש.\\nערכים נמוכים יותר\\n• המעקב מתחיל מוקדם יותר\\n• טובים יותר לאובייקטים נעים במהירות\\n• עלולים ליצור מסלולים כפולים\\nערכים גבוהים יותר\\n• דורשים הוכחה חזקה יותר לפני יצירת מסלול חדש\\n• מפחיתים מסלולים כפולים\\n• עלולים לעכב מעקב אחר אובייקטים חדשים';

  @override
  String get detection_screen_track_memory => 'זיכרון מעקב';

  @override
  String get detection_screen_track_memory_help =>
      'משך הזמן להמשך מעקב אחרי אובייקט לאחר שאבד זמנית. ערכים גבוהים מסייעים בהתאוששות לאחר הסתרה קצרה.';

  @override
  String get detection_screen_track_memory_max_label => 'ארוך';

  @override
  String get detection_screen_track_memory_min_label => 'קצר';

  @override
  String get detection_type_people => 'אנשים';

  @override
  String get detection_type_people_help =>
      'ספירת אנשים באמצעות זיהוי הולכי רגל';

  @override
  String get detection_type_screen_subtitle => 'בחרו מה לספור';

  @override
  String get detection_type_vehicle => 'כלי רכב';

  @override
  String get detection_type_vehicle_help => 'ספירת מכוניות וכלי רכב אחרים';

  @override
  String get detection_type_vehicles => 'כלי רכב';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter משתמש במצלמה שלך כדי לזהות הולכי רגל וכלי רכב בזמן אמת. למכשיר זה אין מצלמה זמינה.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'נסה לפתוח את האפליקציה בטלפון שלך';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'סמארטפון או טאבלט עם מצלמה';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'מומלץ מכשיר iOS או Android';

  @override
  String get device_not_supported_screen_requirements_title => 'מה צריך';

  @override
  String get device_not_supported_screen_title => 'לא נמצאה מצלמה';

  @override
  String get disappear => 'היעלמויות';

  @override
  String get disappear_help =>
      'סופר אנשים או כלי רכב שהמיקום האחרון שזוהה עבורם היה בתוך אזור זה.\\n\\nהמעקב מסתיים לאחר זמן ההיעלמות שהוגדר אם האדם או כלי הרכב אינם מזוהים עוד.\\n\\n(מיועד בעיקר למשתמשים מתקדמים)';

  @override
  String get dpa => 'הסכם עיבוד נתונים';

  @override
  String durationDaysShort(Object value) {
    return '$valueי';
  }

  @override
  String durationHoursShort(Object value) {
    return '$valueשע';
  }

  @override
  String durationMinutesShort(Object value) {
    return '$valueדק';
  }

  @override
  String durationSecondsShort(Object value) {
    return '$valueשנ';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first $second';
  }

  @override
  String get dwell_time_max => 'משך השהייה הארוך ביותר שהסתיימה';

  @override
  String get dwell_time_max_help =>
      'מציג את משך השהייה הארוך ביותר של אדם או כלי רכב באזור זה במהלך חלון הספירה הנוכחי.\\n\\nמסייע לזהות ביקורים או עצירות ארוכים במיוחד.\\n\\nרק שהיות שהסתיימו נכללות; שהיות שעדיין נמשכות אינן נכללות.';

  @override
  String get dwell_time_mean => 'משך שהייה ממוצע שהסתיימה';

  @override
  String get dwell_time_mean_help =>
      'מציג את משך השהייה הממוצע של אנשים או כלי רכב באזור זה.\\n\\nמשך שהייה ממוצע ארוך יותר עשוי להעיד שלקוחות מבלים יותר זמן באזור זה.\\n\\nרק שהיות שהסתיימו נכללות; שהיות שעדיין נמשכות אינן נכללות.';

  @override
  String get entry => 'כניסות';

  @override
  String get entry_help =>
      'סופר אנשים או כלי רכב שנכנסו לאזור זה במהלך חלון הספירה הנוכחי.\\n\\nכניסה נספרת כאשר אדם או כלי רכב עוברים מחוץ לאזור אל תוך האזור.';

  @override
  String get exit => 'יציאות';

  @override
  String get exit_help =>
      'סופר אנשים או כלי רכב שיצאו מאזור זה במהלך חלון הספירה הנוכחי.\\n\\nיציאה נספרת כאשר אדם או כלי רכב עוברים מתוך האזור אל מחוצה לו.';

  @override
  String get export_observations_action => 'ייצוא';

  @override
  String get export_observations_empty => 'לא נמצאו תצפיות בטווח תאריכים זה.';

  @override
  String get export_observations_failed =>
      'לא ניתן לייצא את התצפיות. אפשר לנסות שוב.';

  @override
  String get export_observations_format => 'פורמט';

  @override
  String get export_observations_from => 'מתאריך';

  @override
  String get export_observations_subtitle =>
      'ייצאו נתוני תנועה גולמיים לניתוח חיצוני, להכנת דוחות מותאמים אישית או לשימוש בכלי בינה מלאכותית.';

  @override
  String get export_observations_title => 'ייצוא תצפיות';

  @override
  String get export_observations_to => 'עד תאריך';

  @override
  String get insight_average_short => 'ממוצע';

  @override
  String insight_based_on_min(Object min) {
    return 'מבוסס על $min דקות · עשוי להשתנות';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return 'מבוסס על $sec שניות · עשוי להשתנות';
  }

  @override
  String get insight_chart_dwell_unit => 'משך ממוצע לכל 5 דקות';

  @override
  String get insight_chart_event_unit => 'אירועים לכל 5 דקות';

  @override
  String get insight_chart_hourly_breakdown => 'פירוט לפי שעה';

  @override
  String get insight_chart_hourly_info =>
      'מציג את הערכים שנרשמו עבור כל שעה שהושלמה. השעה הנוכחית שטרם הסתיימה אינה מוצגת.';

  @override
  String get insight_chart_info_description =>
      'מציג כיצד המדד משתנה לאורך היום בשעון של 24 שעות. כל נקודה מסכמת את השעה הקודמת לפי הנתונים הזמינים מאותו יום בלבד.';

  @override
  String get insight_chart_info_title => 'על התרשים הזה';

  @override
  String get insight_chart_info_units =>
      'בשיעורי התנועה ‎/hr פירושו לשעה ו-k פירושו אלף. לדוגמה 1.5k/hr פירושו 1500 לשעה.';

  @override
  String get insight_chart_live_rate => 'חי';

  @override
  String get insight_chart_occupancy_unit => 'ממוצע עצמים לכל 5 דקות';

  @override
  String get insight_compare_with => 'השוואה ל־';

  @override
  String insight_comparison_period(Object period) {
    return 'בהשוואה ל$period';
  }

  @override
  String get insight_comparison_unavailable => 'השוואה אינה זמינה';

  @override
  String get insight_counting_paused => 'הספירה מושהית';

  @override
  String get insight_counting_paused_last_recorded =>
      'הספירה מושהית · ערך אחרון שנרשם';

  @override
  String get insight_dashboard_title => 'ניתוח תנועה';

  @override
  String get insight_error => 'לא ניתן לטעון נתונים';

  @override
  String get insight_hourly_rate => 'קצב לשעה';

  @override
  String get insight_objects_unit => 'עצמים';

  @override
  String get insight_past_hour_label => 'השעה האחרונה';

  @override
  String get insight_peak => 'שיא';

  @override
  String get insight_per_hour => '/שעה';

  @override
  String get insight_period_breakfast => 'ארוחת בוקר';

  @override
  String get insight_period_dinner => 'ארוחת ערב';

  @override
  String get insight_period_in_progress => 'בתהליך';

  @override
  String get insight_period_lunch => 'ארוחת צהריים';

  @override
  String insight_today_chart(Object metric) {
    return 'היום: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'הוסף אזור';

  @override
  String get interest_areas_screen_add_area_tip => 'הוסף אזור חדש';

  @override
  String get interest_areas_screen_add_point => 'הוסף נקודה';

  @override
  String get interest_areas_screen_add_point_tip => 'הוסף נקודת אזור';

  @override
  String get interest_areas_screen_help =>
      'צייר עד 2 אזורי עניין כדי לעקוב אחר פעילות, כגון מעבר, כניסות ויציאות.';

  @override
  String get interest_areas_screen_remove_area => 'הסר אזור';

  @override
  String get interest_areas_screen_remove_area_tip => 'הסר אזור נבחר';

  @override
  String get interest_areas_screen_remove_point => 'הסר נקודה';

  @override
  String get interest_areas_screen_remove_point_tip => 'הסר נקודה נבחרת';

  @override
  String get interest_areas_screen_reset => 'איפוס';

  @override
  String get interest_areas_screen_reset_confirm =>
      'האם אתה בטוח שברצונך להסיר את כל אזורי העניין?';

  @override
  String get interest_areas_screen_reset_tip =>
      'הסר את כל אזורי העניין הקיימים';

  @override
  String get language_screen_language => 'שפה';

  @override
  String get language_screen_subtitle => 'בחר את השפה שבה תשתמש האפליקציה.';

  @override
  String get local_only_screen_body =>
      'מצב \'מכשיר מקומי בלבד\' מאפשר לך לנסות זיהוי ומעקב מצלמה מבוסס בינה מלאכותית מבלי להעלות נתונים. כל נתוני התנועה מעובדים רק במכשיר הזה, מושלם לבדיקה לפני חיבור לשרת.';

  @override
  String get local_only_screen_use_action => 'השתמש במכשיר המקומי בלבד';

  @override
  String get local_screen_text =>
      'Piyuo Counter יפעל כולו במכשיר זה.\\nנתוני הסטטיסטיקה יישמרו במכשיר זה בלבד ולא יועלו.\\nבהמשך תוכל להתחבר ל-Piyuo Cloud או לשרת שלך דרך ההגדרות.';

  @override
  String get main_screen_about => 'אודות';

  @override
  String get main_screen_interest_area_empty => 'הוסף';

  @override
  String get main_screen_interest_areas => 'אזורים';

  @override
  String get main_screen_latest_upload => 'העלאה אחרונה';

  @override
  String get main_screen_server_none => 'הנתונים נשמרים במכשיר זה בלבד';

  @override
  String get main_screen_server_personal => 'הנתונים מועלים מדי שעה אל';

  @override
  String get main_screen_settings => 'הגדרות';

  @override
  String get main_screen_target => 'פריט';

  @override
  String get main_screen_upload_logs => 'העלאת יומנים';

  @override
  String get main_screen_video_sources => 'מקור וידאו';

  @override
  String get metric_events => 'אירועים';

  @override
  String get metric_live => 'בשידור חי';

  @override
  String get metric_show_less => 'הצג פחות';

  @override
  String get metric_show_more => 'הצג עוד';

  @override
  String get metric_statistics => 'סטטיסטיקות';

  @override
  String get metrics_counting_all => 'הכול';

  @override
  String get metrics_counting_done => 'הושלם';

  @override
  String get metrics_counting_in_progress => 'בתהליך';

  @override
  String get metrics_counting_missing => 'חסר';

  @override
  String get metrics_counting_window => 'סטטיסטיקות לכל פרק זמן של 5 דקות';

  @override
  String get observation_screen_count => 'ספירה';

  @override
  String get observation_screen_no_data => 'אין נתונים';

  @override
  String get observation_screen_no_observations => 'אין תצפיות';

  @override
  String get observation_screen_observed => 'נצפה';

  @override
  String get observation_screen_observed_count => 'המספר שנצפה';

  @override
  String get observation_screen_observed_time => 'זמן התצפית';

  @override
  String get observation_screen_rate_calculation =>
      'המספר שנצפה ÷ שניות שנצפו × שניות בשעה';

  @override
  String get observation_screen_subtotal => 'סכום ביניים';

  @override
  String get observation_screen_time => 'זמן';

  @override
  String get observation_screen_total => 'סך הכול';

  @override
  String get observation_status_interrupted => 'הופסק זמנית';

  @override
  String get observation_status_interrupted_description =>
      'שידור המצלמה נקטע. הספירה עשויה להתחדש אוטומטית.';

  @override
  String get observation_status_live => 'פעיל';

  @override
  String get observation_status_live_description =>
      'המצלמה פעילה והספירה מתבצעת.';

  @override
  String get observation_status_stopped => 'הופסק';

  @override
  String get observation_status_stopped_description => 'הספירה הופסקה.';

  @override
  String get occupancy => 'מספר נוכחי';

  @override
  String get occupancy_max => 'מספר מרבי';

  @override
  String get occupancy_max_help =>
      'מציג את המספר הגבוה ביותר של אנשים או כלי רכב שנמצאו באזור זה בו-זמנית במהלך חלון הספירה הנוכחי.\\n\\nמסייע לזהות זמני עומס או שיאי תנועה.';

  @override
  String get occupancy_mean => 'מספר ממוצע';

  @override
  String get occupancy_mean_help =>
      'מציג את מספר האנשים או כלי הרכב הממוצע באזור זה במהלך חלון הספירה הנוכחי.\\n\\nמסייע להבין עד כמה האזור היה עמוס לאורך כל חלון הספירה.';

  @override
  String get onboarding_back_action => 'חזרה';

  @override
  String get onboarding_cta_no_server => 'מעדיפים לא להעלות נתונים?';

  @override
  String get onboarding_cta_title => 'לאן יישלחו הנתונים שלך?';

  @override
  String get onboarding_free_no_account => 'חינם לשימוש. אין צורך בחשבון.';

  @override
  String get onboarding_intro_text1 =>
      'הבינו במבט אחד את תנועת האנשים והרכבים.\\nראו את היקפי התנועה בכל שעה, זהו שעות עמוסות והשוו דפוסים לאורך זמן.';

  @override
  String get onboarding_intro_text2 =>
      'מדדו במקביל תנועה חולפת ושהייה, כניסות ויציאות, מספר הנוכחים ומשך השהייה שלהם.';

  @override
  String get onboarding_intro_text3 =>
      'פשוט כוונו את המצלמה והתחילו לספור.\\nהבינה המלאכותית מזהה ועוקבת אחר אנשים וכלי רכב בזמן אמת ישירות במכשיר שלכם.';

  @override
  String get onboarding_intro_text4 =>
      'השתמשו באפשרות שליחת הנתונים כדי לשתף אוטומטית נתוני תנועה עם Piyuo Cloud או עם השרת שלכם לניתוח מעמיק יותר.\\nמשותפים רק נתונים סטטיסטיים אנונימיים. הסרטונים והתמונות שלכם לעולם אינם עוזבים את המכשיר.';

  @override
  String get onboarding_intro_title1 => 'תובנות תנועה בזמן אמת';

  @override
  String get onboarding_intro_title2 => 'יותר מסתם ספירה';

  @override
  String get onboarding_intro_title3 => 'מופעל באמצעות בינה מלאכותית במכשיר';

  @override
  String get onboarding_intro_title4 => 'מעבר למכשיר שלך';

  @override
  String get onboarding_next_action => 'הבא';

  @override
  String get onboarding_skip_action => 'דלג על ההקדמה';

  @override
  String get onboarding_start_action => 'התחל';

  @override
  String get pass_by => 'תנועה חולפת';

  @override
  String get pass_by_help =>
      'סופר אנשים או כלי רכב שעברו דרך אזור זה במהלך חלון הספירה הנוכחי.\\n\\nכל אדם או כלי רכב נספר פעם אחת בלבד עבור כל מעבר באזור.';

  @override
  String get payloads_screen_area => 'אזור';

  @override
  String get payloads_screen_confidence => 'רמת ביטחון';

  @override
  String get payloads_screen_coverage => 'כיסוי';

  @override
  String get payloads_screen_delivered => 'נמסר';

  @override
  String get payloads_screen_dwell_time_group => 'זמן שהייה';

  @override
  String get payloads_screen_failed_load => 'לא ניתן לטעון את התצפיות האחרונות';

  @override
  String get payloads_screen_footer_period => 'תצפית של 5 דקות';

  @override
  String get payloads_screen_frame_processed => 'פריימים שעובדו';

  @override
  String get payloads_screen_hour_not_exists => 'שעה זו כבר אינה קיימת.';

  @override
  String get payloads_screen_missing_time => 'זמן חסר';

  @override
  String get payloads_screen_no_payloads => 'אין עדיין תצפיות.';

  @override
  String get payloads_screen_observation_quality => 'איכות התצפית';

  @override
  String get payloads_screen_occupancy_group => 'תפוסה';

  @override
  String get payloads_screen_payload_not_exists => 'התצפית הזו כבר אינה קיימת.';

  @override
  String get payloads_screen_pending => 'בהמתנה להעלאה';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count בהמתנה להעלאה';
  }

  @override
  String get payloads_screen_process_fps => 'עיבוד FPS';

  @override
  String get payloads_screen_report_title => 'תצפית תנועה';

  @override
  String get payloads_screen_resend => 'שלח שוב';

  @override
  String get payloads_screen_select_first => 'יש לבחור תחילה לפחות תצפית אחת.';

  @override
  String get payloads_screen_traffic_group => 'תנועה';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count הועלו';
  }

  @override
  String get personal_custom_screen_api_documentation_action => 'תיעוד API';

  @override
  String get personal_custom_screen_build_server =>
      'זקוק לעזרה בהגדרת השרת שלך?\\nעיין בתיעוד ה-API ובדוגמאות השרת שלנו.';

  @override
  String get personal_custom_screen_help_action => 'פתח את תיעוד ה-API';

  @override
  String get personal_custom_screen_reset_action => 'התחל מחדש';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'אין בעיה. Piyuo Counter ימשיך לנסות לשלוח את הנתונים שלך.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'השרת עדיין לא מוכן?';

  @override
  String get personal_custom_screen_url_description =>
      'נתוני התנועה יישלחו לכתובת URL זו.';

  @override
  String get personal_custom_success_screen_help =>
      'הקש על Start למטה כדי להתחיל בספירה.';

  @override
  String get personal_custom_success_screen_help1 =>
      'הסטטיסטיקות מועלות אוטומטית כל שעה.\\nניתן גם להעלות אותן ידנית ממסך יומני ההעלאה.';

  @override
  String get personal_custom_success_screen_help2 =>
      'השרת שלך עדיין לא צריך להיות מקוון.\\nהתחל לספור עכשיו. תוכל להשלים את בניית השרת שלך ולבדוק אותו מאוחר יותר. נתוני התנועה יישארו במכשיר זה עד שיועלו בהצלחה.';

  @override
  String get personal_custom_success_screen_send_to => 'נתוני התנועה יישלחו אל';

  @override
  String get personal_custom_success_screen_title => 'השרת שלך מוכן';

  @override
  String get piyuo_server_screen_cloud_url_label => 'כתובת ה-Piyuo Cloud שלך';

  @override
  String get piyuo_server_screen_copy_action => 'העתק URL';

  @override
  String get piyuo_server_screen_copy_success => 'כתובת ה-URL הועתקה';

  @override
  String get piyuo_server_screen_saving_action => 'שומר...';

  @override
  String get piyuo_server_screen_start =>
      'לחץ על \"Start\" למטה כדי להתחיל בספירה.';

  @override
  String get piyuo_server_screen_url_help =>
      'לוח המחוונים האישי שלך ב-Piyuo Cloud מוכן בכתובת URL זו.';

  @override
  String get piyuo_server_screen_url_remember =>
      'שמור כתובת URL זו כדי לגשת ללוח המחוונים שלך ממכשיר אחר.';

  @override
  String get piyuo_server_screen_use_action => 'השתמש ב-Piyuo Cloud';

  @override
  String get privacy => 'מדיניות פרטיות';

  @override
  String get product_copyright => 'כל הזכויות שמורות © 2026';

  @override
  String get product_desc => 'ספירת אנשים וכלי רכב באמצעות בינה מלאכותית.';

  @override
  String get settings_screen_custom_subtitle =>
      'שלח נתוני תנועה ישירות לשרת או למסד הנתונים שלך.';

  @override
  String get settings_screen_custom_title => 'השתמש בשרת מותאם אישית';

  @override
  String get settings_screen_data_server_label => 'שרת נתונים';

  @override
  String get settings_screen_delete_upload_logs => 'מחיקת יומני העלאה';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'פעולה זו תמחק לצמיתות את היסטוריית ההעלאות בלבד. נתוני התנועה שבתור יישמרו.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'יומני ההעלאה נמחקו.';

  @override
  String get settings_screen_language_title => 'שפה';

  @override
  String get settings_screen_local_subtitle =>
      'אחסן נתוני תנועה במכשיר זה בלבד. שום דבר לא יועלה.';

  @override
  String get settings_screen_local_title => 'המכשיר המקומי בלבד';

  @override
  String get settings_screen_misc_label => 'שונות';

  @override
  String get settings_screen_object_detection => 'מה לספור';

  @override
  String get settings_screen_piyuo_subtitle =>
      'שמור את נתוני התנועה ב-Piyuo Cloud עם לוחות מחוונים ותובנות עסקיות.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'פעולה זו תמחק את כל הנתונים ותתחיל מחדש. לא ניתן לבטל פעולה זו.';

  @override
  String get settings_screen_reset_all_data_title => 'לאפס את כל הנתונים?';

  @override
  String get settings_screen_subscription_body =>
      'נהל את המינוי ופרטי החיוב שלך';

  @override
  String get settings_screen_subscription_title => 'מינוי';

  @override
  String get stagnant => 'שהייה';

  @override
  String get stagnant_help =>
      'סופר אנשים או כלי רכב שנשארו באזור זה לפחות למשך זמן השהייה שהוגדר.\\n\\nברירת המחדל של זמן השהייה היא 15 שניות וניתן לשנות אותה בהגדרות.';

  @override
  String get telemetry_error_connection_refused =>
      'לא ניתן להתחבר לשרת. בדוק את כתובת השרת, ודא שהוא מקוון ונסה שוב.';

  @override
  String get telemetry_error_connection_reset =>
      'החיבור אופס. בדוק את חיבור האינטרנט שלך ונסה שוב.';

  @override
  String get telemetry_error_connection_timeout =>
      'החיבור התעכב יותר מדי בתגובה. בדוק את חיבור האינטרנט שלך ונסה שוב.';

  @override
  String get telemetry_error_database_error => 'הכתיבה למסד הנתונים נכשלה.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'לא ניתן היה למצוא את כתובת השרת. בדוק את חיבור האינטרנט או את כתובת ה-URL של השרת.';

  @override
  String get telemetry_error_http_error_status =>
      'השרת דחה את הבקשה. נסה שוב מאוחר יותר.';

  @override
  String get telemetry_error_http_unknown_error =>
      'אירעה שגיאה בלתי צפויה בעת התקשורת עם השרת.';

  @override
  String get telemetry_error_invalid_url =>
      'כתובת השרת אינה תקינה. בדוק את ההגדרות שלך.';

  @override
  String get telemetry_error_network_error =>
      'אירעה שגיאת רשת. בדוק את חיבור האינטרנט שלך ונסה שוב.';

  @override
  String get telemetry_error_socket_error =>
      'אירעה בעיית חיבור לרשת. בדוק את חיבור האינטרנט שלך.';

  @override
  String get telemetry_error_transport_exception =>
      'לא ניתן לשלוח את הנתונים. בדוק את החיבור לרשת ואת הגדרות שרת הנתונים ונסה שוב.';

  @override
  String get telemetry_error_unknown_error => 'אירעה שגיאה בלתי צפויה.';

  @override
  String get terms => 'תנאי השירות';

  @override
  String get traffic_period_custom_day => 'יום מותאם אישית';

  @override
  String get traffic_period_last_month => 'ממוצע החודש שעבר';

  @override
  String get traffic_period_last_week => 'אותו יום בשבוע שעבר';

  @override
  String get traffic_period_last_year => 'ממוצע השנה שעברה';

  @override
  String get traffic_period_live_today => 'היום בזמן אמת';

  @override
  String get traffic_period_today => 'היום';

  @override
  String get traffic_period_yesterday => 'אתמול';

  @override
  String get upload_screen_attempt_time => 'זמן הניסיון:';

  @override
  String get upload_screen_error => 'שגיאה:';

  @override
  String get upload_screen_failed => 'נכשל';

  @override
  String get upload_screen_load_error => 'לא ניתן לטעון את יומני ההעלאה.';

  @override
  String get upload_screen_log_not_exists => 'יומן ההעלאה אינו זמין עוד.';

  @override
  String get upload_screen_next => 'ההעלאה הבאה ב־...';

  @override
  String get upload_screen_next_upload_prefix => 'ההעלאה הבאה ב־';

  @override
  String get upload_screen_no_data_server => 'אנא הגדר תחילה את שרת הנתונים.';

  @override
  String get upload_screen_no_logs => 'אין עדיין העלאות.';

  @override
  String get upload_screen_payload_count => 'מספר התצפיות';

  @override
  String get upload_screen_payload_count_label => 'מספר התצפיות:';

  @override
  String get upload_screen_payload_size => 'גודל הנתונים:';

  @override
  String get upload_screen_result => 'תוצאה:';

  @override
  String get upload_screen_retry => 'מספר ניסיונות חוזרים:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => 'הצלחה';

  @override
  String get upload_screen_today => 'היום';

  @override
  String get upload_screen_upload_now => 'העלה עכשיו';

  @override
  String get upload_screen_upload_success => 'ההעלאה הצליחה.';

  @override
  String get upload_screen_uploading => 'מעלה...';

  @override
  String get upload_screen_yesterday => 'אתמול';

  @override
  String get uploads_screen_subtitle =>
      'אפשר להעלות תצפיות ולנסות שוב במשך 7 ימים.';

  @override
  String get uploads_screen_title => 'העלאות';

  @override
  String get url_screen_invalid_rtsp_error =>
      'כתובות RTSP חייבות לכלול שם מארח.';

  @override
  String get url_screen_invalid_url_error =>
      'הזן כתובת URL חוקית עם פרוטוקול נתמך.';

  @override
  String get url_screen_subtitle => 'אנא הזן את כתובת השידור החי';

  @override
  String get url_screen_title => 'כתובת שידור חי';

  @override
  String get url_screen_unsupported_scheme_error => ' HTTPS';

  @override
  String get url_screen_url => 'כתובת URL';

  @override
  String get url_screen_url_empty_error => 'אנא הזן כתובת URL של שידור חי.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream או rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => 'מצלמה אחורית';

  @override
  String get video_sources_camera => 'מצלמה';

  @override
  String get video_sources_file => 'קובץ';

  @override
  String get video_sources_front_camera => 'מצלמה קדמית';

  @override
  String get video_sources_live_stream => 'כתובת שידור חי';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'יש לאשר הרשאת מצלמה כדי להשתמש במצלמה';

  @override
  String get video_sources_screen_camera_not_found_title => 'מצלמה לא נמצאה';

  @override
  String get video_sources_screen_import_error =>
      'לא ניתן לייבא את קובץ הווידאו.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'אנא עבור להגדרות ואפשר גישה לתמונות עבור אפליקציה זו.';

  @override
  String get video_sources_screen_select_camera => 'הקש כדי לבחור מצלמה זו';

  @override
  String get video_sources_screen_select_file => 'הקש כדי לבחור קובץ';

  @override
  String get video_sources_screen_select_live =>
      'הקש כדי להגדיר את כתובת ה-URL של השידור החי';

  @override
  String get video_sources_webcam => 'מצלמת רשת';
}
