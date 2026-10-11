import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'localization_ar.dart' deferred as localization_ar;
import 'localization_bn.dart' deferred as localization_bn;
import 'localization_de.dart' deferred as localization_de;
import 'localization_el.dart' deferred as localization_el;
import 'localization_en.dart' deferred as localization_en;
import 'localization_es.dart' deferred as localization_es;
import 'localization_fa.dart' deferred as localization_fa;
import 'localization_fr.dart' deferred as localization_fr;
import 'localization_he.dart' deferred as localization_he;
import 'localization_hi.dart' deferred as localization_hi;
import 'localization_hu.dart' deferred as localization_hu;
import 'localization_id.dart' deferred as localization_id;
import 'localization_it.dart' deferred as localization_it;
import 'localization_ja.dart' deferred as localization_ja;
import 'localization_ko.dart' deferred as localization_ko;
import 'localization_ms.dart' deferred as localization_ms;
import 'localization_my.dart' deferred as localization_my;
import 'localization_nl.dart' deferred as localization_nl;
import 'localization_pl.dart' deferred as localization_pl;
import 'localization_pt.dart' deferred as localization_pt;
import 'localization_ro.dart' deferred as localization_ro;
import 'localization_ru.dart' deferred as localization_ru;
import 'localization_sr.dart' deferred as localization_sr;
import 'localization_th.dart' deferred as localization_th;
import 'localization_tr.dart' deferred as localization_tr;
import 'localization_uk.dart' deferred as localization_uk;
import 'localization_vi.dart' deferred as localization_vi;
import 'localization_zh.dart' deferred as localization_zh;

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of Localization
/// returned by `Localization.of(context)`.
///
/// Applications need to include `Localization.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/localization.dart';
///
/// return MaterialApp(
///   localizationsDelegates: Localization.localizationsDelegates,
///   supportedLocales: Localization.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the Localization.supportedLocales
/// property.
abstract class Localization {
  Localization(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static Localization of(BuildContext context) {
    return Localizations.of<Localization>(context, Localization)!;
  }

  static const LocalizationsDelegate<Localization> delegate =
      _LocalizationDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('he'),
    Locale('hi'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ms'),
    Locale('my'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sr'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('vi'),
    Locale('zh'),
    Locale('zh', 'CN'),
  ];

  /// No description provided for @about_screen_app_version.
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get about_screen_app_version;

  /// No description provided for @about_screen_email_us.
  ///
  /// In en, this message translates to:
  /// **'Email us'**
  String get about_screen_email_us;

  /// No description provided for @about_screen_platform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get about_screen_platform;

  /// No description provided for @appear.
  ///
  /// In en, this message translates to:
  /// **'Appeared'**
  String get appear;

  /// No description provided for @appear_help.
  ///
  /// In en, this message translates to:
  /// **'Counts people or vehicles whose first detected position was inside this area.\\n\\nUseful for understanding where tracking begins.\\n\\n(Primarily intended for advanced users.)'**
  String get appear_help;

  /// No description provided for @business_periods_screen_add.
  ///
  /// In en, this message translates to:
  /// **'Add period'**
  String get business_periods_screen_add;

  /// No description provided for @business_periods_screen_delete_confirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this business period?'**
  String get business_periods_screen_delete_confirm;

  /// No description provided for @business_periods_screen_empty.
  ///
  /// In en, this message translates to:
  /// **'No business periods yet.'**
  String get business_periods_screen_empty;

  /// No description provided for @business_periods_screen_end_time.
  ///
  /// In en, this message translates to:
  /// **'End time'**
  String get business_periods_screen_end_time;

  /// No description provided for @business_periods_screen_invalid_range.
  ///
  /// In en, this message translates to:
  /// **'End time must be after start time.'**
  String get business_periods_screen_invalid_range;

  /// No description provided for @business_periods_screen_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get business_periods_screen_name;

  /// No description provided for @business_periods_screen_start_time.
  ///
  /// In en, this message translates to:
  /// **'Start time'**
  String get business_periods_screen_start_time;

  /// No description provided for @business_periods_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Business periods'**
  String get business_periods_screen_title;

  /// No description provided for @camera_test_screen_help.
  ///
  /// In en, this message translates to:
  /// **'Piyuo Counter uses your camera and on-device AI to count people. First, let\'s make sure your device is compatible.'**
  String get camera_test_screen_help;

  /// No description provided for @camera_test_screen_instruction.
  ///
  /// In en, this message translates to:
  /// **'Point your camera at people. The app will draw boxes around anyone it detects.'**
  String get camera_test_screen_instruction;

  /// No description provided for @camera_test_screen_next.
  ///
  /// In en, this message translates to:
  /// **'Tap Next to continue.'**
  String get camera_test_screen_next;

  /// No description provided for @camera_test_screen_start.
  ///
  /// In en, this message translates to:
  /// **'Tap Start. If asked, allow camera access.'**
  String get camera_test_screen_start;

  /// No description provided for @camera_test_screen_test_failed.
  ///
  /// In en, this message translates to:
  /// **'Test failed!'**
  String get camera_test_screen_test_failed;

  /// No description provided for @camera_test_screen_test_passed.
  ///
  /// In en, this message translates to:
  /// **'Test passed!'**
  String get camera_test_screen_test_passed;

  /// No description provided for @camera_test_screen_title.
  ///
  /// In en, this message translates to:
  /// **'AI Camera Test'**
  String get camera_test_screen_title;

  /// No description provided for @camera_test_screen_wait.
  ///
  /// In en, this message translates to:
  /// **'Waiting for AI to detect people…'**
  String get camera_test_screen_wait;

  /// No description provided for @cta_screen_custom.
  ///
  /// In en, this message translates to:
  /// **'Use Your Own Server'**
  String get cta_screen_custom;

  /// No description provided for @cta_screen_custom_destination.
  ///
  /// In en, this message translates to:
  /// **'Your Own Server'**
  String get cta_screen_custom_destination;

  /// No description provided for @cta_screen_custom_destination_help.
  ///
  /// In en, this message translates to:
  /// **'Send data to your own server.'**
  String get cta_screen_custom_destination_help;

  /// No description provided for @cta_screen_custom_help.
  ///
  /// In en, this message translates to:
  /// **'Send traffic data directly to your own backend or database.'**
  String get cta_screen_custom_help;

  /// No description provided for @cta_screen_destination_intro.
  ///
  /// In en, this message translates to:
  /// **'Choose where to store your traffic data.'**
  String get cta_screen_destination_intro;

  /// No description provided for @cta_screen_footer.
  ///
  /// In en, this message translates to:
  /// **'By continuing, you agree to the Terms of Service, Privacy Policy, and Data Processing Agreement.'**
  String get cta_screen_footer;

  /// No description provided for @cta_screen_invitation.
  ///
  /// In en, this message translates to:
  /// **'Use an Invitation Code'**
  String get cta_screen_invitation;

  /// No description provided for @cta_screen_invitation_help.
  ///
  /// In en, this message translates to:
  /// **'Join an existing organization using an invitation from your administrator.'**
  String get cta_screen_invitation_help;

  /// No description provided for @cta_screen_local.
  ///
  /// In en, this message translates to:
  /// **'Local Device Only'**
  String get cta_screen_local;

  /// No description provided for @cta_screen_local_destination_help.
  ///
  /// In en, this message translates to:
  /// **'Keep all traffic data on this device.'**
  String get cta_screen_local_destination_help;

  /// No description provided for @cta_screen_local_help.
  ///
  /// In en, this message translates to:
  /// **'Store traffic data only on this device. Nothing is uploaded.'**
  String get cta_screen_local_help;

  /// No description provided for @cta_screen_piyuo.
  ///
  /// In en, this message translates to:
  /// **'Use Piyuo Cloud'**
  String get cta_screen_piyuo;

  /// No description provided for @cta_screen_piyuo_help.
  ///
  /// In en, this message translates to:
  /// **'Store traffic data in Piyuo Cloud with dashboards and business insights.'**
  String get cta_screen_piyuo_help;

  /// No description provided for @cta_screen_premium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get cta_screen_premium;

  /// No description provided for @cta_screen_settings_reminder.
  ///
  /// In en, this message translates to:
  /// **'You can change this anytime in Settings.'**
  String get cta_screen_settings_reminder;

  /// No description provided for @cta_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Piyuo Counter creates anonymous traffic statistics every 5 minutes.\\nChoose how you want to store and access your data.'**
  String get cta_screen_title;

  /// No description provided for @current_occupancy.
  ///
  /// In en, this message translates to:
  /// **'Current Count'**
  String get current_occupancy;

  /// No description provided for @current_occupancy_help.
  ///
  /// In en, this message translates to:
  /// **'Shows the current count of people or vehicles in this area.\\n\\nThis count updates in real time and is useful for checking that AI detection matches what you see on screen. It is not included in uploaded telemetry.'**
  String get current_occupancy_help;

  /// No description provided for @custom_server_screen_bearer_saving_action.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get custom_server_screen_bearer_saving_action;

  /// No description provided for @custom_server_screen_server_url_label.
  ///
  /// In en, this message translates to:
  /// **'Server URL'**
  String get custom_server_screen_server_url_label;

  /// No description provided for @detection_screen_confidence.
  ///
  /// In en, this message translates to:
  /// **'Confidence Threshold'**
  String get detection_screen_confidence;

  /// No description provided for @detection_screen_confidence_dialog.
  ///
  /// In en, this message translates to:
  /// **'Controls how certain the AI must be before counting a person or vehicle.\\nLower values\\n• Detect more objects\\n• Better for distant or partially hidden objects\\n• May increase false detections\\nHigher values\\n• Count only high-confidence detections\\n• Reduce false detections\\n• May miss small or difficult objects\\nUse a lower value if the app is missing people or vehicles.\\nUse a higher value if the app is counting shadows, reflections, or other false objects.'**
  String get detection_screen_confidence_dialog;

  /// No description provided for @detection_screen_confidence_help.
  ///
  /// In en, this message translates to:
  /// **'Minimum confidence required to detect an object.'**
  String get detection_screen_confidence_help;

  /// No description provided for @detection_screen_confidence_max_label.
  ///
  /// In en, this message translates to:
  /// **'Strict'**
  String get detection_screen_confidence_max_label;

  /// No description provided for @detection_screen_confidence_min_label.
  ///
  /// In en, this message translates to:
  /// **'Loose'**
  String get detection_screen_confidence_min_label;

  /// No description provided for @detection_screen_disappear.
  ///
  /// In en, this message translates to:
  /// **'Disappear Timeout'**
  String get detection_screen_disappear;

  /// No description provided for @detection_screen_disappear_dialog.
  ///
  /// In en, this message translates to:
  /// **'Determines how long the AI waits before marking an object as disappeared after it is no longer detected.\\nShorter values\\n• Mark objects as disappeared sooner\\n• Better for fast-moving traffic\\n• May mark temporarily hidden objects as disappeared\\nLonger values\\n• Wait longer before marking objects as disappeared\\n• Better when objects are briefly blocked or missed\\n• Delay disappear events'**
  String get detection_screen_disappear_dialog;

  /// No description provided for @detection_screen_disappear_help.
  ///
  /// In en, this message translates to:
  /// **'How long the AI waits before marking an object as disappeared after it can no longer detect it.'**
  String get detection_screen_disappear_help;

  /// No description provided for @detection_screen_disappear_max_label.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get detection_screen_disappear_max_label;

  /// No description provided for @detection_screen_disappear_min_label.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get detection_screen_disappear_min_label;

  /// No description provided for @detection_screen_memory_dialog.
  ///
  /// In en, this message translates to:
  /// **'Controls how long the AI remembers an object after it disappears.\\nIncrease this value if people or vehicles are frequently hidden behind other objects.\\nDecrease this value if objects are incorrectly linked after leaving the scene.'**
  String get detection_screen_memory_dialog;

  /// No description provided for @detection_screen_min_presence.
  ///
  /// In en, this message translates to:
  /// **'Minimum Presence Time'**
  String get detection_screen_min_presence;

  /// No description provided for @detection_screen_min_presence_help.
  ///
  /// In en, this message translates to:
  /// **'An object must remain visible before it can be counted. Longer values help reduce brief false detections.'**
  String get detection_screen_min_presence_help;

  /// No description provided for @detection_screen_min_presence_max_label.
  ///
  /// In en, this message translates to:
  /// **'Safer'**
  String get detection_screen_min_presence_max_label;

  /// No description provided for @detection_screen_min_presence_min_label.
  ///
  /// In en, this message translates to:
  /// **'Faster'**
  String get detection_screen_min_presence_min_label;

  /// No description provided for @detection_screen_minimum_visible.
  ///
  /// In en, this message translates to:
  /// **'Objects must remain visible for this long before they are counted.\\nIncrease this value to ignore brief false detections.\\nDecrease this value if fast-moving people or vehicles are being missed.'**
  String get detection_screen_minimum_visible;

  /// No description provided for @detection_screen_new_track.
  ///
  /// In en, this message translates to:
  /// **'New Track Threshold'**
  String get detection_screen_new_track;

  /// No description provided for @detection_screen_new_track_help.
  ///
  /// In en, this message translates to:
  /// **'Minimum confidence required to start tracking a new object. Lower values may create duplicate tracks.'**
  String get detection_screen_new_track_help;

  /// No description provided for @detection_screen_new_track_max_label.
  ///
  /// In en, this message translates to:
  /// **'Conservative'**
  String get detection_screen_new_track_max_label;

  /// No description provided for @detection_screen_new_track_min_label.
  ///
  /// In en, this message translates to:
  /// **'Aggressive'**
  String get detection_screen_new_track_min_label;

  /// No description provided for @detection_screen_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get detection_screen_reset;

  /// No description provided for @detection_screen_reset_content.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset the detection settings?'**
  String get detection_screen_reset_content;

  /// No description provided for @detection_screen_show_track_id.
  ///
  /// In en, this message translates to:
  /// **'Show Track ID'**
  String get detection_screen_show_track_id;

  /// No description provided for @detection_screen_show_track_id_help.
  ///
  /// In en, this message translates to:
  /// **'Enable this option to show unique track IDs for each tracked object.'**
  String get detection_screen_show_track_id_help;

  /// No description provided for @detection_screen_stagnant.
  ///
  /// In en, this message translates to:
  /// **'Lingering Threshold'**
  String get detection_screen_stagnant;

  /// No description provided for @detection_screen_stagnant_help.
  ///
  /// In en, this message translates to:
  /// **'Minimum time an object must remain in the area before it is counted as Lingering.'**
  String get detection_screen_stagnant_help;

  /// No description provided for @detection_screen_stagnant_max_label.
  ///
  /// In en, this message translates to:
  /// **'Delayed'**
  String get detection_screen_stagnant_max_label;

  /// No description provided for @detection_screen_stagnant_min_label.
  ///
  /// In en, this message translates to:
  /// **'Instant'**
  String get detection_screen_stagnant_min_label;

  /// No description provided for @detection_screen_stagnant_threshold.
  ///
  /// In en, this message translates to:
  /// **'Determines when an object contributes to the Stay count.\\nShorter values\\n• Count stays immediately\\n• Better for quick analysis\\nLonger values\\n• Ignore brief pass-through traffic\\n• Better for occupancy measurement'**
  String get detection_screen_stagnant_threshold;

  /// No description provided for @detection_screen_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Tune how the AI detects and tracks objects.'**
  String get detection_screen_subtitle;

  /// No description provided for @detection_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Tracking & Counting'**
  String get detection_screen_title;

  /// No description provided for @detection_screen_track_dialog.
  ///
  /// In en, this message translates to:
  /// **'Controls when a newly detected object becomes a new track.\\nLower values\\n• Start tracking sooner\\n• Better for fast-moving objects\\n• May create duplicate tracks\\nHigher values\\n• Require stronger evidence before creating a new track\\n• Reduce duplicate tracks\\n• May delay tracking new objects'**
  String get detection_screen_track_dialog;

  /// No description provided for @detection_screen_track_memory.
  ///
  /// In en, this message translates to:
  /// **'Tracking Memory'**
  String get detection_screen_track_memory;

  /// No description provided for @detection_screen_track_memory_help.
  ///
  /// In en, this message translates to:
  /// **'How long to keep tracking an object after it is temporarily lost. Longer values help recover from brief occlusions.'**
  String get detection_screen_track_memory_help;

  /// No description provided for @detection_screen_track_memory_max_label.
  ///
  /// In en, this message translates to:
  /// **'Long'**
  String get detection_screen_track_memory_max_label;

  /// No description provided for @detection_screen_track_memory_min_label.
  ///
  /// In en, this message translates to:
  /// **'Short'**
  String get detection_screen_track_memory_min_label;

  /// No description provided for @detection_type_people.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get detection_type_people;

  /// No description provided for @detection_type_people_help.
  ///
  /// In en, this message translates to:
  /// **'Count people using pedestrian detection'**
  String get detection_type_people_help;

  /// No description provided for @detection_type_screen_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what you want to count'**
  String get detection_type_screen_subtitle;

  /// No description provided for @detection_type_vehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get detection_type_vehicle;

  /// No description provided for @detection_type_vehicle_help.
  ///
  /// In en, this message translates to:
  /// **'Count cars and other vehicles'**
  String get detection_type_vehicle_help;

  /// No description provided for @detection_type_vehicles.
  ///
  /// In en, this message translates to:
  /// **'Vehicles'**
  String get detection_type_vehicles;

  /// No description provided for @device_not_supported_screen_body.
  ///
  /// In en, this message translates to:
  /// **'Piyuo Counter uses your camera to detect pedestrians and vehicles in real time. This device doesn\\\'t have one available.'**
  String get device_not_supported_screen_body;

  /// No description provided for @device_not_supported_screen_footer_hint.
  ///
  /// In en, this message translates to:
  /// **'Try opening this app on your phone'**
  String get device_not_supported_screen_footer_hint;

  /// No description provided for @device_not_supported_screen_requirement_camera.
  ///
  /// In en, this message translates to:
  /// **'A smartphone or tablet with a camera'**
  String get device_not_supported_screen_requirement_camera;

  /// No description provided for @device_not_supported_screen_requirement_platform.
  ///
  /// In en, this message translates to:
  /// **'iOS or Android device recommended'**
  String get device_not_supported_screen_requirement_platform;

  /// No description provided for @device_not_supported_screen_requirements_title.
  ///
  /// In en, this message translates to:
  /// **'What you need'**
  String get device_not_supported_screen_requirements_title;

  /// No description provided for @device_not_supported_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Camera not found'**
  String get device_not_supported_screen_title;

  /// No description provided for @disappear.
  ///
  /// In en, this message translates to:
  /// **'Disappeared'**
  String get disappear;

  /// No description provided for @disappear_help.
  ///
  /// In en, this message translates to:
  /// **'Counts people or vehicles whose last detected position was inside this area.\\n\\nTracking ends after the configured Disappear Time if the person or vehicle is no longer detected.\\n\\n(Primarily intended for advanced users.)'**
  String get disappear_help;

  /// No description provided for @dpa.
  ///
  /// In en, this message translates to:
  /// **'Data Processing Agreement'**
  String get dpa;

  /// No description provided for @durationDaysShort.
  ///
  /// In en, this message translates to:
  /// **'{value}d'**
  String durationDaysShort(Object value);

  /// No description provided for @durationHoursShort.
  ///
  /// In en, this message translates to:
  /// **'{value}h'**
  String durationHoursShort(Object value);

  /// No description provided for @durationMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{value}m'**
  String durationMinutesShort(Object value);

  /// No description provided for @durationSecondsShort.
  ///
  /// In en, this message translates to:
  /// **'{value}s'**
  String durationSecondsShort(Object value);

  /// No description provided for @durationTwoUnit.
  ///
  /// In en, this message translates to:
  /// **'{first} {second}'**
  String durationTwoUnit(Object first, Object second);

  /// No description provided for @dwell_time_max.
  ///
  /// In en, this message translates to:
  /// **'Longest Completed Stay'**
  String get dwell_time_max;

  /// No description provided for @dwell_time_max_help.
  ///
  /// In en, this message translates to:
  /// **'Shows the longest time a person or vehicle stayed in this area during the current counting window.\\n\\nUseful for identifying unusually long visits or stops.\\n\\nOnly completed stays are included; ongoing stays are excluded.'**
  String get dwell_time_max_help;

  /// No description provided for @dwell_time_mean.
  ///
  /// In en, this message translates to:
  /// **'Avg. Completed Stay'**
  String get dwell_time_mean;

  /// No description provided for @dwell_time_mean_help.
  ///
  /// In en, this message translates to:
  /// **'Shows the average time people or vehicles stayed in this area.\\n\\nA longer average stay may indicate customers are spending more time in this area.\\n\\nOnly completed stays are included; ongoing stays are excluded.'**
  String get dwell_time_mean_help;

  /// No description provided for @entry.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get entry;

  /// No description provided for @entry_help.
  ///
  /// In en, this message translates to:
  /// **'Counts people or vehicles that entered this area during the current counting window.\\n\\nAn entry is counted when a person or vehicle moves from outside the area to inside.'**
  String get entry_help;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Exits'**
  String get exit;

  /// No description provided for @exit_help.
  ///
  /// In en, this message translates to:
  /// **'Counts people or vehicles that left this area during the current counting window.\\n\\nAn exit is counted when a person or vehicle moves from inside the area to outside.'**
  String get exit_help;

  /// No description provided for @export_observations_action.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export_observations_action;

  /// No description provided for @export_observations_empty.
  ///
  /// In en, this message translates to:
  /// **'No observations found for this date range.'**
  String get export_observations_empty;

  /// No description provided for @export_observations_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not export observations. Try again.'**
  String get export_observations_failed;

  /// No description provided for @export_observations_format.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get export_observations_format;

  /// No description provided for @export_observations_from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get export_observations_from;

  /// No description provided for @export_observations_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Export raw traffic data for external analysis, custom reports, or use with AI tools.'**
  String get export_observations_subtitle;

  /// No description provided for @export_observations_title.
  ///
  /// In en, this message translates to:
  /// **'Export observations'**
  String get export_observations_title;

  /// No description provided for @export_observations_to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get export_observations_to;

  /// No description provided for @insight_average_short.
  ///
  /// In en, this message translates to:
  /// **'avg.'**
  String get insight_average_short;

  /// No description provided for @insight_based_on_min.
  ///
  /// In en, this message translates to:
  /// **'Based on {min} min · May fluctuate'**
  String insight_based_on_min(Object min);

  /// No description provided for @insight_based_on_sec.
  ///
  /// In en, this message translates to:
  /// **'Based on {sec} sec · May fluctuate'**
  String insight_based_on_sec(Object sec);

  /// No description provided for @insight_chart_dwell_unit.
  ///
  /// In en, this message translates to:
  /// **'Avg. duration per 5 min'**
  String get insight_chart_dwell_unit;

  /// No description provided for @insight_chart_event_unit.
  ///
  /// In en, this message translates to:
  /// **'Events per 5 min'**
  String get insight_chart_event_unit;

  /// No description provided for @insight_chart_hourly_breakdown.
  ///
  /// In en, this message translates to:
  /// **'Hourly breakdown'**
  String get insight_chart_hourly_breakdown;

  /// No description provided for @insight_chart_hourly_info.
  ///
  /// In en, this message translates to:
  /// **'Shows recorded values for each complete clock hour. The current incomplete hour is hidden.'**
  String get insight_chart_hourly_info;

  /// No description provided for @insight_chart_info_description.
  ///
  /// In en, this message translates to:
  /// **'Shows how this metric changes throughout the day using a 24-hour clock. Each point summarizes the previous hour using available observations from that day only.'**
  String get insight_chart_info_description;

  /// No description provided for @insight_chart_info_title.
  ///
  /// In en, this message translates to:
  /// **'About this chart'**
  String get insight_chart_info_title;

  /// No description provided for @insight_chart_info_units.
  ///
  /// In en, this message translates to:
  /// **'For traffic rates, /hr means per hour, and k means thousand. For example, 1.5k/hr means 1,500 per hour.'**
  String get insight_chart_info_units;

  /// No description provided for @insight_chart_live_rate.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get insight_chart_live_rate;

  /// No description provided for @insight_chart_occupancy_unit.
  ///
  /// In en, this message translates to:
  /// **'Avg. objects per 5 min'**
  String get insight_chart_occupancy_unit;

  /// No description provided for @insight_compare_with.
  ///
  /// In en, this message translates to:
  /// **'Compare with'**
  String get insight_compare_with;

  /// No description provided for @insight_comparison_period.
  ///
  /// In en, this message translates to:
  /// **'vs. {period}'**
  String insight_comparison_period(Object period);

  /// No description provided for @insight_comparison_unavailable.
  ///
  /// In en, this message translates to:
  /// **'Comparison unavailable'**
  String get insight_comparison_unavailable;

  /// No description provided for @insight_counting_paused.
  ///
  /// In en, this message translates to:
  /// **'Counting paused'**
  String get insight_counting_paused;

  /// No description provided for @insight_counting_paused_last_recorded.
  ///
  /// In en, this message translates to:
  /// **'Counting paused · Last recorded'**
  String get insight_counting_paused_last_recorded;

  /// No description provided for @insight_dashboard_title.
  ///
  /// In en, this message translates to:
  /// **'Traffic Insights'**
  String get insight_dashboard_title;

  /// No description provided for @insight_error.
  ///
  /// In en, this message translates to:
  /// **'Unable to load insights'**
  String get insight_error;

  /// No description provided for @insight_hourly_rate.
  ///
  /// In en, this message translates to:
  /// **'Hourly rate'**
  String get insight_hourly_rate;

  /// No description provided for @insight_objects_unit.
  ///
  /// In en, this message translates to:
  /// **'objects'**
  String get insight_objects_unit;

  /// No description provided for @insight_past_hour_label.
  ///
  /// In en, this message translates to:
  /// **'Past hour'**
  String get insight_past_hour_label;

  /// No description provided for @insight_peak.
  ///
  /// In en, this message translates to:
  /// **'Peak'**
  String get insight_peak;

  /// No description provided for @insight_per_hour.
  ///
  /// In en, this message translates to:
  /// **'/hr'**
  String get insight_per_hour;

  /// No description provided for @insight_period_breakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get insight_period_breakfast;

  /// No description provided for @insight_period_dinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get insight_period_dinner;

  /// No description provided for @insight_period_in_progress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get insight_period_in_progress;

  /// No description provided for @insight_period_lunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get insight_period_lunch;

  /// No description provided for @insight_today_chart.
  ///
  /// In en, this message translates to:
  /// **'Today: {metric}'**
  String insight_today_chart(Object metric);

  /// No description provided for @interest_areas_screen_add_area.
  ///
  /// In en, this message translates to:
  /// **'Add area'**
  String get interest_areas_screen_add_area;

  /// No description provided for @interest_areas_screen_add_area_tip.
  ///
  /// In en, this message translates to:
  /// **'Add area'**
  String get interest_areas_screen_add_area_tip;

  /// No description provided for @interest_areas_screen_add_point.
  ///
  /// In en, this message translates to:
  /// **'Add point'**
  String get interest_areas_screen_add_point;

  /// No description provided for @interest_areas_screen_add_point_tip.
  ///
  /// In en, this message translates to:
  /// **'Add area point'**
  String get interest_areas_screen_add_point_tip;

  /// No description provided for @interest_areas_screen_help.
  ///
  /// In en, this message translates to:
  /// **'Draw up to 2 interest areas to track activity, such as pass-by, entries, and exits.'**
  String get interest_areas_screen_help;

  /// No description provided for @interest_areas_screen_remove_area.
  ///
  /// In en, this message translates to:
  /// **'Remove area'**
  String get interest_areas_screen_remove_area;

  /// No description provided for @interest_areas_screen_remove_area_tip.
  ///
  /// In en, this message translates to:
  /// **'Remove selected area'**
  String get interest_areas_screen_remove_area_tip;

  /// No description provided for @interest_areas_screen_remove_point.
  ///
  /// In en, this message translates to:
  /// **'Remove point'**
  String get interest_areas_screen_remove_point;

  /// No description provided for @interest_areas_screen_remove_point_tip.
  ///
  /// In en, this message translates to:
  /// **'Remove selected point'**
  String get interest_areas_screen_remove_point_tip;

  /// No description provided for @interest_areas_screen_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get interest_areas_screen_reset;

  /// No description provided for @interest_areas_screen_reset_confirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove all interest areas?'**
  String get interest_areas_screen_reset_confirm;

  /// No description provided for @interest_areas_screen_reset_tip.
  ///
  /// In en, this message translates to:
  /// **'Remove all existing interest areas'**
  String get interest_areas_screen_reset_tip;

  /// No description provided for @language_screen_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language_screen_language;

  /// No description provided for @language_screen_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the language used in the app.'**
  String get language_screen_subtitle;

  /// No description provided for @local_only_screen_body.
  ///
  /// In en, this message translates to:
  /// **'Local Device Only mode lets you try AI camera detection and tracking without uploading any data. All foot traffic stats are processed only on this device, great for testing before you connect to a server.'**
  String get local_only_screen_body;

  /// No description provided for @local_only_screen_use_action.
  ///
  /// In en, this message translates to:
  /// **'Use Local Device Only'**
  String get local_only_screen_use_action;

  /// No description provided for @local_screen_text.
  ///
  /// In en, this message translates to:
  /// **'Piyuo Counter will run entirely on this device.\\nTraffic statistics will be stored on this device only and won\'t be uploaded.\\nYou can connect to Piyuo Cloud or your own server later in Settings.'**
  String get local_screen_text;

  /// No description provided for @main_screen_about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get main_screen_about;

  /// No description provided for @main_screen_interest_area_empty.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get main_screen_interest_area_empty;

  /// No description provided for @main_screen_interest_areas.
  ///
  /// In en, this message translates to:
  /// **'Areas'**
  String get main_screen_interest_areas;

  /// No description provided for @main_screen_latest_upload.
  ///
  /// In en, this message translates to:
  /// **'Latest upload'**
  String get main_screen_latest_upload;

  /// No description provided for @main_screen_server_none.
  ///
  /// In en, this message translates to:
  /// **'Stored on this device only'**
  String get main_screen_server_none;

  /// No description provided for @main_screen_server_personal.
  ///
  /// In en, this message translates to:
  /// **'Data uploads hourly to'**
  String get main_screen_server_personal;

  /// No description provided for @main_screen_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get main_screen_settings;

  /// No description provided for @main_screen_target.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get main_screen_target;

  /// No description provided for @main_screen_upload_logs.
  ///
  /// In en, this message translates to:
  /// **'Upload Logs'**
  String get main_screen_upload_logs;

  /// No description provided for @main_screen_video_sources.
  ///
  /// In en, this message translates to:
  /// **'Video Source'**
  String get main_screen_video_sources;

  /// No description provided for @metric_events.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get metric_events;

  /// No description provided for @metric_live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get metric_live;

  /// No description provided for @metric_show_less.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get metric_show_less;

  /// No description provided for @metric_show_more.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get metric_show_more;

  /// No description provided for @metric_statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get metric_statistics;

  /// No description provided for @metrics_counting_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get metrics_counting_all;

  /// No description provided for @metrics_counting_done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get metrics_counting_done;

  /// No description provided for @metrics_counting_in_progress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get metrics_counting_in_progress;

  /// No description provided for @metrics_counting_missing.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get metrics_counting_missing;

  /// No description provided for @metrics_counting_window.
  ///
  /// In en, this message translates to:
  /// **'Statistics for Each 5-Minute Period'**
  String get metrics_counting_window;

  /// No description provided for @observation_screen_count.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get observation_screen_count;

  /// No description provided for @observation_screen_no_data.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get observation_screen_no_data;

  /// No description provided for @observation_screen_no_observations.
  ///
  /// In en, this message translates to:
  /// **'No observations'**
  String get observation_screen_no_observations;

  /// No description provided for @observation_screen_observed.
  ///
  /// In en, this message translates to:
  /// **'Observed'**
  String get observation_screen_observed;

  /// No description provided for @observation_screen_observed_count.
  ///
  /// In en, this message translates to:
  /// **'Observed count'**
  String get observation_screen_observed_count;

  /// No description provided for @observation_screen_observed_time.
  ///
  /// In en, this message translates to:
  /// **'Observed time'**
  String get observation_screen_observed_time;

  /// No description provided for @observation_screen_rate_calculation.
  ///
  /// In en, this message translates to:
  /// **'Count ÷ observed seconds × seconds per hour'**
  String get observation_screen_rate_calculation;

  /// No description provided for @observation_screen_subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get observation_screen_subtotal;

  /// No description provided for @observation_screen_time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get observation_screen_time;

  /// No description provided for @observation_screen_total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get observation_screen_total;

  /// No description provided for @observation_status_interrupted.
  ///
  /// In en, this message translates to:
  /// **'Interrupted'**
  String get observation_status_interrupted;

  /// No description provided for @observation_status_interrupted_description.
  ///
  /// In en, this message translates to:
  /// **'Camera feed interrupted. Counting may resume automatically.'**
  String get observation_status_interrupted_description;

  /// No description provided for @observation_status_live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get observation_status_live;

  /// No description provided for @observation_status_live_description.
  ///
  /// In en, this message translates to:
  /// **'Camera is active and counting is running.'**
  String get observation_status_live_description;

  /// No description provided for @observation_status_stopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get observation_status_stopped;

  /// No description provided for @observation_status_stopped_description.
  ///
  /// In en, this message translates to:
  /// **'Counting has stopped.'**
  String get observation_status_stopped_description;

  /// No description provided for @occupancy.
  ///
  /// In en, this message translates to:
  /// **'Current Count'**
  String get occupancy;

  /// No description provided for @occupancy_max.
  ///
  /// In en, this message translates to:
  /// **'Maximum Occupancy'**
  String get occupancy_max;

  /// No description provided for @occupancy_max_help.
  ///
  /// In en, this message translates to:
  /// **'Shows the highest number of people or vehicles in this area at the same time during the current counting window.\\n\\nUseful for identifying peak crowd or traffic levels.'**
  String get occupancy_max_help;

  /// No description provided for @occupancy_mean.
  ///
  /// In en, this message translates to:
  /// **'Average Occupancy'**
  String get occupancy_mean;

  /// No description provided for @occupancy_mean_help.
  ///
  /// In en, this message translates to:
  /// **'Shows the average number of people or vehicles in this area during the current counting window.\\n\\nThis helps measure how busy the area was over the entire counting window.'**
  String get occupancy_mean_help;

  /// No description provided for @onboarding_back_action.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboarding_back_action;

  /// No description provided for @onboarding_cta_no_server.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to upload data?'**
  String get onboarding_cta_no_server;

  /// No description provided for @onboarding_cta_title.
  ///
  /// In en, this message translates to:
  /// **'Where should your data go?'**
  String get onboarding_cta_title;

  /// No description provided for @onboarding_free_no_account.
  ///
  /// In en, this message translates to:
  /// **'Free to use. No account required.'**
  String get onboarding_free_no_account;

  /// No description provided for @onboarding_intro_text1.
  ///
  /// In en, this message translates to:
  /// **'Understand people and vehicle traffic at a glance.\\nSee hourly traffic rates, discover busy periods, and compare traffic patterns over time.'**
  String get onboarding_intro_text1;

  /// No description provided for @onboarding_intro_text2.
  ///
  /// In en, this message translates to:
  /// **'Measure Pass-by Traffic, Lingering Traffic, entries, exits, how many are present, and how long they stay — all at the same time.'**
  String get onboarding_intro_text2;

  /// No description provided for @onboarding_intro_text3.
  ///
  /// In en, this message translates to:
  /// **'Simply point your camera and start counting.\\nAI automatically detects and tracks people and vehicles in real time, directly on your device.'**
  String get onboarding_intro_text3;

  /// No description provided for @onboarding_intro_text4.
  ///
  /// In en, this message translates to:
  /// **'Use Send Data to automatically share traffic statistics with Piyuo Cloud or your own server for deeper analysis.\\nOnly anonymous statistics are shared. Your video and images never leave your device.'**
  String get onboarding_intro_text4;

  /// No description provided for @onboarding_intro_title1.
  ///
  /// In en, this message translates to:
  /// **'Real-Time Traffic Insights'**
  String get onboarding_intro_title1;

  /// No description provided for @onboarding_intro_title2.
  ///
  /// In en, this message translates to:
  /// **'More Than Just Counting'**
  String get onboarding_intro_title2;

  /// No description provided for @onboarding_intro_title3.
  ///
  /// In en, this message translates to:
  /// **'Powered by On-Device AI'**
  String get onboarding_intro_title3;

  /// No description provided for @onboarding_intro_title4.
  ///
  /// In en, this message translates to:
  /// **'Go Beyond Your Device'**
  String get onboarding_intro_title4;

  /// No description provided for @onboarding_next_action.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboarding_next_action;

  /// No description provided for @onboarding_skip_action.
  ///
  /// In en, this message translates to:
  /// **'Skip Intro'**
  String get onboarding_skip_action;

  /// No description provided for @onboarding_start_action.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get onboarding_start_action;

  /// No description provided for @pass_by.
  ///
  /// In en, this message translates to:
  /// **'Pass-by Traffic'**
  String get pass_by;

  /// No description provided for @pass_by_help.
  ///
  /// In en, this message translates to:
  /// **'Counts people or vehicles that passed through this area during the current counting window.\\n\\nEach person or vehicle is counted only once for each pass through the area.'**
  String get pass_by_help;

  /// No description provided for @payloads_screen_area.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get payloads_screen_area;

  /// No description provided for @payloads_screen_confidence.
  ///
  /// In en, this message translates to:
  /// **'Confidence'**
  String get payloads_screen_confidence;

  /// No description provided for @payloads_screen_coverage.
  ///
  /// In en, this message translates to:
  /// **'Coverage'**
  String get payloads_screen_coverage;

  /// No description provided for @payloads_screen_delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get payloads_screen_delivered;

  /// No description provided for @payloads_screen_dwell_time_group.
  ///
  /// In en, this message translates to:
  /// **'Dwell Time'**
  String get payloads_screen_dwell_time_group;

  /// No description provided for @payloads_screen_failed_load.
  ///
  /// In en, this message translates to:
  /// **'Failed to load recent observations'**
  String get payloads_screen_failed_load;

  /// No description provided for @payloads_screen_footer_period.
  ///
  /// In en, this message translates to:
  /// **'5-minute observation'**
  String get payloads_screen_footer_period;

  /// No description provided for @payloads_screen_frame_processed.
  ///
  /// In en, this message translates to:
  /// **'Frames processed'**
  String get payloads_screen_frame_processed;

  /// No description provided for @payloads_screen_hour_not_exists.
  ///
  /// In en, this message translates to:
  /// **'This hour no longer exists.'**
  String get payloads_screen_hour_not_exists;

  /// No description provided for @payloads_screen_missing_time.
  ///
  /// In en, this message translates to:
  /// **'Missing Time'**
  String get payloads_screen_missing_time;

  /// No description provided for @payloads_screen_no_payloads.
  ///
  /// In en, this message translates to:
  /// **'No observations yet.'**
  String get payloads_screen_no_payloads;

  /// No description provided for @payloads_screen_observation_quality.
  ///
  /// In en, this message translates to:
  /// **'Observation Quality'**
  String get payloads_screen_observation_quality;

  /// No description provided for @payloads_screen_occupancy_group.
  ///
  /// In en, this message translates to:
  /// **'Occupancy'**
  String get payloads_screen_occupancy_group;

  /// No description provided for @payloads_screen_payload_not_exists.
  ///
  /// In en, this message translates to:
  /// **'This observation no longer exists.'**
  String get payloads_screen_payload_not_exists;

  /// No description provided for @payloads_screen_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending upload'**
  String get payloads_screen_pending;

  /// No description provided for @payloads_screen_pending_count.
  ///
  /// In en, this message translates to:
  /// **'{count} pending upload'**
  String payloads_screen_pending_count(Object count);

  /// No description provided for @payloads_screen_process_fps.
  ///
  /// In en, this message translates to:
  /// **'Process FPS'**
  String get payloads_screen_process_fps;

  /// No description provided for @payloads_screen_report_title.
  ///
  /// In en, this message translates to:
  /// **'Traffic Observation'**
  String get payloads_screen_report_title;

  /// No description provided for @payloads_screen_resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get payloads_screen_resend;

  /// No description provided for @payloads_screen_select_first.
  ///
  /// In en, this message translates to:
  /// **'Select at least one observation first.'**
  String get payloads_screen_select_first;

  /// No description provided for @payloads_screen_traffic_group.
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get payloads_screen_traffic_group;

  /// No description provided for @payloads_screen_uploaded_count.
  ///
  /// In en, this message translates to:
  /// **'{count} uploaded'**
  String payloads_screen_uploaded_count(Object count);

  /// No description provided for @personal_custom_screen_api_documentation_action.
  ///
  /// In en, this message translates to:
  /// **'API Documentation'**
  String get personal_custom_screen_api_documentation_action;

  /// No description provided for @personal_custom_screen_build_server.
  ///
  /// In en, this message translates to:
  /// **'Need help setting up your own server?\\nSee our API documentation and server examples.'**
  String get personal_custom_screen_build_server;

  /// No description provided for @personal_custom_screen_help_action.
  ///
  /// In en, this message translates to:
  /// **'Open API Documentation'**
  String get personal_custom_screen_help_action;

  /// No description provided for @personal_custom_screen_reset_action.
  ///
  /// In en, this message translates to:
  /// **'Start Over'**
  String get personal_custom_screen_reset_action;

  /// No description provided for @personal_custom_screen_server_not_ready_message.
  ///
  /// In en, this message translates to:
  /// **'No problem. Piyuo Counter will keep trying to send your data.'**
  String get personal_custom_screen_server_not_ready_message;

  /// No description provided for @personal_custom_screen_server_not_ready_title.
  ///
  /// In en, this message translates to:
  /// **'Server not ready yet?'**
  String get personal_custom_screen_server_not_ready_title;

  /// No description provided for @personal_custom_screen_url_description.
  ///
  /// In en, this message translates to:
  /// **'Traffic data will be sent to this URL.'**
  String get personal_custom_screen_url_description;

  /// No description provided for @personal_custom_success_screen_help.
  ///
  /// In en, this message translates to:
  /// **'Tap Start below to begin counting.'**
  String get personal_custom_success_screen_help;

  /// No description provided for @personal_custom_success_screen_help1.
  ///
  /// In en, this message translates to:
  /// **'Traffic statistics are uploaded automatically every hour.\\nYou can also upload them manually from the Upload Logs screen.'**
  String get personal_custom_success_screen_help1;

  /// No description provided for @personal_custom_success_screen_help2.
  ///
  /// In en, this message translates to:
  /// **'Your server doesn\'t need to be online yet.\\nStart counting now. You can finish building and testing your server later. Traffic statistics stay on this device until they\'re uploaded successfully.'**
  String get personal_custom_success_screen_help2;

  /// No description provided for @personal_custom_success_screen_send_to.
  ///
  /// In en, this message translates to:
  /// **'Traffic statistics will be sent to'**
  String get personal_custom_success_screen_send_to;

  /// No description provided for @personal_custom_success_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Your Server Is Ready'**
  String get personal_custom_success_screen_title;

  /// No description provided for @piyuo_server_screen_cloud_url_label.
  ///
  /// In en, this message translates to:
  /// **'Your Piyuo Cloud URL'**
  String get piyuo_server_screen_cloud_url_label;

  /// No description provided for @piyuo_server_screen_copy_action.
  ///
  /// In en, this message translates to:
  /// **'Copy URL'**
  String get piyuo_server_screen_copy_action;

  /// No description provided for @piyuo_server_screen_copy_success.
  ///
  /// In en, this message translates to:
  /// **'URL copied'**
  String get piyuo_server_screen_copy_success;

  /// No description provided for @piyuo_server_screen_saving_action.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get piyuo_server_screen_saving_action;

  /// No description provided for @piyuo_server_screen_start.
  ///
  /// In en, this message translates to:
  /// **'Press \"Start\" below to begin counting.'**
  String get piyuo_server_screen_start;

  /// No description provided for @piyuo_server_screen_url_help.
  ///
  /// In en, this message translates to:
  /// **'Your personal Piyuo Cloud dashboard is ready at this URL.'**
  String get piyuo_server_screen_url_help;

  /// No description provided for @piyuo_server_screen_url_remember.
  ///
  /// In en, this message translates to:
  /// **'Save this URL to access your traffic dashboard from another device.'**
  String get piyuo_server_screen_url_remember;

  /// No description provided for @piyuo_server_screen_use_action.
  ///
  /// In en, this message translates to:
  /// **'Use Piyuo Cloud'**
  String get piyuo_server_screen_use_action;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy;

  /// No description provided for @product_copyright.
  ///
  /// In en, this message translates to:
  /// **'Copyright © 2026'**
  String get product_copyright;

  /// No description provided for @product_desc.
  ///
  /// In en, this message translates to:
  /// **'AI-powered people and vehicle counting.'**
  String get product_desc;

  /// No description provided for @settings_screen_custom_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Send traffic data directly to your own backend or database.'**
  String get settings_screen_custom_subtitle;

  /// No description provided for @settings_screen_custom_title.
  ///
  /// In en, this message translates to:
  /// **'Use Custom Server'**
  String get settings_screen_custom_title;

  /// No description provided for @settings_screen_data_server_label.
  ///
  /// In en, this message translates to:
  /// **'Data Server'**
  String get settings_screen_data_server_label;

  /// No description provided for @settings_screen_delete_upload_logs.
  ///
  /// In en, this message translates to:
  /// **'Delete upload logs'**
  String get settings_screen_delete_upload_logs;

  /// No description provided for @settings_screen_delete_upload_logs_body.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes upload history only. Queued traffic data will be kept.'**
  String get settings_screen_delete_upload_logs_body;

  /// No description provided for @settings_screen_delete_upload_logs_success.
  ///
  /// In en, this message translates to:
  /// **'Upload logs deleted.'**
  String get settings_screen_delete_upload_logs_success;

  /// No description provided for @settings_screen_language_title.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settings_screen_language_title;

  /// No description provided for @settings_screen_local_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Store traffic data locally on this device. Nothing is uploaded remotely.'**
  String get settings_screen_local_subtitle;

  /// No description provided for @settings_screen_local_title.
  ///
  /// In en, this message translates to:
  /// **'Local Device Only'**
  String get settings_screen_local_title;

  /// No description provided for @settings_screen_misc_label.
  ///
  /// In en, this message translates to:
  /// **'Misc'**
  String get settings_screen_misc_label;

  /// No description provided for @settings_screen_object_detection.
  ///
  /// In en, this message translates to:
  /// **'What to Count'**
  String get settings_screen_object_detection;

  /// No description provided for @settings_screen_piyuo_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Store your traffic data in Piyuo Cloud with dashboards and business insights.'**
  String get settings_screen_piyuo_subtitle;

  /// No description provided for @settings_screen_piyuo_title.
  ///
  /// In en, this message translates to:
  /// **'Piyuo Cloud'**
  String get settings_screen_piyuo_title;

  /// No description provided for @settings_screen_reset_all_data_body.
  ///
  /// In en, this message translates to:
  /// **'This will erase all data and start over. This action cannot be undone.'**
  String get settings_screen_reset_all_data_body;

  /// No description provided for @settings_screen_reset_all_data_title.
  ///
  /// In en, this message translates to:
  /// **'Reset all data?'**
  String get settings_screen_reset_all_data_title;

  /// No description provided for @settings_screen_subscription_body.
  ///
  /// In en, this message translates to:
  /// **'Manage your subscription and billing details'**
  String get settings_screen_subscription_body;

  /// No description provided for @settings_screen_subscription_title.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get settings_screen_subscription_title;

  /// No description provided for @stagnant.
  ///
  /// In en, this message translates to:
  /// **'Lingering'**
  String get stagnant;

  /// No description provided for @stagnant_help.
  ///
  /// In en, this message translates to:
  /// **'Counts people or vehicles that remained in this area for at least the configured Stay Time.\\n\\nThe default Stay Time is 15 seconds and can be changed in Settings.'**
  String get stagnant_help;

  /// No description provided for @telemetry_error_connection_refused.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect to the server. Check the server address and make sure the server is online, then try again.'**
  String get telemetry_error_connection_refused;

  /// No description provided for @telemetry_error_connection_reset.
  ///
  /// In en, this message translates to:
  /// **'The connection was reset. Please check your internet connection and try again.'**
  String get telemetry_error_connection_reset;

  /// No description provided for @telemetry_error_connection_timeout.
  ///
  /// In en, this message translates to:
  /// **'The connection took too long to respond. Please check your internet connection and try again.'**
  String get telemetry_error_connection_timeout;

  /// No description provided for @telemetry_error_database_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to write to the database.'**
  String get telemetry_error_database_error;

  /// No description provided for @telemetry_error_dns_lookup_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find the server address. Please check your internet connection or the server URL.'**
  String get telemetry_error_dns_lookup_failed;

  /// No description provided for @telemetry_error_http_error_status.
  ///
  /// In en, this message translates to:
  /// **'The server rejected the request. Please try again later.'**
  String get telemetry_error_http_error_status;

  /// No description provided for @telemetry_error_http_unknown_error.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred while communicating with the server.'**
  String get telemetry_error_http_unknown_error;

  /// No description provided for @telemetry_error_invalid_url.
  ///
  /// In en, this message translates to:
  /// **'The server address is invalid. Please check your settings.'**
  String get telemetry_error_invalid_url;

  /// No description provided for @telemetry_error_network_error.
  ///
  /// In en, this message translates to:
  /// **'A network error occurred. Please check your internet connection and try again.'**
  String get telemetry_error_network_error;

  /// No description provided for @telemetry_error_socket_error.
  ///
  /// In en, this message translates to:
  /// **'A network connection problem occurred. Please check your internet connection.'**
  String get telemetry_error_socket_error;

  /// No description provided for @telemetry_error_transport_exception.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the data. Check your connection and the Data Server settings, then try again.'**
  String get telemetry_error_transport_exception;

  /// No description provided for @telemetry_error_unknown_error.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred.'**
  String get telemetry_error_unknown_error;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get terms;

  /// No description provided for @traffic_period_custom_day.
  ///
  /// In en, this message translates to:
  /// **'Custom Day'**
  String get traffic_period_custom_day;

  /// No description provided for @traffic_period_last_month.
  ///
  /// In en, this message translates to:
  /// **'Last Month Average'**
  String get traffic_period_last_month;

  /// No description provided for @traffic_period_last_week.
  ///
  /// In en, this message translates to:
  /// **'Same day last week'**
  String get traffic_period_last_week;

  /// No description provided for @traffic_period_last_year.
  ///
  /// In en, this message translates to:
  /// **'Last Year Average'**
  String get traffic_period_last_year;

  /// No description provided for @traffic_period_live_today.
  ///
  /// In en, this message translates to:
  /// **'Live Today'**
  String get traffic_period_live_today;

  /// No description provided for @traffic_period_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get traffic_period_today;

  /// No description provided for @traffic_period_yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get traffic_period_yesterday;

  /// No description provided for @upload_screen_attempt_time.
  ///
  /// In en, this message translates to:
  /// **'Attempt Time:'**
  String get upload_screen_attempt_time;

  /// No description provided for @upload_screen_error.
  ///
  /// In en, this message translates to:
  /// **'Error:'**
  String get upload_screen_error;

  /// No description provided for @upload_screen_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get upload_screen_failed;

  /// No description provided for @upload_screen_load_error.
  ///
  /// In en, this message translates to:
  /// **'Unable to load upload logs.'**
  String get upload_screen_load_error;

  /// No description provided for @upload_screen_log_not_exists.
  ///
  /// In en, this message translates to:
  /// **'Upload log is no longer available.'**
  String get upload_screen_log_not_exists;

  /// No description provided for @upload_screen_next.
  ///
  /// In en, this message translates to:
  /// **'Next upload at ...'**
  String get upload_screen_next;

  /// No description provided for @upload_screen_next_upload_prefix.
  ///
  /// In en, this message translates to:
  /// **'Next upload at '**
  String get upload_screen_next_upload_prefix;

  /// No description provided for @upload_screen_no_data_server.
  ///
  /// In en, this message translates to:
  /// **'Please set the Data Server first.'**
  String get upload_screen_no_data_server;

  /// No description provided for @upload_screen_no_logs.
  ///
  /// In en, this message translates to:
  /// **'No uploads yet.'**
  String get upload_screen_no_logs;

  /// No description provided for @upload_screen_payload_count.
  ///
  /// In en, this message translates to:
  /// **'Observation count'**
  String get upload_screen_payload_count;

  /// No description provided for @upload_screen_payload_count_label.
  ///
  /// In en, this message translates to:
  /// **'Observation count:'**
  String get upload_screen_payload_count_label;

  /// No description provided for @upload_screen_payload_size.
  ///
  /// In en, this message translates to:
  /// **'Data size:'**
  String get upload_screen_payload_size;

  /// No description provided for @upload_screen_result.
  ///
  /// In en, this message translates to:
  /// **'Result:'**
  String get upload_screen_result;

  /// No description provided for @upload_screen_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry Count:'**
  String get upload_screen_retry;

  /// No description provided for @upload_screen_size_kb.
  ///
  /// In en, this message translates to:
  /// **'KB'**
  String get upload_screen_size_kb;

  /// No description provided for @upload_screen_success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get upload_screen_success;

  /// No description provided for @upload_screen_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get upload_screen_today;

  /// No description provided for @upload_screen_upload_now.
  ///
  /// In en, this message translates to:
  /// **'Upload Now'**
  String get upload_screen_upload_now;

  /// No description provided for @upload_screen_upload_success.
  ///
  /// In en, this message translates to:
  /// **'Upload successful.'**
  String get upload_screen_upload_success;

  /// No description provided for @upload_screen_uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get upload_screen_uploading;

  /// No description provided for @upload_screen_yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get upload_screen_yesterday;

  /// No description provided for @uploads_screen_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Observations are available for upload and retry for 7 days'**
  String get uploads_screen_subtitle;

  /// No description provided for @uploads_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Uploads'**
  String get uploads_screen_title;

  /// No description provided for @url_screen_invalid_rtsp_error.
  ///
  /// In en, this message translates to:
  /// **'RTSP URLs must include a host name.'**
  String get url_screen_invalid_rtsp_error;

  /// No description provided for @url_screen_invalid_url_error.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid URL with a supported scheme.'**
  String get url_screen_invalid_url_error;

  /// No description provided for @url_screen_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter the live stream URL'**
  String get url_screen_subtitle;

  /// No description provided for @url_screen_title.
  ///
  /// In en, this message translates to:
  /// **'Live stream URL'**
  String get url_screen_title;

  /// No description provided for @url_screen_unsupported_scheme_error.
  ///
  /// In en, this message translates to:
  /// **'Es werden nur HTTP-'**
  String get url_screen_unsupported_scheme_error;

  /// No description provided for @url_screen_url.
  ///
  /// In en, this message translates to:
  /// **'URL'**
  String get url_screen_url;

  /// No description provided for @url_screen_url_empty_error.
  ///
  /// In en, this message translates to:
  /// **'Please enter a live stream URL.'**
  String get url_screen_url_empty_error;

  /// No description provided for @url_screen_url_hint.
  ///
  /// In en, this message translates to:
  /// **'http://example.com/stream or rtsp://example.com/stream'**
  String get url_screen_url_hint;

  /// No description provided for @url_screen_url_placeholder.
  ///
  /// In en, this message translates to:
  /// **'http://example.com/stream or rtsp://example.com/stream'**
  String get url_screen_url_placeholder;

  /// No description provided for @video_sources_back_camera.
  ///
  /// In en, this message translates to:
  /// **'Back Camera'**
  String get video_sources_back_camera;

  /// No description provided for @video_sources_camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get video_sources_camera;

  /// No description provided for @video_sources_file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get video_sources_file;

  /// No description provided for @video_sources_front_camera.
  ///
  /// In en, this message translates to:
  /// **'Front Camera'**
  String get video_sources_front_camera;

  /// No description provided for @video_sources_live_stream.
  ///
  /// In en, this message translates to:
  /// **'Live stream URL'**
  String get video_sources_live_stream;

  /// No description provided for @video_sources_screen_camera_not_found_message.
  ///
  /// In en, this message translates to:
  /// **'Need grant camera permission to use camera'**
  String get video_sources_screen_camera_not_found_message;

  /// No description provided for @video_sources_screen_camera_not_found_title.
  ///
  /// In en, this message translates to:
  /// **'Camera not found'**
  String get video_sources_screen_camera_not_found_title;

  /// No description provided for @video_sources_screen_import_error.
  ///
  /// In en, this message translates to:
  /// **'Failed to import video file.'**
  String get video_sources_screen_import_error;

  /// No description provided for @video_sources_screen_photos_denied_msg.
  ///
  /// In en, this message translates to:
  /// **'Please go to settings and allow photos access permission for this app.'**
  String get video_sources_screen_photos_denied_msg;

  /// No description provided for @video_sources_screen_select_camera.
  ///
  /// In en, this message translates to:
  /// **'Tap to select this camera'**
  String get video_sources_screen_select_camera;

  /// No description provided for @video_sources_screen_select_file.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose a file'**
  String get video_sources_screen_select_file;

  /// No description provided for @video_sources_screen_select_live.
  ///
  /// In en, this message translates to:
  /// **'Tap to set the live stream URL'**
  String get video_sources_screen_select_live;

  /// No description provided for @video_sources_webcam.
  ///
  /// In en, this message translates to:
  /// **'Webcam'**
  String get video_sources_webcam;
}

class _LocalizationDelegate extends LocalizationsDelegate<Localization> {
  const _LocalizationDelegate();

  @override
  Future<Localization> load(Locale locale) {
    return lookupLocalization(locale);
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'el',
    'en',
    'es',
    'fa',
    'fr',
    'he',
    'hi',
    'hu',
    'id',
    'it',
    'ja',
    'ko',
    'ms',
    'my',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sr',
    'th',
    'tr',
    'uk',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_LocalizationDelegate old) => false;
}

Future<Localization> lookupLocalization(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'CN':
            return localization_zh.loadLibrary().then(
              (dynamic _) => localization_zh.LocalizationZhCn(),
            );
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return localization_ar.loadLibrary().then(
        (dynamic _) => localization_ar.LocalizationAr(),
      );
    case 'bn':
      return localization_bn.loadLibrary().then(
        (dynamic _) => localization_bn.LocalizationBn(),
      );
    case 'de':
      return localization_de.loadLibrary().then(
        (dynamic _) => localization_de.LocalizationDe(),
      );
    case 'el':
      return localization_el.loadLibrary().then(
        (dynamic _) => localization_el.LocalizationEl(),
      );
    case 'en':
      return localization_en.loadLibrary().then(
        (dynamic _) => localization_en.LocalizationEn(),
      );
    case 'es':
      return localization_es.loadLibrary().then(
        (dynamic _) => localization_es.LocalizationEs(),
      );
    case 'fa':
      return localization_fa.loadLibrary().then(
        (dynamic _) => localization_fa.LocalizationFa(),
      );
    case 'fr':
      return localization_fr.loadLibrary().then(
        (dynamic _) => localization_fr.LocalizationFr(),
      );
    case 'he':
      return localization_he.loadLibrary().then(
        (dynamic _) => localization_he.LocalizationHe(),
      );
    case 'hi':
      return localization_hi.loadLibrary().then(
        (dynamic _) => localization_hi.LocalizationHi(),
      );
    case 'hu':
      return localization_hu.loadLibrary().then(
        (dynamic _) => localization_hu.LocalizationHu(),
      );
    case 'id':
      return localization_id.loadLibrary().then(
        (dynamic _) => localization_id.LocalizationId(),
      );
    case 'it':
      return localization_it.loadLibrary().then(
        (dynamic _) => localization_it.LocalizationIt(),
      );
    case 'ja':
      return localization_ja.loadLibrary().then(
        (dynamic _) => localization_ja.LocalizationJa(),
      );
    case 'ko':
      return localization_ko.loadLibrary().then(
        (dynamic _) => localization_ko.LocalizationKo(),
      );
    case 'ms':
      return localization_ms.loadLibrary().then(
        (dynamic _) => localization_ms.LocalizationMs(),
      );
    case 'my':
      return localization_my.loadLibrary().then(
        (dynamic _) => localization_my.LocalizationMy(),
      );
    case 'nl':
      return localization_nl.loadLibrary().then(
        (dynamic _) => localization_nl.LocalizationNl(),
      );
    case 'pl':
      return localization_pl.loadLibrary().then(
        (dynamic _) => localization_pl.LocalizationPl(),
      );
    case 'pt':
      return localization_pt.loadLibrary().then(
        (dynamic _) => localization_pt.LocalizationPt(),
      );
    case 'ro':
      return localization_ro.loadLibrary().then(
        (dynamic _) => localization_ro.LocalizationRo(),
      );
    case 'ru':
      return localization_ru.loadLibrary().then(
        (dynamic _) => localization_ru.LocalizationRu(),
      );
    case 'sr':
      return localization_sr.loadLibrary().then(
        (dynamic _) => localization_sr.LocalizationSr(),
      );
    case 'th':
      return localization_th.loadLibrary().then(
        (dynamic _) => localization_th.LocalizationTh(),
      );
    case 'tr':
      return localization_tr.loadLibrary().then(
        (dynamic _) => localization_tr.LocalizationTr(),
      );
    case 'uk':
      return localization_uk.loadLibrary().then(
        (dynamic _) => localization_uk.LocalizationUk(),
      );
    case 'vi':
      return localization_vi.loadLibrary().then(
        (dynamic _) => localization_vi.LocalizationVi(),
      );
    case 'zh':
      return localization_zh.loadLibrary().then(
        (dynamic _) => localization_zh.LocalizationZh(),
      );
  }

  throw FlutterError(
    'Localization.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
