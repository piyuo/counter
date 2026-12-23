// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class LocalizationRu extends Localization {
  LocalizationRu([String locale = 'ru']) : super(locale);

  @override
  String get about_screen_app_version => 'Версия приложения';

  @override
  String get about_screen_email_us => 'Связаться с нами';

  @override
  String get about_screen_platform => 'Платформа';

  @override
  String get appear => 'Появления';

  @override
  String get appear_help =>
      'Подсчитывает людей или транспортные средства, чья первая обнаруженная позиция находилась внутри этой области.\\n\\nПомогает понять, где начинается отслеживание.\\n\\n(В первую очередь для опытных пользователей)';

  @override
  String get business_periods_screen_add => 'Dodaj period';

  @override
  String get business_periods_screen_delete_confirm => 'Obrisati ovaj period?';

  @override
  String get business_periods_screen_empty => 'Još nema radnog vremena';

  @override
  String get business_periods_screen_end_time => 'Vreme završetka';

  @override
  String get business_periods_screen_invalid_range =>
      'Vreme završetka mora biti posle vremena početka';

  @override
  String get business_periods_screen_name => 'Ime';

  @override
  String get business_periods_screen_start_time => 'Vreme početka';

  @override
  String get business_periods_screen_title => 'Radno vreme';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter использует камеру и ИИ на устройстве для подсчёта людей. Сначала убедимся, что ваше устройство совместимо.';

  @override
  String get camera_test_screen_instruction =>
      'Наведите камеру на людей. Приложение покажет рамки вокруг обнаруженных людей.';

  @override
  String get camera_test_screen_next => 'Нажмите «Далее», чтобы продолжить.';

  @override
  String get camera_test_screen_start =>
      'Нажмите «Начать». Если потребуется, разрешите доступ к камере.';

  @override
  String get camera_test_screen_test_failed => 'Тест не пройден!';

  @override
  String get camera_test_screen_test_passed => 'Тест пройден!';

  @override
  String get camera_test_screen_title => 'Тест AI-камеры';

  @override
  String get camera_test_screen_wait => 'Ожидание обнаружения людей ИИ…';

  @override
  String get cta_screen_custom => 'Использовать свой сервер';

  @override
  String get cta_screen_custom_destination => 'Ваш собственный сервер';

  @override
  String get cta_screen_custom_destination_help =>
      'Отправляйте данные на свой сервер.';

  @override
  String get cta_screen_custom_help =>
      'Отправляйте данные о трафике напрямую в свой сервер или базу данных.';

  @override
  String get cta_screen_destination_intro =>
      'Выберите, где хранить данные о потоке посетителей.';

  @override
  String get cta_screen_footer =>
      'Продолжая, вы соглашаетесь с Условиями использования, Политикой конфиденциальности и Соглашением об обработке данных.';

  @override
  String get cta_screen_invitation => 'Использовать код приглашения';

  @override
  String get cta_screen_invitation_help =>
      'Присоединитесь к существующей организации с помощью приглашения от администратора.';

  @override
  String get cta_screen_local => 'Только на этом устройстве';

  @override
  String get cta_screen_local_destination_help =>
      'Храните все данные о посетителях на этом устройстве.';

  @override
  String get cta_screen_local_help =>
      'Храните данные о трафике только на этом устройстве. Ничего не загружается.';

  @override
  String get cta_screen_piyuo => 'Использовать Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help =>
      'Храните данные о трафике в Piyuo Cloud с панелями мониторинга и бизнес-аналитикой.';

  @override
  String get cta_screen_premium => 'Премиум';

  @override
  String get cta_screen_settings_reminder =>
      'Вы можете изменить это в настройках в любое время.';

  @override
  String get cta_screen_title =>
      'Piyuo Counter создает анонимную статистику трафика каждые 5 минут.\\nВыберите, как вы хотите хранить данные и получать к ним доступ.';

  @override
  String get current_occupancy => 'Текущее количество';

  @override
  String get current_occupancy_help =>
      'Показывает текущее количество людей или транспортных средств в этой области.\\n\\nЭто значение обновляется в реальном времени и помогает проверить, соответствует ли обнаружение AI тому, что вы видите на экране. Оно не включается в отправляемые данные телеметрии.';

  @override
  String get custom_server_screen_bearer_saving_action => 'Сохранение...';

  @override
  String get custom_server_screen_server_url_label => 'URL сервера';

  @override
  String get detection_screen_confidence => 'Порог уверенности';

  @override
  String get detection_screen_confidence_dialog =>
      'Определяет, насколько уверен должен быть ИИ перед подсчётом человека или транспортного средства.\\nБолее низкие значения\\n• Обнаруживают больше объектов\\n• Лучше для дальних или частично скрытых объектов\\n• Могут увеличить количество ложных обнаружений\\nБолее высокие значения\\n• Считают только объекты с высокой достоверностью\\n• Уменьшают ложные обнаружения\\n• Могут пропустить мелкие или сложные объекты\\nИспользуйте более низкое значение, если приложение пропускает людей или транспорт.\\nИспользуйте более высокое значение, если приложение считает тени, отражения или другие ложные объекты.';

  @override
  String get detection_screen_confidence_help =>
      'Минимальная уверенность, необходимая для обнаружения объекта.';

  @override
  String get detection_screen_confidence_max_label => 'Строгий';

  @override
  String get detection_screen_confidence_min_label => 'Низкий';

  @override
  String get detection_screen_disappear => 'Тайм-аут исчезновения';

  @override
  String get detection_screen_disappear_dialog =>
      'Определяет, как долго ИИ ждёт, прежде чем пометить объект как исчезнувший после того, как он перестаёт обнаруживаться.\\nБолее короткие значения\\n• Быстрее помечают объекты как исчезнувшие\\n• Лучше для быстрого движения\\n• Могут ошибочно пометить временно скрытые объекты как исчезнувшие\\nБолее длинные значения\\n• Дольше ждут перед пометкой объектов как исчезнувших\\n• Лучше, когда объекты ненадолго блокируются или пропускаются\\n• Задерживают события исчезновения';

  @override
  String get detection_screen_disappear_help =>
      'Как долго ИИ ждёт, прежде чем пометить объект как исчезнувший после того, как перестанет его обнаруживать.';

  @override
  String get detection_screen_disappear_max_label => 'Медленно';

  @override
  String get detection_screen_disappear_min_label => 'Быстро';

  @override
  String get detection_screen_memory_dialog =>
      'Определяет, как долго ИИ помнит объект после его исчезновения.\\nУвеличьте это значение, если люди или транспорт часто скрываются за другими объектами.\\nУменьшите это значение, если объекты неправильно связываются после ухода из кадра.';

  @override
  String get detection_screen_min_presence => 'Минимальное время присутствия';

  @override
  String get detection_screen_min_presence_help =>
      'Объект должен оставаться видимым, прежде чем будет засчитан. Более высокие значения помогают уменьшить кратковременные ложные обнаружения.';

  @override
  String get detection_screen_min_presence_max_label => 'Безопаснее';

  @override
  String get detection_screen_min_presence_min_label => 'Быстрее';

  @override
  String get detection_screen_minimum_visible =>
      'Объекты должны оставаться видимыми в течение этого времени, прежде чем они будут подсчитаны.\\nУвеличьте это значение, чтобы игнорировать кратковременные ложные обнаружения.\\nУменьшите это значение, если быстро движущиеся люди или транспорт пропускаются.';

  @override
  String get detection_screen_new_track => 'Порог нового отслеживания';

  @override
  String get detection_screen_new_track_help =>
      'Минимальная уверенность для начала отслеживания нового объекта. Низкие значения могут создавать дублирующиеся треки.';

  @override
  String get detection_screen_new_track_max_label => 'Консервативно';

  @override
  String get detection_screen_new_track_min_label => 'Агрессивно';

  @override
  String get detection_screen_reset => 'Сбросить';

  @override
  String get detection_screen_reset_content =>
      'Вы уверены, что хотите сбросить настройки обнаружения?';

  @override
  String get detection_screen_show_track_id => 'Показать ID отслеживания';

  @override
  String get detection_screen_show_track_id_help =>
      'Включите этот параметр, чтобы отобразить уникальные ID отслеживания для каждого отслеживаемого объекта.';

  @override
  String get detection_screen_stagnant => 'Порог задержки';

  @override
  String get detection_screen_stagnant_help =>
      'Минимальное время, которое объект должен находиться в зоне, чтобы учитываться в подсчёте задержек.';

  @override
  String get detection_screen_stagnant_max_label => 'С задержкой';

  @override
  String get detection_screen_stagnant_min_label => 'Мгновенно';

  @override
  String get detection_screen_stagnant_threshold =>
      'Определяет, когда объект учитывается в подсчёте пребывания.\\nБолее короткие значения\\n• Учитывают пребывание сразу\\n• Лучше для быстрого анализа\\nБолее длинные значения\\n• Игнорируют кратковременный проходящий трафик\\n• Лучше для измерения заполненности';

  @override
  String get detection_screen_subtitle =>
      'Настройте, как ИИ обнаруживает и отслеживает объекты.';

  @override
  String get detection_screen_title => 'Отслеживание и подсчет';

  @override
  String get detection_screen_track_dialog =>
      'Определяет, когда новый обнаруженный объект становится новым треком.\\nБолее низкие значения\\n• Отслеживание начинается раньше\\n• Лучше для быстро движущихся объектов\\n• Могут создавать дублирующиеся треки\\nБолее высокие значения\\n• Требуют более веских доказательств перед созданием нового трека\\n• Уменьшают количество дублирующихся треков\\n• Могут задерживать отслеживание новых объектов';

  @override
  String get detection_screen_track_memory => 'Память отслеживания';

  @override
  String get detection_screen_track_memory_help =>
      'Как долго продолжать отслеживание объекта после его временной потери. Более высокие значения помогают восстановить отслеживание после кратковременного перекрытия.';

  @override
  String get detection_screen_track_memory_max_label => 'Длинная';

  @override
  String get detection_screen_track_memory_min_label => 'Короткая';

  @override
  String get detection_type_people => 'Люди';

  @override
  String get detection_type_people_help =>
      'Подсчёт людей с помощью обнаружения пешеходов';

  @override
  String get detection_type_screen_subtitle => 'Выберите, что нужно считать';

  @override
  String get detection_type_vehicle => 'Транспортное средство';

  @override
  String get detection_type_vehicle_help =>
      'Подсчёт автомобилей и другого транспорта';

  @override
  String get detection_type_vehicles => 'Транспортные средства';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter использует камеру для обнаружения пешеходов и транспортных средств в реальном времени. На этом устройстве нет доступной камеры.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'Попробуйте открыть это приложение на телефоне';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'Смартфон или планшет с камерой';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'Рекомендуется устройство iOS или Android';

  @override
  String get device_not_supported_screen_requirements_title => 'Что нужно';

  @override
  String get device_not_supported_screen_title => 'Камера не найдена';

  @override
  String get disappear => 'Исчезновения';

  @override
  String get disappear_help =>
      'Подсчитывает людей или транспортные средства, чья последняя обнаруженная позиция находилась внутри этой области.\\n\\nОтслеживание завершается после заданного времени исчезновения, если человек или транспортное средство больше не обнаруживаются.\\n\\n(В первую очередь для опытных пользователей)';

  @override
  String get dpa => 'Соглашение об обработке данных';

  @override
  String durationDaysShort(Object value) {
    return '$valueд';
  }

  @override
  String durationHoursShort(Object value) {
    return '$valueч';
  }

  @override
  String durationMinutesShort(Object value) {
    return '$valueмин';
  }

  @override
  String durationSecondsShort(Object value) {
    return '$valueсек';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first $second';
  }

  @override
  String get dwell_time_max => 'Самое длительное завершённое пребывание';

  @override
  String get dwell_time_max_help =>
      'Показывает максимальное время, которое человек или транспортное средство находились в этой области в течение текущего окна подсчета.\\n\\nПолезно для выявления необычно длительных посещений или остановок.\\n\\nУчитываются только завершённые пребывания; продолжающиеся не учитываются.';

  @override
  String get dwell_time_mean => 'Среднее время завершённых пребываний';

  @override
  String get dwell_time_mean_help =>
      'Показывает среднее время, которое люди или транспортные средства находились в этой области.\\n\\nБолее длительное среднее время пребывания может означать, что посетители проводят в этой области больше времени.\\n\\nУчитываются только завершённые пребывания; продолжающиеся не учитываются.';

  @override
  String get entry => 'Входы';

  @override
  String get entry_help =>
      'Подсчитывает людей или транспортные средства, вошедших в эту область в течение текущего окна подсчета.\\n\\nВход учитывается, когда человек или транспортное средство перемещается извне внутрь области.';

  @override
  String get exit => 'Выходы';

  @override
  String get exit_help =>
      'Подсчитывает людей или транспортные средства, покинувших эту область в течение текущего окна подсчета.\\n\\nВыход учитывается, когда человек или транспортное средство перемещается изнутри области наружу.';

  @override
  String get export_observations_action => 'Экспортировать';

  @override
  String get export_observations_empty => 'За этот период наблюдений нет.';

  @override
  String get export_observations_failed =>
      'Не удалось экспортировать наблюдения. Попробуйте ещё раз.';

  @override
  String get export_observations_format => 'Формат';

  @override
  String get export_observations_from => 'С';

  @override
  String get export_observations_subtitle =>
      'Экспортируйте необработанные данные о трафике для внешнего анализа, подготовки собственных отчётов или использования с инструментами ИИ.';

  @override
  String get export_observations_title => 'Экспорт наблюдений';

  @override
  String get export_observations_to => 'По';

  @override
  String get insight_average_short => 'ср.';

  @override
  String insight_based_on_min(Object min) {
    return 'На основе $min мин · Может меняться';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return 'На основе $sec сек · Может меняться';
  }

  @override
  String get insight_chart_dwell_unit => 'Ср. длительность за 5 мин';

  @override
  String get insight_chart_event_unit => 'События за 5 мин';

  @override
  String get insight_chart_hourly_breakdown => 'Почасовая разбивка';

  @override
  String get insight_chart_hourly_info =>
      'Показывает записанные значения за каждый завершённый час. Текущий незавершённый час не отображается.';

  @override
  String get insight_chart_info_description =>
      'Показывает изменение показателя в течение дня в 24-часовом формате. Каждая точка обобщает предыдущий час по доступным данным только за этот день.';

  @override
  String get insight_chart_info_title => 'Об этом графике';

  @override
  String get insight_chart_info_units =>
      'Для показателей потока /hr означает в час а k означает тысячу. Например 1.5k/hr означает 1500 в час.';

  @override
  String get insight_chart_live_rate => 'В реальном времени';

  @override
  String get insight_chart_occupancy_unit => 'Ср. объектов за 5 мин';

  @override
  String get insight_compare_with => 'Сравнить с';

  @override
  String insight_comparison_period(Object period) {
    return 'по сравнению с $period';
  }

  @override
  String get insight_comparison_unavailable => 'Сравнение недоступно';

  @override
  String get insight_counting_paused => 'Подсчёт приостановлен';

  @override
  String get insight_counting_paused_last_recorded =>
      'Подсчёт приостановлен · Последнее значение';

  @override
  String get insight_dashboard_title => 'Аналитика потоков';

  @override
  String get insight_error => 'Не удалось загрузить данные';

  @override
  String get insight_hourly_rate => 'Показатель в час';

  @override
  String get insight_objects_unit => 'объекты';

  @override
  String get insight_past_hour_label => 'Последний час';

  @override
  String get insight_peak => 'Пик';

  @override
  String get insight_per_hour => '/ч';

  @override
  String get insight_period_breakfast => 'Завтрак';

  @override
  String get insight_period_dinner => 'Ужин';

  @override
  String get insight_period_in_progress => 'Идёт';

  @override
  String get insight_period_lunch => 'Обед';

  @override
  String insight_today_chart(Object metric) {
    return 'Сегодня: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'Добавить область';

  @override
  String get interest_areas_screen_add_area_tip => 'Добавить новую область';

  @override
  String get interest_areas_screen_add_point => 'Добавить точку';

  @override
  String get interest_areas_screen_add_point_tip => 'Добавить точку области';

  @override
  String get interest_areas_screen_help =>
      'Нарисуйте до 2 областей интереса, чтобы отслеживать активность, например проходы мимо, входы и выходы.';

  @override
  String get interest_areas_screen_remove_area => 'Удалить область';

  @override
  String get interest_areas_screen_remove_area_tip =>
      'Удалить выбранную область';

  @override
  String get interest_areas_screen_remove_point => 'Удалить точку';

  @override
  String get interest_areas_screen_remove_point_tip =>
      'Удалить выбранную точку';

  @override
  String get interest_areas_screen_reset => 'Сбросить';

  @override
  String get interest_areas_screen_reset_confirm =>
      'Вы уверены, что хотите удалить все области интереса?';

  @override
  String get interest_areas_screen_reset_tip =>
      'Удалить все существующие зоны интереса';

  @override
  String get language_screen_language => 'Язык';

  @override
  String get language_screen_subtitle =>
      'Выберите язык, который будет использоваться в приложении.';

  @override
  String get local_only_screen_body =>
      'Режим «Только локальное устройство» позволяет опробовать обнаружение и отслеживание с помощью ИИ-камеры без загрузки данных. Вся статистика посещаемости обрабатывается только на этом устройстве, отлично подходит для тестирования перед подключением к серверу.';

  @override
  String get local_only_screen_use_action =>
      'Использовать только локальное устройство';

  @override
  String get local_screen_text =>
      'Piyuo Counter будет работать полностью на этом устройстве.\\nСтатистика трафика будет храниться только на этом устройстве и не будет загружаться.\\nПозже вы сможете подключиться к Piyuo Cloud или своему серверу через Настройки.';

  @override
  String get main_screen_about => 'О программе';

  @override
  String get main_screen_interest_area_empty => 'Добавить';

  @override
  String get main_screen_interest_areas => 'Зоны';

  @override
  String get main_screen_latest_upload => 'Последняя отправка';

  @override
  String get main_screen_server_none =>
      'Данные хранятся только на этом устройстве';

  @override
  String get main_screen_server_personal => 'Данные загружаются каждый час на';

  @override
  String get main_screen_settings => 'Настройки';

  @override
  String get main_screen_target => 'Объект';

  @override
  String get main_screen_upload_logs => 'Загрузить журналы';

  @override
  String get main_screen_video_sources => 'Источник видео';

  @override
  String get metric_events => 'События';

  @override
  String get metric_live => 'В реальном времени';

  @override
  String get metric_show_less => 'Показать меньше';

  @override
  String get metric_show_more => 'Показать больше';

  @override
  String get metric_statistics => 'Статистика';

  @override
  String get metrics_counting_all => 'Все';

  @override
  String get metrics_counting_done => 'Завершено';

  @override
  String get metrics_counting_in_progress => 'В процессе';

  @override
  String get metrics_counting_missing => 'Отсутствует';

  @override
  String get metrics_counting_window =>
      'Статистика для каждого 5-минутного периода';

  @override
  String get observation_screen_count => 'Количество';

  @override
  String get observation_screen_no_data => 'Нет данных';

  @override
  String get observation_screen_no_observations => 'Нет наблюдений';

  @override
  String get observation_screen_observed => 'Наблюдаемое';

  @override
  String get observation_screen_observed_count => 'Наблюдаемое количество';

  @override
  String get observation_screen_observed_time => 'Время наблюдения';

  @override
  String get observation_screen_rate_calculation =>
      'Наблюдаемое количество ÷ секунды наблюдения × секунд в час';

  @override
  String get observation_screen_subtotal => 'Промежуточный итог';

  @override
  String get observation_screen_time => 'Время';

  @override
  String get observation_screen_total => 'Итого';

  @override
  String get observation_status_interrupted => 'Прервано';

  @override
  String get observation_status_interrupted_description =>
      'Видеопоток с камеры прерван. Подсчёт может возобновиться автоматически.';

  @override
  String get observation_status_live => 'Активно';

  @override
  String get observation_status_live_description =>
      'Камера работает, подсчёт ведётся.';

  @override
  String get observation_status_stopped => 'Остановлено';

  @override
  String get observation_status_stopped_description => 'Подсчёт остановлен.';

  @override
  String get occupancy => 'Текущее количество';

  @override
  String get occupancy_max => 'Максимальное количество';

  @override
  String get occupancy_max_help =>
      'Показывает максимальное количество людей или транспортных средств, одновременно находившихся в этой области в течение текущего окна подсчета.\\n\\nПолезно для определения пиковых периодов посещаемости или трафика.';

  @override
  String get occupancy_mean => 'Среднее количество';

  @override
  String get occupancy_mean_help =>
      'Показывает среднее количество людей или транспортных средств в этой области за текущее окно подсчета.\\n\\nПомогает оценить, насколько загруженной была эта область на протяжении всего периода подсчета.';

  @override
  String get onboarding_back_action => 'Назад';

  @override
  String get onboarding_cta_no_server => 'Не хотите отправлять данные?';

  @override
  String get onboarding_cta_title => 'Куда отправлять ваши данные?';

  @override
  String get onboarding_free_no_account =>
      'Бесплатно. Учётная запись не нужна.';

  @override
  String get onboarding_intro_text1 =>
      'Оценивайте потоки людей и транспорта с первого взгляда.\\nСмотрите показатели по часам, находите загруженные периоды и сравнивайте динамику во времени.';

  @override
  String get onboarding_intro_text2 =>
      'Одновременно измеряйте проходящий поток и задержку, входы и выходы, количество людей на месте и время их пребывания.';

  @override
  String get onboarding_intro_text3 =>
      'Просто направьте камеру и начните подсчёт.\\nИИ автоматически обнаруживает и отслеживает людей и транспорт в реальном времени прямо на вашем устройстве.';

  @override
  String get onboarding_intro_text4 =>
      'Используйте отправку данных, чтобы автоматически передавать статистику о трафике в Piyuo Cloud или на собственный сервер для более глубокого анализа.\\nПередаются только анонимные статистические данные. Видео и изображения никогда не покидают устройство.';

  @override
  String get onboarding_intro_title1 => 'Аналитика трафика в реальном времени';

  @override
  String get onboarding_intro_title2 => 'Больше, чем подсчёт';

  @override
  String get onboarding_intro_title3 => 'На основе ИИ на устройстве';

  @override
  String get onboarding_intro_title4 => 'За пределами устройства';

  @override
  String get onboarding_next_action => 'Далее';

  @override
  String get onboarding_skip_action => 'Пропустить введение';

  @override
  String get onboarding_start_action => 'Начать';

  @override
  String get pass_by => 'Проходящий поток';

  @override
  String get pass_by_help =>
      'Подсчитывает людей или транспортные средства, прошедших через эту область в течение текущего окна подсчета.\\n\\nКаждый человек или транспортное средство учитывается только один раз за каждый проход через область.';

  @override
  String get payloads_screen_area => 'Область';

  @override
  String get payloads_screen_confidence => 'Уверенность';

  @override
  String get payloads_screen_coverage => 'Покрытие';

  @override
  String get payloads_screen_delivered => 'Доставлено';

  @override
  String get payloads_screen_dwell_time_group => 'Время пребывания';

  @override
  String get payloads_screen_failed_load =>
      'Не удалось загрузить недавние наблюдения';

  @override
  String get payloads_screen_footer_period => 'Наблюдение за 5 минут';

  @override
  String get payloads_screen_frame_processed => 'Обработанные кадры';

  @override
  String get payloads_screen_hour_not_exists =>
      'Этот час больше не существует.';

  @override
  String get payloads_screen_missing_time => 'Пропущенное время';

  @override
  String get payloads_screen_no_payloads => 'Наблюдений пока нет.';

  @override
  String get payloads_screen_observation_quality => 'Качество наблюдения';

  @override
  String get payloads_screen_occupancy_group => 'Заполняемость';

  @override
  String get payloads_screen_payload_not_exists =>
      'Этого наблюдения больше нет.';

  @override
  String get payloads_screen_pending => 'Ожидает отправки';

  @override
  String payloads_screen_pending_count(Object count) {
    return 'Ожидают отправки: $count';
  }

  @override
  String get payloads_screen_process_fps => 'FPS обработки';

  @override
  String get payloads_screen_report_title => 'Наблюдение за движением';

  @override
  String get payloads_screen_resend => 'Повторно отправить';

  @override
  String get payloads_screen_select_first =>
      'Сначала выберите хотя бы одно наблюдение.';

  @override
  String get payloads_screen_traffic_group => 'Поток';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return 'Отправлено: $count';
  }

  @override
  String get personal_custom_screen_api_documentation_action =>
      'Документация API';

  @override
  String get personal_custom_screen_build_server =>
      'Нужна помощь с настройкой собственного сервера?\\nПосмотрите нашу документацию API и примеры серверов.';

  @override
  String get personal_custom_screen_help_action => 'Открыть документацию API';

  @override
  String get personal_custom_screen_reset_action => 'Начать заново';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'Ничего страшного. Piyuo Counter продолжит попытки отправить ваши данные.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'Сервер ещё не готов?';

  @override
  String get personal_custom_screen_url_description =>
      'Данные о трафике будут отправляться на этот URL.';

  @override
  String get personal_custom_success_screen_help =>
      'Нажмите Start ниже, чтобы начать подсчёт.';

  @override
  String get personal_custom_success_screen_help1 =>
      'Статистика трафика автоматически загружается каждый час.\\nВы также можете загрузить её вручную с экрана журналов загрузки.';

  @override
  String get personal_custom_success_screen_help2 =>
      'Ваш сервер пока не должен быть в сети.\\nНачните подсчёт прямо сейчас. Позже вы сможете завершить настройку и тестирование своего сервера. Статистика трафика останется на этом устройстве до успешной загрузки.';

  @override
  String get personal_custom_success_screen_send_to =>
      'Статистика трафика будет отправлена на';

  @override
  String get personal_custom_success_screen_title => 'Ваш сервер готов';

  @override
  String get piyuo_server_screen_cloud_url_label => 'Ваш URL Piyuo Cloud';

  @override
  String get piyuo_server_screen_copy_action => 'Копировать URL';

  @override
  String get piyuo_server_screen_copy_success => 'URL скопирован';

  @override
  String get piyuo_server_screen_saving_action => 'Сохранение...';

  @override
  String get piyuo_server_screen_start =>
      'Нажмите \"Start\" ниже, чтобы начать подсчет.';

  @override
  String get piyuo_server_screen_url_help =>
      'Ваша персональная панель Piyuo Cloud доступна по этому URL.';

  @override
  String get piyuo_server_screen_url_remember =>
      'Сохраните этот URL, чтобы открывать панель статистики с другого устройства.';

  @override
  String get piyuo_server_screen_use_action => 'Использовать Piyuo Cloud';

  @override
  String get privacy => 'Политика конфиденциальности';

  @override
  String get product_copyright => 'Авторские права © 2026';

  @override
  String get product_desc =>
      'Подсчет людей и транспортных средств с помощью ИИ.';

  @override
  String get settings_screen_custom_subtitle =>
      'Отправляйте данные о трафике напрямую на свой сервер или в базу данных.';

  @override
  String get settings_screen_custom_title => 'Использовать свой сервер';

  @override
  String get settings_screen_data_server_label => 'Сервер данных';

  @override
  String get settings_screen_delete_upload_logs => 'Удалить журналы загрузки';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'Это навсегда удалит только историю загрузок. Данные о трафике в очереди сохранятся.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'Журналы загрузки удалены.';

  @override
  String get settings_screen_language_title => 'Язык';

  @override
  String get settings_screen_local_subtitle =>
      'Храните данные о трафике только на этом устройстве. Ничего не загружается.';

  @override
  String get settings_screen_local_title => 'Только локальное устройство';

  @override
  String get settings_screen_misc_label => 'Разное';

  @override
  String get settings_screen_object_detection => 'Что считать';

  @override
  String get settings_screen_piyuo_subtitle =>
      'Храните данные о трафике в Piyuo Cloud с панелями мониторинга и бизнес-аналитикой.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'Это удалит все данные и позволит начать заново. Это действие нельзя отменить.';

  @override
  String get settings_screen_reset_all_data_title => 'Сбросить все данные?';

  @override
  String get settings_screen_subscription_body =>
      'Управление подпиской и платежными данными';

  @override
  String get settings_screen_subscription_title => 'Подписка';

  @override
  String get stagnant => 'Задержка';

  @override
  String get stagnant_help =>
      'Подсчитывает людей или транспортные средства, которые находились в этой области не менее заданного времени пребывания.\\n\\nПо умолчанию время пребывания составляет 15 секунд и может быть изменено в настройках.';

  @override
  String get telemetry_error_connection_refused =>
      'Не удалось подключиться к серверу. Проверьте адрес сервера и убедитесь, что он доступен, затем повторите попытку.';

  @override
  String get telemetry_error_connection_reset =>
      'Соединение было сброшено. Проверьте подключение к интернету и повторите попытку.';

  @override
  String get telemetry_error_connection_timeout =>
      'Время ожидания ответа истекло. Проверьте подключение к интернету и повторите попытку.';

  @override
  String get telemetry_error_database_error =>
      'Не удалось выполнить запись в базу данных.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'Не удалось найти адрес сервера. Проверьте подключение к интернету или URL сервера.';

  @override
  String get telemetry_error_http_error_status =>
      'Сервер отклонил запрос. Повторите попытку позже.';

  @override
  String get telemetry_error_http_unknown_error =>
      'При обмене данными с сервером произошла непредвиденная ошибка.';

  @override
  String get telemetry_error_invalid_url =>
      'Неверный адрес сервера. Проверьте настройки.';

  @override
  String get telemetry_error_network_error =>
      'Произошла сетевая ошибка. Проверьте подключение к интернету и повторите попытку.';

  @override
  String get telemetry_error_socket_error =>
      'Произошла проблема с сетевым подключением. Проверьте подключение к интернету.';

  @override
  String get telemetry_error_transport_exception =>
      'Не удалось отправить данные. Проверьте подключение к сети и настройки сервера данных, затем повторите попытку.';

  @override
  String get telemetry_error_unknown_error =>
      'Произошла непредвиденная ошибка.';

  @override
  String get terms => 'Условия использования';

  @override
  String get traffic_period_custom_day => 'Выбранный день';

  @override
  String get traffic_period_last_month => 'Среднее за прошлый месяц';

  @override
  String get traffic_period_last_week => 'Тот же день на прошлой неделе';

  @override
  String get traffic_period_last_year => 'Среднее за прошлый год';

  @override
  String get traffic_period_live_today => 'Сегодня в реальном времени';

  @override
  String get traffic_period_today => 'Сегодня';

  @override
  String get traffic_period_yesterday => 'Вчера';

  @override
  String get upload_screen_attempt_time => 'Время попытки:';

  @override
  String get upload_screen_error => 'Ошибка:';

  @override
  String get upload_screen_failed => 'Не удалось';

  @override
  String get upload_screen_load_error =>
      'Не удалось загрузить журнал загрузки.';

  @override
  String get upload_screen_log_not_exists =>
      'Журнал загрузки больше недоступен.';

  @override
  String get upload_screen_next => 'Следующая загрузка в ...';

  @override
  String get upload_screen_next_upload_prefix => 'Следующая загрузка в ';

  @override
  String get upload_screen_no_data_server => 'Сначала настройте сервер данных.';

  @override
  String get upload_screen_no_logs => 'Пока нет загрузок.';

  @override
  String get upload_screen_payload_count => 'Количество наблюдений';

  @override
  String get upload_screen_payload_count_label => 'Количество наблюдений:';

  @override
  String get upload_screen_payload_size => 'Размер данных:';

  @override
  String get upload_screen_result => 'Результат:';

  @override
  String get upload_screen_retry => 'Количество повторных попыток:';

  @override
  String get upload_screen_size_kb => 'КБ';

  @override
  String get upload_screen_success => 'Успешно';

  @override
  String get upload_screen_today => 'Сегодня';

  @override
  String get upload_screen_upload_now => 'Загрузить сейчас';

  @override
  String get upload_screen_upload_success => 'Загрузка выполнена.';

  @override
  String get upload_screen_uploading => 'Загрузка...';

  @override
  String get upload_screen_yesterday => 'Вчера';

  @override
  String get uploads_screen_subtitle =>
      'Наблюдения можно отправлять и повторно пытаться отправить в течение 7 дней.';

  @override
  String get uploads_screen_title => 'Отправка';

  @override
  String get url_screen_invalid_rtsp_error =>
      'URL RTSP должен содержать имя хоста.';

  @override
  String get url_screen_invalid_url_error =>
      'Введите корректный URL с поддерживаемой схемой.';

  @override
  String get url_screen_subtitle => 'Пожалуйста, введите URL прямой трансляции';

  @override
  String get url_screen_title => 'URL прямой трансляции';

  @override
  String get url_screen_unsupported_scheme_error =>
      'נתמכות רק כתובות URL מסוג HTTP';

  @override
  String get url_screen_url => 'URL';

  @override
  String get url_screen_url_empty_error => 'Введите URL прямой трансляции.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://example.com/stream или rtsp://example.com/stream';

  @override
  String get video_sources_back_camera => 'Задняя камера';

  @override
  String get video_sources_camera => 'Камера';

  @override
  String get video_sources_file => 'Файл';

  @override
  String get video_sources_front_camera => 'Передняя камера';

  @override
  String get video_sources_live_stream => 'URL прямой трансляции';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'Необходимо предоставить разрешение на использование камеры';

  @override
  String get video_sources_screen_camera_not_found_title => 'Камера не найдена';

  @override
  String get video_sources_screen_import_error =>
      'Не удалось импортировать видеофайл.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'Перейдите в настройки и разрешите доступ к фото для этого приложения.';

  @override
  String get video_sources_screen_select_camera =>
      'Нажмите, чтобы выбрать эту камеру';

  @override
  String get video_sources_screen_select_file => 'Нажмите, чтобы выбрать файл';

  @override
  String get video_sources_screen_select_live =>
      'Нажмите, чтобы задать URL прямой трансляции';

  @override
  String get video_sources_webcam => 'Веб-камера';
}
