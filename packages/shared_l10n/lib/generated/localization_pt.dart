// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class LocalizationPt extends Localization {
  LocalizationPt([String locale = 'pt']) : super(locale);

  @override
  String get about_screen_app_version => 'Versão do Aplicativo';

  @override
  String get about_screen_email_us => 'Envie-nos um e-mail';

  @override
  String get about_screen_platform => 'Plataforma';

  @override
  String get appear => 'Aparecimentos';

  @override
  String get appear_help =>
      'Conta pessoas ou veículos cuja primeira posição detectada estava dentro desta área.\\n\\nÚtil para entender onde o rastreamento começa.\\n\\n(Principalmente para usuários avançados)';

  @override
  String get business_periods_screen_add => 'Adaugă perioadă';

  @override
  String get business_periods_screen_delete_confirm =>
      'Ștergeți această perioadă de activitate?';

  @override
  String get business_periods_screen_empty =>
      'Nu există încă perioade de activitate';

  @override
  String get business_periods_screen_end_time => 'Ora de sfârșit';

  @override
  String get business_periods_screen_invalid_range =>
      'Ora de sfârșit trebuie să fie după ora de început';

  @override
  String get business_periods_screen_name => 'Nume';

  @override
  String get business_periods_screen_start_time => 'Ora de început';

  @override
  String get business_periods_screen_title => 'Perioade de activitate';

  @override
  String get camera_test_screen_help =>
      'O Piyuo Counter usa a câmera e a IA no dispositivo para contar pessoas. Primeiro, vamos verificar se o seu dispositivo é compatível.';

  @override
  String get camera_test_screen_instruction =>
      'Aponte a câmera para pessoas. O aplicativo desenhará caixas ao redor de quem detectar.';

  @override
  String get camera_test_screen_next => 'Toque em Seguinte para continuar.';

  @override
  String get camera_test_screen_start =>
      'Toque em Iniciar. Se solicitado, permita o acesso à câmera.';

  @override
  String get camera_test_screen_test_failed => 'Teste falhou!';

  @override
  String get camera_test_screen_test_passed => 'Teste concluído!';

  @override
  String get camera_test_screen_title => 'Teste da câmera com IA';

  @override
  String get camera_test_screen_wait => 'Aguardando a IA detectar pessoas…';

  @override
  String get cta_screen_custom => 'Usar seu próprio servidor';

  @override
  String get cta_screen_custom_destination => 'Seu próprio servidor';

  @override
  String get cta_screen_custom_destination_help =>
      'Envie dados para seu próprio servidor.';

  @override
  String get cta_screen_custom_help =>
      'Envie os dados de tráfego diretamente para seu backend ou banco de dados.';

  @override
  String get cta_screen_destination_intro =>
      'Escolha onde armazenar seus dados de tráfego.';

  @override
  String get cta_screen_footer =>
      'Ao continuar, você concorda com os Termos de Serviço, a Política de Privacidade e o Acordo de Processamento de Dados.';

  @override
  String get cta_screen_invitation => 'Usar um código de convite';

  @override
  String get cta_screen_invitation_help =>
      'Entre em uma organização existente usando um convite do administrador.';

  @override
  String get cta_screen_local => 'Apenas neste dispositivo';

  @override
  String get cta_screen_local_destination_help =>
      'Mantenha todos os dados de tráfego neste dispositivo.';

  @override
  String get cta_screen_local_help =>
      'Armazene os dados de tráfego apenas neste dispositivo. Nada é enviado.';

  @override
  String get cta_screen_piyuo => 'Usar Piyuo Cloud';

  @override
  String get cta_screen_piyuo_help =>
      'Armazene dados de tráfego no Piyuo Cloud com painéis e insights de negócios.';

  @override
  String get cta_screen_premium => 'Premium';

  @override
  String get cta_screen_settings_reminder =>
      'Você pode alterar isso a qualquer momento em Configurações.';

  @override
  String get cta_screen_title =>
      'O Piyuo Counter cria estatísticas anônimas de tráfego a cada 5 minutos.\\nEscolha como deseja armazenar e acessar seus dados.';

  @override
  String get current_occupancy => 'Contagem atual';

  @override
  String get current_occupancy_help =>
      'Mostra a contagem atual de pessoas ou veículos nesta área.\\n\\nEsse número é atualizado em tempo real e ajuda a verificar se a detecção por IA corresponde ao que você vê na tela. Ele não é incluído nos dados de telemetria enviados.';

  @override
  String get custom_server_screen_bearer_saving_action => 'Salvando...';

  @override
  String get custom_server_screen_server_url_label => 'URL do servidor';

  @override
  String get detection_screen_confidence => 'Limite de confiança';

  @override
  String get detection_screen_confidence_dialog =>
      'Controla o quão certa a IA precisa estar antes de contar uma pessoa ou veículo.\\nValores mais baixos\\n• Detectam mais objetos\\n• Melhores para objetos distantes ou parcialmente escondidos\\n• Podem aumentar detecções falsas\\nValores mais altos\\n• Contam apenas detecções de alta confiança\\n• Reduzem detecções falsas\\n• Podem perder objetos pequenos ou difíceis\\nUse um valor mais baixo se o app estiver perdendo pessoas ou veículos.\\nUse um valor mais alto se o app estiver contando sombras, reflexos ou outros objetos falsos.';

  @override
  String get detection_screen_confidence_help =>
      'Confiança mínima necessária para detectar um objeto.';

  @override
  String get detection_screen_confidence_max_label => 'Rigoroso';

  @override
  String get detection_screen_confidence_min_label => 'Flexível';

  @override
  String get detection_screen_disappear => 'Tempo limite para desaparecimento';

  @override
  String get detection_screen_disappear_dialog =>
      'Determina quanto tempo a IA espera antes de marcar um objeto como desaparecido depois que ele deixa de ser detectado.\\nValores mais curtos\\n• Marcam objetos como desaparecidos mais rápido\\n• Melhor para tráfego rápido\\n• Podem marcar objetos temporariamente escondidos como desaparecidos\\nValores mais longos\\n• Esperam mais antes de marcar objetos como desaparecidos\\n• Melhor quando objetos são brevemente bloqueados ou perdidos\\n• Atrasam eventos de desaparecimento';

  @override
  String get detection_screen_disappear_help =>
      'Quanto tempo a IA espera antes de marcar um objeto como desaparecido depois que deixa de detectá-lo.';

  @override
  String get detection_screen_disappear_max_label => 'Lento';

  @override
  String get detection_screen_disappear_min_label => 'Rápido';

  @override
  String get detection_screen_memory_dialog =>
      'Controla por quanto tempo a IA lembra um objeto depois que ele desaparece.\\nAumente este valor se pessoas ou veículos ficarem frequentemente escondidos atrás de outros objetos.\\nDiminua este valor se os objetos forem vinculados incorretamente após deixarem a cena.';

  @override
  String get detection_screen_min_presence => 'Tempo mínimo de presença';

  @override
  String get detection_screen_min_presence_help =>
      'Um objeto deve permanecer visível antes de ser contado. Valores maiores ajudam a reduzir falsas detecções de curta duração.';

  @override
  String get detection_screen_min_presence_max_label => 'Mais seguro';

  @override
  String get detection_screen_min_presence_min_label => 'Mais rápido';

  @override
  String get detection_screen_minimum_visible =>
      'Os objetos devem permanecer visíveis por esse tempo antes de serem contados.\\nAumente este valor para ignorar detecções falsas breves.\\nDiminua este valor se pessoas ou veículos em movimento rápido estiverem sendo perdidos.';

  @override
  String get detection_screen_new_track => 'Limite para novo rastreamento';

  @override
  String get detection_screen_new_track_help =>
      'Confiança mínima necessária para começar a rastrear um novo objeto. Valores baixos podem criar rastreamentos duplicados.';

  @override
  String get detection_screen_new_track_max_label => 'Conservador';

  @override
  String get detection_screen_new_track_min_label => 'Agressivo';

  @override
  String get detection_screen_reset => 'Redefinir';

  @override
  String get detection_screen_reset_content =>
      'Tem certeza de que deseja redefinir as configurações de detecção?';

  @override
  String get detection_screen_show_track_id => 'Mostrar ID de rastreamento';

  @override
  String get detection_screen_show_track_id_help =>
      'Ative essa opção para mostrar IDs de rastreamento exclusivos para cada objeto rastreado.';

  @override
  String get detection_screen_stagnant => 'Limite de permanência';

  @override
  String get detection_screen_stagnant_help =>
      'Tempo mínimo que um objeto deve permanecer na área antes de ser contado como permanência.';

  @override
  String get detection_screen_stagnant_max_label => 'Atrasado';

  @override
  String get detection_screen_stagnant_min_label => 'Imediato';

  @override
  String get detection_screen_stagnant_threshold =>
      'Determina quando um objeto contribui para a contagem de Permanência.\\nValores mais curtos\\n• Contam a permanência imediatamente\\n• Melhor para análise rápida\\nValores mais longos\\n• Ignoram tráfego breve de passagem\\n• Melhor para medir ocupação';

  @override
  String get detection_screen_subtitle =>
      'Ajuste como a IA detecta e acompanha objetos.';

  @override
  String get detection_screen_title => 'Rastreamento e contagem';

  @override
  String get detection_screen_track_dialog =>
      'Controla quando um objeto recém-detectado se torna uma nova trilha.\\nValores mais baixos\\n• O rastreamento começa mais cedo\\n• Melhor para objetos que se movem rápido\\n• Podem criar trilhas duplicadas\\nValores mais altos\\n• Exigem evidências mais fortes antes de criar uma nova trilha\\n• Reduzem trilhas duplicadas\\n• Podem atrasar o rastreamento de novos objetos';

  @override
  String get detection_screen_track_memory => 'Memória de rastreamento';

  @override
  String get detection_screen_track_memory_help =>
      'Por quanto tempo continuar rastreando um objeto após perdê-lo temporariamente. Valores maiores ajudam a recuperar o rastreamento após breves obstruções.';

  @override
  String get detection_screen_track_memory_max_label => 'Longo';

  @override
  String get detection_screen_track_memory_min_label => 'Curto';

  @override
  String get detection_type_people => 'Pessoas';

  @override
  String get detection_type_people_help =>
      'Conte pessoas com detecção de pedestres';

  @override
  String get detection_type_screen_subtitle => 'Escolha o que deseja contar';

  @override
  String get detection_type_vehicle => 'Veículo';

  @override
  String get detection_type_vehicle_help => 'Conte carros e outros veículos';

  @override
  String get detection_type_vehicles => 'Veículos';

  @override
  String get device_not_supported_screen_body =>
      'O Piyuo Counter usa a câmera para detectar pedestres e veículos em tempo real. Este dispositivo não possui uma câmera disponível.';

  @override
  String get device_not_supported_screen_footer_hint =>
      'Tente abrir este aplicativo no seu telefone';

  @override
  String get device_not_supported_screen_requirement_camera =>
      'Um smartphone ou tablet com câmera';

  @override
  String get device_not_supported_screen_requirement_platform =>
      'Recomenda-se um dispositivo iOS ou Android';

  @override
  String get device_not_supported_screen_requirements_title =>
      'O que você precisa';

  @override
  String get device_not_supported_screen_title => 'Câmera não encontrada';

  @override
  String get disappear => 'Desaparecimentos';

  @override
  String get disappear_help =>
      'Conta pessoas ou veículos cuja última posição detectada estava dentro desta área.\\n\\nO rastreamento termina após o Tempo de Desaparecimento configurado caso a pessoa ou o veículo deixe de ser detectado.\\n\\n(Principalmente para usuários avançados)';

  @override
  String get dpa => 'Acordo de Processamento de Dados';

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
  String get dwell_time_max => 'Permanência concluída mais longa';

  @override
  String get dwell_time_max_help =>
      'Mostra o maior tempo que uma pessoa ou veículo permaneceu nesta área durante a janela de contagem atual.\\n\\nÚtil para identificar visitas ou paradas incomumente longas.\\n\\nApenas permanências concluídas são consideradas; as que ainda estão em andamento são excluídas.';

  @override
  String get dwell_time_mean => 'Tempo médio de permanências concluídas';

  @override
  String get dwell_time_mean_help =>
      'Mostra o tempo médio que pessoas ou veículos permaneceram nesta área.\\n\\nUm tempo médio maior pode indicar que os clientes passam mais tempo nesta área.\\n\\nApenas permanências concluídas são consideradas; as que ainda estão em andamento são excluídas.';

  @override
  String get entry => 'Entradas';

  @override
  String get entry_help =>
      'Conta pessoas ou veículos que entraram nesta área durante a janela de contagem atual.\\n\\nUma entrada é registrada quando uma pessoa ou veículo passa de fora para dentro da área.';

  @override
  String get exit => 'Saídas';

  @override
  String get exit_help =>
      'Conta pessoas ou veículos que saíram desta área durante a janela de contagem atual.\\n\\nUma saída é registrada quando uma pessoa ou veículo passa de dentro para fora da área.';

  @override
  String get export_observations_action => 'Exportar';

  @override
  String get export_observations_empty =>
      'Nenhuma observação neste intervalo de datas.';

  @override
  String get export_observations_failed =>
      'Não foi possível exportar as observações. Tente novamente.';

  @override
  String get export_observations_format => 'Formato';

  @override
  String get export_observations_from => 'De';

  @override
  String get export_observations_subtitle =>
      'Exporte dados brutos de tráfego para análise externa, relatórios personalizados ou uso com ferramentas de IA.';

  @override
  String get export_observations_title => 'Exportar observações';

  @override
  String get export_observations_to => 'Até';

  @override
  String get insight_average_short => 'méd.';

  @override
  String insight_based_on_min(Object min) {
    return 'Com base em $min min · Pode variar';
  }

  @override
  String insight_based_on_sec(Object sec) {
    return 'Com base em $sec s · Pode variar';
  }

  @override
  String get insight_chart_dwell_unit => 'Duração média por 5 min';

  @override
  String get insight_chart_event_unit => 'Eventos por 5 min';

  @override
  String get insight_chart_hourly_breakdown => 'Detalhamento por hora';

  @override
  String get insight_chart_hourly_info =>
      'Mostra os valores registrados para cada hora completa. A hora atual ainda incompleta não é exibida.';

  @override
  String get insight_chart_info_description =>
      'Mostra como esta métrica muda ao longo do dia no formato de 24 horas. Cada ponto resume a hora anterior usando apenas os dados disponíveis desse dia.';

  @override
  String get insight_chart_info_title => 'Sobre este gráfico';

  @override
  String get insight_chart_info_units =>
      'Nas taxas de tráfego /hr significa por hora e k significa mil. Por exemplo 1.5k/hr equivale a 1500 por hora.';

  @override
  String get insight_chart_live_rate => 'Ao vivo';

  @override
  String get insight_chart_occupancy_unit => 'Média de objetos por 5 min';

  @override
  String get insight_compare_with => 'Comparar com';

  @override
  String insight_comparison_period(Object period) {
    return 'vs. $period';
  }

  @override
  String get insight_comparison_unavailable => 'Comparação indisponível';

  @override
  String get insight_counting_paused => 'Contagem pausada';

  @override
  String get insight_counting_paused_last_recorded =>
      'Contagem pausada · Último registro';

  @override
  String get insight_dashboard_title => 'Análise de movimento';

  @override
  String get insight_error => 'Não foi possível carregar os dados';

  @override
  String get insight_hourly_rate => 'Taxa por hora';

  @override
  String get insight_objects_unit => 'objetos';

  @override
  String get insight_past_hour_label => 'Última hora';

  @override
  String get insight_peak => 'Pico';

  @override
  String get insight_per_hour => '/h';

  @override
  String get insight_period_breakfast => 'Café da manhã';

  @override
  String get insight_period_dinner => 'Jantar';

  @override
  String get insight_period_in_progress => 'Em andamento';

  @override
  String get insight_period_lunch => 'Almoço';

  @override
  String insight_today_chart(Object metric) {
    return 'Hoje: $metric';
  }

  @override
  String get interest_areas_screen_add_area => 'Adicionar área';

  @override
  String get interest_areas_screen_add_area_tip => 'Adicionar nova área';

  @override
  String get interest_areas_screen_add_point => 'Adicionar ponto';

  @override
  String get interest_areas_screen_add_point_tip => 'Adicionar ponto de área';

  @override
  String get interest_areas_screen_help =>
      'Desenhe até 2 áreas de interesse para acompanhar atividades, como passagens, entradas e saídas.';

  @override
  String get interest_areas_screen_remove_area => 'Remover área';

  @override
  String get interest_areas_screen_remove_area_tip =>
      'Remover área selecionada';

  @override
  String get interest_areas_screen_remove_point => 'Remover ponto';

  @override
  String get interest_areas_screen_remove_point_tip =>
      'Remover ponto selecionado';

  @override
  String get interest_areas_screen_reset => 'Redefinir';

  @override
  String get interest_areas_screen_reset_confirm =>
      'Tem certeza de que deseja remover todas as áreas de interesse?';

  @override
  String get interest_areas_screen_reset_tip =>
      'Remover todas as áreas de interesse existentes';

  @override
  String get language_screen_language => 'Idioma';

  @override
  String get language_screen_subtitle =>
      'Escolha o idioma usado no aplicativo.';

  @override
  String get local_only_screen_body =>
      'O modo Somente dispositivo local permite testar a detecção e o rastreamento por câmera com IA sem enviar nenhum dado. Todas as estatísticas de fluxo de pessoas são processadas apenas neste dispositivo, ideal para testar antes de conectar a um servidor.';

  @override
  String get local_only_screen_use_action => 'Usar apenas o dispositivo local';

  @override
  String get local_screen_text =>
      'O Piyuo Counter funcionará totalmente neste dispositivo.\\nAs estatísticas de tráfego serão armazenadas apenas neste dispositivo e não serão enviadas.\\nMais tarde você poderá conectar-se ao Piyuo Cloud ou ao seu próprio servidor em Configurações.';

  @override
  String get main_screen_about => 'Sobre';

  @override
  String get main_screen_interest_area_empty => 'Adicionar';

  @override
  String get main_screen_interest_areas => 'Áreas';

  @override
  String get main_screen_latest_upload => 'Último envio';

  @override
  String get main_screen_server_none =>
      'Os dados ficam apenas neste dispositivo';

  @override
  String get main_screen_server_personal =>
      'Os dados são enviados a cada hora para';

  @override
  String get main_screen_settings => 'Configurações';

  @override
  String get main_screen_target => 'Objeto';

  @override
  String get main_screen_upload_logs => 'Enviar registros';

  @override
  String get main_screen_video_sources => 'Fonte de vídeo';

  @override
  String get metric_events => 'Eventos';

  @override
  String get metric_live => 'Ao vivo';

  @override
  String get metric_show_less => 'Mostrar menos';

  @override
  String get metric_show_more => 'Mostrar mais';

  @override
  String get metric_statistics => 'Estatísticas';

  @override
  String get metrics_counting_all => 'Todos';

  @override
  String get metrics_counting_done => 'Concluído';

  @override
  String get metrics_counting_in_progress => 'Em andamento';

  @override
  String get metrics_counting_missing => 'Ausente';

  @override
  String get metrics_counting_window =>
      'Estatísticas de cada período de 5 minutos';

  @override
  String get observation_screen_count => 'Contagem';

  @override
  String get observation_screen_no_data => 'Sem dados';

  @override
  String get observation_screen_no_observations => 'Nenhuma observação';

  @override
  String get observation_screen_observed => 'Observado';

  @override
  String get observation_screen_observed_count => 'Contagem observada';

  @override
  String get observation_screen_observed_time => 'Tempo observado';

  @override
  String get observation_screen_rate_calculation =>
      'Contagem observada ÷ segundos observados × segundos por hora';

  @override
  String get observation_screen_subtotal => 'Subtotal';

  @override
  String get observation_screen_time => 'Hora';

  @override
  String get observation_screen_total => 'Total';

  @override
  String get observation_status_interrupted => 'Interrompido';

  @override
  String get observation_status_interrupted_description =>
      'A transmissão da câmera foi interrompida. A contagem pode ser retomada automaticamente.';

  @override
  String get observation_status_live => 'Ativo';

  @override
  String get observation_status_live_description =>
      'A câmera está ativa e a contagem está em andamento.';

  @override
  String get observation_status_stopped => 'Parado';

  @override
  String get observation_status_stopped_description =>
      'A contagem foi interrompida.';

  @override
  String get occupancy => 'Contagem atual';

  @override
  String get occupancy_max => 'Quantidade máxima';

  @override
  String get occupancy_max_help =>
      'Mostra o maior número de pessoas ou veículos presentes ao mesmo tempo nesta área durante a janela de contagem atual.\\n\\nÚtil para identificar horários de maior movimento.';

  @override
  String get occupancy_mean => 'Quantidade média';

  @override
  String get occupancy_mean_help =>
      'Mostra o número médio de pessoas ou veículos nesta área durante a janela de contagem atual.\\n\\nAjuda a medir o movimento na área durante todo o período de contagem.';

  @override
  String get onboarding_back_action => 'Voltar';

  @override
  String get onboarding_cta_no_server => 'Prefere não enviar dados?';

  @override
  String get onboarding_cta_title => 'Para onde seus dados devem ir?';

  @override
  String get onboarding_free_no_account =>
      'Grátis. Não é necessária uma conta.';

  @override
  String get onboarding_intro_text1 =>
      'Entenda de relance o fluxo de pessoas e veículos.\\nVeja o movimento por hora, descubra os períodos mais movimentados e compare os padrões ao longo do tempo.';

  @override
  String get onboarding_intro_text2 =>
      'Meça ao mesmo tempo o fluxo de passagem e a permanência, as entradas e saídas, quantas pessoas estão presentes e por quanto tempo ficam.';

  @override
  String get onboarding_intro_text3 =>
      'Basta apontar a câmera e começar a contar.\\nA IA detecta e acompanha automaticamente pessoas e veículos em tempo real diretamente no seu aparelho.';

  @override
  String get onboarding_intro_text4 =>
      'Use o envio de dados para compartilhar automaticamente estatísticas de tráfego com o Piyuo Cloud ou seu próprio servidor e analisá-las em mais detalhes.\\nSomente estatísticas anônimas são compartilhadas. Seus vídeos e imagens nunca saem do aparelho.';

  @override
  String get onboarding_intro_title1 => 'Informações de tráfego em tempo real';

  @override
  String get onboarding_intro_title2 => 'Muito além de contar';

  @override
  String get onboarding_intro_title3 => 'Com IA no dispositivo';

  @override
  String get onboarding_intro_title4 => 'Além do seu dispositivo';

  @override
  String get onboarding_next_action => 'Seguinte';

  @override
  String get onboarding_skip_action => 'Pular introdução';

  @override
  String get onboarding_start_action => 'Começar';

  @override
  String get pass_by => 'Fluxo de passagem';

  @override
  String get pass_by_help =>
      'Conta as pessoas ou veículos que passaram por esta área durante a janela de contagem atual.\\n\\nCada pessoa ou veículo é contado apenas uma vez por passagem pela área.';

  @override
  String get payloads_screen_area => 'Área';

  @override
  String get payloads_screen_confidence => 'Confiança';

  @override
  String get payloads_screen_coverage => 'Cobertura';

  @override
  String get payloads_screen_delivered => 'Entregue';

  @override
  String get payloads_screen_dwell_time_group => 'Tempo de permanência';

  @override
  String get payloads_screen_failed_load =>
      'Não foi possível carregar as observações recentes';

  @override
  String get payloads_screen_footer_period => 'Observação de 5 minutos';

  @override
  String get payloads_screen_frame_processed => 'Quadros processados';

  @override
  String get payloads_screen_hour_not_exists => 'Esta hora não existe mais.';

  @override
  String get payloads_screen_missing_time => 'Tempo ausente';

  @override
  String get payloads_screen_no_payloads => 'Ainda não há observações.';

  @override
  String get payloads_screen_observation_quality => 'Qualidade da observação';

  @override
  String get payloads_screen_occupancy_group => 'Ocupação';

  @override
  String get payloads_screen_payload_not_exists =>
      'Esta observação já não existe.';

  @override
  String get payloads_screen_pending => 'A aguardar envio';

  @override
  String payloads_screen_pending_count(Object count) {
    return '$count a aguardar envio';
  }

  @override
  String get payloads_screen_process_fps => 'FPS de processamento';

  @override
  String get payloads_screen_report_title => 'Observação do tráfego';

  @override
  String get payloads_screen_resend => 'Reenviar';

  @override
  String get payloads_screen_select_first =>
      'Selecione primeiro pelo menos uma observação.';

  @override
  String get payloads_screen_traffic_group => 'Tráfego';

  @override
  String payloads_screen_uploaded_count(Object count) {
    return '$count com envio concluído';
  }

  @override
  String get personal_custom_screen_api_documentation_action =>
      'Documentação da API';

  @override
  String get personal_custom_screen_build_server =>
      'Precisa de ajuda para configurar seu próprio servidor?\\nVeja nossa documentação da API e exemplos de servidor.';

  @override
  String get personal_custom_screen_help_action => 'Abrir documentação da API';

  @override
  String get personal_custom_screen_reset_action => 'Começar novamente';

  @override
  String get personal_custom_screen_server_not_ready_message =>
      'Sem problema. O Piyuo Counter continuará tentando enviar seus dados.';

  @override
  String get personal_custom_screen_server_not_ready_title =>
      'O servidor ainda não está pronto?';

  @override
  String get personal_custom_screen_url_description =>
      'Os dados de tráfego serão enviados para este URL.';

  @override
  String get personal_custom_success_screen_help =>
      'Toque em Start abaixo para começar a contagem.';

  @override
  String get personal_custom_success_screen_help1 =>
      'As estatísticas de tráfego são enviadas automaticamente a cada hora.\\nVocê também pode enviá-las manualmente na tela de Logs de Upload.';

  @override
  String get personal_custom_success_screen_help2 =>
      'Seu servidor ainda não precisa estar online.\\nComece a contar agora. Você pode terminar de configurar e testar seu servidor depois. As estatísticas de tráfego permanecerão neste dispositivo até serem enviadas com sucesso.';

  @override
  String get personal_custom_success_screen_send_to =>
      'As estatísticas de tráfego serão enviadas para';

  @override
  String get personal_custom_success_screen_title => 'Seu servidor está pronto';

  @override
  String get piyuo_server_screen_cloud_url_label => 'Seu URL do Piyuo Cloud';

  @override
  String get piyuo_server_screen_copy_action => 'Copiar URL';

  @override
  String get piyuo_server_screen_copy_success => 'URL copiada';

  @override
  String get piyuo_server_screen_saving_action => 'Salvando...';

  @override
  String get piyuo_server_screen_start =>
      'Pressione \"Start\" abaixo para começar a contagem.';

  @override
  String get piyuo_server_screen_url_help =>
      'Seu painel pessoal do Piyuo Cloud está disponível neste URL.';

  @override
  String get piyuo_server_screen_url_remember =>
      'Salve este URL para acessar seu painel de tráfego em outro dispositivo.';

  @override
  String get piyuo_server_screen_use_action => 'Usar Piyuo Cloud';

  @override
  String get privacy => 'Política de Privacidade';

  @override
  String get product_copyright => 'Copyright © 2026';

  @override
  String get product_desc => 'Contagem de pessoas e veículos com IA.';

  @override
  String get settings_screen_custom_subtitle =>
      'Envie dados de tráfego diretamente para seu backend ou banco de dados.';

  @override
  String get settings_screen_custom_title => 'Usar servidor personalizado';

  @override
  String get settings_screen_data_server_label => 'Servidor de dados';

  @override
  String get settings_screen_delete_upload_logs => 'Excluir registros de envio';

  @override
  String get settings_screen_delete_upload_logs_body =>
      'Isso excluirá permanentemente apenas o histórico de envios. Os dados de tráfego na fila serão mantidos.';

  @override
  String get settings_screen_delete_upload_logs_success =>
      'Registros de envio excluídos.';

  @override
  String get settings_screen_language_title => 'Idioma';

  @override
  String get settings_screen_local_subtitle =>
      'Armazene os dados de tráfego apenas neste dispositivo. Nada será enviado.';

  @override
  String get settings_screen_local_title => 'Apenas dispositivo local';

  @override
  String get settings_screen_misc_label => 'Diversos';

  @override
  String get settings_screen_object_detection => 'O que contar';

  @override
  String get settings_screen_piyuo_subtitle =>
      'Armazene seus dados de tráfego no Piyuo Cloud com painéis e insights de negócios.';

  @override
  String get settings_screen_piyuo_title => 'Piyuo Cloud';

  @override
  String get settings_screen_reset_all_data_body =>
      'Isto apagará todos os dados e recomeçará do zero. Esta ação não pode ser desfeita.';

  @override
  String get settings_screen_reset_all_data_title =>
      'Redefinir todos os dados?';

  @override
  String get settings_screen_subscription_body =>
      'Gerencie sua assinatura e os dados de cobrança';

  @override
  String get settings_screen_subscription_title => 'Assinatura';

  @override
  String get stagnant => 'Permanência';

  @override
  String get stagnant_help =>
      'Conta pessoas ou veículos que permaneceram nesta área por pelo menos o Tempo de Permanência configurado.\\n\\nO Tempo de Permanência padrão é de 15 segundos e pode ser alterado nas Configurações.';

  @override
  String get telemetry_error_connection_refused =>
      'Não foi possível conectar ao servidor. Confira o endereço do servidor e verifique se ele está online. Depois, tente novamente.';

  @override
  String get telemetry_error_connection_reset =>
      'A conexão foi reiniciada. Verifique sua conexão com a internet e tente novamente.';

  @override
  String get telemetry_error_connection_timeout =>
      'A conexão demorou muito para responder. Verifique sua conexão com a internet e tente novamente.';

  @override
  String get telemetry_error_database_error =>
      'Falha ao gravar no banco de dados.';

  @override
  String get telemetry_error_dns_lookup_failed =>
      'Não foi possível encontrar o endereço do servidor. Verifique sua conexão com a internet ou a URL do servidor.';

  @override
  String get telemetry_error_http_error_status =>
      'O servidor rejeitou a solicitação. Tente novamente mais tarde.';

  @override
  String get telemetry_error_http_unknown_error =>
      'Ocorreu um erro inesperado ao se comunicar com o servidor.';

  @override
  String get telemetry_error_invalid_url =>
      'O endereço do servidor é inválido. Verifique suas configurações.';

  @override
  String get telemetry_error_network_error =>
      'Ocorreu um erro de rede. Verifique sua conexão com a internet e tente novamente.';

  @override
  String get telemetry_error_socket_error =>
      'Ocorreu um problema de conexão de rede. Verifique sua conexão com a internet.';

  @override
  String get telemetry_error_transport_exception =>
      'Não foi possível enviar os dados. Confira sua conexão e as configurações do servidor de dados. Depois, tente novamente.';

  @override
  String get telemetry_error_unknown_error => 'Ocorreu um erro inesperado.';

  @override
  String get terms => 'Termos de Serviço';

  @override
  String get traffic_period_custom_day => 'Dia personalizado';

  @override
  String get traffic_period_last_month => 'Média do mês passado';

  @override
  String get traffic_period_last_week => 'Mesmo dia da semana passada';

  @override
  String get traffic_period_last_year => 'Média do ano passado';

  @override
  String get traffic_period_live_today => 'Hoje em tempo real';

  @override
  String get traffic_period_today => 'Hoje';

  @override
  String get traffic_period_yesterday => 'Ontem';

  @override
  String get upload_screen_attempt_time => 'Hora da tentativa:';

  @override
  String get upload_screen_error => 'Erro:';

  @override
  String get upload_screen_failed => 'Falhou';

  @override
  String get upload_screen_load_error =>
      'Falha ao carregar os registros de envio.';

  @override
  String get upload_screen_log_not_exists =>
      'O registro de envio não está mais disponível.';

  @override
  String get upload_screen_next => 'Próximo envio às ...';

  @override
  String get upload_screen_next_upload_prefix => 'Próximo envio às ';

  @override
  String get upload_screen_no_data_server =>
      'Configure primeiro o servidor de dados.';

  @override
  String get upload_screen_no_logs => 'Ainda não há envios.';

  @override
  String get upload_screen_payload_count => 'Número de observações';

  @override
  String get upload_screen_payload_count_label => 'Número de observações:';

  @override
  String get upload_screen_payload_size => 'Tamanho dos dados:';

  @override
  String get upload_screen_result => 'Resultado:';

  @override
  String get upload_screen_retry => 'Número de tentativas:';

  @override
  String get upload_screen_size_kb => 'KB';

  @override
  String get upload_screen_success => 'Sucesso';

  @override
  String get upload_screen_today => 'Hoje';

  @override
  String get upload_screen_upload_now => 'Enviar agora';

  @override
  String get upload_screen_upload_success => 'Envio concluído.';

  @override
  String get upload_screen_uploading => 'Enviando...';

  @override
  String get upload_screen_yesterday => 'Ontem';

  @override
  String get uploads_screen_subtitle =>
      'Pode enviar as observações e repetir as tentativas de envio durante 7 dias.';

  @override
  String get uploads_screen_title => 'Envios';

  @override
  String get url_screen_invalid_rtsp_error =>
      'URLs RTSP devem incluir um nome de host.';

  @override
  String get url_screen_invalid_url_error =>
      'Insira uma URL válida com um esquema suportado.';

  @override
  String get url_screen_subtitle =>
      'Por favor, insira a URL da transmissão ao vivo';

  @override
  String get url_screen_title => 'URL de transmissão ao vivo';

  @override
  String get url_screen_unsupported_scheme_error => ' HTTPS';

  @override
  String get url_screen_url => 'URL';

  @override
  String get url_screen_url_empty_error =>
      'Insira uma URL de transmissão ao vivo.';

  @override
  String get url_screen_url_hint =>
      'http://example.com/stream or rtsp://example.com/stream';

  @override
  String get url_screen_url_placeholder =>
      'http://exemplo.com/transmissao ou rtsp://exemplo.com/transmissao';

  @override
  String get video_sources_back_camera => 'Câmera traseira';

  @override
  String get video_sources_camera => 'Câmera';

  @override
  String get video_sources_file => 'Arquivo';

  @override
  String get video_sources_front_camera => 'Câmera frontal';

  @override
  String get video_sources_live_stream => 'URL de transmissão ao vivo';

  @override
  String get video_sources_screen_camera_not_found_message =>
      'É necessário conceder permissão para usar a câmera';

  @override
  String get video_sources_screen_camera_not_found_title =>
      'Câmera não encontrada';

  @override
  String get video_sources_screen_import_error =>
      'Não foi possível importar o arquivo de vídeo.';

  @override
  String get video_sources_screen_photos_denied_msg =>
      'Vá para configurações e permita o acesso a fotos para este aplicativo.';

  @override
  String get video_sources_screen_select_camera =>
      'Toque para selecionar esta câmera';

  @override
  String get video_sources_screen_select_file =>
      'Toque para escolher um arquivo';

  @override
  String get video_sources_screen_select_live =>
      'Toque para definir a URL da transmissão ao vivo';

  @override
  String get video_sources_webcam => 'Webcam';
}
