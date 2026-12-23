// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class LocalizationPl extends Localization {
  LocalizationPl([String locale = 'pl']) : super(locale);

  @override
  String get about_screen_app_version => 'Wersja aplikacji';

  @override
  String get about_screen_email_us => 'Napisz do nas';

  @override
  String get about_screen_platform => 'Platforma';

  @override
  String get appear => 'Pojawienia';

  @override
  String get appear_help =>
      'Zlicza osoby lub pojazdy, których pierwsza wykryta pozycja znajdowała się w tym obszarze.\\n\\nPomaga zrozumieć, gdzie rozpoczyna się śledzenie.\\n\\n(Głównie dla zaawansowanych użytkowników)';

  @override
  String get business_periods_screen_add => 'Adicionar período';

  @override
  String get business_periods_screen_delete_confirm =>
      'Excluir este período comercial?';

  @override
  String get business_periods_screen_empty =>
      'Ainda não há períodos comerciais';

  @override
  String get business_periods_screen_end_time => 'Hora de término';

  @override
  String get business_periods_screen_invalid_range =>
      'A hora de término deve ser posterior à hora de início';

  @override
  String get business_periods_screen_name => 'Nome';

  @override
  String get business_periods_screen_start_time => 'Hora de início';

  @override
  String get business_periods_screen_title => 'Períodos comerciais';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter używa kamery i AI działającej na urządzeniu do liczenia osób. Najpierw sprawdźmy, czy Twoje urządzenie jest zgodne.';

  @override
  String get camera_test_screen_instruction =>
      'Skieruj kamerę na ludzi. Aplikacja narysuje ramki wokół wykrytych osób.';

  @override
  String get camera_test_screen_next => 'Dotknij Dalej, aby kontynuować.';

  @override
  String get camera_test_screen_start =>
      'Dotknij Rozpocznij. Jeśli pojawi się monit, zezwól na dostęp do aparatu.';

  @override
  String get camera_test_screen_test_failed => 'Test nie powiódł się!';

  @override
  String get camera_test_screen_test_passed => 'Test zakończony pomyślnie!';

  @override
  String get camera_test_screen_title => 'Test kamery AI';

  @override
  String get camera_test_screen_wait =>
      'Oczekiwanie na wykrycie osób przez AI…';

  @override
  String get cta_screen_custom => 'Użyj własnego serwera';

  @override
  String get cta_screen_custom_destination => 'Twój własny serwer';

  @override
  String get cta_screen_custom_destination_help =>
      'Wysyłaj dane na własny serwer.';

  @override
  String get cta_screen_custom_help =>
      'Wysyłaj dane o ruchu bezpośrednio do własnego backendu lub bazy danych.';

  @override
  String get cta_screen_destination_intro =>
      'Wybierz, gdzie przechowywać dane o ruchu.';

  @override
  String get cta_screen_footer =>
      'Kontynuując, akceptujesz Warunki korzystania z usługi, Politykę prywatności oraz Umowę przetwarzania danych.';

  @override
  String get cta_screen_invitation => 'Użyj kodu zaproszenia';

  @override
  String get cta_screen_invitation_help =>
      'Dołącz do istniejącej organizacji za pomocą zaproszenia od administratora.';

  @override
  String get cta_screen_local => 'Tylko na tym urządzeniu';

  @override
  String get cta_screen_local_destination_help =>
      'Przechowuj wszystkie dane o ruchu na tym urządzeniu.';

  @override
  String get cta_screen_local_help =>
      'Przechowuj dane o ruchu tylko na tym urządzeniu. Żadne dane nie są przesyłane.';

  @override
  String get cta_screen_piyuo => 'Użyj Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help =>
      'Przechowuj dane o ruchu w Piyuo Cloud z pulpitami i analizami biznesowymi.';

  @override
  String get cta_screen_premium => 'Premium';

  @override
  String get cta_screen_settings_reminder =>
      'Możesz to zmienić w dowolnym momencie w Ustawieniach.';

  @override
  String get cta_screen_title =>
      'Piyuo Counter tworzy anonimowe statystyki ruchu co 5 minut.\\nWybierz sposób przechowywania i dostępu do swoich danych.';

  @override
  String get current_occupancy => 'Aktualna liczba';

  @override
  String get current_occupancy_help =>
      'Pokazuje aktualną liczbę osób lub pojazdów w tym obszarze.\\n\\nTa liczba jest aktualizowana w czasie rzeczywistym i pomaga sprawdzić, czy wykrywanie AI odpowiada temu, co widać na ekranie. Nie jest uwzględniana w przesyłanych danych telemetrycznych.';

  @override
  String get custom_server_screen_bearer_saving_action => 'Zapisywanie...';

  @override
  String get custom_server_screen_server_url_label => 'Adres URL serwera';

  @override
  String get detection_screen_confidence => 'Próg pewności';

  @override
  String get detection_screen_confidence_dialog =>
      'Określa, jak pewna musi być sztuczna inteligencja przed policzeniem osoby lub pojazdu.\\nNiższe wartości\\n• Wykrywają więcej obiektów\\n• Lepsze dla odległych lub częściowo zasłoniętych obiektów\\n• Mogą zwiększyć liczbę błędnych wykryć\\nWyższe wartości\\n• Liczą tylko wykrycia o wysokiej pewności\\n• Zmniejszają liczbę błędnych wykryć\\n• Mogą pomijać małe lub trudne obiekty\\nUżyj niższej wartości, jeśli aplikacja pomija osoby lub pojazdy.\\nUżyj wyższej wartości, jeśli aplikacja liczy cienie, odbicia lub inne błędne obiekty.';

  @override
  String get detection_screen_confidence_help =>
      'Minimalny poziom pewności wymagany do wykrycia obiektu.';

  @override
  String get detection_screen_confidence_max_label => 'Ścisły';

  @override
  String get detection_screen_confidence_min_label => 'Luźny';

  @override
  String get detection_screen_disappear => 'Limit czasu zniknięcia';

  @override
  String get detection_screen_disappear_dialog =>
      'Określa, jak długo AI czeka przed oznaczeniem obiektu jako zniknięty po tym, jak przestaje być wykrywany.\\nKrótsze wartości\\n• Szybciej oznaczają obiekty jako zniknięte\\n• Lepsze dla szybkiego ruchu\\n• Mogą błędnie oznaczyć tymczasowo zasłonięte obiekty jako zniknięte\\nDłuższe wartości\\n• Czekają dłużej przed oznaczeniem obiektów jako zniknięte\\n• Lepsze, gdy obiekty są krótko zablokowane lub pominięte\\n• Opóźniają zdarzenia zniknięcia';

  @override
  String get detection_screen_disappear_help =>
      'Jak długo AI czeka przed oznaczeniem obiektu jako znikniętego po utracie wykrywania.';

  @override
  String get detection_screen_disappear_max_label => 'Wolno';

  @override
  String get detection_screen_disappear_min_label => 'Szybko';

  @override
  String get detection_screen_memory_dialog =>
      'Określa, jak długo AI pamięta obiekt po jego zniknięciu.\\nZwiększ tę wartość, jeśli osoby lub pojazdy są często zasłonięte przez inne obiekty.\\nZmniejsz tę wartość, jeśli obiekty są błędnie łączone po opuszczeniu sceny.';

  @override
  String get detection_screen_min_presence => 'Minimalny czas obecności';

  @override
  String get detection_screen_min_presence_help =>
      'Obiekt musi pozostać widoczny, zanim zostanie zliczony. Wyższe wartości pomagają ograniczyć krótkotrwałe błędne wykrycia.';

  @override
  String get detection_screen_min_presence_max_label => 'Bezpieczniej';

  @override
  String get detection_screen_min_presence_min_label => 'Szybciej';

  @override
  String get detection_screen_minimum_visible =>
      'Obiekty muszą pozostać widoczne przez ten czas, zanim zostaną policzone.\\nZwiększ tę wartość, aby zignorować krótkie błędne wykrycia.\\nZmniejsz tę wartość, jeśli szybko poruszające się osoby lub pojazdy są pomijane.';

  @override
  String get detection_screen_new_track => 'Próg nowego śledzenia';

  @override
  String get detection_screen_new_track_help =>
      'Minimalny poziom pewności wymagany do rozpoczęcia śledzenia nowego obiektu. Niższe wartości mogą tworzyć zduplikowane śledzenia.';

  @override
  String get detection_screen_new_track_max_label => 'Zachowawczy';

  @override
  String get detection_screen_new_track_min_label => 'Agresywny';

  @override
  String get detection_screen_reset => 'Reset';

  @override
  String get detection_screen_reset_content =>
      'Czy na pewno chcesz zresetować ustawienia wykrywania?';

  @override
  String get detection_screen_show_track_id => 'Pokaż ID śledzenia';

  @override
  String get detection_screen_show_track_id_help =>
      'Włącz tę opcję, aby wyświetlić unikalne identyfikatory śledzenia dla każdego śledzonego obiektu.';

  @override
  String get detection_screen_stagnant => 'Próg czasu przebywania';

  @override
  String get detection_screen_stagnant_help =>
      'Minimalny czas, przez jaki obiekt musi pozostać w obszarze, aby został zaliczony do zliczenia przebywania.';

  @override
  String get detection_screen_stagnant_max_label => 'Opóźnione';

  @override
  String get detection_screen_stagnant_min_label => 'Natychmiast';

  @override
  String get detection_screen_stagnant_threshold =>
      'Określa, kiedy obiekt wpływa na liczbę Pobytu.\\nKrótsze wartości\\n• Liczą pobyt natychmiast\\n• Lepsze do szybkiej analizy\\nDłuższe wartości\\n• Ignorują krótki ruch przelotowy\\n• Lepsze do pomiaru obłożenia';

  @override
  String get detection_screen_subtitle =>
      'Dostosuj sposób wykrywania i śledzenia obiektów przez AI.';

  @override
  String get detection_screen_title => 'Śledzenie i zliczanie';

  @override
  String get detection_screen_track_dialog =>
      'Określa, kiedy nowo wykryty obiekt staje się nowym śladem.\\nNiższe wartości\\n• Śledzenie zaczyna się szybciej\\n• Lepsze dla szybko poruszających się obiektów\\n• Mogą tworzyć zduplikowane ślady\\nWyższe wartości\\n• Wymagają silniejszych dowodów przed utworzeniem nowego śladu\\n• Zmniejszają liczbę zduplikowanych śladów\\n• Mogą opóźniać śledzenie nowych obiektów';

  @override
  String get detection_screen_track_memory => 'Pamięć śledzenia';

  @override
  String get detection_screen_track_memory_help =>
      'Jak długo śledzić obiekt po jego chwilowym zniknięciu. Wyższe wartości pomagają odzyskać śledzenie po krótkim zasłonięciu.';

  @override
  String get detection_screen_track_memory_max_label => 'Długi';

  @override
  String get detection_screen_track_memory_min_label => 'Krótki';

  @override
  String get detection_type_people => 'Osoby';

  @override
  String get detection_type_people_help =>
      'Licz osoby dzięki wykrywaniu pieszych';

  @override
  String get detection_type_screen_subtitle => 'Wybierz, co chcesz liczyć';

  @override
  String get detection_type_vehicle => 'Pojazd';

  @override
  String get detection_type_vehicle_help => 'Licz samochody i inne pojazdy';

  @override
  String get detection_type_vehicles => 'Pojazdy';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter używa aparatu do wykrywania pieszych i pojazdów w czasie rzeczywistym. To urządzenie nie ma dostępnego aparatu.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'Spróbuj otworzyć tę aplikację na swoim telefonie';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'Smartfon lub tablet z aparatem';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'Zalecane urządzenie z iOS lub Android';

  @override
  String get device_not_supported_screen_requirements_title =>
      'Czego potrzebujesz';

  @override
  String get device_not_supported_screen_title => 'Nie znaleziono aparatu';

  @override
  String get disappear => 'Zniknięcia';

  @override
  String get disappear_help =>
      'Zlicza osoby lub pojazdy, których ostatnia wykryta pozycja znajdowała się w tym obszarze.\\n\\nŚledzenie kończy się po ustawionym czasie zniknięcia, jeśli osoba lub pojazd nie jest już wykrywany.\\n\\n(Głównie dla zaawansowanych użytkowników)';

  @override
  String get dpa => 'Umowa przetwarzania danych';

  @override
  String durationDaysShort(Object value) {
    return '${value}d';
  }

  @override
  String durationHoursShort(Object value) {
    return '${value}godz.';
  }

  @override
  String durationMinutesShort(Object value) {
    return '${value}min';
  }

  @override
  String durationSecondsShort(Object value) {
    return '${value}sek';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first $second';
  }

  @override
  String get dwell_time_max => 'Najdłuższy zakończony pobyt';

  @override
  String get dwell_time_max_help =>
      'Pokazuje najdłuższy czas przebywania osoby lub pojazdu w tym obszarze podczas bieżącego okna zliczania.\\n\\nPomaga wykryć wyjątkowo długie wizyty lub postoje.\\n\\nUwzględniane są tylko zakończone pobyty; trwające pobyty są pomijane.';

  @override
  String get dwell_time_mean => 'Średni czas zakończonych pobytów';

  @override
  String get dwell_time_mean_help =>
      'Pokazuje średni czas przebywania osób lub pojazdów w tym obszarze.\\n\\nDłuższy średni czas pobytu może oznaczać, że klienci spędzają więcej czasu w tym miejscu.\\n\\nUwzględniane są tylko zakończone pobyty; trwające pobyty są pomijane.';

  @override
  String get entry => 'Wejścia';

  @override
  String get entry_help =>
      'Zlicza osoby lub pojazdy, które weszły do tego obszaru podczas bieżącego okna zliczania.\\n\\nWejście jest liczone, gdy osoba lub pojazd przemieszcza się z zewnątrz do wnętrza obszaru.';

  @override
  String get exit => 'Wyjścia';

  @override
  String get exit_help =>
      'Zlicza osoby lub pojazdy, które opuściły ten obszar podczas bieżącego okna zliczania.\\n\\nWyjście jest liczone, gdy osoba lub pojazd przemieszcza się z wnętrza obszaru na zewnątrz.';

  @override
  String get export_observations_action => 'Eksportuj';

  @override
  String get export_observations_empty => 'Brak obserwacji w tym zakresie dat.';

  @override
  String get export_observations_failed =>
      'Nie udało się wyeksportować obserwacji. Spróbuj ponownie.';

  @override
  String get export_observations_format => 'Format';

  @override
  String get export_observations_from => 'Od';

  @override
  String get export_observations_subtitle =>
      'Eksportuj surowe dane o ruchu do zewnętrznej analizy, tworzenia własnych raportów lub pracy z narzędziami AI.';

  @override
  String get export_observations_title => 'Eksportuj obserwacje';

  @override
  String get export_observations_to => 'Do';

  @override
  String get insight_average_short => 'śr.';

  @override
  String insight_based_on_min(Object min) {
    return 'Na podstawie $min min · Może się zmieniać';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return 'Na podstawie $sec s · Może się zmieniać';
  }

  @override
  String get insight_chart_dwell_unit => 'Śr. czas na 5 min';

  @override
  String get insight_chart_event_unit => 'Zdarzenia na 5 min';

  @override
  String get insight_chart_hourly_breakdown => 'Zestawienie godzinowe';

  @override
  String get insight_chart_hourly_info =>
      'Pokazuje zarejestrowane wartości dla każdej pełnej godziny. Bieżąca niepełna godzina nie jest wyświetlana.';

  @override
  String get insight_chart_info_description =>
      'Pokazuje zmiany tej wartości w ciągu dnia w formacie 24-godzinnym. Każdy punkt podsumowuje poprzednią godzinę na podstawie dostępnych danych z tego samego dnia.';

  @override
  String get insight_chart_info_title => 'O tym wykresie';

  @override
  String get insight_chart_info_units =>
      'Dla natężenia ruchu /hr oznacza na godzinę a k oznacza tysiąc. Na przykład 1.5k/hr to 1500 na godzinę.';

  @override
  String get insight_chart_live_rate => 'Na żywo';

  @override
  String get insight_chart_occupancy_unit => 'Śr. obiektów na 5 min';

  @override
  String get insight_compare_with => 'Porównaj z';

  @override
  String insight_comparison_period(Object period) {
    return 'w porównaniu z $period';
  }

  @override
  String get insight_comparison_unavailable => 'Porównanie niedostępne';

  @override
  String get insight_counting_paused => 'Zliczanie wstrzymane';

  @override
  String get insight_counting_paused_last_recorded =>
      'Zliczanie wstrzymane · Ostatni odczyt';

  @override
  String get insight_dashboard_title => 'Analiza przepływu';

  @override
  String get insight_error => 'Nie udało się wczytać danych';

  @override
  String get insight_hourly_rate => 'Stawka godzinowa';

  @override
  String get insight_objects_unit => 'obiekty';

  @override
  String get insight_past_hour_label => 'Ostatnia godzina';

  @override
  String get insight_peak => 'Szczyt';

  @override
  String get insight_per_hour => '/godz.';

  @override
  String get insight_period_breakfast => 'Śniadanie';

  @override
  String get insight_period_dinner => 'Kolacja';

  @override
  String get insight_period_in_progress => 'W trakcie';

  @override
  String get insight_period_lunch => 'Obiad';

  @override
  String insight_today_chart(Object metric) {
    return 'Dzisiaj: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'Dodaj obszar';

  @override
  String get interest_areas_screen_add_area_tip => 'Dodaj nowy obszar';

  @override
  String get interest_areas_screen_add_point => 'Dodaj punkt';

  @override
  String get interest_areas_screen_add_point_tip => 'Dodaj punkt obszaru';

  @override
  String get interest_areas_screen_help =>
      'Narysuj maksymalnie 2 obszary zainteresowania, aby śledzić aktywność, taką jak przechodzenie obok, wejścia i wyjścia.';

  @override
  String get interest_areas_screen_remove_area => 'Usuń obszar';

  @override
  String get interest_areas_screen_remove_area_tip => 'Usuń wybrany obszar';

  @override
  String get interest_areas_screen_remove_point => 'Usuń punkt';

  @override
  String get interest_areas_screen_remove_point_tip => 'Usuń wybrany punkt';

  @override
  String get interest_areas_screen_reset => 'Resetuj';

  @override
  String get interest_areas_screen_reset_confirm =>
      'Czy na pewno chcesz usunąć wszystkie obszary zainteresowania?';

  @override
  String get interest_areas_screen_reset_tip =>
      'Usuń wszystkie istniejące obszary zainteresowania';

  @override
  String get language_screen_language => 'Język';

  @override
  String get language_screen_subtitle => 'Wybierz język używany w aplikacji.';

  @override
  String get local_only_screen_body =>
      'Tryb Tylko urządzenie lokalne pozwala wypróbować wykrywanie i śledzenie kamerą AI bez przesyłania jakichkolwiek danych. Wszystkie statystyki ruchu pieszych są przetwarzane wyłącznie na tym urządzeniu, świetne rozwiązanie do testów przed połączeniem z serwerem.';

  @override
  String get local_only_screen_use_action => 'Użyj tylko urządzenia lokalnego';

  @override
  String get local_screen_text =>
      'Piyuo Counter będzie działać całkowicie na tym urządzeniu.\\nStatystyki ruchu będą przechowywane tylko na tym urządzeniu i nie będą przesyłane.\\nPóźniej możesz połączyć się z Piyuo Cloud lub własnym serwerem w Ustawieniach.';

  @override
  String get main_screen_about => 'O aplikacji';

  @override
  String get main_screen_interest_area_empty => 'Dodaj';

  @override
  String get main_screen_interest_areas => 'Obszary';

  @override
  String get main_screen_latest_upload => 'Ostatnie przesłanie';

  @override
  String get main_screen_server_none =>
      'Dane są przechowywane tylko na tym urządzeniu';

  @override
  String get main_screen_server_personal => 'Dane są przesyłane co godzinę do';

  @override
  String get main_screen_settings => 'Ustawienia';

  @override
  String get main_screen_target => 'Obiekt';

  @override
  String get main_screen_upload_logs => 'Prześlij logi';

  @override
  String get main_screen_video_sources => 'Źródło wideo';

  @override
  String get metric_events => 'Zdarzenia';

  @override
  String get metric_live => 'Na żywo';

  @override
  String get metric_show_less => 'Pokaż mniej';

  @override
  String get metric_show_more => 'Pokaż więcej';

  @override
  String get metric_statistics => 'Statystyki';

  @override
  String get metrics_counting_all => 'Wszystkie';

  @override
  String get metrics_counting_done => 'Ukończone';

  @override
  String get metrics_counting_in_progress => 'W toku';

  @override
  String get metrics_counting_missing => 'Brakujące';

  @override
  String get metrics_counting_window =>
      'Statystyki dla każdego 5-minutowego okresu';

  @override
  String get observation_screen_count => 'Liczba';

  @override
  String get observation_screen_no_data => 'Brak danych';

  @override
  String get observation_screen_no_observations => 'Brak obserwacji';

  @override
  String get observation_screen_observed => 'Zaobserwowane';

  @override
  String get observation_screen_observed_count => 'Zaobserwowana liczba';

  @override
  String get observation_screen_observed_time => 'Czas obserwacji';

  @override
  String get observation_screen_rate_calculation =>
      'Zaobserwowana liczba ÷ zaobserwowane sekundy × sekundy na godzinę';

  @override
  String get observation_screen_subtotal => 'Suma częściowa';

  @override
  String get observation_screen_time => 'Czas';

  @override
  String get observation_screen_total => 'Suma';

  @override
  String get observation_status_interrupted => 'Przerwano';

  @override
  String get observation_status_interrupted_description =>
      'Obraz z kamery został przerwany. Zliczanie może wznowić się automatycznie.';

  @override
  String get observation_status_live => 'Aktywne';

  @override
  String get observation_status_live_description =>
      'Kamera działa i trwa zliczanie.';

  @override
  String get observation_status_stopped => 'Zatrzymano';

  @override
  String get observation_status_stopped_description =>
      'Zliczanie zostało zatrzymane.';

  @override
  String get occupancy => 'Aktualna liczba';

  @override
  String get occupancy_max => 'Maksymalna liczba';

  @override
  String get occupancy_max_help =>
      'Pokazuje największą liczbę osób lub pojazdów znajdujących się jednocześnie w tym obszarze podczas bieżącego okna zliczania.\\n\\nPomaga określić okresy największego ruchu.';

  @override
  String get occupancy_mean => 'Średnia liczba';

  @override
  String get occupancy_mean_help =>
      'Pokazuje średnią liczbę osób lub pojazdów w tym obszarze podczas bieżącego okna zliczania.\\n\\nPomaga ocenić, jak ruchliwy był ten obszar przez cały okres zliczania.';

  @override
  String get onboarding_back_action => 'Wstecz';

  @override
  String get onboarding_cta_no_server => 'Nie chcesz przesyłać danych?';

  @override
  String get onboarding_cta_title => 'Dokąd mają trafiać Twoje dane?';

  @override
  String get onboarding_free_no_account =>
      'Bezpłatne użytkowanie. Konto nie jest wymagane.';

  @override
  String get onboarding_intro_text1 =>
      'Zobacz od razu ruch pieszy i pojazdów.\\nSprawdź natężenie ruchu w każdej godzinie, znajdź ruchliwe pory i porównuj wzorce w czasie.';

  @override
  String get onboarding_intro_text2 =>
      'Mierz jednocześnie ruch tranzytowy i pozostawanie, wejścia i wyjścia, liczbę osób na miejscu oraz czas ich pobytu.';

  @override
  String get onboarding_intro_text3 =>
      'Wystarczy skierować kamerę i rozpocząć zliczanie.\\nAI automatycznie wykrywa i śledzi ludzi oraz pojazdy w czasie rzeczywistym bezpośrednio na urządzeniu.';

  @override
  String get onboarding_intro_text4 =>
      'Użyj funkcji wysyłania danych, aby automatycznie udostępniać statystyki ruchu w Piyuo Cloud lub na własnym serwerze i dokładniej je analizować.\\nUdostępniane są wyłącznie anonimowe statystyki. Filmy i obrazy nigdy nie opuszczają urządzenia.';

  @override
  String get onboarding_intro_title1 => 'Analiza ruchu w czasie rzeczywistym';

  @override
  String get onboarding_intro_title2 => 'Więcej niż samo liczenie';

  @override
  String get onboarding_intro_title3 => 'Dzięki AI działającej na urządzeniu';

  @override
  String get onboarding_intro_title4 => 'Poza urządzeniem';

  @override
  String get onboarding_next_action => 'Dalej';

  @override
  String get onboarding_skip_action => 'Pomiń wprowadzenie';

  @override
  String get onboarding_start_action => 'Rozpocznij';

  @override
  String get pass_by => 'Ruch tranzytowy';

  @override
  String get pass_by_help =>
      'Zlicza osoby lub pojazdy, które przeszły przez ten obszar podczas bieżącego okna zliczania.\\n\\nKażda osoba lub pojazd jest liczona tylko raz przy każdym przejściu przez obszar.';

  @override
  String get payloads_screen_area => 'Obszar';

  @override
  String get payloads_screen_confidence => 'Zaufanie';

  @override
  String get payloads_screen_coverage => 'Pokrycie';

  @override
  String get payloads_screen_delivered => 'Dostarczono';

  @override
  String get payloads_screen_dwell_time_group => 'Czas przebywania';

  @override
  String get payloads_screen_failed_load =>
      'Nie udało się wczytać ostatnich obserwacji';

  @override
  String get payloads_screen_footer_period => 'Obserwacja 5-minutowa';

  @override
  String get payloads_screen_frame_processed => 'Przetworzone klatki';

  @override
  String get payloads_screen_hour_not_exists => 'Ta godzina już nie istnieje.';

  @override
  String get payloads_screen_missing_time => 'Utracony czas';

  @override
  String get payloads_screen_no_payloads => 'Nie ma jeszcze obserwacji.';

  @override
  String get payloads_screen_observation_quality => 'Jakość obserwacji';

  @override
  String get payloads_screen_occupancy_group => 'Zajętość';

  @override
  String get payloads_screen_payload_not_exists =>
      'Ta obserwacja już nie istnieje.';

  @override
  String get payloads_screen_pending => 'Oczekuje na wysłanie';

  @override
  String payloads_screen_pending_count(Object count) {
    return 'Oczekuje na wysłanie: $count';
  }

  @override
  String get payloads_screen_process_fps => 'Przetwarzanie FPS';

  @override
  String get payloads_screen_report_title => 'Obserwacja ruchu';

  @override
  String get payloads_screen_resend => 'Wyślij ponownie';

  @override
  String get payloads_screen_select_first =>
      'Najpierw wybierz co najmniej jedną obserwację.';

  @override
  String get payloads_screen_traffic_group => 'Ruch';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return 'Wysłano: $count';
  }

  @override
  String get personal_custom_screen_api_documentation_action =>
      'Dokumentacja API';

  @override
  String get personal_custom_screen_build_server =>
      'Potrzebujesz pomocy z konfiguracją własnego serwera?\\nZobacz naszą dokumentację API i przykłady serwerów.';

  @override
  String get personal_custom_screen_help_action => 'Otwórz dokumentację API';

  @override
  String get personal_custom_screen_reset_action => 'Zacznij od nowa';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'Nie ma problemu. Piyuo Counter będzie nadal próbować wysyłać dane.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'Serwer nie jest jeszcze gotowy?';

  @override
  String get personal_custom_screen_url_description =>
      'Dane o ruchu będą wysyłane pod ten adres URL.';

  @override
  String get personal_custom_success_screen_help =>
      'Naciśnij Start poniżej, aby rozpocząć zliczanie.';

  @override
  String get personal_custom_success_screen_help1 =>
      'Statystyki ruchu są automatycznie przesyłane co godzinę.\\nMożesz też przesłać je ręcznie z ekranu Dziennik przesyłania.';

  @override
  String get personal_custom_success_screen_help2 =>
      'Twój serwer nie musi być jeszcze online.\\nRozpocznij zliczanie już teraz. Później możesz dokończyć budowę i testowanie swojego serwera. Statystyki ruchu pozostaną na tym urządzeniu do czasu ich pomyślnego przesłania.';

  @override
  String get personal_custom_success_screen_send_to =>
      'Statystyki ruchu zostaną wysłane do';

  @override
  String get personal_custom_success_screen_title => 'Serwer jest gotowy';

  @override
  String get piyuo_server_screen_cloud_url_label =>
      'Twój adres URL Piyuo Cloud';

  @override
  String get piyuo_server_screen_copy_action => 'Kopiuj URL';

  @override
  String get piyuo_server_screen_copy_success => 'Skopiowano URL';

  @override
  String get piyuo_server_screen_saving_action => 'Zapisywanie...';

  @override
  String get piyuo_server_screen_start =>
      'Naciśnij poniżej \"Start\", aby rozpocząć zliczanie.';

  @override
  String get piyuo_server_screen_url_help =>
      'Twój osobisty pulpit Piyuo Cloud jest dostępny pod tym adresem URL.';

  @override
  String get piyuo_server_screen_url_remember =>
      'Zapisz ten adres URL, aby uzyskać dostęp do pulpitu ruchu z innego urządzenia.';

  @override
  String get piyuo_server_screen_use_action => 'Użyj Piyuo Cloud';

  @override
  String get privacy => 'Polityka prywatności';

  @override
  String get product_copyright => 'Copyright © 2026';

  @override
  String get product_desc => 'Zliczanie osób i pojazdów z wykorzystaniem AI.';

  @override
  String get settings_screen_custom_subtitle =>
      'Wysyłaj dane o ruchu bezpośrednio do własnego backendu lub bazy danych.';

  @override
  String get settings_screen_custom_title => 'Użyj własnego serwera';

  @override
  String get settings_screen_data_server_label => 'Serwer danych';

  @override
  String get settings_screen_delete_upload_logs => 'Usuń dzienniki przesyłania';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'Spowoduje to trwałe usunięcie tylko historii przesyłania. Dane o ruchu w kolejce zostaną zachowane.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'Dzienniki przesyłania usunięte.';

  @override
  String get settings_screen_language_title => 'Język';

  @override
  String get settings_screen_local_subtitle =>
      'Przechowuj dane o ruchu tylko na tym urządzeniu. Nic nie będzie przesyłane.';

  @override
  String get settings_screen_local_title => 'Tylko urządzenie lokalne';

  @override
  String get settings_screen_misc_label => 'Różne';

  @override
  String get settings_screen_object_detection => 'Co liczyć';

  @override
  String get settings_screen_piyuo_subtitle =>
      'Przechowuj dane o ruchu w Piyuo Cloud z pulpitami i analizami biznesowymi.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'Spowoduje to usunięcie wszystkich danych i rozpoczęcie od nowa. Tej operacji nie można cofnąć.';

  @override
  String get settings_screen_reset_all_data_title =>
      'Zresetować wszystkie dane?';

  @override
  String get settings_screen_subscription_body =>
      'Zarządzaj subskrypcją i danymi rozliczeniowymi';

  @override
  String get settings_screen_subscription_title => 'Subskrypcja';

  @override
  String get stagnant => 'Pozostawanie';

  @override
  String get stagnant_help =>
      'Zlicza osoby lub pojazdy, które pozostały w tym obszarze przez co najmniej ustawiony czas przebywania.\\n\\nDomyślny czas przebywania wynosi 15 sekund i można go zmienić w Ustawieniach.';

  @override
  String get telemetry_error_connection_refused =>
      'Nie udało się połączyć z serwerem. Sprawdź adres serwera i upewnij się, że serwer działa, a potem spróbuj ponownie.';

  @override
  String get telemetry_error_connection_reset =>
      'Połączenie zostało zresetowane. Sprawdź połączenie internetowe i spróbuj ponownie.';

  @override
  String get telemetry_error_connection_timeout =>
      'Połączenie zbyt długo nie odpowiadało. Sprawdź połączenie internetowe i spróbuj ponownie.';

  @override
  String get telemetry_error_database_error =>
      'Zapis do bazy danych nie powiódł się.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'Nie znaleziono adresu serwera. Sprawdź połączenie internetowe lub adres URL serwera.';

  @override
  String get telemetry_error_http_error_status =>
      'Serwer odrzucił żądanie. Spróbuj ponownie później.';

  @override
  String get telemetry_error_http_unknown_error =>
      'Wystąpił nieoczekiwany błąd podczas komunikacji z serwerem.';

  @override
  String get telemetry_error_invalid_url =>
      'Adres serwera jest nieprawidłowy. Sprawdź ustawienia.';

  @override
  String get telemetry_error_network_error =>
      'Wystąpił błąd sieci. Sprawdź połączenie internetowe i spróbuj ponownie.';

  @override
  String get telemetry_error_socket_error =>
      'Wystąpił problem z połączeniem sieciowym. Sprawdź połączenie internetowe.';

  @override
  String get telemetry_error_transport_exception =>
      'Nie udało się wysłać danych. Sprawdź połączenie z siecią i ustawienia serwera danych, a potem spróbuj ponownie.';

  @override
  String get telemetry_error_unknown_error => 'Wystąpił nieoczekiwany błąd.';

  @override
  String get terms => 'Warunki korzystania z usługi';

  @override
  String get traffic_period_custom_day => 'Wybrany dzień';

  @override
  String get traffic_period_last_month => 'Średnia z poprzedniego miesiąca';

  @override
  String get traffic_period_last_week => 'Ten sam dzień w zeszłym tygodniu';

  @override
  String get traffic_period_last_year => 'Średnia z poprzedniego roku';

  @override
  String get traffic_period_live_today => 'Dzisiaj na żywo';

  @override
  String get traffic_period_today => 'Dzisiaj';

  @override
  String get traffic_period_yesterday => 'Wczoraj';

  @override
  String get upload_screen_attempt_time => 'Czas próby:';

  @override
  String get upload_screen_error => 'Błąd:';

  @override
  String get upload_screen_failed => 'Niepowodzenie';

  @override
  String get upload_screen_load_error =>
      'Nie udało się załadować dzienników przesyłania.';

  @override
  String get upload_screen_log_not_exists =>
      'Dziennik przesyłania nie jest już dostępny.';

  @override
  String get upload_screen_next => 'Następne przesyłanie o ...';

  @override
  String get upload_screen_next_upload_prefix => 'Następne przesyłanie o ';

  @override
  String get upload_screen_no_data_server => 'Najpierw ustaw serwer danych.';

  @override
  String get upload_screen_no_logs => 'Nic jeszcze nie przesłano.';

  @override
  String get upload_screen_payload_count => 'Liczba obserwacji';

  @override
  String get upload_screen_payload_count_label => 'Liczba obserwacji:';

  @override
  String get upload_screen_payload_size => 'Rozmiar danych:';

  @override
  String get upload_screen_result => 'Wynik:';

  @override
  String get upload_screen_retry => 'Liczba ponowień:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => 'Sukces';

  @override
  String get upload_screen_today => 'Dzisiaj';

  @override
  String get upload_screen_upload_now => 'Prześlij teraz';

  @override
  String get upload_screen_upload_success => 'Przesłano pomyślnie.';

  @override
  String get upload_screen_uploading => 'Przesyłanie...';

  @override
  String get upload_screen_yesterday => 'Wczoraj';

  @override
  String get uploads_screen_subtitle =>
      'Obserwacje można wysyłać i ponawiać próby wysyłki przez 7 dni.';

  @override
  String get uploads_screen_title => 'Wysyłanie';

  @override
  String get url_screen_invalid_rtsp_error =>
      'Adresy RTSP muszą zawierać nazwę hosta.';

  @override
  String get url_screen_invalid_url_error =>
      'Wprowadź prawidłowy adres URL z obsługiwanym schematem.';

  @override
  String get url_screen_subtitle => 'Wprowadź adres URL transmisji na żywo';

  @override
  String get url_screen_title => 'Adres URL transmisji na żywo';

  @override
  String get url_screen_unsupported_scheme_error => 'Seules les URL HTTP';

  @override
  String get url_screen_url => 'URL';

  @override
  String get url_screen_url_empty_error =>
      'Wprowadź adres URL transmisji na żywo.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream lub rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => 'Tylny aparat';

  @override
  String get video_sources_camera => 'Aparat';

  @override
  String get video_sources_file => 'Plik';

  @override
  String get video_sources_front_camera => 'Przedni aparat';

  @override
  String get video_sources_live_stream => 'Adres URL transmisji na żywo';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'Wymagane jest udzielenie uprawnień do korzystania z aparatu';

  @override
  String get video_sources_screen_camera_not_found_title =>
      'Nie znaleziono aparatu';

  @override
  String get video_sources_screen_import_error =>
      'Nie udało się zaimportować pliku wideo.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'Przejdź do ustawień i zezwól na dostęp do zdjęć dla tej aplikacji.';

  @override
  String get video_sources_screen_select_camera =>
      'Dotknij, aby wybrać tę kamerę';

  @override
  String get video_sources_screen_select_file => 'Dotknij, aby wybrać plik';

  @override
  String get video_sources_screen_select_live =>
      'Dotknij, aby ustawić adres URL transmisji na żywo';

  @override
  String get video_sources_webcam => 'Kamera internetowa';
}
