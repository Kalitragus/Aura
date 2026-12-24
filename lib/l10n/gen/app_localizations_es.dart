// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get shellTabToday => 'Hoy';

  @override
  String get shellTabTodayTooltip =>
      'Hoy: registra un evento, registro matutino y medicamentos';

  @override
  String get shellTabDiary => 'Diario';

  @override
  String get shellTabDiaryTooltip =>
      'Diario: todos los eventos en el calendario';

  @override
  String get shellTabPatterns => 'Evolución';

  @override
  String get shellTabPatternsTooltip => 'Evolución: resumen de tus datos';

  @override
  String get shellTabMore => 'Más';

  @override
  String get shellTabMoreTooltip =>
      'Más: medicamentos, contactos, ajustes, informe';

  @override
  String get sosButtonLabel => 'SOS';

  @override
  String get sosButtonTooltip => 'SOS: pide ayuda o llama a tus contactos';

  @override
  String get firstAidPersonalTitle => 'Indicaciones personales';

  @override
  String get firstAidDoTitle => 'Qué hacer';

  @override
  String get firstAidDo1 => 'Quédate con la persona y mira la hora.';

  @override
  String get firstAidDo2 => 'Protege la cabeza con algo blando.';

  @override
  String get firstAidDo3 =>
      'Aleja los objetos duros o cortantes. Afloja lo que apriete el cuello.';

  @override
  String get firstAidDo4 =>
      'Durante las sacudidas no muevas a la persona, a menos que esté en peligro (calle, agua, fuego, escaleras).';

  @override
  String get firstAidDo5 =>
      'Solo cuando las sacudidas hayan terminado: ponla de lado (posición lateral de seguridad).';

  @override
  String get firstAidDo6 =>
      'Quédate hasta que la persona esté de nuevo despierta y orientada. Háblale con calma y comprueba si se ha herido.';

  @override
  String get firstAidDontTitle => 'Qué no hacer';

  @override
  String get firstAidDont1 => 'No intentes contener los movimientos.';

  @override
  String get firstAidDont2 =>
      'No pongas nada en la boca: ni dedos, ni objetos, ni agua ni comida. Única excepción: el medicamento de emergencia recetado por el médico, si está escrito en las indicaciones personales y sabes cómo darlo.';

  @override
  String get firstAidDont3 =>
      'No des de beber ni de comer hasta que la persona esté completamente despierta.';

  @override
  String get firstAidCall112Title => 'Cuándo llamar al 112';

  @override
  String get firstAidCall1 => 'La crisis dura más de 5 minutos.';

  @override
  String get firstAidCall2 =>
      'Una crisis sigue a otra sin que la persona se recupere entre ellas.';

  @override
  String get firstAidCall3 =>
      'La persona respira con dificultad o no se despierta después de la crisis.';

  @override
  String get firstAidCall4 =>
      'La persona se ha herido, la crisis ocurrió en el agua o la persona está embarazada.';

  @override
  String get firstAidRescuerFallback =>
      'Esta persona tiene epilepsia. Si tiene una crisis: protege la cabeza, no la sujetes, no le pongas nada en la boca; cuando terminen las sacudidas, ponla de lado. Llama al 112 si la crisis dura más de 5 minutos.';

  @override
  String get sosTitle => 'SOS';

  @override
  String get sosIntro => 'Nada se envía solo: tú eliges a quién llamar.';

  @override
  String get sosCall112 => 'Llama al 112';

  @override
  String get sosCall112Failed =>
      'No se puede abrir el teléfono. Llama al 112 desde otro teléfono.';

  @override
  String get sosRescuerHeading => 'Para quien te socorre';

  @override
  String get sosRescuerIntro =>
      'Puedes mostrar esta página a quien esté contigo.';

  @override
  String get sosNoContactsTitle => 'Ningún contacto de emergencia';

  @override
  String get sosNoContactsBody =>
      'Agrega a una persona para llamarla o avisarle con un toque.';

  @override
  String get sosAddContact => 'Agregar un contacto';

  @override
  String get sosContactsTitle => 'Tus contactos';

  @override
  String sosContactNameRelation(String name, String relation) {
    return '$name · $relation';
  }

  @override
  String get sosCallContact => 'Llamar';

  @override
  String sosCallContactSemantic(String name) {
    return 'Llamar a $name';
  }

  @override
  String sosCallContactFailed(String name) {
    return 'No se puede abrir el teléfono para $name.';
  }

  @override
  String get sosSms => 'SMS';

  @override
  String sosSmsSemantic(String name) {
    return 'Escribir un SMS a $name: lo envías tú';
  }

  @override
  String sosSmsFailed(String name) {
    return 'No se pueden abrir los mensajes para $name.';
  }

  @override
  String get sosSmsBody =>
      'Necesito ayuda. ¿Puedes llamarme o venir a donde estoy? (mensaje de Aura)';

  @override
  String get sosGeneralInstructionsTitle => 'Indicaciones generales';

  @override
  String get sosPersonalInstructionsTitle => 'Indicaciones personales';

  @override
  String get sosWriteInstructions => 'Escribe tus indicaciones';

  @override
  String checkinTitle(String step) {
    return 'Registro matutino · $step';
  }

  @override
  String checkinProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Pregunta $n de $total',
      one: 'Pregunta $n de $total',
    );
    return '$_temp0';
  }

  @override
  String get checkinStepSleep => 'Sueño';

  @override
  String get checkinQuestionSleep => '¿Cómo dormiste anoche?';

  @override
  String get checkinStepHours => 'Horas de sueño';

  @override
  String get checkinQuestionHours => '¿Cuántas horas dormiste, más o menos?';

  @override
  String get checkinStepCircumstances => 'Circunstancias';

  @override
  String get checkinQuestionCircumstances =>
      '¿Hay algo que anotar de hoy o de anoche?';

  @override
  String get checkinStepNote => 'Nota';

  @override
  String get checkinQuestionNote => '¿Quieres agregar una nota?';

  @override
  String get checkinCircumstancesHelper =>
      'Son circunstancias para comentar con el médico, no necesariamente causas. También puedes saltar.';

  @override
  String get checkinSkipHelper => 'También puedes saltar.';

  @override
  String get checkinSave => 'Guardar el registro';

  @override
  String get checkinNext => 'Siguiente';

  @override
  String get checkinBack => 'Atrás';

  @override
  String get checkinSkip => 'No sé / saltar';

  @override
  String get checkinSkipAndSave => 'Saltar y guardar';

  @override
  String get checkinSaved => 'Registro guardado.';

  @override
  String get checkinQualityTerrible => 'Pésimo';

  @override
  String get checkinQualityPoor => 'Malo';

  @override
  String get checkinQualitySoSo => 'Regular';

  @override
  String get checkinQualityGood => 'Bueno';

  @override
  String get checkinQualityExcellent => 'Excelente';

  @override
  String get checkinHoursFourOrLess => '4 o menos';

  @override
  String get checkinHoursTenOrMore => '10 o más';

  @override
  String get checkinNoteLabel => 'Nota (opcional)';

  @override
  String get checkinDictateHelper =>
      'Puedes dictar con el micrófono del teclado.';

  @override
  String get homeTitle => 'Aura · Hoy';

  @override
  String get homeSeizureButton => 'Tuve una crisis';

  @override
  String get homeAuraButton => 'Tuve un aura';

  @override
  String get homeCaptureHint =>
      'Un toque registra la hora. Los detalles puedes agregarlos después.';

  @override
  String get homeCaptureSemanticHint =>
      'Registra la hora de inmediato y abre las preguntas';

  @override
  String get homeWitnessButton => 'Estoy presenciando una crisis';

  @override
  String get homeUnreadableData =>
      'Algunos datos guardados no se pueden leer y se conservaron aparte.';

  @override
  String get homeUnreadableDismiss => 'Entendido';

  @override
  String homeDraftsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n registros por completar',
      one: '$n registro por completar',
    );
    return '$_temp0';
  }

  @override
  String get homeDraftsBody =>
      'Cuando te sientas con ganas. Incluso solo la hora ya es útil.';

  @override
  String get homeCheckinTodo => 'Registro de hoy: por hacer';

  @override
  String get homeCheckinDone => 'Registro de hoy: hecho';

  @override
  String get homeCheckinPrompt =>
      '¿Cómo pasaste la noche? Un minuto, y puedes saltar lo que no sepas.';

  @override
  String get homeCheckinStart => 'Hacer el registro';

  @override
  String get homeCheckinEdit => 'Modificar el registro';

  @override
  String homeCheckinSleep(String quality) {
    return 'Sueño: $quality';
  }

  @override
  String homeCheckinHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Horas de sueño: alrededor de $hours',
      one: 'Horas de sueño: alrededor de $hours',
    );
    return '$_temp0';
  }

  @override
  String homeCheckinFactors(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n circunstancias anotadas',
      one: '$n circunstancia anotada',
    );
    return '$_temp0';
  }

  @override
  String get homeCheckinRecorded => 'Registrado.';

  @override
  String get homeDosesTitle => 'Medicamentos de hoy';

  @override
  String get homeDosesNone =>
      'Ninguna dosis prevista hoy. Si quieres, puedes ingresar tu tratamiento y sus horarios.';

  @override
  String get homeSetTherapy => 'Ingresar el tratamiento';

  @override
  String get homeDoseSkippedNote =>
      'Anotarlo ayuda al médico a ajustar el tratamiento. Para recuperar una dosis, pregunta al médico o al farmacéutico.';

  @override
  String homeDoseNameWithDose(String medication, String dose) {
    return '$medication · $dose';
  }

  @override
  String homeDoseTimeAndName(String time, String medication) {
    return '$time  $medication';
  }

  @override
  String get homeDoseChange => 'Cambiar';

  @override
  String homeDoseChangeSemantic(String medication, String time) {
    return 'Cambiar el estado de $medication de las $time';
  }

  @override
  String get homeRecentTitle => 'Últimos eventos';

  @override
  String get homeRecentEmpty => 'Ningún evento completado.';

  @override
  String get homeOpenDiary => 'Ver todo en el Diario';

  @override
  String homeEventSeizure(String date) {
    return 'Crisis · $date';
  }

  @override
  String homeEventSeizureWitness(String date) {
    return 'Crisis (registrada por un testigo) · $date';
  }

  @override
  String homeEventAura(String date) {
    return 'Aura · $date';
  }

  @override
  String homeEventAuraWitness(String date) {
    return 'Aura (registrada por un testigo) · $date';
  }

  @override
  String get homeEventDraft => 'Borrador: toca para completar';

  @override
  String homeEventDetails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n detalles registrados',
      one: '$n detalle registrado',
    );
    return '$_temp0';
  }

  @override
  String get captureStepFreeTextTitle => 'Con tus palabras';

  @override
  String get captureStepFreeTextQuestion =>
      'Describe con tus palabras lo que recuerdas';

  @override
  String get captureStepFreeTextWitnessQuestion =>
      'Describe con tus palabras lo que viste';

  @override
  String get captureStepMoodTitle => 'Estado de ánimo';

  @override
  String get captureStepMoodQuestion => '¿Cómo te sentías antes?';

  @override
  String get captureStepMoodWitnessQuestion => '¿Cómo estaba la persona antes?';

  @override
  String get captureStepMedsTitle => 'Medicamentos';

  @override
  String get captureStepMedsQuestion =>
      'En los últimos días, ¿hubo alguna dosis tomada con retraso o no tomada?';

  @override
  String get captureStepMedsWitnessQuestion =>
      '¿Sabes si en los últimos días hubo alguna dosis tomada con retraso o no tomada?';

  @override
  String get captureStepMissedDosesTitle => 'Dosis no tomadas';

  @override
  String get captureStepMissedDosesQuestion =>
      '¿Cuántas dosis no tomadas o tomadas con retraso, más o menos?';

  @override
  String get captureStepMissedDosesWitnessQuestion =>
      '¿Sabes más o menos cuántas dosis no se tomaron o se tomaron con retraso?';

  @override
  String get captureStepContextTitle => 'Qué había antes';

  @override
  String get captureStepContextQuestion => '¿Qué había antes?';

  @override
  String get captureStepContextWitnessQuestion =>
      '¿Qué había antes, hasta donde sabes?';

  @override
  String get captureStepSensesTitle => 'Antes';

  @override
  String get captureStepSensesQuestion => '¿Sentiste algo poco antes?';

  @override
  String get captureStepSensesWitnessQuestion =>
      '¿La persona dijo haber sentido algo poco antes?';

  @override
  String get captureStepAuraTypeTitle => 'Tipo de aura';

  @override
  String get captureStepAuraTypeQuestion => '¿Qué tipo de aura percibiste?';

  @override
  String get captureStepAuraTypeWitnessQuestion =>
      '¿Qué dijo la persona que percibió?';

  @override
  String get captureStepBodyTitle => 'El cuerpo';

  @override
  String get captureStepBodyQuestion => '¿Qué hizo el cuerpo?';

  @override
  String get captureStepAwarenessTitle => 'La presencia';

  @override
  String get captureStepAwarenessQuestion =>
      '¿Estabas presente? ¿Te dabas cuenta de lo que pasaba?';

  @override
  String get captureStepAwarenessWitnessQuestion =>
      '¿La persona estaba presente? ¿Respondía?';

  @override
  String get captureStepAfterTitle => 'Después';

  @override
  String get captureStepAfterQuestion => '¿Qué pasó justo después?';

  @override
  String get captureStepAuraDurationTitle => 'Duración';

  @override
  String get captureStepAuraDurationQuestion =>
      '¿Cuánto duró, aproximadamente?';

  @override
  String get captureStepConfusionTitle => 'Confusión';

  @override
  String get captureStepConfusionQuestion =>
      '¿Te sentías con confusión o poco presente?';

  @override
  String get captureStepConfusionWitnessQuestion =>
      '¿La persona estaba confundida o poco presente?';

  @override
  String captureProgress(int n, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'Pregunta $n de $total',
      one: 'Pregunta $n de $total',
    );
    return '$_temp0';
  }

  @override
  String get captureFinalSummarySemantic => 'Resumen final';

  @override
  String get captureReviewTitle => 'Propuesta';

  @override
  String get captureAuraReviewTitle => 'Resumen';

  @override
  String get captureSeeProposal => 'Ver propuesta';

  @override
  String get captureSeeSummary => 'Ver resumen';

  @override
  String get captureNext => 'Siguiente';

  @override
  String get captureBack => 'Atrás';

  @override
  String get captureSkip => 'No recuerdo / saltar';

  @override
  String captureRegisteredAt(String time) {
    return 'Registrada a las $time';
  }

  @override
  String get captureAlreadySaved =>
      'Ya está guardada. Puedes cerrar cuando quieras.';

  @override
  String get captureChangeTime => '¿Fue antes? Cambia la hora';

  @override
  String captureAnswerQuestions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Responder $count preguntas',
      one: 'Responder $count pregunta',
    );
    return '$_temp0';
  }

  @override
  String get captureEnoughNow => 'Es suficiente';

  @override
  String get capturePauseTitle => 'Por ahora es suficiente';

  @override
  String get capturePauseBody =>
      'Si recuerdas algo más, escríbelo ahora. Si sientes cansancio, descansa: todo está guardado.';

  @override
  String get captureWriteNow => 'Escribe unas palabras ahora';

  @override
  String get captureMoreQuestions => 'Continuar con más preguntas';

  @override
  String get captureMoreAnswers => 'Más respuestas';

  @override
  String get captureWhenTitle => '¿Cuándo pasó?';

  @override
  String captureMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hace $count minutos',
      one: 'Hace $count minuto',
    );
    return '$_temp0';
  }

  @override
  String get captureHourAgo => 'Hace una hora';

  @override
  String get captureChooseDateTime => 'Elegir día y hora';

  @override
  String get captureSavedMessage => 'Registro guardado';

  @override
  String get captureNoteLabel => 'Lo que recuerdas';

  @override
  String get captureWitnessNoteLabel => 'Lo que viste';

  @override
  String get captureNoteHint =>
      'Ej. \"sentí un olor extraño, luego no recuerdo\"';

  @override
  String get captureWitnessNoteHint =>
      'Ej. \"se cayó, se puso rígido, luego sacudidas en los brazos\"';

  @override
  String get captureDictateHelper =>
      'Puedes dictar con el micrófono del teclado.';

  @override
  String get captureSuggestionsTitle => '¿Reconoces algo de esto?';

  @override
  String get captureSuggestionsBody =>
      'Sugerencias a partir del texto: toca para agregarlas. No se seleccionan solas.';

  @override
  String captureSuggestedBy(String words) {
    return 'Sugerido por las palabras \"$words\"';
  }

  @override
  String captureContextSuggestedBy(String words) {
    return 'Circunstancia sugerida por las palabras \"$words\"';
  }

  @override
  String get captureNarrativeCopied => 'Relato copiado en tus palabras.';

  @override
  String get captureNotEnoughDetails =>
      'No hay suficientes detalles para proponer una categoría. De todos modos puedes guardar el evento y completarlo más tarde.';

  @override
  String get captureProposedCategory => 'Categoría propuesta (por confirmar)';

  @override
  String captureConfidence(String level) {
    return 'Nivel de confianza: $level';
  }

  @override
  String get captureToClarify => 'Por aclarar con el médico';

  @override
  String get captureAlternatives => 'Otras lecturas posibles';

  @override
  String get captureSaveEvent => 'Guardar evento';

  @override
  String get captureDeleteSeizure => 'Eliminar esta crisis';

  @override
  String get captureAuraBanner =>
      'Aura registrada como episodio independiente. Háblalo con el médico si se repite o cambia.';

  @override
  String get captureAuraSummaryTitle => 'Resumen del aura';

  @override
  String get captureAuraMood => 'Ánimo';

  @override
  String get captureAuraMeds => 'Medicamentos';

  @override
  String get captureAuraMissedDoses => 'Dosis no tomadas';

  @override
  String get captureAuraType => 'Tipo de aura';

  @override
  String get captureAuraDuration => 'Duración';

  @override
  String get captureAuraConfusion => 'Confusión';

  @override
  String get captureAuraNoDetails =>
      'No seleccionaste detalles. Puedes guardarla de todos modos y completarla más tarde.';

  @override
  String get captureSaveAura => 'Guardar aura';

  @override
  String get captureDeleteAura => 'Eliminar esta aura';

  @override
  String get captureNarrativeTitle => 'El relato';

  @override
  String get captureNarrativeBody =>
      'Compuesto a partir de las respuestas dadas, sin interpretarlas.';

  @override
  String get captureNarrativeCopy => 'Copiar en tus palabras para corregirlo';

  @override
  String get captureNarrativeAlreadyCopied => 'Ya copiado en tus palabras';

  @override
  String get captureRecordedByWitness => 'Registrado por un testigo';

  @override
  String captureTimedDuration(String duration) {
    return 'Duración cronometrada: $duration';
  }

  @override
  String get captureSeenTitle => 'Lo que se vio';

  @override
  String get captureDescribedTitle => 'Lo que describiste';

  @override
  String get captureNothingSelected => 'Nada seleccionado.';

  @override
  String get captureWitnessWords => 'Palabras del testigo';

  @override
  String get captureYourWords => 'Tus palabras';

  @override
  String get captureContextTitle =>
      'Circunstancias previas (no necesariamente causas)';

  @override
  String get captureBackToEdit => 'Volver a modificar';

  @override
  String get captureHelperFreeText =>
      'Escribe o dicta lo que recuerdes, aunque sea en fragmentos. Si no recuerdas, puedes preguntarle a quien estaba contigo, o saltar: te guío con preguntas.';

  @override
  String get captureHelperFreeTextWitness =>
      'Escribe o dicta lo que viste, en el orden en que pasó. Si prefieres, salta: te guío con preguntas.';

  @override
  String get captureHelperContext =>
      'Son circunstancias para comentar con el médico, no necesariamente causas.';

  @override
  String get captureHelperMeds =>
      'Sirve como contexto para el médico, no como prueba de la causa.';

  @override
  String get captureHelperMissedDoses =>
      'No recuperes dosis sin indicación del médico o del farmacéutico.';

  @override
  String get captureHelperWitnessHearsay =>
      'Solo si la persona te lo dijo o si lo notaste. Si no, salta: podrá agregarlo ella después.';

  @override
  String get captureHelperWitness =>
      'Toca lo que viste. Si no lo sabes, salta.';

  @override
  String get captureHelperSelf =>
      'Toca todo lo que reconozcas. También puedes saltar.';

  @override
  String captureDurationSeconds(int s) {
    String _temp0 = intl.Intl.pluralLogic(
      s,
      locale: localeName,
      other: '$s s',
      one: '$s s',
    );
    return '$_temp0';
  }

  @override
  String captureDurationMinutesSeconds(int m, int s) {
    String _temp0 = intl.Intl.pluralLogic(
      m,
      locale: localeName,
      other: '$m min $s s',
      one: '$m min $s s',
    );
    return '$_temp0';
  }

  @override
  String get witnessTitle => 'Estoy presenciando una crisis';

  @override
  String get witnessOverThreshold =>
      'Han pasado más de 5 minutos. Llama al 112 ahora.';

  @override
  String get witnessStartedEarlier => 'Empezó antes: +30 segundos';

  @override
  String get witnessStop => 'La crisis terminó: detener';

  @override
  String get witnessExitTitle => '¿Quieres salir?';

  @override
  String get witnessExitBody =>
      'El cronómetro sigue en marcha. Puedes detenerlo y registrar la crisis, o salir sin registrar nada.';

  @override
  String get witnessExitContinue => 'Continuar';

  @override
  String get witnessExitDiscard => 'Salir sin registrar';

  @override
  String get witnessExitStop => 'Detener y registrar';

  @override
  String get witnessDuration => 'Duración';

  @override
  String witnessDurationSemantic(String duration) {
    return 'Duración: $duration';
  }

  @override
  String get witnessOverFiveMinutes => 'Más de 5 minutos';

  @override
  String get witnessTimerStarted =>
      'El cronómetro empezó cuando abriste esta página.';

  @override
  String get witnessCall112 => 'Llama al 112';

  @override
  String get witnessCall112Failed =>
      'No se puede abrir el teléfono. Llama al 112 desde otro teléfono.';

  @override
  String witnessCallContact(String name) {
    return 'Llamar a $name';
  }

  @override
  String witnessCallContactRelation(String name, String relation) {
    return 'Llamar a $name ($relation)';
  }

  @override
  String witnessCallContactFailed(String name) {
    return 'No se puede abrir el teléfono para $name. Llama desde otro teléfono.';
  }

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonOk => 'OK';

  @override
  String commonMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months meses',
      one: '$months mes',
    );
    return '$_temp0';
  }

  @override
  String get commonDeleteEventTitle => '¿Eliminar este evento?';

  @override
  String get commonDeleteEventMessage =>
      'El evento se quitará del diario y del informe. Esta acción no se puede deshacer.';

  @override
  String get commonMachineTranslationWarning =>
      'Traducción automática, aún no revisada por una persona nativa. En caso de duda, prevalece la versión italiana.';

  @override
  String get calendarTitle => 'Diario';

  @override
  String get calendarGoToday => 'Ir a hoy';

  @override
  String get calendarOpenReport => 'Lista e informe PDF para el médico';

  @override
  String get calendarMonthFormat => 'Mes';

  @override
  String get calendarNoEventsDay => 'Ningún episodio registrado en este día.';

  @override
  String get calendarLegendSeizure => 'Crisis';

  @override
  String get calendarLegendAura => 'Aura';

  @override
  String get calendarLegendCheckIn => 'Registro hecho';

  @override
  String calendarDayHeader(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$date: $count episodios.',
      one: '$date: un episodio.',
      zero: '$date: ningún episodio.',
    );
    return '$_temp0';
  }

  @override
  String get calendarCheckInTitle => 'Registro del día';

  @override
  String get calendarCheckInNoDetails => 'Hecho, sin detalles.';

  @override
  String get calendarSleepQuality0 => 'Sueño: pésimo.';

  @override
  String get calendarSleepQuality1 => 'Sueño: malo.';

  @override
  String get calendarSleepQuality2 => 'Sueño: regular.';

  @override
  String get calendarSleepQuality3 => 'Sueño: bueno.';

  @override
  String get calendarSleepQuality4 => 'Sueño: excelente.';

  @override
  String calendarSleepHours(String hours) {
    return 'Horas de sueño: $hours.';
  }

  @override
  String calendarFactors(String factors) {
    return 'Factores: $factors.';
  }

  @override
  String calendarNote(String note) {
    return 'Nota: $note';
  }

  @override
  String get calendarAuraDraft => 'Aura por completar.';

  @override
  String get calendarAuraRecorded => 'Aura registrada.';

  @override
  String calendarProposal(String label) {
    return 'Propuesta por confirmar con el médico: $label.';
  }

  @override
  String get calendarSeizureDraft => 'Crisis por completar.';

  @override
  String get calendarRecordedBySelf => 'Registrado por ti.';

  @override
  String calendarSeizureAt(String time) {
    return 'Crisis a las $time';
  }

  @override
  String calendarAuraAt(String time) {
    return 'Aura a las $time';
  }

  @override
  String get calendarDeleteEpisode => 'Eliminar este episodio';

  @override
  String get patternsTitle => 'Evolución';

  @override
  String get patternsPeriodLabel => 'Período mostrado';

  @override
  String get patternsEmptyTitle => 'Todavía hacen falta algunos registros';

  @override
  String get patternsEmptyBody =>
      'Para mostrar una evolución hacen falta más episodios y algunos registros matutinos en este período. Sigue usando el diario cuando te sientas con ganas: cada dato ayuda en la conversación con el médico.';

  @override
  String patternsSoFar(int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'Crisis: $seizures.',
      one: 'Crisis: $seizures.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'Auras: $auras.',
      one: 'Auras: $auras.',
    );
    return 'Hasta ahora en el período. $_temp0 $_temp1';
  }

  @override
  String get patternsChartMonthTitle => 'Crisis y auras por mes';

  @override
  String get patternsChartMonthSummary => 'Crisis y auras por mes.';

  @override
  String get patternsChartDayPartTitle => 'Franja horaria';

  @override
  String get patternsChartDayPartSummary => 'Episodios por franja horaria.';

  @override
  String get patternsChartWeekdayTitle => 'Día de la semana';

  @override
  String get patternsChartWeekdaySummary => 'Episodios por día de la semana.';

  @override
  String patternsChartItem(String label, int seizures, int auras) {
    String _temp0 = intl.Intl.pluralLogic(
      seizures,
      locale: localeName,
      other: 'Crisis: $seizures.',
      one: 'Crisis: $seizures.',
    );
    String _temp1 = intl.Intl.pluralLogic(
      auras,
      locale: localeName,
      other: 'Auras: $auras.',
      one: 'Auras: $auras.',
    );
    return '$label. $_temp0 $_temp1';
  }

  @override
  String get patternsLegendSeizures => 'Crisis (barra llena)';

  @override
  String get patternsLegendAuras => 'Auras (barra a rayas)';

  @override
  String get patternsFactorsTitle =>
      'Factores del registro matutino en los días con episodios';

  @override
  String get patternsTherapyTitle => 'Tratamiento';

  @override
  String get patternsStatSeizures => 'Crisis';

  @override
  String patternsStatSeizuresSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Crisis en el período: $count.',
      one: 'Crisis en el período: $count.',
    );
    return '$_temp0';
  }

  @override
  String get patternsStatAuras => 'Auras';

  @override
  String patternsStatAurasSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auras en el período: $count.',
      one: 'Auras en el período: $count.',
    );
    return '$_temp0';
  }

  @override
  String get patternsMedianLabel =>
      'Intervalo mediano entre crisis (auras excluidas)';

  @override
  String get patternsMedianNone =>
      'Intervalo mediano entre crisis: no se puede calcular, se necesitan al menos dos crisis.';

  @override
  String patternsMedianSemantics(String interval) {
    return 'Intervalo mediano entre crisis, auras excluidas: $interval.';
  }

  @override
  String get medsTitle => 'Medicamentos';

  @override
  String get medsAdd => 'Agregar medicamento';

  @override
  String get medsIntro =>
      'Esta lista sirve para los recordatorios y para el informe. No cambies las dosis ni los horarios del tratamiento sin haberlo hablado con el médico.';

  @override
  String get medsTherapyHeader => 'Tratamiento';

  @override
  String get medsEmpty =>
      'Ningún medicamento ingresado. Toca \"Agregar medicamento\" para empezar.';

  @override
  String medsHistoryHeader(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Últimos $days días',
      one: 'Último día',
    );
    return '$_temp0';
  }

  @override
  String get medsHistoryIntro =>
      'Toca un día para ver o corregir las tomas. Anotar también las dosis no tomadas ayuda al médico a ajustar el tratamiento.';

  @override
  String get medsNoLogs => 'Todavía no hay tomas registradas.';

  @override
  String medsDose(String dose) {
    return 'Dosis: $dose';
  }

  @override
  String get medsNoTimes => 'Ningún horario definido.';

  @override
  String medsTimes(String times) {
    return 'Horarios: $times';
  }

  @override
  String get medsStatusActive => 'En tratamiento';

  @override
  String get medsStatusSuspended => 'Suspendido';

  @override
  String medsEditTooltip(String name) {
    return 'Modificar $name';
  }

  @override
  String medsDeleteTooltip(String name) {
    return 'Eliminar $name';
  }

  @override
  String medsDeleteTitle(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get medsDeleteMessage =>
      'El medicamento sale del tratamiento y de los recordatorios. Las tomas ya registradas quedan en el historial, con su nombre. Si solo quieres interrumpirlo por un tiempo, apaga \"Activo\".';

  @override
  String get medsSwitchActive => 'Activo';

  @override
  String get medsActiveSubtitle =>
      'Recibe los recordatorios y aparece en las dosis de hoy.';

  @override
  String get medsSuspendedSubtitle =>
      'Sin recordatorios hasta que lo reactives.';

  @override
  String medsSummaryTaken(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tomadas: $count.',
      one: 'Tomadas: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Con retraso: $count.',
      one: 'Con retraso: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummarySkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No tomadas: $count.',
      one: 'No tomadas: $count.',
    );
    return '$_temp0';
  }

  @override
  String medsSummaryOpen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Por indicar: $count.',
      one: 'Por indicar: $count.',
    );
    return '$_temp0';
  }

  @override
  String get medsToday => 'Hoy';

  @override
  String medsDoseLine(String time, String name) {
    return '$time, $name';
  }

  @override
  String medsDoseSheetTitle(String name, String time) {
    return '$name, $time';
  }

  @override
  String get medsDoseScheduled => 'Programada';

  @override
  String get medsDoseNotIndicated => 'Aún no indicada';

  @override
  String get medsTimePickerHelp => 'Hora de la dosis';

  @override
  String get medsNameRequired => 'Escribe el nombre del medicamento';

  @override
  String get medsNew => 'Nuevo medicamento';

  @override
  String get medsEdit => 'Modificar medicamento';

  @override
  String get medsNameLabel => 'Nombre del medicamento';

  @override
  String get medsDoseLabel => 'Dosis (como la escribes tú)';

  @override
  String get medsDoseHint => 'Ej. 500 mg, 1 comprimido';

  @override
  String get medsTimesHeader => 'Horarios';

  @override
  String get medsNoTimesEditor =>
      'Ningún horario. Sin horarios no llegan recordatorios.';

  @override
  String medsChangeTime(String time) {
    return 'Cambiar horario $time';
  }

  @override
  String medsRemoveTime(String time) {
    return 'Quitar horario $time';
  }

  @override
  String get medsAddTime => 'Agregar horario';

  @override
  String get medsActiveNow => 'En tratamiento ahora';

  @override
  String get medsActiveNowSubtitle => 'Apaga para marcarlo como suspendido.';

  @override
  String get contactsTitle => 'Contactos y SOS';

  @override
  String get contactsOpenSos => 'Abrir la pantalla SOS';

  @override
  String get contactsCallsNote =>
      'Las llamadas y los mensajes salen solo cuando tú los tocas: la aplicación no avisa a nadie por sí sola.';

  @override
  String get contactsHeader => 'Contactos de emergencia';

  @override
  String get contactsEmpty =>
      'Ningún contacto. Agrega a una persona para llamarla en caso de necesidad.';

  @override
  String get contactsAdd => 'Agregar contacto';

  @override
  String contactsCall(String name) {
    return 'Llamar a $name';
  }

  @override
  String get contactsCallFailed =>
      'No se pudo iniciar la llamada. Revisa el número.';

  @override
  String contactsEditTooltip(String name) {
    return 'Modificar $name';
  }

  @override
  String contactsDeleteTooltip(String name) {
    return 'Eliminar $name';
  }

  @override
  String contactsDeleteTitle(String name) {
    return '¿Eliminar $name?';
  }

  @override
  String get contactsDeleteMessage =>
      'El contacto ya no aparecerá en la pantalla SOS.';

  @override
  String get contactsNew => 'Nuevo contacto';

  @override
  String get contactsEdit => 'Modificar contacto';

  @override
  String get contactsNameLabel => 'Nombre';

  @override
  String get contactsPhoneLabel => 'Teléfono';

  @override
  String get contactsRelationLabel => 'Relación (opcional)';

  @override
  String get contactsRelationHint => 'Ej. hermana, colega, vecino';

  @override
  String get contactsNameRequired => 'Escribe un nombre';

  @override
  String get contactsPhoneRequired => 'Escribe un número de teléfono';

  @override
  String get contactsInstructionsHeader =>
      'Instrucciones para quien me socorre';

  @override
  String get contactsInstructionsIntro =>
      'Aparecen en la pantalla SOS y cuando un testigo usa la aplicación. Escribe solo lo que hayas acordado con tu médico.';

  @override
  String get contactsInstructionsHint =>
      'Ej.: tengo un tratamiento de emergencia recetado y dónde está; a quién avisar; qué me ayuda cuando me recupero.';

  @override
  String get contactsInstructionsSaved => 'Instrucciones guardadas.';

  @override
  String get contactsInstructionsSave => 'Guardar instrucciones';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsThemeSystem => 'Como el teléfono';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsHighContrast => 'Alto contraste';

  @override
  String get settingsHighContrastSubtitle =>
      'Colores más nítidos, bordes más visibles.';

  @override
  String settingsTextSize(String percent) {
    return 'Tamaño del texto: $percent';
  }

  @override
  String get settingsPreview => 'Vista previa';

  @override
  String get settingsPreviewQuestion => '¿Cómo te sientes ahora?';

  @override
  String get settingsPreviewSkip => 'Siempre puedes responder \"No recuerdo\".';

  @override
  String get settingsReminders => 'Recordatorios';

  @override
  String get settingsRemindersIntro =>
      'Notificaciones solo en el teléfono. El texto es neutro: no aparecen nombres de medicamentos ni la palabra \"crisis\".';

  @override
  String get settingsNotificationsDenied =>
      'Las notificaciones no están permitidas para Aura. Puedes activarlas en los ajustes del teléfono y luego volver a intentarlo aquí.';

  @override
  String get settingsMorningCheckIn => 'Registro matutino';

  @override
  String get settingsMorningCheckInSubtitle =>
      'Un recordatorio para decir cómo pasaste la noche.';

  @override
  String get settingsCheckInTime => 'Hora del registro';

  @override
  String get settingsMedReminders => 'Recordatorios de medicamentos';

  @override
  String get settingsMedRemindersSubtitle =>
      'En los horarios ingresados en Medicamentos, para los medicamentos en tratamiento.';

  @override
  String get settingsPrivacy => 'Privacidad';

  @override
  String get settingsPrivacyLocal =>
      'El diario, los medicamentos, los registros matutinos y los contactos quedan solo en este teléfono, guardados de forma cifrada.';

  @override
  String get settingsPrivacyOffline =>
      'La aplicación no usa internet: no tiene servidores, cuentas ni estadísticas de uso, y no envía tus datos a nadie.';

  @override
  String get settingsPrivacySos =>
      'El botón SOS llama a tus contactos o les prepara un mensaje solo cuando tú lo tocas. Ningún envío automático.';

  @override
  String get settingsPrivacyPdf =>
      'El PDF para el médico lo compartes tú, cuando y con quien quieras. Una vez compartido ya no está cifrado: quien lo recibe puede leerlo.';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsAppLanguage => 'Idioma de la aplicación';

  @override
  String get settingsReportLanguage => 'Idioma del informe para el médico';

  @override
  String get moreTitle => 'Más';

  @override
  String get moreMeds => 'Medicamentos';

  @override
  String get moreMedsSubtitle => 'Tratamiento, horarios y tomas';

  @override
  String get moreContacts => 'Contactos y SOS';

  @override
  String get moreContactsSubtitle =>
      'A quién llamar e instrucciones para quien te socorre';

  @override
  String get moreReport => 'Informe para el médico';

  @override
  String get moreReportSubtitle => 'Lista de eventos y PDF para compartir';

  @override
  String get moreSettings => 'Ajustes';

  @override
  String get moreSettingsSubtitle => 'Tema, texto, recordatorios, privacidad';

  @override
  String get reportTitle => 'Informe para el médico';

  @override
  String get reportExportTooltip => 'Exportar PDF para el médico';

  @override
  String get reportNothingToExport => 'Nada que exportar en este período.';

  @override
  String get reportPdfFailed => 'No se pudo crear el PDF. Inténtalo de nuevo.';

  @override
  String get reportPeriodLabel => 'Período del informe';

  @override
  String get reportPeriodAll => 'Todo';

  @override
  String get reportPdfLanguage => 'Idioma del PDF para el médico';

  @override
  String get reportCreatePdf => 'Crear el PDF para el médico';

  @override
  String get reportNoEvents => 'Ningún evento registrado en este período.';

  @override
  String get reportCareTitle => 'Tratamiento y tomas';

  @override
  String get reportNoMeds =>
      'Ningún medicamento ingresado. Puedes agregarlos desde Más, Medicamentos.';

  @override
  String reportDose(String dose) {
    return 'Dosis: $dose';
  }

  @override
  String reportTimes(String times) {
    return 'Horarios: $times';
  }

  @override
  String get reportMedActive => 'En tratamiento.';

  @override
  String get reportMedSuspended => 'Suspendido.';

  @override
  String get reportPatternsTitle => 'Evolución';

  @override
  String get reportPatternsNotEnough =>
      'Datos aún insuficientes para describir una evolución en este período.';

  @override
  String get reportDraft => 'Borrador por completar';

  @override
  String get reportInsufficient => 'Detalles insuficientes';

  @override
  String get reportFieldSeparator => ': ';

  @override
  String get reportFieldReporter => 'Registrado por';

  @override
  String get reportReporterWitness => 'un testigo';

  @override
  String get reportReporterSelf => 'la propia persona';

  @override
  String get reportFieldContext => 'Factores de contexto';

  @override
  String get reportFieldMood => 'Estado de ánimo';

  @override
  String get reportFieldMeds => 'Medicamentos';

  @override
  String get reportFieldMissedDoses => 'Dosis no tomadas';

  @override
  String get reportFieldDuration => 'Duración';

  @override
  String get reportFieldConfusion => 'Confusión';

  @override
  String get reportFieldSymptoms => 'Síntomas';

  @override
  String get reportFieldNote => 'Nota';

  @override
  String get reportDeleteEvent => 'Eliminar este evento';

  @override
  String get reportStatEvents => 'Eventos en el período';

  @override
  String get reportStatThisMonth => 'Este mes';

  @override
  String get reportStatDrafts => 'Por completar';

  @override
  String reportStatSemantics(String label, String value) {
    return '$label: $value';
  }
}
