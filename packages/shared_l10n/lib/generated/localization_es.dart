// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class LocalizationEs extends Localization {
  LocalizationEs([String locale = 'es']) : super(locale);

  @override
  String get about_screen_app_version => 'Versión de la aplicación';

  @override
  String get about_screen_email_us => 'Envíanos un email';

  @override
  String get about_screen_platform => 'Plataforma';

  @override
  String get appear => 'Apariciones';

  @override
  String get appear_help =>
      'Cuenta las personas o vehículos cuya primera posición detectada estaba dentro de esta área.\\n\\nÚtil para comprender dónde comienza el seguimiento.\\n\\n(Principalmente para usuarios avanzados)';

  @override
  String get business_periods_screen_add => 'Añadir período';

  @override
  String get business_periods_screen_delete_confirm =>
      '¿Eliminar este período comercial?';

  @override
  String get business_periods_screen_empty =>
      'Todavía no hay períodos comerciales';

  @override
  String get business_periods_screen_end_time => 'Hora de finalización';

  @override
  String get business_periods_screen_invalid_range =>
      'La hora de fin debe ser posterior a la de inicio';

  @override
  String get business_periods_screen_name => 'Nombre';

  @override
  String get business_periods_screen_start_time => 'Hora de inicio';

  @override
  String get business_periods_screen_title => 'Períodos comerciales';

  @override
  String get camera_test_screen_help =>
      'Piyuo Counter utiliza la cámara y la IA del dispositivo para contar personas. Primero, comprobemos que tu dispositivo sea compatible.';

  @override
  String get camera_test_screen_instruction =>
      'Apunta la cámara hacia personas. La aplicación dibujará cuadros alrededor de quienes detecte.';

  @override
  String get camera_test_screen_next => 'Pulsa Siguiente para continuar.';

  @override
  String get camera_test_screen_start =>
      'Pulsa Iniciar. Si se solicita, permite el acceso a la cámara.';

  @override
  String get camera_test_screen_test_failed => '¡La prueba falló!';

  @override
  String get camera_test_screen_test_passed => '¡Prueba superada!';

  @override
  String get camera_test_screen_title => 'Prueba de cámara con IA';

  @override
  String get camera_test_screen_wait =>
      'Esperando a que la IA detecte personas…';

  @override
  String get cta_screen_custom => 'Usar tu propio servidor';

  @override
  String get cta_screen_custom_destination => 'Tu propio servidor';

  @override
  String get cta_screen_custom_destination_help =>
      'Envía datos a tu propio servidor.';

  @override
  String get cta_screen_custom_help =>
      'Envía los datos de tráfico directamente a tu backend o base de datos.';

  @override
  String get cta_screen_destination_intro =>
      'Elige dónde guardar los datos de tráfico.';

  @override
  String get cta_screen_footer =>
      'Al continuar, aceptas los Términos de servicio, la Política de privacidad y el Acuerdo de procesamiento de datos.';

  @override
  String get cta_screen_invitation => 'Usar un código de invitación';

  @override
  String get cta_screen_invitation_help =>
      'Únete a una organización existente mediante una invitación de tu administrador.';

  @override
  String get cta_screen_local => 'Solo en este dispositivo';

  @override
  String get cta_screen_local_destination_help =>
      'Guarda todos los datos de tráfico en este dispositivo.';

  @override
  String get cta_screen_local_help =>
      'Guarda los datos de tráfico solo en este dispositivo. No se sube nada.';

  @override
  String get cta_screen_piyuo => 'Usar Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help =>
      'Guarda los datos de tráfico en Piyuo Cloud con paneles e información empresarial.';

  @override
  String get cta_screen_premium => 'Premium';

  @override
  String get cta_screen_settings_reminder =>
      'Puedes cambiarlo cuando quieras en Ajustes.';

  @override
  String get cta_screen_title =>
      'Piyuo Counter crea estadísticas anónimas de tráfico cada 5 minutos.\\nElige cómo quieres almacenar y acceder a tus datos.';

  @override
  String get current_occupancy => 'Número actual';

  @override
  String get current_occupancy_help =>
      'Muestra el número actual de personas o vehículos en esta área.\\n\\nEste número se actualiza en tiempo real y ayuda a comprobar que la detección por IA coincide con lo que ves en pantalla. No se incluye en los datos de telemetría enviados.';

  @override
  String get custom_server_screen_bearer_saving_action => 'Guardando...';

  @override
  String get custom_server_screen_server_url_label => 'URL del servidor';

  @override
  String get detection_screen_confidence => 'Umbral de confianza';

  @override
  String get detection_screen_confidence_dialog =>
      'Controla qué tan segura debe estar la IA antes de contar a una persona o vehículo.\\nValores más bajos\\n• Detectan más objetos\\n• Mejor para objetos distantes o parcialmente ocultos\\n• Pueden aumentar las detecciones falsas\\nValores más altos\\n• Cuentan solo detecciones de alta confianza\\n• Reducen las detecciones falsas\\n• Pueden pasar por alto objetos pequeños o difíciles\\nUsa un valor más bajo si la app no detecta personas o vehículos.\\nUsa un valor más alto si la app cuenta sombras, reflejos u otros objetos falsos.';

  @override
  String get detection_screen_confidence_help =>
      'Confianza mínima necesaria para detectar un objeto.';

  @override
  String get detection_screen_confidence_max_label => 'Estricto';

  @override
  String get detection_screen_confidence_min_label => 'Flexible';

  @override
  String get detection_screen_disappear => 'Tiempo de espera para desaparición';

  @override
  String get detection_screen_disappear_dialog =>
      'Determina cuánto tiempo espera la IA antes de marcar un objeto como desaparecido después de dejar de detectarse.\\nValores más cortos\\n• Marcan objetos como desaparecidos antes\\n• Mejor para tráfico rápido\\n• Pueden marcar objetos temporalmente ocultos como desaparecidos\\nValores más largos\\n• Esperan más antes de marcar objetos como desaparecidos\\n• Mejor cuando los objetos quedan bloqueados u ocultos brevemente\\n• Retrasan los eventos de desaparición';

  @override
  String get detection_screen_disappear_help =>
      'Cuánto espera la IA antes de marcar un objeto como desaparecido cuando deja de detectarlo.';

  @override
  String get detection_screen_disappear_max_label => 'Lento';

  @override
  String get detection_screen_disappear_min_label => 'Rápido';

  @override
  String get detection_screen_memory_dialog =>
      'Controla cuánto tiempo la IA recuerda un objeto después de que desaparece.\\nAumenta este valor si las personas o vehículos quedan ocultos con frecuencia detrás de otros objetos.\\nDisminuye este valor si los objetos se vinculan incorrectamente después de salir de la escena.';

  @override
  String get detection_screen_min_presence => 'Tiempo mínimo de presencia';

  @override
  String get detection_screen_min_presence_help =>
      'Un objeto debe permanecer visible antes de contarse. Los valores más altos ayudan a reducir detecciones falsas breves.';

  @override
  String get detection_screen_min_presence_max_label => 'Más seguro';

  @override
  String get detection_screen_min_presence_min_label => 'Más rápido';

  @override
  String get detection_screen_minimum_visible =>
      'Los objetos deben permanecer visibles durante este tiempo antes de ser contados.\\nAumenta este valor para ignorar detecciones falsas breves.\\nDisminuye este valor si se pasan por alto personas o vehículos que se mueven rápido.';

  @override
  String get detection_screen_new_track => 'Umbral para nuevo seguimiento';

  @override
  String get detection_screen_new_track_help =>
      'Confianza mínima para empezar a seguir un objeto nuevo. Los valores bajos pueden crear seguimientos duplicados.';

  @override
  String get detection_screen_new_track_max_label => 'Conservador';

  @override
  String get detection_screen_new_track_min_label => 'Agresivo';

  @override
  String get detection_screen_reset => 'Reiniciar';

  @override
  String get detection_screen_reset_content =>
      '¿Estás seguro de que quieres reiniciar los ajustes de detección?';

  @override
  String get detection_screen_show_track_id => 'Mostrar ID de seguimiento';

  @override
  String get detection_screen_show_track_id_help =>
      'Habilita esta opción para mostrar IDs de seguimiento únicos para cada objeto rastreado.';

  @override
  String get detection_screen_stagnant => 'Umbral de permanencia';

  @override
  String get detection_screen_stagnant_help =>
      'Tiempo mínimo que un objeto debe permanecer en el área para contabilizarse como permanencia.';

  @override
  String get detection_screen_stagnant_max_label => 'Con retraso';

  @override
  String get detection_screen_stagnant_min_label => 'Instantáneo';

  @override
  String get detection_screen_stagnant_threshold =>
      'Determina cuándo un objeto contribuye al conteo de Permanencia.\\nValores más cortos\\n• Cuentan la permanencia de inmediato\\n• Mejor para análisis rápido\\nValores más largos\\n• Ignoran el tráfico breve de paso\\n• Mejor para medir la ocupación';

  @override
  String get detection_screen_subtitle =>
      'Ajusta cómo la IA detecta y sigue los objetos.';

  @override
  String get detection_screen_title => 'Seguimiento y conteo';

  @override
  String get detection_screen_track_dialog =>
      'Controla cuándo un objeto recién detectado se convierte en una nueva pista.\\nValores más bajos\\n• Comienzan a rastrear antes\\n• Mejor para objetos que se mueven rápido\\n• Pueden crear pistas duplicadas\\nValores más altos\\n• Requieren evidencia más sólida antes de crear una nueva pista\\n• Reducen las pistas duplicadas\\n• Pueden retrasar el rastreo de objetos nuevos';

  @override
  String get detection_screen_track_memory => 'Memoria de seguimiento';

  @override
  String get detection_screen_track_memory_help =>
      'Cuánto tiempo seguir rastreando un objeto después de perderlo temporalmente. Los valores más altos ayudan a recuperarlo tras una breve obstrucción.';

  @override
  String get detection_screen_track_memory_max_label => 'Largo';

  @override
  String get detection_screen_track_memory_min_label => 'Corto';

  @override
  String get detection_type_people => 'Personas';

  @override
  String get detection_type_people_help =>
      'Cuenta personas mediante detección de peatones';

  @override
  String get detection_type_screen_subtitle => 'Elige qué quieres contar';

  @override
  String get detection_type_vehicle => 'Vehículo';

  @override
  String get detection_type_vehicle_help => 'Cuenta coches y otros vehículos';

  @override
  String get detection_type_vehicles => 'Vehículos';

  @override
  String get device_not_supported_screen_body =>
      'Piyuo Counter usa la cámara para detectar peatones y vehículos en tiempo real. Este dispositivo no tiene una cámara disponible.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'Intenta abrir esta aplicación en tu teléfono';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'Un teléfono o tableta con cámara';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'Se recomienda un dispositivo iOS o Android';

  @override
  String get device_not_supported_screen_requirements_title =>
      'Lo que necesitas';

  @override
  String get device_not_supported_screen_title => 'Cámara no encontrada';

  @override
  String get disappear => 'Desapariciones';

  @override
  String get disappear_help =>
      'Cuenta las personas o vehículos cuya última posición detectada estaba dentro de esta área.\\n\\nEl seguimiento finaliza después del Tiempo de Desaparición configurado si la persona o el vehículo deja de detectarse.\\n\\n(Principalmente para usuarios avanzados)';

  @override
  String get dpa => 'Acuerdo de procesamiento de datos';

  @override
  String durationDaysShort(Object value) {
    return '${value}d';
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
    return '${value}s';
  }

  @override
  String durationTwoUnit(Object first, Object second) {
    return '$first $second';
  }

  @override
  String get dwell_time_max => 'Permanencia finalizada más larga';

  @override
  String get dwell_time_max_help =>
      'Muestra el mayor tiempo que una persona o un vehículo permaneció en esta área durante la ventana de conteo actual.\\n\\nÚtil para identificar visitas o paradas inusualmente largas.\\n\\nSolo se incluyen las permanencias finalizadas; se excluyen las que siguen en curso.';

  @override
  String get dwell_time_mean => 'Tiempo promedio de permanencia finalizada';

  @override
  String get dwell_time_mean_help =>
      'Muestra el tiempo promedio que las personas o los vehículos permanecieron en esta área.\\n\\nUn mayor tiempo promedio puede indicar que los clientes pasan más tiempo en esta área.\\n\\nSolo se incluyen las permanencias finalizadas; se excluyen las que siguen en curso.';

  @override
  String get entry => 'Entradas';

  @override
  String get entry_help =>
      'Cuenta las personas o vehículos que entraron en esta área durante la ventana de conteo actual.\\n\\nSe cuenta una entrada cuando una persona o vehículo pasa del exterior al interior del área.';

  @override
  String get exit => 'Salidas';

  @override
  String get exit_help =>
      'Cuenta las personas o vehículos que salieron de esta área durante la ventana de conteo actual.\\n\\nSe cuenta una salida cuando una persona o vehículo pasa del interior al exterior del área.';

  @override
  String get export_observations_action => 'Exportar';

  @override
  String get export_observations_empty =>
      'No hay observaciones en este intervalo de fechas.';

  @override
  String get export_observations_failed =>
      'No se pudieron exportar las observaciones. Inténtalo de nuevo.';

  @override
  String get export_observations_format => 'Formato';

  @override
  String get export_observations_from => 'Desde';

  @override
  String get export_observations_subtitle =>
      'Exporta los datos de tráfico sin procesar para analizarlos externamente, crear informes personalizados o utilizarlos con herramientas de IA.';

  @override
  String get export_observations_title => 'Exportar observaciones';

  @override
  String get export_observations_to => 'Hasta';

  @override
  String get insight_average_short => 'prom.';

  @override
  String insight_based_on_min(Object min) {
    return 'Basado en $min min · Puede variar';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return 'Basado en $sec s · Puede variar';
  }

  @override
  String get insight_chart_dwell_unit => 'Duración media cada 5 min';

  @override
  String get insight_chart_event_unit => 'Eventos cada 5 min';

  @override
  String get insight_chart_hourly_breakdown => 'Desglose por hora';

  @override
  String get insight_chart_hourly_info =>
      'Muestra los valores registrados de cada hora completa. No se muestra la hora actual si aún no ha terminado.';

  @override
  String get insight_chart_info_description =>
      'Muestra cómo cambia esta métrica durante el día en formato de 24 horas. Cada punto resume la hora anterior con los datos disponibles de ese mismo día.';

  @override
  String get insight_chart_info_title => 'Acerca de este gráfico';

  @override
  String get insight_chart_info_units =>
      'En las tasas de tráfico /hr significa por hora y k significa mil. Por ejemplo 1.5k/hr equivale a 1500 por hora.';

  @override
  String get insight_chart_live_rate => 'En vivo';

  @override
  String get insight_chart_occupancy_unit => 'Prom. de objetos cada 5 min';

  @override
  String get insight_compare_with => 'Comparar con';

  @override
  String insight_comparison_period(Object period) {
    return 'frente a $period';
  }

  @override
  String get insight_comparison_unavailable => 'Comparación no disponible';

  @override
  String get insight_counting_paused => 'Conteo en pausa';

  @override
  String get insight_counting_paused_last_recorded =>
      'Conteo en pausa · Último registro';

  @override
  String get insight_dashboard_title => 'Análisis de movimiento';

  @override
  String get insight_error => 'No se pudieron cargar los datos';

  @override
  String get insight_hourly_rate => 'Tasa por hora';

  @override
  String get insight_objects_unit => 'objetos';

  @override
  String get insight_past_hour_label => 'Última hora';

  @override
  String get insight_peak => 'Máximo';

  @override
  String get insight_per_hour => '/h';

  @override
  String get insight_period_breakfast => 'Desayuno';

  @override
  String get insight_period_dinner => 'Cena';

  @override
  String get insight_period_in_progress => 'En curso';

  @override
  String get insight_period_lunch => 'Almuerzo';

  @override
  String insight_today_chart(Object metric) {
    return 'Hoy: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'Añadir área';

  @override
  String get interest_areas_screen_add_area_tip => 'Añadir nueva área';

  @override
  String get interest_areas_screen_add_point => 'Añadir punto';

  @override
  String get interest_areas_screen_add_point_tip => 'Añadir punto de área';

  @override
  String get interest_areas_screen_help =>
      'Dibuja hasta 2 áreas de interés para realizar un seguimiento de la actividad, como paso, entradas y salidas.';

  @override
  String get interest_areas_screen_remove_area => 'Eliminar área';

  @override
  String get interest_areas_screen_remove_area_tip =>
      'Eliminar área seleccionada';

  @override
  String get interest_areas_screen_remove_point => 'Eliminar punto';

  @override
  String get interest_areas_screen_remove_point_tip =>
      'Eliminar punto seleccionado';

  @override
  String get interest_areas_screen_reset => 'Restablecer';

  @override
  String get interest_areas_screen_reset_confirm =>
      '¿Está seguro de que desea eliminar todas las áreas de interés?';

  @override
  String get interest_areas_screen_reset_tip =>
      'Eliminar todas las áreas de interés existentes';

  @override
  String get language_screen_language => 'Idioma';

  @override
  String get language_screen_subtitle =>
      'Elige el idioma que se usará en la aplicación.';

  @override
  String get local_only_screen_body =>
      'El modo Solo dispositivo local te permite probar la detección y el seguimiento con cámara e IA sin subir ningún dato. Todas las estadísticas de tráfico peatonal se procesan solo en este dispositivo, ideal para probar antes de conectarte a un servidor.';

  @override
  String get local_only_screen_use_action => 'Usar solo este dispositivo';

  @override
  String get local_screen_text =>
      'Piyuo Counter funcionará completamente en este dispositivo.\\nLas estadísticas de tráfico se guardarán solo en este dispositivo y no se subirán.\\nMás adelante podrás conectarte a Piyuo Cloud o a tu propio servidor desde Configuración.';

  @override
  String get main_screen_about => 'Acerca de';

  @override
  String get main_screen_interest_area_empty => 'Agregar';

  @override
  String get main_screen_interest_areas => 'Áreas';

  @override
  String get main_screen_latest_upload => 'Última carga';

  @override
  String get main_screen_server_none =>
      'Los datos se guardan solo en este dispositivo';

  @override
  String get main_screen_server_personal => 'Los datos se cargan cada hora a';

  @override
  String get main_screen_settings => 'Configuración';

  @override
  String get main_screen_target => 'Objeto';

  @override
  String get main_screen_upload_logs => 'Subir registros';

  @override
  String get main_screen_video_sources => 'Fuente de video';

  @override
  String get metric_events => 'Eventos';

  @override
  String get metric_live => 'En vivo';

  @override
  String get metric_show_less => 'Mostrar menos';

  @override
  String get metric_show_more => 'Mostrar más';

  @override
  String get metric_statistics => 'Estadísticas';

  @override
  String get metrics_counting_all => 'Todos';

  @override
  String get metrics_counting_done => 'Completado';

  @override
  String get metrics_counting_in_progress => 'En progreso';

  @override
  String get metrics_counting_missing => 'Faltante';

  @override
  String get metrics_counting_window =>
      'Estadísticas de cada período de 5 minutos';

  @override
  String get observation_screen_count => 'Conteo';

  @override
  String get observation_screen_no_data => 'Sin datos';

  @override
  String get observation_screen_no_observations => 'No hay observaciones';

  @override
  String get observation_screen_observed => 'Observado';

  @override
  String get observation_screen_observed_count => 'Conteo observado';

  @override
  String get observation_screen_observed_time => 'Tiempo observado';

  @override
  String get observation_screen_rate_calculation =>
      'Conteo observado ÷ segundos observados × segundos por hora';

  @override
  String get observation_screen_subtotal => 'Subtotal';

  @override
  String get observation_screen_time => 'Hora';

  @override
  String get observation_screen_total => 'Total';

  @override
  String get observation_status_interrupted => 'Interrumpido';

  @override
  String get observation_status_interrupted_description =>
      'Se interrumpió la imagen de la cámara. El conteo podría reanudarse automáticamente.';

  @override
  String get observation_status_live => 'Activo';

  @override
  String get observation_status_live_description =>
      'La cámara está activa y el conteo está en curso.';

  @override
  String get observation_status_stopped => 'Detenido';

  @override
  String get observation_status_stopped_description =>
      'El conteo se ha detenido.';

  @override
  String get occupancy => 'Número actual';

  @override
  String get occupancy_max => 'Cantidad máxima';

  @override
  String get occupancy_max_help =>
      'Muestra el mayor número de personas o vehículos que estuvieron al mismo tiempo en esta área durante la ventana de conteo actual.\\n\\nÚtil para identificar los momentos de mayor afluencia o tráfico.';

  @override
  String get occupancy_mean => 'Cantidad promedio';

  @override
  String get occupancy_mean_help =>
      'Muestra el número promedio de personas o vehículos en esta área durante la ventana de conteo actual.\\n\\nAyuda a medir qué tan concurrida estuvo el área durante toda la ventana de conteo.';

  @override
  String get onboarding_back_action => 'Volver';

  @override
  String get onboarding_cta_no_server => '¿Prefieres no subir datos?';

  @override
  String get onboarding_cta_title => '¿A dónde deben ir tus datos?';

  @override
  String get onboarding_free_no_account => 'Gratis. No necesitas una cuenta.';

  @override
  String get onboarding_intro_text1 =>
      'Comprende de un vistazo el flujo de personas y vehículos.\\nConsulta las tasas por hora, descubre los momentos de mayor actividad y compara los patrones a lo largo del tiempo.';

  @override
  String get onboarding_intro_text2 =>
      'Mide a la vez el tráfico de paso y la permanencia, las entradas y salidas, cuántas personas hay y cuánto tiempo se quedan.';

  @override
  String get onboarding_intro_text3 =>
      'Solo apunta con la cámara y empieza a contar.\\nLa IA detecta y sigue automáticamente a personas y vehículos en tiempo real directamente en tu dispositivo.';

  @override
  String get onboarding_intro_text4 =>
      'Usa Enviar datos para compartir automáticamente estadísticas de tráfico con Piyuo Cloud o con tu propio servidor y analizarlas en profundidad.\\nSolo se comparten estadísticas anónimas. Tus vídeos e imágenes nunca salen de tu dispositivo.';

  @override
  String get onboarding_intro_title1 =>
      'Información del tráfico en tiempo real';

  @override
  String get onboarding_intro_title2 => 'Mucho más que contar';

  @override
  String get onboarding_intro_title3 => 'Con IA en el dispositivo';

  @override
  String get onboarding_intro_title4 => 'Más allá de tu dispositivo';

  @override
  String get onboarding_next_action => 'Siguiente';

  @override
  String get onboarding_skip_action => 'Omitir introducción';

  @override
  String get onboarding_start_action => 'Comenzar';

  @override
  String get pass_by => 'Tráfico de paso';

  @override
  String get pass_by_help =>
      'Cuenta las personas o vehículos que pasaron por esta área durante la ventana de conteo actual.\\n\\nCada persona o vehículo se cuenta solo una vez por cada paso a través del área.';

  @override
  String get payloads_screen_area => 'Área';

  @override
  String get payloads_screen_confidence => 'Confianza';

  @override
  String get payloads_screen_coverage => 'Cobertura';

  @override
  String get payloads_screen_delivered => 'Entregado';

  @override
  String get payloads_screen_dwell_time_group => 'Tiempo de permanencia';

  @override
  String get payloads_screen_failed_load =>
      'No se pudieron cargar las observaciones recientes';

  @override
  String get payloads_screen_footer_period => 'Observación de 5 minutos';

  @override
  String get payloads_screen_frame_processed => 'Fotogramas procesados';

  @override
  String get payloads_screen_hour_not_exists => 'Esta hora ya no existe.';

  @override
  String get payloads_screen_missing_time => 'Tiempo perdido';

  @override
  String get payloads_screen_no_payloads => 'Aún no hay observaciones.';

  @override
  String get payloads_screen_observation_quality => 'Calidad de la observación';

  @override
  String get payloads_screen_occupancy_group => 'Ocupación';

  @override
  String get payloads_screen_payload_not_exists =>
      'Esta observación ya no existe.';

  @override
  String get payloads_screen_pending => 'Pendiente de envío';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count por enviar';
  }

  @override
  String get payloads_screen_process_fps => 'FPS de procesamiento';

  @override
  String get payloads_screen_report_title => 'Observación del tráfico';

  @override
  String get payloads_screen_resend => 'Reenviar';

  @override
  String get payloads_screen_select_first =>
      'Selecciona al menos una observación primero.';

  @override
  String get payloads_screen_traffic_group => 'Tráfico';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count con envío completado';
  }

  @override
  String get personal_custom_screen_api_documentation_action =>
      'Documentación de la API';

  @override
  String get personal_custom_screen_build_server =>
      '¿Necesitas ayuda para configurar tu propio servidor?\\nConsulta nuestra documentación de la API y ejemplos de servidor.';

  @override
  String get personal_custom_screen_help_action =>
      'Abrir documentación de la API';

  @override
  String get personal_custom_screen_reset_action => 'Empezar de nuevo';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'No hay problema. Piyuo Counter seguirá intentando enviar tus datos.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      '¿Aún no está listo el servidor?';

  @override
  String get personal_custom_screen_url_description =>
      'Los datos de tráfico se enviarán a esta URL.';

  @override
  String get personal_custom_success_screen_help =>
      'Pulsa Start abajo para comenzar el conteo.';

  @override
  String get personal_custom_success_screen_help1 =>
      'Las estadísticas de tráfico se cargan automáticamente cada hora.\\nTambién puedes cargarlas manualmente desde la pantalla de registros de carga.';

  @override
  String get personal_custom_success_screen_help2 =>
      'Tu servidor aún no necesita estar en línea.\\nEmpieza a contar ahora. Puedes terminar de crear y probar tu servidor más tarde. Las estadísticas de tráfico permanecerán en este dispositivo hasta que se carguen correctamente.';

  @override
  String get personal_custom_success_screen_send_to =>
      'Las estadísticas de tráfico se enviarán a';

  @override
  String get personal_custom_success_screen_title => 'Tu servidor está listo';

  @override
  String get piyuo_server_screen_cloud_url_label => 'Tu URL de Piyuo Cloud';

  @override
  String get piyuo_server_screen_copy_action => 'Copiar URL';

  @override
  String get piyuo_server_screen_copy_success => 'URL copiada';

  @override
  String get piyuo_server_screen_saving_action => 'Guardando...';

  @override
  String get piyuo_server_screen_start =>
      'Pulsa \"Start\" abajo para comenzar el conteo.';

  @override
  String get piyuo_server_screen_url_help =>
      'Tu panel personal de Piyuo Cloud está listo en esta URL.';

  @override
  String get piyuo_server_screen_url_remember =>
      'Guarda esta URL para acceder a tu panel de tráfico desde otro dispositivo.';

  @override
  String get piyuo_server_screen_use_action => 'Usar Piyuo Cloud';

  @override
  String get privacy => 'Política de privacidad';

  @override
  String get product_copyright => 'Copyright © 2026';

  @override
  String get product_desc => 'Conteo de personas y vehículos con IA.';

  @override
  String get settings_screen_custom_subtitle =>
      'Envíe los datos de tráfico directamente a su backend o base de datos.';

  @override
  String get settings_screen_custom_title => 'Usar servidor personalizado';

  @override
  String get settings_screen_data_server_label => 'Servidor de datos';

  @override
  String get settings_screen_delete_upload_logs =>
      'Eliminar registros de carga';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'Esto elimina permanentemente solo el historial de carga. Se conservarán los datos de tráfico en cola.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'Se eliminaron los registros de carga.';

  @override
  String get settings_screen_language_title => 'Idioma';

  @override
  String get settings_screen_local_subtitle =>
      'Guarde los datos de tráfico solo en este dispositivo. No se subirá nada.';

  @override
  String get settings_screen_local_title => 'Solo dispositivo local';

  @override
  String get settings_screen_misc_label => 'Varios';

  @override
  String get settings_screen_object_detection => 'Qué contar';

  @override
  String get settings_screen_piyuo_subtitle =>
      'Guarda los datos de tráfico en Piyuo Cloud con paneles e información para tu negocio.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'Esto borrará todos los datos y comenzará de nuevo. Esta acción no se puede deshacer.';

  @override
  String get settings_screen_reset_all_data_title =>
      '¿Restablecer todos los datos?';

  @override
  String get settings_screen_subscription_body =>
      'Administre su suscripción y los datos de facturación';

  @override
  String get settings_screen_subscription_title => 'Suscripción';

  @override
  String get stagnant => 'Permanencia';

  @override
  String get stagnant_help =>
      'Cuenta las personas o vehículos que permanecieron en esta área durante al menos el Tiempo de Permanencia configurado.\\n\\nEl Tiempo de Permanencia predeterminado es de 15 segundos y puede cambiarse en Configuración.';

  @override
  String get telemetry_error_connection_refused =>
      'No se pudo conectar con el servidor. Comprueba la dirección del servidor y asegúrate de que esté en línea. Luego, inténtalo de nuevo.';

  @override
  String get telemetry_error_connection_reset =>
      'La conexión se restableció. Verifica tu conexión a internet e inténtalo de nuevo.';

  @override
  String get telemetry_error_connection_timeout =>
      'La conexión tardó demasiado en responder. Verifica tu conexión a internet e inténtalo de nuevo.';

  @override
  String get telemetry_error_database_error =>
      'No se pudo escribir en la base de datos.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'No se pudo encontrar la dirección del servidor. Verifica tu conexión a internet o la URL del servidor.';

  @override
  String get telemetry_error_http_error_status =>
      'El servidor rechazó la solicitud. Inténtalo de nuevo más tarde.';

  @override
  String get telemetry_error_http_unknown_error =>
      'Ocurrió un error inesperado al comunicarse con el servidor.';

  @override
  String get telemetry_error_invalid_url =>
      'La dirección del servidor no es válida. Verifica tu configuración.';

  @override
  String get telemetry_error_network_error =>
      'Ocurrió un error de red. Verifica tu conexión a internet e inténtalo de nuevo.';

  @override
  String get telemetry_error_socket_error =>
      'Ocurrió un problema de conexión de red. Verifica tu conexión a internet.';

  @override
  String get telemetry_error_transport_exception =>
      'No se pudieron enviar los datos. Comprueba tu conexión y la configuración del servidor de datos. Luego, inténtalo de nuevo.';

  @override
  String get telemetry_error_unknown_error => 'Ocurrió un error inesperado.';

  @override
  String get terms => 'Términos del servicio';

  @override
  String get traffic_period_custom_day => 'Día personalizado';

  @override
  String get traffic_period_last_month => 'Promedio del mes pasado';

  @override
  String get traffic_period_last_week => 'Mismo día de la semana pasada';

  @override
  String get traffic_period_last_year => 'Promedio del año pasado';

  @override
  String get traffic_period_live_today => 'Hoy en directo';

  @override
  String get traffic_period_today => 'Hoy';

  @override
  String get traffic_period_yesterday => 'Ayer';

  @override
  String get upload_screen_attempt_time => 'Hora del intento:';

  @override
  String get upload_screen_error => 'Error:';

  @override
  String get upload_screen_failed => 'Falló';

  @override
  String get upload_screen_load_error =>
      'No se pudieron cargar los registros de carga.';

  @override
  String get upload_screen_log_not_exists =>
      'El registro de carga ya no está disponible.';

  @override
  String get upload_screen_next => 'Próxima carga a las ...';

  @override
  String get upload_screen_next_upload_prefix => 'Próxima carga a las ';

  @override
  String get upload_screen_no_data_server =>
      'Configure primero el servidor de datos.';

  @override
  String get upload_screen_no_logs => 'Aún no hay cargas.';

  @override
  String get upload_screen_payload_count => 'Número de observaciones';

  @override
  String get upload_screen_payload_count_label => 'Número de observaciones:';

  @override
  String get upload_screen_payload_size => 'Tamaño de los datos:';

  @override
  String get upload_screen_result => 'Resultado:';

  @override
  String get upload_screen_retry => 'Número de reintentos:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => 'Correcto';

  @override
  String get upload_screen_today => 'Hoy';

  @override
  String get upload_screen_upload_now => 'Subir ahora';

  @override
  String get upload_screen_upload_success => 'Carga completada.';

  @override
  String get upload_screen_uploading => 'Subiendo...';

  @override
  String get upload_screen_yesterday => 'Ayer';

  @override
  String get uploads_screen_subtitle =>
      'Puedes enviar las observaciones y reintentar el envío durante 7 días.';

  @override
  String get uploads_screen_title => 'Envíos';

  @override
  String get url_screen_invalid_rtsp_error =>
      'Las URL RTSP deben incluir un nombre de host.';

  @override
  String get url_screen_invalid_url_error =>
      'Introduzca una URL válida con un esquema compatible.';

  @override
  String get url_screen_subtitle =>
      'Por favor, introduce la URL de transmisión en directo';

  @override
  String get url_screen_title => 'URL de transmisión en directo';

  @override
  String get url_screen_unsupported_scheme_error => ' HTTPS-';

  @override
  String get url_screen_url => 'URL';

  @override
  String get url_screen_url_empty_error =>
      'Introduzca una URL de transmisión en directo.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://ejemplo.com/transmision o rtsp://ejemplo.com/transmision';

  @override
  String get video_sources_back_camera => 'Cámara trasera';

  @override
  String get video_sources_camera => 'Cámara';

  @override
  String get video_sources_file => 'Archivo';

  @override
  String get video_sources_front_camera => 'Cámara frontal';

  @override
  String get video_sources_live_stream => 'URL de transmisión en directo';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'Necesitas conceder permisos de cámara para utilizarla';

  @override
  String get video_sources_screen_camera_not_found_title =>
      'Cámara no encontrada';

  @override
  String get video_sources_screen_import_error =>
      'No se pudo importar el archivo de video.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'Ve a ajustes y permite el acceso a fotos para esta aplicación.';

  @override
  String get video_sources_screen_select_camera =>
      'Toca para seleccionar esta cámara';

  @override
  String get video_sources_screen_select_file => 'Toca para elegir un archivo';

  @override
  String get video_sources_screen_select_live =>
      'Toca para configurar la URL de la transmisión en vivo';

  @override
  String get video_sources_webcam => 'Webcam';
}
