// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class LocalizationHu extends Localization {
  LocalizationHu([String locale = 'hu']) : super(locale);

  @override
  String get about_screen_app_version => 'Alkalmazás verziója';

  @override
  String get about_screen_email_us => 'Írjon nekünk';

  @override
  String get about_screen_platform => 'Platform';

  @override
  String get appear => 'Megjelenések';

  @override
  String get appear_help =>
      'Megszámolja azokat az embereket vagy járműveket, amelyek első észlelt pozíciója ezen a területen belül volt.\\n\\nSegít megérteni, hol kezdődik a követés.\\n\\n(Elsősorban haladó felhasználóknak)';

  @override
  String get business_periods_screen_add => 'Időszak hozzáadása';

  @override
  String get business_periods_screen_delete_confirm =>
      'Törli ezt az üzleti időszakot?';

  @override
  String get business_periods_screen_empty => 'Még nincsenek üzleti időszakok';

  @override
  String get business_periods_screen_end_time => 'Befejezési idő';

  @override
  String get business_periods_screen_invalid_range =>
      'A befejezési időnek a kezdési idő után kell lennie';

  @override
  String get business_periods_screen_name => 'Név';

  @override
  String get business_periods_screen_start_time => 'Kezdési idő';

  @override
  String get business_periods_screen_title => 'Üzleti időszakok';

  @override
  String get camera_test_screen_help =>
      'A Piyuo Counter a kamerát és az eszközön futó AI-t használja emberek számolására. Először ellenőrizzük, hogy az eszköze kompatibilis-e.';

  @override
  String get camera_test_screen_instruction =>
      'Irányítsa a kamerát emberekre. Az alkalmazás kereteket rajzol a felismert személyek köré.';

  @override
  String get camera_test_screen_next =>
      'Koppintson a Tovább gombra a folytatáshoz.';

  @override
  String get camera_test_screen_start =>
      'Koppintson a Start gombra. Ha kéri, engedélyezze a kamera használatát.';

  @override
  String get camera_test_screen_test_failed => 'A teszt sikertelen!';

  @override
  String get camera_test_screen_test_passed => 'A teszt sikeres!';

  @override
  String get camera_test_screen_title => 'AI kamerateszt';

  @override
  String get camera_test_screen_wait =>
      'Várakozás, hogy az AI embereket észleljen…';

  @override
  String get cta_screen_custom => 'Saját szerver használata';

  @override
  String get cta_screen_custom_destination => 'Saját szerver';

  @override
  String get cta_screen_custom_destination_help =>
      'Küldje az adatokat a saját szerverére.';

  @override
  String get cta_screen_custom_help =>
      'Küldje a forgalmi adatokat közvetlenül saját backendjébe vagy adatbázisába.';

  @override
  String get cta_screen_destination_intro =>
      'Válassza ki, hol tárolja a forgalmi adatokat.';

  @override
  String get cta_screen_footer =>
      'A folytatással elfogadja a Szolgáltatási feltételeket, az Adatvédelmi irányelveket és az Adatfeldolgozási megállapodást.';

  @override
  String get cta_screen_invitation => 'Meghívókód használata';

  @override
  String get cta_screen_invitation_help =>
      'Csatlakozzon egy meglévő szervezethez a rendszergazdától kapott meghívóval.';

  @override
  String get cta_screen_local => 'Csak ezen az eszközön';

  @override
  String get cta_screen_local_destination_help =>
      'Minden forgalmi adatot ezen az eszközön tároljon.';

  @override
  String get cta_screen_local_help =>
      'A forgalmi adatokat csak ezen az eszközön tárolja. Semmi sem kerül feltöltésre.';

  @override
  String get cta_screen_piyuo => 'Piyuo Cloud használata';

  @override
  String get cta_screen_piyuo_help =>
      'Tárolja a forgalmi adatokat a Piyuo Cloudban irányítópultokkal és üzleti elemzésekkel.';

  @override
  String get cta_screen_premium => 'Prémium';

  @override
  String get cta_screen_settings_reminder =>
      'Ezt bármikor módosíthatja a Beállításokban.';

  @override
  String get cta_screen_title =>
      'A Piyuo Counter 5 percenként névtelen forgalmi statisztikákat készít.\\nVálassza ki, hogyan szeretné tárolni és elérni adatait.';

  @override
  String get current_occupancy => 'Jelenlegi darabszám';

  @override
  String get current_occupancy_help =>
      'Megmutatja az ezen a területen lévő emberek vagy járművek jelenlegi darabszámát.\\n\\nAz érték valós időben frissül, és segít ellenőrizni, hogy az AI felismerése megegyezik-e azzal, amit a képernyőn lát. Nem kerül feltöltésre a telemetriai adatok közé.';

  @override
  String get custom_server_screen_bearer_saving_action => 'Mentés...';

  @override
  String get custom_server_screen_server_url_label => 'Szerver URL';

  @override
  String get detection_screen_confidence => 'Konfidenciaküszöb';

  @override
  String get detection_screen_confidence_dialog =>
      'Meghatározza, mennyire kell biztosnak lennie az AI-nak egy személy vagy jármű megszámlálása előtt.\\nAlacsonyabb értékek\\n• Több objektumot érzékelnek\\n• Jobbak távoli vagy részben rejtett objektumokhoz\\n• Növelhetik a hibás észleléseket\\nMagasabb értékek\\n• Csak nagy biztonságú észleléseket számolnak\\n• Csökkentik a hibás észleléseket\\n• Kihagyhatnak kicsi vagy nehéz objektumokat\\nHasználjon alacsonyabb értéket, ha az alkalmazás kihagy embereket vagy járműveket.\\nHasználjon magasabb értéket, ha az alkalmazás árnyékokat, tükröződéseket vagy más hibás objektumokat számol.';

  @override
  String get detection_screen_confidence_help =>
      'Az objektum felismeréséhez szükséges minimális megbízhatóság.';

  @override
  String get detection_screen_confidence_max_label => 'Szigorú';

  @override
  String get detection_screen_confidence_min_label => 'Laza';

  @override
  String get detection_screen_disappear => 'Eltűnési időkorlát';

  @override
  String get detection_screen_disappear_dialog =>
      'Meghatározza, mennyi ideig vár az AI, mielőtt egy objektumot eltűntként jelöl meg, miután már nem érzékeli.\\nRövidebb értékek\\n• Az objektumokat hamarabb jelölik eltűntként\\n• Jobb gyors forgalomhoz\\n• Az átmenetileg elrejtett objektumokat tévesen eltűntként jelölhetik\\nHosszabb értékek\\n• Tovább várnak, mielőtt eltűntként jelölik az objektumokat\\n• Jobb, ha objektumok röviden blokkolva vannak vagy kimaradnak\\n• Késleltetik az eltűnési eseményeket';

  @override
  String get detection_screen_disappear_help =>
      'Mennyi ideig vár az AI, mielőtt eltűntnek jelöl egy objektumot, miután már nem érzékeli.';

  @override
  String get detection_screen_disappear_max_label => 'Lassú';

  @override
  String get detection_screen_disappear_min_label => 'Gyors';

  @override
  String get detection_screen_memory_dialog =>
      'Meghatározza, mennyi ideig emlékszik az AI egy objektumra az eltűnése után.\\nNövelje ezt az értéket, ha emberek vagy járművek gyakran más objektumok mögé rejtőznek.\\nCsökkentse ezt az értéket, ha az objektumok helytelenül kapcsolódnak össze a jelenet elhagyása után.';

  @override
  String get detection_screen_min_presence => 'Minimális jelenléti idő';

  @override
  String get detection_screen_min_presence_help =>
      'Az objektumnak láthatónak kell maradnia, mielőtt számításba kerül. A hosszabb értékek segítenek csökkenteni a rövid téves észleléseket.';

  @override
  String get detection_screen_min_presence_max_label => 'Biztonságosabb';

  @override
  String get detection_screen_min_presence_min_label => 'Gyorsabb';

  @override
  String get detection_screen_minimum_visible =>
      'Az objektumoknak ennyi ideig láthatónak kell maradniuk, mielőtt megszámolják őket.\\nNövelje ezt az értéket, hogy figyelmen kívül hagyja a rövid hibás észleléseket.\\nCsökkentse ezt az értéket, ha a gyorsan mozgó embereket vagy járműveket kihagyja.';

  @override
  String get detection_screen_new_track => 'Új követési küszöb';

  @override
  String get detection_screen_new_track_help =>
      'Az új objektum követésének elindításához szükséges minimális megbízhatóság. Alacsony értékek duplikált követéseket okozhatnak.';

  @override
  String get detection_screen_new_track_max_label => 'Konzervatív';

  @override
  String get detection_screen_new_track_min_label => 'Agresszív';

  @override
  String get detection_screen_reset => 'Visszaállítás';

  @override
  String get detection_screen_reset_content =>
      'Biztosan visszaállítja a felismerési beállításokat?';

  @override
  String get detection_screen_show_track_id =>
      'Nyomon követési azonosító megjelenítése';

  @override
  String get detection_screen_show_track_id_help =>
      'Engedélyezze ezt az opciót az egyes követett objektumok egyedi nyomon követési azonosítóinak megjelenítéséhez.';

  @override
  String get detection_screen_stagnant => 'Tartózkodási küszöb';

  @override
  String get detection_screen_stagnant_help =>
      'Az a minimális idő, ameddig egy objektumnak a területen kell maradnia, hogy tartózkodásként számolják.';

  @override
  String get detection_screen_stagnant_max_label => 'Késleltetett';

  @override
  String get detection_screen_stagnant_min_label => 'Azonnali';

  @override
  String get detection_screen_stagnant_threshold =>
      'Meghatározza, mikor járul hozzá egy objektum a Tartózkodás számlálásához.\\nRövidebb értékek\\n• Azonnal számolják a tartózkodást\\n• Jobb gyors elemzéshez\\nHosszabb értékek\\n• Figyelmen kívül hagyják a rövid átmenő forgalmat\\n• Jobb a foglaltság méréséhez';

  @override
  String get detection_screen_subtitle =>
      'Állítsa be, hogyan érzékeli és követi az AI az objektumokat';

  @override
  String get detection_screen_title => 'Követés és számlálás';

  @override
  String get detection_screen_track_dialog =>
      'Meghatározza, mikor válik egy újonnan észlelt objektum új nyomvonallá.\\nAlacsonyabb értékek\\n• A követés hamarabb elkezdődik\\n• Jobb gyorsan mozgó objektumokhoz\\n• Duplikált nyomvonalakat hozhat létre\\nMagasabb értékek\\n• Erősebb bizonyíték szükséges új nyomvonal létrehozása előtt\\n• Csökkenti a duplikált nyomvonalakat\\n• Késleltetheti az új objektumok követését';

  @override
  String get detection_screen_track_memory => 'Követési memória';

  @override
  String get detection_screen_track_memory_help =>
      'Meghatározza, mennyi ideig marad aktív a követés egy objektum ideiglenes eltűnése után. A hosszabb értékek segítenek rövid kitakarások után.';

  @override
  String get detection_screen_track_memory_max_label => 'Hosszú';

  @override
  String get detection_screen_track_memory_min_label => 'Rövid';

  @override
  String get detection_type_people => 'Emberek';

  @override
  String get detection_type_people_help =>
      'Emberek számlálása gyalogosfelismeréssel';

  @override
  String get detection_type_screen_subtitle =>
      'Válassza ki, mit szeretne számolni';

  @override
  String get detection_type_vehicle => 'Jármű';

  @override
  String get detection_type_vehicle_help => 'Autók és más járművek számlálása';

  @override
  String get detection_type_vehicles => 'Járművek';

  @override
  String get device_not_supported_screen_body =>
      'A Piyuo Counter a kameráját használja a gyalogosok és járművek valós idejű észlelésére. Ezen az eszközön nincs elérhető kamera.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'Próbálja meg megnyitni ezt az alkalmazást a telefonján';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'Egy kamerás okostelefon vagy táblagép';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'iOS vagy Android készülék ajánlott';

  @override
  String get device_not_supported_screen_requirements_title =>
      'Amire szüksége van';

  @override
  String get device_not_supported_screen_title => 'Kamera nem található';

  @override
  String get disappear => 'Eltűnések';

  @override
  String get disappear_help =>
      'Megszámolja azokat az embereket vagy járműveket, amelyek utolsó észlelt pozíciója ezen a területen belül volt.\\n\\nA követés a beállított eltűnési idő után ér véget, ha a személy vagy jármű már nem észlelhető.\\n\\n(Elsősorban haladó felhasználóknak)';

  @override
  String get dpa => 'Adatfeldolgozási megállapodás';

  @override
  String durationDaysShort(Object value) {
    return '${value}n';
  }

  @override
  String durationHoursShort(Object value) {
    return '$valueó';
  }

  @override
  String durationMinutesShort(Object value) {
    return '${value}p';
  }

  @override
  String durationSecondsShort(Object value) {
    return '${value}mp';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first $second';
  }

  @override
  String get dwell_time_max => 'Leghosszabb lezárt tartózkodás';

  @override
  String get dwell_time_max_help =>
      'Megmutatja, hogy egy személy vagy jármű mennyi ideig tartózkodott a leghosszabb ideig ezen a területen az aktuális számlálási időszak alatt.\\n\\nSegít azonosítani a szokatlanul hosszú tartózkodásokat vagy megállásokat.\\n\\nCsak a lezárt tartózkodások számítanak bele; a folyamatban lévők nem.';

  @override
  String get dwell_time_mean => 'Lezárt tartózkodások átlagos ideje';

  @override
  String get dwell_time_mean_help =>
      'Megmutatja, hogy az emberek vagy járművek átlagosan mennyi ideig maradtak ezen a területen.\\n\\nA hosszabb átlagos tartózkodási idő arra utalhat, hogy az ügyfelek több időt töltenek ezen a területen.\\n\\nCsak a lezárt tartózkodások számítanak bele; a folyamatban lévők nem.';

  @override
  String get entry => 'Belépések';

  @override
  String get entry_help =>
      'Megszámolja azokat az embereket vagy járműveket, amelyek az aktuális számlálási időszak alatt beléptek erre a területre.\\n\\nBelépés akkor kerül számításra, amikor egy személy vagy jármű a területen kívülről belülre mozog.';

  @override
  String get exit => 'Kilépések';

  @override
  String get exit_help =>
      'Megszámolja azokat az embereket vagy járműveket, amelyek az aktuális számlálási időszak alatt elhagyták ezt a területet.\\n\\nKilépés akkor kerül számításra, amikor egy személy vagy jármű a területen belülről kifelé mozog.';

  @override
  String get export_observations_action => 'Exportálás';

  @override
  String get export_observations_empty =>
      'Ebben az időszakban nem található megfigyelés.';

  @override
  String get export_observations_failed =>
      'A megfigyelések exportálása sikertelen. Próbáld újra.';

  @override
  String get export_observations_format => 'Formátum';

  @override
  String get export_observations_from => 'Kezdődátum';

  @override
  String get export_observations_subtitle =>
      'Exportáld a nyers forgalmi adatokat külső elemzéshez, egyéni jelentésekhez vagy MI-eszközökkel való használatra.';

  @override
  String get export_observations_title => 'Megfigyelések exportálása';

  @override
  String get export_observations_to => 'Záródátum';

  @override
  String get insight_average_short => 'átl.';

  @override
  String insight_based_on_min(Object min) {
    return '$min perc alapján · Ingadozhat';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return '$sec mp alapján · Ingadozhat';
  }

  @override
  String get insight_chart_dwell_unit => 'Átl. idő / 5 perc';

  @override
  String get insight_chart_event_unit => 'Esemény / 5 perc';

  @override
  String get insight_chart_hourly_breakdown => 'Óránkénti bontás';

  @override
  String get insight_chart_hourly_info =>
      'Az egyes teljes órákban rögzített értékeket mutatja. Az aktuális befejezetlen óra nem jelenik meg.';

  @override
  String get insight_chart_info_description =>
      'A mutató napi változását mutatja 24 órás időformátumban. Minden pont az előző órát összegzi az adott nap rendelkezésre álló adatai alapján.';

  @override
  String get insight_chart_info_title => 'Erről a diagramról';

  @override
  String get insight_chart_info_units =>
      'A forgalmi értékeknél a /hr óránkénti értéket jelent a k pedig ezret. Például az 1.5k/hr óránként 1500-at jelent.';

  @override
  String get insight_chart_live_rate => 'Élő';

  @override
  String get insight_chart_occupancy_unit => 'Átl. objektum / 5 perc';

  @override
  String get insight_compare_with => 'Összehasonlítás ezzel';

  @override
  String insight_comparison_period(Object period) {
    return '$period értékéhez képest';
  }

  @override
  String get insight_comparison_unavailable => 'Nincs összehasonlítás';

  @override
  String get insight_counting_paused => 'Számlálás szünetel';

  @override
  String get insight_counting_paused_last_recorded =>
      'Számlálás szünetel · Utolsó rögzített érték';

  @override
  String get insight_dashboard_title => 'Forgalmi elemzések';

  @override
  String get insight_error => 'Az adatok nem tölthetők be';

  @override
  String get insight_hourly_rate => 'Óránkénti ráta';

  @override
  String get insight_objects_unit => 'objektum';

  @override
  String get insight_past_hour_label => 'Elmúlt óra';

  @override
  String get insight_peak => 'Csúcs';

  @override
  String get insight_per_hour => '/ó';

  @override
  String get insight_period_breakfast => 'Reggeli';

  @override
  String get insight_period_dinner => 'Vacsora';

  @override
  String get insight_period_in_progress => 'Folyamatban';

  @override
  String get insight_period_lunch => 'Ebéd';

  @override
  String insight_today_chart(Object metric) {
    return 'Ma: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'Terület hozzáadása';

  @override
  String get interest_areas_screen_add_area_tip => 'Új terület hozzáadása';

  @override
  String get interest_areas_screen_add_point => 'Pont hozzáadása';

  @override
  String get interest_areas_screen_add_point_tip => 'Terület pont hozzáadása';

  @override
  String get interest_areas_screen_help =>
      'Rajzoljon legfeljebb 2 érdeklődési területet az olyan tevékenységek követéséhez, mint az elhaladás, a belépések és a kilépések.';

  @override
  String get interest_areas_screen_remove_area => 'Terület eltávolítása';

  @override
  String get interest_areas_screen_remove_area_tip =>
      'Kijelölt terület eltávolítása';

  @override
  String get interest_areas_screen_remove_point => 'Pont eltávolítása';

  @override
  String get interest_areas_screen_remove_point_tip =>
      'Kijelölt pont eltávolítása';

  @override
  String get interest_areas_screen_reset => 'Visszaállítás';

  @override
  String get interest_areas_screen_reset_confirm =>
      'Biztosan eltávolítja az összes érdeklődési területet?';

  @override
  String get interest_areas_screen_reset_tip =>
      'Az összes meglévő érdeklődési terület eltávolítása';

  @override
  String get language_screen_language => 'Nyelv';

  @override
  String get language_screen_subtitle => 'Válassza ki az alkalmazás nyelvét.';

  @override
  String get local_only_screen_body =>
      'A \'Csak helyi eszköz\' mód lehetővé teszi, hogy adatfeltöltés nélkül kipróbáld az AI kamerás észlelést és követést. Minden forgalmi statisztikát csak ezen az eszközön dolgozunk fel, tökéletes teszteléshez, mielőtt szerverhez csatlakozol.';

  @override
  String get local_only_screen_use_action => 'Csak helyi eszköz használata';

  @override
  String get local_screen_text =>
      'A Piyuo Counter teljes egészében ezen az eszközön fut.\\nA forgalmi statisztikák csak ezen az eszközön lesznek tárolva, és nem kerülnek feltöltésre.\\nKésőbb a Beállításokban csatlakozhat a Piyuo Cloudhoz vagy saját szerveréhez.';

  @override
  String get main_screen_about => 'Névjegy';

  @override
  String get main_screen_interest_area_empty => 'Hozzáadás';

  @override
  String get main_screen_interest_areas => 'Területek';

  @override
  String get main_screen_latest_upload => 'Legutóbbi feltöltés';

  @override
  String get main_screen_server_none =>
      'Az adatok csak ezen az eszközön maradnak';

  @override
  String get main_screen_server_personal =>
      'Az adatok óránként kerülnek feltöltésre ide';

  @override
  String get main_screen_settings => 'Beállítások';

  @override
  String get main_screen_target => 'Típus';

  @override
  String get main_screen_upload_logs => 'Naplók feltöltése';

  @override
  String get main_screen_video_sources => 'Videóforrás';

  @override
  String get metric_events => 'Események';

  @override
  String get metric_live => 'Élő';

  @override
  String get metric_show_less => 'Kevesebb megjelenítése';

  @override
  String get metric_show_more => 'Több megjelenítése';

  @override
  String get metric_statistics => 'Statisztikák';

  @override
  String get metrics_counting_all => 'Összes';

  @override
  String get metrics_counting_done => 'Befejezve';

  @override
  String get metrics_counting_in_progress => 'Folyamatban';

  @override
  String get metrics_counting_missing => 'Hiányzik';

  @override
  String get metrics_counting_window =>
      'Statisztikák minden 5 perces időszakhoz';

  @override
  String get observation_screen_count => 'Darabszám';

  @override
  String get observation_screen_no_data => 'Nincs adat';

  @override
  String get observation_screen_no_observations => 'Nincs megfigyelés';

  @override
  String get observation_screen_observed => 'Megfigyelt';

  @override
  String get observation_screen_observed_count => 'Megfigyelt darabszám';

  @override
  String get observation_screen_observed_time => 'Megfigyelési idő';

  @override
  String get observation_screen_rate_calculation =>
      'Megfigyelt darabszám ÷ megfigyelt másodpercek × másodperc óránként';

  @override
  String get observation_screen_subtotal => 'Részösszeg';

  @override
  String get observation_screen_time => 'Idő';

  @override
  String get observation_screen_total => 'Összesen';

  @override
  String get observation_status_interrupted => 'Megszakadt';

  @override
  String get observation_status_interrupted_description =>
      'A kamerakép megszakadt. A számlálás automatikusan folytatódhat.';

  @override
  String get observation_status_live => 'Aktív';

  @override
  String get observation_status_live_description =>
      'A kamera aktív és a számlálás folyamatban van.';

  @override
  String get observation_status_stopped => 'Leállítva';

  @override
  String get observation_status_stopped_description => 'A számlálás leállt.';

  @override
  String get occupancy => 'Jelenlegi darabszám';

  @override
  String get occupancy_max => 'Maximális szám';

  @override
  String get occupancy_max_help =>
      'Megmutatja az emberek vagy járművek legnagyobb egyidejű számát ezen a területen az aktuális számlálási időszak alatt.\\n\\nSegít azonosítani a csúcsforgalmi időszakokat.';

  @override
  String get occupancy_mean => 'Átlagos szám';

  @override
  String get occupancy_mean_help =>
      'Megmutatja az emberek vagy járművek átlagos számát ezen a területen az aktuális számlálási időszak alatt.\\n\\nSegít megmutatni, mennyire volt forgalmas a terület a teljes időszak során.';

  @override
  String get onboarding_back_action => 'Vissza';

  @override
  String get onboarding_cta_no_server => 'Nem szeretne adatokat feltölteni?';

  @override
  String get onboarding_cta_title => 'Hová kerüljenek az adatai?';

  @override
  String get onboarding_free_no_account =>
      'Ingyen használható. Nincs szükség fiókra.';

  @override
  String get onboarding_intro_text1 =>
      'Egy pillantással átláthatod a gyalogos- és járműforgalmat.\\nLásd az óránkénti forgalmat, találd meg a forgalmas időszakokat, és hasonlítsd össze a mintákat az idő múlásával.';

  @override
  String get onboarding_intro_text2 =>
      'Mérd egyszerre az áthaladó forgalmat és a helyben maradást, a belépéseket és kilépéseket, a jelenlévők számát és a tartózkodási időt.';

  @override
  String get onboarding_intro_text3 =>
      'Irányítsd a kamerát a megfelelő helyre, és kezdd el a számlálást.\\nAz AI automatikusan, valós időben ismeri fel és követi az embereket és járműveket közvetlenül a készülékeden.';

  @override
  String get onboarding_intro_text4 =>
      'A Send Data segítségével automatikusan megoszthatod a forgalmi statisztikákat a Piyuo Clouddal vagy a saját szervereddel a részletesebb elemzéshez.\\nCsak névtelen statisztikák kerülnek megosztásra. A videók és képek soha nem hagyják el a készülékedet.';

  @override
  String get onboarding_intro_title1 => 'Valós idejű forgalmi betekintés';

  @override
  String get onboarding_intro_title2 => 'Több mint számlálás';

  @override
  String get onboarding_intro_title3 =>
      'Eszközön futó mesterséges intelligenciával';

  @override
  String get onboarding_intro_title4 => 'A készülékeden túl';

  @override
  String get onboarding_next_action => 'Következő';

  @override
  String get onboarding_skip_action => 'Bevezető kihagyása';

  @override
  String get onboarding_start_action => 'Indítás';

  @override
  String get pass_by => 'Áthaladó forgalom';

  @override
  String get pass_by_help =>
      'Megszámolja azokat az embereket vagy járműveket, amelyek az aktuális számlálási időszak alatt áthaladtak ezen a területen.\\n\\nMinden személy vagy jármű áthaladásonként csak egyszer kerül megszámolásra.';

  @override
  String get payloads_screen_area => 'Terület';

  @override
  String get payloads_screen_confidence => 'Biztonság';

  @override
  String get payloads_screen_coverage => 'Lefedettség';

  @override
  String get payloads_screen_delivered => 'Kézbesítve';

  @override
  String get payloads_screen_dwell_time_group => 'Tartózkodási idő';

  @override
  String get payloads_screen_failed_load =>
      'A legutóbbi megfigyeléseket nem sikerült betölteni';

  @override
  String get payloads_screen_footer_period => '5 perces megfigyelés';

  @override
  String get payloads_screen_frame_processed => 'Feldolgozott képkockák';

  @override
  String get payloads_screen_hour_not_exists => 'Ez az óra már nem létezik.';

  @override
  String get payloads_screen_missing_time => 'Hiányzó idő';

  @override
  String get payloads_screen_no_payloads => 'Még nincsenek megfigyelések.';

  @override
  String get payloads_screen_observation_quality => 'Megfigyelés minősége';

  @override
  String get payloads_screen_occupancy_group => 'Foglaltság';

  @override
  String get payloads_screen_payload_not_exists =>
      'Ez a megfigyelés már nem létezik.';

  @override
  String get payloads_screen_pending => 'Feltöltésre vár';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count vár feltöltésre';
  }

  @override
  String get payloads_screen_process_fps => 'Feldolgozási FPS';

  @override
  String get payloads_screen_report_title => 'Forgalom megfigyelése';

  @override
  String get payloads_screen_resend => 'Újraküldés';

  @override
  String get payloads_screen_select_first =>
      'Először válasszon ki legalább egy megfigyelést.';

  @override
  String get payloads_screen_traffic_group => 'Forgalom';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count feltöltve';
  }

  @override
  String get personal_custom_screen_api_documentation_action =>
      'API-dokumentáció';

  @override
  String get personal_custom_screen_build_server =>
      'Segítségre van szüksége saját szerverének beállításához?\\nTekintse meg API-dokumentációnkat és szerverpéldáinkat.';

  @override
  String get personal_custom_screen_help_action =>
      'API-dokumentáció megnyitása';

  @override
  String get personal_custom_screen_reset_action => 'Újrakezdés';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'Semmi gond. A Piyuo Counter továbbra is megpróbálja elküldeni az adatait.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'Még nincs kész a szerver?';

  @override
  String get personal_custom_screen_url_description =>
      'A forgalmi adatok erre az URL-re lesznek elküldve.';

  @override
  String get personal_custom_success_screen_help =>
      'Koppintson lent a Start gombra a számlálás megkezdéséhez.';

  @override
  String get personal_custom_success_screen_help1 =>
      'A forgalmi statisztikák óránként automatikusan feltöltésre kerülnek.\\nAz Upload Logs képernyőről kézzel is feltöltheti őket。';

  @override
  String get personal_custom_success_screen_help2 =>
      'A szerverének még nem kell online lennie.\\nKezdje el a számlálást most. A szervert később is befejezheti és tesztelheti. A forgalmi statisztikák ezen az eszközön maradnak, amíg sikeresen fel nem töltődnek.';

  @override
  String get personal_custom_success_screen_send_to =>
      'A forgalmi statisztikák ide lesznek elküldve';

  @override
  String get personal_custom_success_screen_title => 'A szervere készen áll';

  @override
  String get piyuo_server_screen_cloud_url_label => 'Saját Piyuo Cloud URL';

  @override
  String get piyuo_server_screen_copy_action => 'URL másolása';

  @override
  String get piyuo_server_screen_copy_success => 'URL másolva';

  @override
  String get piyuo_server_screen_saving_action => 'Mentés...';

  @override
  String get piyuo_server_screen_start =>
      'Nyomja meg lent a \"Start\" gombot a számlálás megkezdéséhez.';

  @override
  String get piyuo_server_screen_url_help =>
      'Személyes Piyuo Cloud irányítópultja ezen az URL-en érhető el.';

  @override
  String get piyuo_server_screen_url_remember =>
      'Mentse el ezt az URL-t, hogy másik eszközről is elérhesse a forgalmi irányítópultot.';

  @override
  String get piyuo_server_screen_use_action => 'Piyuo Cloud használata';

  @override
  String get privacy => 'Adatvédelmi irányelvek';

  @override
  String get product_copyright => 'Szerzői jog © 2026';

  @override
  String get product_desc => 'MI-alapú személy- és járműszámlálás.';

  @override
  String get settings_screen_custom_subtitle =>
      'Forgalmi adatok küldése közvetlenül saját háttérrendszerébe vagy adatbázisába.';

  @override
  String get settings_screen_custom_title => 'Egyéni szerver használata';

  @override
  String get settings_screen_data_server_label => 'Adatszerver';

  @override
  String get settings_screen_delete_upload_logs => 'Feltöltési naplók törlése';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'Ez véglegesen csak a feltöltési előzményeket törli. A sorban lévő forgalmi adatok megmaradnak.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'A feltöltési naplók törölve.';

  @override
  String get settings_screen_language_title => 'Nyelv';

  @override
  String get settings_screen_local_subtitle =>
      'A forgalmi adatokat csak ezen az eszközön tárolja. Semmi sem kerül feltöltésre.';

  @override
  String get settings_screen_local_title => 'Csak helyi eszköz';

  @override
  String get settings_screen_misc_label => 'Egyéb';

  @override
  String get settings_screen_object_detection => 'Mit számoljon?';

  @override
  String get settings_screen_piyuo_subtitle =>
      'Tárolja a forgalmi adatokat a Piyuo Cloudban irányítópultokkal és üzleti elemzésekkel.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'Ez törli az összes adatot, és újrakezdi. Ez a művelet nem vonható vissza.';

  @override
  String get settings_screen_reset_all_data_title =>
      'Minden adat visszaállítása?';

  @override
  String get settings_screen_subscription_body =>
      'Kezelje előfizetését és számlázási adatait';

  @override
  String get settings_screen_subscription_title => 'Előfizetés';

  @override
  String get stagnant => 'Időzés';

  @override
  String get stagnant_help =>
      'Megszámolja azokat az embereket vagy járműveket, amelyek legalább a beállított tartózkodási ideig ezen a területen maradtak.\\n\\nAz alapértelmezett tartózkodási idő 15 másodperc, amely a Beállításokban módosítható.';

  @override
  String get telemetry_error_connection_refused =>
      'Nem sikerült csatlakozni a szerverhez. Ellenőrizd a szerver címét, győződj meg róla, hogy a szerver elérhető, majd próbáld újra.';

  @override
  String get telemetry_error_connection_reset =>
      'A kapcsolat megszakadt. Ellenőrizd az internetkapcsolatot, majd próbáld újra.';

  @override
  String get telemetry_error_connection_timeout =>
      'A kapcsolat túl sokáig nem válaszolt. Ellenőrizd az internetkapcsolatot, majd próbáld újra.';

  @override
  String get telemetry_error_database_error =>
      'Az adatbázisba történő írás sikertelen volt.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'A szerver címe nem található. Ellenőrizd az internetkapcsolatot vagy a szerver URL-jét.';

  @override
  String get telemetry_error_http_error_status =>
      'A szerver elutasította a kérést. Próbáld újra később.';

  @override
  String get telemetry_error_http_unknown_error =>
      'Váratlan hiba történt a szerverrel való kommunikáció során.';

  @override
  String get telemetry_error_invalid_url =>
      'A szerver címe érvénytelen. Ellenőrizd a beállításokat.';

  @override
  String get telemetry_error_network_error =>
      'Hálózati hiba történt. Ellenőrizd az internetkapcsolatot, majd próbáld újra.';

  @override
  String get telemetry_error_socket_error =>
      'Hálózati kapcsolódási hiba történt. Ellenőrizd az internetkapcsolatot.';

  @override
  String get telemetry_error_transport_exception =>
      'Nem sikerült elküldeni az adatokat. Ellenőrizd a hálózati kapcsolatot és az adatszerver beállításait, majd próbáld újra.';

  @override
  String get telemetry_error_unknown_error => 'Váratlan hiba történt.';

  @override
  String get terms => 'Szolgáltatási feltételek';

  @override
  String get traffic_period_custom_day => 'Egyéni nap';

  @override
  String get traffic_period_last_month => 'Előző hónap átlaga';

  @override
  String get traffic_period_last_week => 'Múlt hét ugyanezen napja';

  @override
  String get traffic_period_last_year => 'Előző év átlaga';

  @override
  String get traffic_period_live_today => 'Mai nap élőben';

  @override
  String get traffic_period_today => 'Ma';

  @override
  String get traffic_period_yesterday => 'Tegnap';

  @override
  String get upload_screen_attempt_time => 'Próbálkozás ideje:';

  @override
  String get upload_screen_error => 'Hiba:';

  @override
  String get upload_screen_failed => 'Sikertelen';

  @override
  String get upload_screen_load_error =>
      'Nem sikerült betölteni a feltöltési naplókat.';

  @override
  String get upload_screen_log_not_exists =>
      'A feltöltési napló már nem érhető el.';

  @override
  String get upload_screen_next => 'Következő feltöltés ...';

  @override
  String get upload_screen_next_upload_prefix => 'Következő feltöltés ';

  @override
  String get upload_screen_no_data_server =>
      'Először állítsa be az adatszervert.';

  @override
  String get upload_screen_no_logs => 'Még nincsenek feltöltések.';

  @override
  String get upload_screen_payload_count => 'Megfigyelések száma';

  @override
  String get upload_screen_payload_count_label => 'Megfigyelések száma:';

  @override
  String get upload_screen_payload_size => 'Adatméret:';

  @override
  String get upload_screen_result => 'Eredmény:';

  @override
  String get upload_screen_retry => 'Újrapróbálkozások száma:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => 'Sikeres';

  @override
  String get upload_screen_today => 'Ma';

  @override
  String get upload_screen_upload_now => 'Feltöltés most';

  @override
  String get upload_screen_upload_success => 'Sikeres feltöltés.';

  @override
  String get upload_screen_uploading => 'Feltöltés...';

  @override
  String get upload_screen_yesterday => 'Tegnap';

  @override
  String get uploads_screen_subtitle =>
      'A megfigyelések 7 napig feltölthetők. Ez idő alatt a sikertelen feltöltések újrapróbálhatók.';

  @override
  String get uploads_screen_title => 'Feltöltések';

  @override
  String get url_screen_invalid_rtsp_error =>
      'Az RTSP URL-nek tartalmaznia kell gazdagépnevet.';

  @override
  String get url_screen_invalid_url_error =>
      'Adjon meg egy érvényes URL-t támogatott sémával.';

  @override
  String get url_screen_subtitle =>
      'Kérjük, adja meg az élő közvetítés URL-jét';

  @override
  String get url_screen_title => 'Élő közvetítés URL';

  @override
  String get url_screen_unsupported_scheme_error => 'Only HTTP';

  @override
  String get url_screen_url => 'URL';

  @override
  String get url_screen_url_empty_error =>
      'Adjon meg egy élő közvetítés URL-jét.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream vagy rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => 'Hátsó kamera';

  @override
  String get video_sources_camera => 'Kamera';

  @override
  String get video_sources_file => 'Fájl';

  @override
  String get video_sources_front_camera => 'Elülső kamera';

  @override
  String get video_sources_live_stream => 'Élő közvetítés URL';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'A kamera használatához engedélyezni kell a kamera hozzáférést';

  @override
  String get video_sources_screen_camera_not_found_title =>
      'Kamera nem található';

  @override
  String get video_sources_screen_import_error =>
      'Nem sikerült importálni a videófájlt.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'Menjen a beállításokhoz és engedélyezze a fényképekhez való hozzáférést ennek az alkalmazásnak.';

  @override
  String get video_sources_screen_select_camera =>
      'Koppintson a kamera kiválasztásához';

  @override
  String get video_sources_screen_select_file =>
      'Koppintson egy fájl kiválasztásához';

  @override
  String get video_sources_screen_select_live =>
      'Koppintson az élő közvetítés URL-jének beállításához';

  @override
  String get video_sources_webcam => 'Webkamera';
}
