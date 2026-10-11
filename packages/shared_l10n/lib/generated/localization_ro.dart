// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class LocalizationRo extends Localization {
  LocalizationRo([String locale = 'ro']) : super(locale);

  @override
  String get about_screen_app_version => 'Versiune aplicație';

  @override
  String get about_screen_email_us => 'Trimite-ne un email';

  @override
  String get about_screen_platform => 'Platformă';

  @override
  String get appear => 'Apariții';

  @override
  String get appear_help =>
      'Numără persoanele sau vehiculele a căror primă poziție detectată a fost în această zonă.\\n\\nUtil pentru a înțelege unde începe urmărirea.\\n\\n(În principal pentru utilizatori avansați)';

  @override
  String get business_periods_screen_add => 'Добавить период';

  @override
  String get business_periods_screen_delete_confirm =>
      'Удалить этот рабочий период?';

  @override
  String get business_periods_screen_empty => 'Рабочих периодов пока нет';

  @override
  String get business_periods_screen_end_time => 'Время окончания';

  @override
  String get business_periods_screen_invalid_range =>
      'Время окончания должно быть позже времени начала';

  @override
  String get business_periods_screen_name => 'Название';

  @override
  String get business_periods_screen_start_time => 'Время начала';

  @override
  String get business_periods_screen_title => 'Рабочие периоды';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter folosește camera și AI-ul de pe dispozitiv pentru a număra persoane. Mai întâi, să verificăm dacă dispozitivul dvs. este compatibil.';

  @override
  String get camera_test_screen_instruction =>
      'Îndreptați camera spre persoane. Aplicația va desena cadre în jurul celor detectați.';

  @override
  String get camera_test_screen_next => 'Atingeți Următorul pentru a continua.';

  @override
  String get camera_test_screen_start =>
      'Atingeți Start. Dacă vi se solicită, permiteți accesul la cameră.';

  @override
  String get camera_test_screen_test_failed => 'Test eșuat!';

  @override
  String get camera_test_screen_test_passed => 'Test reușit!';

  @override
  String get camera_test_screen_title => 'Test cameră AI';

  @override
  String get camera_test_screen_wait =>
      'Se așteaptă ca AI-ul să detecteze persoane…';

  @override
  String get cta_screen_custom => 'Utilizați propriul server';

  @override
  String get cta_screen_custom_destination => 'Serverul propriu';

  @override
  String get cta_screen_custom_destination_help =>
      'Trimiteți date către propriul server.';

  @override
  String get cta_screen_custom_help =>
      'Trimiteți datele de trafic direct către backendul sau baza dvs. de date.';

  @override
  String get cta_screen_destination_intro =>
      'Alegeți unde să stocați datele de trafic.';

  @override
  String get cta_screen_footer =>
      'Continuând, sunteți de acord cu Termenii de utilizare, Politica de confidențialitate și Acordul privind prelucrarea datelor.';

  @override
  String get cta_screen_invitation => 'Utilizați un cod de invitație';

  @override
  String get cta_screen_invitation_help =>
      'Alăturați-vă unei organizații existente folosind o invitație de la administrator.';

  @override
  String get cta_screen_local => 'Doar pe acest dispozitiv';

  @override
  String get cta_screen_local_destination_help =>
      'Păstrați toate datele de trafic pe acest dispozitiv.';

  @override
  String get cta_screen_local_help =>
      'Stocați datele de trafic doar pe acest dispozitiv. Nimic nu este încărcat.';

  @override
  String get cta_screen_piyuo => 'Utilizați Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help =>
      'Stocați datele de trafic în Piyuo Cloud cu tablouri de bord și informații de afaceri.';

  @override
  String get cta_screen_premium => 'Premium';

  @override
  String get cta_screen_settings_reminder =>
      'Puteți schimba oricând această opțiune din Setări.';

  @override
  String get cta_screen_title =>
      'Piyuo Counter creează statistici anonime de trafic la fiecare 5 minute.\\nAlegeți cum doriți să stocați și să accesați datele.';

  @override
  String get current_occupancy => 'Număr curent';

  @override
  String get current_occupancy_help =>
      'Afișează numărul curent de persoane sau vehicule din această zonă.\\n\\nAcest număr este actualizat în timp real și ajută la verificarea faptului că detectarea AI corespunde cu ceea ce vedeți pe ecran. Nu este inclus în datele de telemetrie încărcate.';

  @override
  String get custom_server_screen_bearer_saving_action => 'Se salvează...';

  @override
  String get custom_server_screen_server_url_label => 'URL server';

  @override
  String get detection_screen_confidence => 'Prag de încredere';

  @override
  String get detection_screen_confidence_dialog =>
      'Controlează cât de sigură trebuie să fie IA înainte de a număra o persoană sau un vehicul.\\nValori mai mici\\n• Detectează mai multe obiecte\\n• Mai bune pentru obiecte îndepărtate sau parțial ascunse\\n• Pot crește detectările false\\nValori mai mari\\n• Numără doar detectările cu încredere ridicată\\n• Reduc detectările false\\n• Pot rata obiecte mici sau dificile\\nFolosește o valoare mai mică dacă aplicația ratează persoane sau vehicule.\\nFolosește o valoare mai mare dacă aplicația numără umbre, reflexii sau alte obiecte false.';

  @override
  String get detection_screen_confidence_help =>
      'Nivelul minim de încredere necesar pentru detectarea unui obiect.';

  @override
  String get detection_screen_confidence_max_label => 'Strict';

  @override
  String get detection_screen_confidence_min_label => 'Permisiv';

  @override
  String get detection_screen_disappear => 'Limită de timp pentru dispariție';

  @override
  String get detection_screen_disappear_dialog =>
      'Determină cât timp așteaptă IA înainte de a marca un obiect ca dispărut după ce nu mai este detectat.\\nValori mai scurte\\n• Marchează obiectele ca dispărute mai repede\\n• Mai bune pentru trafic rapid\\n• Pot marca obiecte ascunse temporar ca dispărute\\nValori mai lungi\\n• Așteaptă mai mult înainte de a marca obiectele ca dispărute\\n• Mai bune când obiectele sunt blocate sau ratate scurt\\n• Întârzie evenimentele de dispariție';

  @override
  String get detection_screen_disappear_help =>
      'Cât timp așteaptă AI înainte de a marca un obiect ca dispărut după ce nu îl mai detectează.';

  @override
  String get detection_screen_disappear_max_label => 'Lent';

  @override
  String get detection_screen_disappear_min_label => 'Rapid';

  @override
  String get detection_screen_memory_dialog =>
      'Controlează cât timp IA reține un obiect după ce dispare.\\nMărește această valoare dacă persoanele sau vehiculele sunt adesea ascunse în spatele altor obiecte.\\nMicșorează această valoare dacă obiectele sunt legate incorect după ce părăsesc scena.';

  @override
  String get detection_screen_min_presence => 'Timp minim de prezență';

  @override
  String get detection_screen_min_presence_help =>
      'Un obiect trebuie să rămână vizibil înainte de a fi numărat. Valorile mai mari ajută la reducerea detecțiilor false de scurtă durată.';

  @override
  String get detection_screen_min_presence_max_label => 'Mai sigur';

  @override
  String get detection_screen_min_presence_min_label => 'Mai rapid';

  @override
  String get detection_screen_minimum_visible =>
      'Obiectele trebuie să rămână vizibile atât timp înainte de a fi numărate.\\nMărește această valoare pentru a ignora detectările false scurte.\\nMicșorează această valoare dacă persoanele sau vehiculele care se mișcă rapid sunt ratate.';

  @override
  String get detection_screen_new_track => 'Prag pentru urmărire nouă';

  @override
  String get detection_screen_new_track_help =>
      'Nivelul minim de încredere necesar pentru a începe urmărirea unui obiect nou. Valorile mici pot crea urmăriri duplicate.';

  @override
  String get detection_screen_new_track_max_label => 'Conservator';

  @override
  String get detection_screen_new_track_min_label => 'Agresiv';

  @override
  String get detection_screen_reset => 'Resetare';

  @override
  String get detection_screen_reset_content =>
      'Sunteți sigur că doriți să resetați setările de detectare?';

  @override
  String get detection_screen_show_track_id => 'Afișare ID-ul urmăririi';

  @override
  String get detection_screen_show_track_id_help =>
      'Activați această opțiune pentru a afișa ID-uri de urmărire unice pentru fiecare obiect urmărit.';

  @override
  String get detection_screen_stagnant => 'Prag de staționare';

  @override
  String get detection_screen_stagnant_help =>
      'Timpul minim în care un obiect trebuie să rămână în zonă înainte de a fi numărat ca staționare.';

  @override
  String get detection_screen_stagnant_max_label => 'Întârziat';

  @override
  String get detection_screen_stagnant_min_label => 'Imediat';

  @override
  String get detection_screen_stagnant_threshold =>
      'Determină când un obiect contribuie la numărătoarea de Ședere.\\nValori mai scurte\\n• Numără șederea imediat\\n• Mai bune pentru analiză rapidă\\nValori mai lungi\\n• Ignoră traficul scurt de trecere\\n• Mai bune pentru măsurarea ocupării';

  @override
  String get detection_screen_subtitle =>
      'Ajustați modul în care AI detectează și urmărește obiectele.';

  @override
  String get detection_screen_title => 'Urmărire și numărare';

  @override
  String get detection_screen_track_dialog =>
      'Controlează când un obiect nou detectat devine o nouă urmă.\\nValori mai mici\\n• Urmărirea începe mai devreme\\n• Mai bune pentru obiecte care se mișcă rapid\\n• Pot crea urme duplicate\\nValori mai mari\\n• Necesită dovezi mai puternice înainte de a crea o urmă nouă\\n• Reduc urmele duplicate\\n• Pot întârzia urmărirea obiectelor noi';

  @override
  String get detection_screen_track_memory => 'Memorie de urmărire';

  @override
  String get detection_screen_track_memory_help =>
      'Cât timp să continue urmărirea unui obiect după ce este pierdut temporar. Valorile mai mari ajută la recuperare după scurte obstrucții.';

  @override
  String get detection_screen_track_memory_max_label => 'Lung';

  @override
  String get detection_screen_track_memory_min_label => 'Scurt';

  @override
  String get detection_type_people => 'Persoane';

  @override
  String get detection_type_people_help =>
      'Numărați persoanele prin detectarea pietonilor';

  @override
  String get detection_type_screen_subtitle => 'Alegeți ce doriți să numărați';

  @override
  String get detection_type_vehicle => 'Vehicul';

  @override
  String get detection_type_vehicle_help =>
      'Numărați mașinile și alte vehicule';

  @override
  String get detection_type_vehicles => 'Vehicule';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter folosește camera pentru a detecta pietoni și vehicule în timp real. Acest dispozitiv nu are o cameră disponibilă.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'Încercați să deschideți această aplicație pe telefonul dvs.';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'Un smartphone sau tabletă cu cameră';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'Se recomandă un dispozitiv iOS sau Android';

  @override
  String get device_not_supported_screen_requirements_title =>
      'De ce aveți nevoie';

  @override
  String get device_not_supported_screen_title => 'Camera nu a fost găsită';

  @override
  String get disappear => 'Dispariții';

  @override
  String get disappear_help =>
      'Numără persoanele sau vehiculele a căror ultimă poziție detectată a fost în această zonă.\\n\\nUrmărirea se încheie după timpul de dispariție configurat dacă persoana sau vehiculul nu mai este detectat.\\n\\n(În principal pentru utilizatori avansați)';

  @override
  String get dpa => 'Acord privind prelucrarea datelor';

  @override
  String durationDaysShort(Object value) {
    return '${value}z';
  }

  @override
  String durationHoursShort(Object value) {
    return '${value}h';
  }

  @override
  String durationMinutesShort(Object value) {
    return '${value}min';
  }

  @override
  String durationSecondsShort(Object value) {
    return '${value}sec';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first $second';
  }

  @override
  String get dwell_time_max => 'Cea mai lungă ședere încheiată';

  @override
  String get dwell_time_max_help =>
      'Afișează cea mai lungă perioadă în care o persoană sau un vehicul a rămas în această zonă în timpul ferestrei curente de numărare.\\n\\nUtil pentru identificarea vizitelor sau opririlor neobișnuit de lungi.\\n\\nSunt incluse doar șederile încheiate; cele în desfășurare sunt excluse.';

  @override
  String get dwell_time_mean => 'Durata medie a șederilor încheiate';

  @override
  String get dwell_time_mean_help =>
      'Afișează timpul mediu petrecut de persoane sau vehicule în această zonă.\\n\\nO durată medie mai mare poate indica faptul că vizitatorii petrec mai mult timp în această zonă.\\n\\nSunt incluse doar șederile încheiate; cele în desfășurare sunt excluse.';

  @override
  String get entry => 'Intrări';

  @override
  String get entry_help =>
      'Numără persoanele sau vehiculele care au intrat în această zonă în timpul ferestrei curente de numărare.\\n\\nO intrare este înregistrată atunci când o persoană sau un vehicul se deplasează din exterior în interiorul zonei.';

  @override
  String get exit => 'Ieșiri';

  @override
  String get exit_help =>
      'Numără persoanele sau vehiculele care au ieșit din această zonă în timpul ferestrei curente de numărare.\\n\\nO ieșire este înregistrată atunci când o persoană sau un vehicul se deplasează din interiorul zonei spre exterior.';

  @override
  String get export_observations_action => 'Exportă';

  @override
  String get export_observations_empty =>
      'Nu există observații în acest interval.';

  @override
  String get export_observations_failed =>
      'Observațiile nu au putut fi exportate. Încearcă din nou.';

  @override
  String get export_observations_format => 'Format';

  @override
  String get export_observations_from => 'De la';

  @override
  String get export_observations_subtitle =>
      'Exportă datele brute despre trafic pentru analize externe, rapoarte personalizate sau utilizarea cu instrumente de inteligență artificială.';

  @override
  String get export_observations_title => 'Exportă observațiile';

  @override
  String get export_observations_to => 'Până la';

  @override
  String get insight_average_short => 'med.';

  @override
  String insight_based_on_min(Object min) {
    return 'Pe baza a $min min · Poate varia';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return 'Pe baza a $sec sec · Poate varia';
  }

  @override
  String get insight_chart_dwell_unit => 'Durată medie la 5 min';

  @override
  String get insight_chart_event_unit => 'Evenimente la 5 min';

  @override
  String get insight_chart_hourly_breakdown => 'Defalcare orară';

  @override
  String get insight_chart_hourly_info =>
      'Afișează valorile înregistrate pentru fiecare oră completă. Ora curentă incompletă nu este afișată.';

  @override
  String get insight_chart_info_description =>
      'Arată cum se schimbă această valoare pe parcursul zilei în format de 24 de ore. Fiecare punct rezumă ora anterioară folosind doar datele disponibile din aceeași zi.';

  @override
  String get insight_chart_info_title => 'Despre acest grafic';

  @override
  String get insight_chart_info_units =>
      'Pentru ratele de trafic /hr înseamnă pe oră iar k înseamnă o mie. De exemplu 1.5k/hr înseamnă 1500 pe oră.';

  @override
  String get insight_chart_live_rate => 'Live';

  @override
  String get insight_chart_occupancy_unit => 'Medie obiecte la 5 min';

  @override
  String get insight_compare_with => 'Compară cu';

  @override
  String insight_comparison_period(Object period) {
    return 'față de $period';
  }

  @override
  String get insight_comparison_unavailable => 'Comparație indisponibilă';

  @override
  String get insight_counting_paused => 'Numărare întreruptă temporar';

  @override
  String get insight_counting_paused_last_recorded =>
      'Numărare întreruptă · Ultima valoare';

  @override
  String get insight_dashboard_title => 'Analiza fluxului';

  @override
  String get insight_error => 'Nu se pot încărca datele';

  @override
  String get insight_hourly_rate => 'Rată orară';

  @override
  String get insight_objects_unit => 'obiecte';

  @override
  String get insight_past_hour_label => 'Ultima oră';

  @override
  String get insight_peak => 'Maxim';

  @override
  String get insight_per_hour => '/oră';

  @override
  String get insight_period_breakfast => 'Mic dejun';

  @override
  String get insight_period_dinner => 'Cină';

  @override
  String get insight_period_in_progress => 'În desfășurare';

  @override
  String get insight_period_lunch => 'Prânz';

  @override
  String insight_today_chart(Object metric) {
    return 'Astăzi: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'Adaugă zonă';

  @override
  String get interest_areas_screen_add_area_tip => 'Adaugă zonă nouă';

  @override
  String get interest_areas_screen_add_point => 'Adaugă punct';

  @override
  String get interest_areas_screen_add_point_tip => 'Adaugă punct zonă';

  @override
  String get interest_areas_screen_help =>
      'Desenați până la 2 zone de interes pentru a urmări activitatea, cum ar fi trecerile, intrările și ieșirile.';

  @override
  String get interest_areas_screen_remove_area => 'Elimină zona';

  @override
  String get interest_areas_screen_remove_area_tip => 'Elimină zona selectată';

  @override
  String get interest_areas_screen_remove_point => 'Elimină punct';

  @override
  String get interest_areas_screen_remove_point_tip =>
      'Elimină punctul selectat';

  @override
  String get interest_areas_screen_reset => 'Resetare';

  @override
  String get interest_areas_screen_reset_confirm =>
      'Sigur doriți să eliminați toate zonele de interes?';

  @override
  String get interest_areas_screen_reset_tip =>
      'Elimină toate zonele de interes existente';

  @override
  String get language_screen_language => 'Limbă';

  @override
  String get language_screen_subtitle => 'Alege limba utilizată în aplicație.';

  @override
  String get local_only_screen_body =>
      'Modul Doar dispozitiv local îți permite să testezi detectarea și urmărirea prin cameră cu AI fără a încărca date. Toate statisticile de trafic pietonal sunt procesate doar pe acest dispozitiv, perfect pentru testare înainte de a te conecta la un server.';

  @override
  String get local_only_screen_use_action =>
      'Utilizați doar dispozitivul local';

  @override
  String get local_screen_text =>
      'Piyuo Counter va funcționa în întregime pe acest dispozitiv.\\nStatisticile de trafic vor fi stocate doar pe acest dispozitiv și nu vor fi încărcate.\\nMai târziu vă puteți conecta la Piyuo Cloud sau la propriul server din Setări.';

  @override
  String get main_screen_about => 'Despre';

  @override
  String get main_screen_interest_area_empty => 'Adaugă';

  @override
  String get main_screen_interest_areas => 'Zone';

  @override
  String get main_screen_latest_upload => 'Ultima încărcare';

  @override
  String get main_screen_server_none =>
      'Datele sunt stocate doar pe acest dispozitiv';

  @override
  String get main_screen_server_personal =>
      'Datele sunt încărcate la fiecare oră către';

  @override
  String get main_screen_settings => 'Setări';

  @override
  String get main_screen_target => 'Obiect';

  @override
  String get main_screen_upload_logs => 'Încarcă jurnalele';

  @override
  String get main_screen_video_sources => 'Sursă video';

  @override
  String get metric_events => 'Evenimente';

  @override
  String get metric_live => 'Live';

  @override
  String get metric_show_less => 'Afișează mai puțin';

  @override
  String get metric_show_more => 'Afișează mai mult';

  @override
  String get metric_statistics => 'Statistici';

  @override
  String get metrics_counting_all => 'Toate';

  @override
  String get metrics_counting_done => 'Finalizat';

  @override
  String get metrics_counting_in_progress => 'În desfășurare';

  @override
  String get metrics_counting_missing => 'Lipsă';

  @override
  String get metrics_counting_window =>
      'Statistici pentru fiecare perioadă de 5 minute';

  @override
  String get observation_screen_count => 'Număr';

  @override
  String get observation_screen_no_data => 'Nu există date';

  @override
  String get observation_screen_no_observations => 'Nicio observație';

  @override
  String get observation_screen_observed => 'Observat';

  @override
  String get observation_screen_observed_count => 'Număr observat';

  @override
  String get observation_screen_observed_time => 'Timp observat';

  @override
  String get observation_screen_rate_calculation =>
      'Număr observat ÷ secunde observate × secunde pe oră';

  @override
  String get observation_screen_subtotal => 'Subtotal';

  @override
  String get observation_screen_time => 'Timp';

  @override
  String get observation_screen_total => 'Total';

  @override
  String get observation_status_interrupted => 'Întrerupt';

  @override
  String get observation_status_interrupted_description =>
      'Fluxul video al camerei a fost întrerupt. Numărarea se poate relua automat.';

  @override
  String get observation_status_live => 'Activ';

  @override
  String get observation_status_live_description =>
      'Camera este activă și numărarea este în curs.';

  @override
  String get observation_status_stopped => 'Oprit';

  @override
  String get observation_status_stopped_description => 'Numărarea s-a oprit.';

  @override
  String get occupancy => 'Număr curent';

  @override
  String get occupancy_max => 'Număr maxim';

  @override
  String get occupancy_max_help =>
      'Afișează cel mai mare număr de persoane sau vehicule aflate simultan în această zonă în timpul ferestrei curente de numărare.\\n\\nUtil pentru identificarea perioadelor de vârf ale aglomerației sau traficului.';

  @override
  String get occupancy_mean => 'Număr mediu';

  @override
  String get occupancy_mean_help =>
      'Afișează numărul mediu de persoane sau vehicule din această zonă în timpul ferestrei curente de numărare.\\n\\nAjută la evaluarea cât de aglomerată a fost zona pe întreaga perioadă de numărare.';

  @override
  String get onboarding_back_action => 'Înapoi';

  @override
  String get onboarding_cta_no_server => 'Preferați să nu încărcați date?';

  @override
  String get onboarding_cta_title => 'Unde ar trebui trimise datele dvs.?';

  @override
  String get onboarding_free_no_account =>
      'Utilizare gratuită. Nu este necesar un cont.';

  @override
  String get onboarding_intro_text1 =>
      'Înțelege dintr-o privire traficul pietonal și al vehiculelor.\\nVezi valorile orare, descoperă perioadele aglomerate și compară tiparele în timp.';

  @override
  String get onboarding_intro_text2 =>
      'Măsoară simultan traficul de trecere și staționarea, intrările și ieșirile, numărul persoanelor prezente și durata șederii.';

  @override
  String get onboarding_intro_text3 =>
      'Îndreaptă camera și începe numărătoarea.\\nIA detectează și urmărește automat persoane și vehicule în timp real direct pe dispozitivul tău.';

  @override
  String get onboarding_intro_text4 =>
      'Folosește trimiterea datelor pentru a partaja automat statisticile de trafic cu Piyuo Cloud sau cu propriul server și pentru a le analiza mai în detaliu.\\nSunt partajate doar statistici anonime. Videoclipurile și imaginile nu părăsesc niciodată dispozitivul.';

  @override
  String get onboarding_intro_title1 =>
      'Perspective în timp real asupra traficului';

  @override
  String get onboarding_intro_title2 => 'Mai mult decât numărare';

  @override
  String get onboarding_intro_title3 => 'Cu ajutorul IA de pe dispozitiv';

  @override
  String get onboarding_intro_title4 => 'Dincolo de dispozitivul tău';

  @override
  String get onboarding_next_action => 'Următorul';

  @override
  String get onboarding_skip_action => 'Omite introducerea';

  @override
  String get onboarding_start_action => 'Pornește';

  @override
  String get pass_by => 'Trafic de trecere';

  @override
  String get pass_by_help =>
      'Numără persoanele sau vehiculele care au trecut prin această zonă în timpul ferestrei curente de numărare.\\n\\nFiecare persoană sau vehicul este numărat o singură dată pentru fiecare trecere prin zonă.';

  @override
  String get payloads_screen_area => 'Zonă';

  @override
  String get payloads_screen_confidence => 'Încredere';

  @override
  String get payloads_screen_coverage => 'Acoperire';

  @override
  String get payloads_screen_delivered => 'Livrat';

  @override
  String get payloads_screen_dwell_time_group => 'Durata șederii';

  @override
  String get payloads_screen_failed_load =>
      'Observațiile recente nu au putut fi încărcate';

  @override
  String get payloads_screen_footer_period => 'Observație de 5 minute';

  @override
  String get payloads_screen_frame_processed => 'Cadre procesate';

  @override
  String get payloads_screen_hour_not_exists => 'Această oră nu mai există.';

  @override
  String get payloads_screen_missing_time => 'Timp lipsă';

  @override
  String get payloads_screen_no_payloads => 'Nu există încă observații.';

  @override
  String get payloads_screen_observation_quality => 'Calitatea observării';

  @override
  String get payloads_screen_occupancy_group => 'Ocupare';

  @override
  String get payloads_screen_payload_not_exists =>
      'Această observație nu mai există.';

  @override
  String get payloads_screen_pending => 'În așteptarea trimiterii';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count în așteptarea trimiterii';
  }

  @override
  String get payloads_screen_process_fps => 'FPS procesare';

  @override
  String get payloads_screen_report_title => 'Observarea traficului';

  @override
  String get payloads_screen_resend => 'Retrimite';

  @override
  String get payloads_screen_select_first =>
      'Selectează mai întâi cel puțin o observație.';

  @override
  String get payloads_screen_traffic_group => 'Trafic';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count cu trimitere finalizată';
  }

  @override
  String get personal_custom_screen_api_documentation_action =>
      'Documentație API';

  @override
  String get personal_custom_screen_build_server =>
      'Aveți nevoie de ajutor pentru configurarea propriului server?\\nConsultați documentația API și exemplele de server.';

  @override
  String get personal_custom_screen_help_action => 'Deschide documentația API';

  @override
  String get personal_custom_screen_reset_action => 'Începeți din nou';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'Nicio problemă. Piyuo Counter va continua să încerce să trimită datele.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'Serverul nu este încă pregătit?';

  @override
  String get personal_custom_screen_url_description =>
      'Datele de trafic vor fi trimise la acest URL.';

  @override
  String get personal_custom_success_screen_help =>
      'Apăsați Start mai jos pentru a începe numărarea.';

  @override
  String get personal_custom_success_screen_help1 =>
      'Statisticile de trafic sunt încărcate automat în fiecare oră.\\nLe puteți încărca și manual din ecranul Jurnale de încărcare.';

  @override
  String get personal_custom_success_screen_help2 =>
      'Serverul dvs. nu trebuie să fie încă online.\\nÎncepeți numărarea acum. Puteți termina configurarea și testarea serverului mai târziu. Statisticile de trafic vor rămâne pe acest dispozitiv până când vor fi încărcate cu succes.';

  @override
  String get personal_custom_success_screen_send_to =>
      'Statisticile de trafic vor fi trimise către';

  @override
  String get personal_custom_success_screen_title =>
      'Serverul dvs. este pregătit';

  @override
  String get piyuo_server_screen_cloud_url_label => 'URL-ul dvs. Piyuo Cloud';

  @override
  String get piyuo_server_screen_copy_action => 'Copiază URL';

  @override
  String get piyuo_server_screen_copy_success => 'URL copiat';

  @override
  String get piyuo_server_screen_saving_action => 'Se salvează...';

  @override
  String get piyuo_server_screen_start =>
      'Apăsați pe \"Start\" de mai jos pentru a începe numărarea.';

  @override
  String get piyuo_server_screen_url_help =>
      'Panoul dvs. personal Piyuo Cloud este disponibil la acest URL.';

  @override
  String get piyuo_server_screen_url_remember =>
      'Salvați acest URL pentru a accesa tabloul de bord al traficului de pe alt dispozitiv.';

  @override
  String get piyuo_server_screen_use_action => 'Folosește Piyuo Cloud';

  @override
  String get privacy => 'Politica de confidențialitate';

  @override
  String get product_copyright => 'Drepturi de autor © 2026';

  @override
  String get product_desc =>
      'Numărarea persoanelor și vehiculelor cu ajutorul IA.';

  @override
  String get settings_screen_custom_subtitle =>
      'Trimiteți datele de trafic direct către backend-ul sau baza dvs. de date.';

  @override
  String get settings_screen_custom_title => 'Folosește server personalizat';

  @override
  String get settings_screen_data_server_label => 'Server de date';

  @override
  String get settings_screen_delete_upload_logs =>
      'Ștergeți jurnalele de încărcare';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'Aceasta șterge definitiv doar istoricul încărcărilor. Datele de trafic din coadă vor fi păstrate.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'Jurnalele de încărcare au fost șterse.';

  @override
  String get settings_screen_language_title => 'Limbă';

  @override
  String get settings_screen_local_subtitle =>
      'Stocați datele de trafic doar pe acest dispozitiv. Nimic nu este încărcat.';

  @override
  String get settings_screen_local_title => 'Doar dispozitiv local';

  @override
  String get settings_screen_misc_label => 'Diverse';

  @override
  String get settings_screen_object_detection => 'Ce să numărați';

  @override
  String get settings_screen_piyuo_subtitle =>
      'Stocați datele de trafic în Piyuo Cloud cu tablouri de bord și informații utile pentru afacere.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'Această acțiune va șterge toate datele și va începe de la zero. Această acțiune nu poate fi anulată.';

  @override
  String get settings_screen_reset_all_data_title => 'Resetați toate datele?';

  @override
  String get settings_screen_subscription_body =>
      'Gestionați abonamentul și detaliile de facturare';

  @override
  String get settings_screen_subscription_title => 'Abonament';

  @override
  String get stagnant => 'Staționare';

  @override
  String get stagnant_help =>
      'Numără persoanele sau vehiculele care au rămas în această zonă cel puțin timpul de staționare configurat.\\n\\nTimpul implicit de staționare este de 15 secunde și poate fi modificat din Setări.';

  @override
  String get telemetry_error_connection_refused =>
      'Conectarea la server nu a reușit. Verifică adresa serverului și asigură-te că este online, apoi încearcă din nou.';

  @override
  String get telemetry_error_connection_reset =>
      'Conexiunea a fost resetată. Verifică conexiunea la internet și încearcă din nou.';

  @override
  String get telemetry_error_connection_timeout =>
      'Conexiunea a durat prea mult să răspundă. Verifică conexiunea la internet și încearcă din nou.';

  @override
  String get telemetry_error_database_error =>
      'Scrierea în baza de date a eșuat.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'Adresa serverului nu a fost găsită. Verifică conexiunea la internet sau URL-ul serverului.';

  @override
  String get telemetry_error_http_error_status =>
      'Serverul a respins cererea. Încearcă din nou mai târziu.';

  @override
  String get telemetry_error_http_unknown_error =>
      'A apărut o eroare neașteptată în timpul comunicării cu serverul.';

  @override
  String get telemetry_error_invalid_url =>
      'Adresa serverului este nevalidă. Verifică setările.';

  @override
  String get telemetry_error_network_error =>
      'A apărut o eroare de rețea. Verifică conexiunea la internet și încearcă din nou.';

  @override
  String get telemetry_error_socket_error =>
      'A apărut o problemă de conexiune la rețea. Verifică conexiunea la internet.';

  @override
  String get telemetry_error_transport_exception =>
      'Datele nu au putut fi trimise. Verifică conexiunea și setările serverului de date, apoi încearcă din nou.';

  @override
  String get telemetry_error_unknown_error => 'A apărut o eroare neașteptată.';

  @override
  String get terms => 'Termeni de utilizare';

  @override
  String get traffic_period_custom_day => 'Zi personalizată';

  @override
  String get traffic_period_last_month => 'Media lunii trecute';

  @override
  String get traffic_period_last_week => 'Aceeași zi săptămâna trecută';

  @override
  String get traffic_period_last_year => 'Media anului trecut';

  @override
  String get traffic_period_live_today => 'Astăzi în timp real';

  @override
  String get traffic_period_today => 'Astăzi';

  @override
  String get traffic_period_yesterday => 'Ieri';

  @override
  String get upload_screen_attempt_time => 'Ora încercării:';

  @override
  String get upload_screen_error => 'Eroare:';

  @override
  String get upload_screen_failed => 'Eșuat';

  @override
  String get upload_screen_load_error =>
      'Nu se pot încărca jurnalele de încărcare.';

  @override
  String get upload_screen_log_not_exists =>
      'Jurnalul de încărcare nu mai este disponibil.';

  @override
  String get upload_screen_next => 'Următoarea încărcare la ...';

  @override
  String get upload_screen_next_upload_prefix => 'Următoarea încărcare la ';

  @override
  String get upload_screen_no_data_server =>
      'Setați mai întâi serverul de date.';

  @override
  String get upload_screen_no_logs => 'Nu există încă încărcări.';

  @override
  String get upload_screen_payload_count => 'Număr de observații';

  @override
  String get upload_screen_payload_count_label => 'Număr de observații:';

  @override
  String get upload_screen_payload_size => 'Dimensiunea datelor:';

  @override
  String get upload_screen_result => 'Rezultat:';

  @override
  String get upload_screen_retry => 'Număr de reîncercări:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => 'Succes';

  @override
  String get upload_screen_today => 'Astăzi';

  @override
  String get upload_screen_upload_now => 'Încarcă acum';

  @override
  String get upload_screen_upload_success => 'Încărcare reușită.';

  @override
  String get upload_screen_uploading => 'Se încarcă...';

  @override
  String get upload_screen_yesterday => 'Ieri';

  @override
  String get uploads_screen_subtitle =>
      'Observațiile pot fi încărcate timp de 7 zile. În acest interval poți reîncerca încărcările nereușite.';

  @override
  String get uploads_screen_title => 'Încărcări';

  @override
  String get url_screen_invalid_rtsp_error =>
      'URL-urile RTSP trebuie să includă un nume de gazdă.';

  @override
  String get url_screen_invalid_url_error =>
      'Introduceți un URL valid cu o schemă acceptată.';

  @override
  String get url_screen_subtitle =>
      'Vă rugăm să introduceți URL-ul fluxului live';

  @override
  String get url_screen_title => 'URL flux live';

  @override
  String get url_screen_unsupported_scheme_error =>
      ' RTSP et RTSPS sont prises en charge.';

  @override
  String get url_screen_url => 'URL';

  @override
  String get url_screen_url_empty_error =>
      'Introduceți o adresă URL pentru transmisia live.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://exemplu.com/flux sau rtsp://exemplu.com/flux';

  @override
  String get video_sources_back_camera => 'Camera din spate';

  @override
  String get video_sources_camera => 'Cameră';

  @override
  String get video_sources_file => 'Fișier';

  @override
  String get video_sources_front_camera => 'Camera frontală';

  @override
  String get video_sources_live_stream => 'URL flux live';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'Trebuie să acordați permisiunea pentru cameră pentru a o putea utiliza';

  @override
  String get video_sources_screen_camera_not_found_title =>
      'Camera nu a fost găsită';

  @override
  String get video_sources_screen_import_error =>
      'Nu s-a putut importa fișierul video.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'Mergeți la setări și permiteți accesul la fotografii pentru această aplicație.';

  @override
  String get video_sources_screen_select_camera =>
      'Atinge pentru a selecta această cameră';

  @override
  String get video_sources_screen_select_file =>
      'Atinge pentru a alege un fișier';

  @override
  String get video_sources_screen_select_live =>
      'Atinge pentru a seta adresa URL a transmisiei live';

  @override
  String get video_sources_webcam => 'Webcam';
}
