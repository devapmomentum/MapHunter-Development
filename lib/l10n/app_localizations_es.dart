// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get languageChanged => 'Idioma cambiado a EspaÃ±ol';

  @override
  String get loginTitle => 'INICIA TU AVENTURA';

  @override
  String get emailLabel => 'EMAIL';

  @override
  String get passwordLabel => 'CONTRASEÃ‘A';

  @override
  String get forgotPassword => 'Â¿Â¿Olvidaste tu contraseÃ±a?';

  @override
  String get loginButton => 'INICIAR SESIÃ“N';

  @override
  String get level => 'Nivel';

  @override
  String get progress => 'Progreso';

  @override
  String get raceStart => 'Â¡Â¡La carrera comienza! ðŸƒðŸ’¨';

  @override
  String get raceFinish => 'Â¡Â¡META ALCANZADA! ðŸŽ‰';

  @override
  String get raceLeader => 'Â¡Vas LÃDER! ðŸ†';

  @override
  String get raceClose => 'Â¡Te estÃ¡s acercando!';

  @override
  String raceProgress(String current, String total) {
    return 'Pista $current de $total. Â¡Sigue asÃ­! ðŸš€';
  }

  @override
  String get objective => 'OBJETIVO';

  @override
  String get findLocation => 'Encuentra la ubicaciÃ³n...';

  @override
  String get searchingGps =>
      'Buscando seÃ±al GPS... Esto puede tardar unos segundos dependiendo de tu ubicaciÃ³n.';

  @override
  String get scanNow => 'ESCANEAR AHORA';

  @override
  String get loadingPhrases =>
      'Calibrando brÃºjula...,Descifrando mapas antiguos...,Escondiendo tesoros...,Convocando a los espÃ­ritus...,Afilando espadas...';

  @override
  String get treasureHunt => 'BÃºsqueda del tesoro â˜˜ï¸';

  @override
  String get emailHint => 'Ingresa tu email';

  @override
  String get emailInvalid => 'Email invÃ¡lido';

  @override
  String get passwordHint => 'Ingresa tu contraseÃ±a';

  @override
  String get passwordTooShort => 'MÃ­nimo 6 caracteres';

  @override
  String get tutorialWelcomeTitle => 'Â¡BIENVENIDO AGENTE!';

  @override
  String get tutorialWelcomeDesc =>
      'EstÃ¡s dentro del Protocolo Asthoria. Tu objetivo: recolectar los TrÃ©boles Dorados antes que tus rivales.';

  @override
  String get tutorialBaseTitle => 'ESTA ES TU BASE';

  @override
  String get tutorialBaseDesc =>
      'AquÃ­ verÃ¡s tu progreso, vidas y el acceso a todas las secciones del sistema: Pistas, Inventario y Ranking.';

  @override
  String get tutorialCluesTitle => 'RUIDO EN EL MAPA';

  @override
  String get tutorialCluesDesc =>
      'Cada punto el mapa es una pista. Algunas son online (hackeo directo) y otras fÃ­sicas (debes buscar el QR real).';

  @override
  String get tutorialRaceTitle => 'LA CARRERA';

  @override
  String get tutorialRaceDesc =>
      'Observa la pista superior: muestra en tiempo real tu posiciÃ³n respecto a los demÃ¡s jugadores. Â¡No te dejes alcanzar!';

  @override
  String get tutorialShopTitle => 'MERCADO DE PODERES';

  @override
  String get tutorialShopDesc =>
      'Usa tus monedas para comprar ventajas tÃ¡cticas. Los Escudos bloquean ataques y los Sabotajes frenan a otros.';

  @override
  String get tutorialArsenalTitle => 'TU ARSENAL';

  @override
  String get tutorialArsenalDesc =>
      'Desde aquÃ­ puedes activar tus poderes. Toca un Ã­tem para usarlo en el momento justo del juego.';

  @override
  String get tutorialHackTitle => 'SISTEMA DE HACKEO';

  @override
  String get tutorialHackDesc =>
      'Cada pista es una misiÃ³n diferente. ResuÃ©lvelo rÃ¡pido para obtener el TrÃ©bol Dorado de esta zona.';

  @override
  String get tutorialDangerTitle => 'ZONA DE PELIGRO';

  @override
  String get tutorialDangerDesc =>
      'Si fallas o el tiempo se acaba, perderÃ¡s una vida. Al llegar a 0 vidas, quedarÃ¡s fuera de la pista temporalmente.';

  @override
  String get tutorialRankingTitle => 'TABLA DE LÃDERES';

  @override
  String get tutorialRankingDesc =>
      'AquÃ­ verÃ¡s quiÃ©n domina la ciudad. El XP acumulado determina tu nivel y prestigio como Agente.';

  @override
  String get tutorialScenariosTitle => 'PANTALLA DE ESCENARIOS';

  @override
  String get tutorialScenariosDesc =>
      'AquÃ­ aparecen todos los eventos disponibles. Selecciona uno para entrar a la carrera.';

  @override
  String get tutorialEventStatusTitle => 'ESTADO DEL EVENTO';

  @override
  String get tutorialEventStatusDesc =>
      'Los eventos pueden estar ACTIVOS (puedes jugar ya), PENDIENTES (aÃºn no comienzan) o COMPLETADOS (ya finalizaron).';

  @override
  String get tutorialGeoTitle => 'GEOLOCALIZACIÃ“N';

  @override
  String get tutorialGeoDesc =>
      'Algunos eventos requieren que estÃ©s cerca del lugar fÃ­sico para poder entrar. Si aparece \'Fuera de Rango\', acÃ©rcate al punto de inicio.';

  @override
  String get tutorialFrozenTitle => 'CONGELADO/DESCONGELADO';

  @override
  String get tutorialFrozenDesc =>
      'Si un evento aparece congelado (con icono de candado), significa que aÃºn no cumples los requisitos para entrar (puede ser por distancia, cupo lleno, o que aÃºn no inicia).';

  @override
  String get tutorialModeTitle => 'SELECCIÃ“N DE MODO';

  @override
  String get tutorialModeDesc =>
      'MapHunter tiene dos modos de juego: PRESENCIAL (debes estar en el lugar fÃ­sico) y ONLINE (juega desde cualquier parte).';

  @override
  String get tutorialPresentialTitle => 'MODO PRESENCIAL';

  @override
  String get tutorialPresentialDesc =>
      'Este modo requiere que estÃ©s fÃ­sicamente en los lugares de las pistas. Usa tu GPS para navegar y encontrar los cÃ³digos QR reales.';

  @override
  String get tutorialOnlineTitle => 'MODO ONLINE';

  @override
  String get tutorialOnlineDesc =>
      'Juega desde tu casa. Todas las misiones son digitales y no requieren moverte. Perfecto para practicar o competir a distancia.';

  @override
  String get tutorialHotColdTitle => 'SISTEMA FRÃO/CALIENTE';

  @override
  String get tutorialHotColdDesc =>
      'En modo presencial, tu pantalla te dirÃ¡ quÃ© tan cerca estÃ¡s del cÃ³digo QR. Sigue las indicaciones de temperatura para encontrarlo.';

  @override
  String get tutorialNavigationTitle => 'NAVEGANDO AL OBJETIVO';

  @override
  String get tutorialNavigationDesc =>
      'CONGELADO significa muy lejos (500m+), FRÃO (200m+), TIBIO (50m+), CALIENTE (10m+). Cuando veas \'Â¡AQUÃ ESTÃ!\' significa que llegaste.';

  @override
  String get tutorialInZoneTitle => 'EN LA ZONA';

  @override
  String get tutorialInZoneDesc =>
      'Cuando estÃ©s a menos de 20 metros, aparecerÃ¡ el botÃ³n \'ESCANEAR AHORA\'. Busca el cÃ³digo QR fÃ­sico y escanÃ©alo para desbloquear el evento.';

  @override
  String get tutorialClueScannerTitle => 'ESCANEANDO PISTAS';

  @override
  String get tutorialClueScannerDesc =>
      'Ya estÃ¡s en el juego. Cada punto del mapa es una pista que debes completar. Navega hacia ella usando el sistema frÃ­o/caliente.';

  @override
  String get tutorialLlegasteTitle => 'LLEGASTE A LA ZONA';

  @override
  String get tutorialLlegasteDesc =>
      'Cuando estÃ©s cerca (menos de 35m), aparecerÃ¡ el botÃ³n \'ESCANEAR CÃ“DIGO\'. Busca el QR fÃ­sico y escanÃ©alo para desbloquear el misiÃ³n.';

  @override
  String get tutorialChallengeTitle => 'COMPLETA EL DESAFÃO';

  @override
  String get tutorialChallengeDesc =>
      'DespuÃ©s de escanear, resolverÃ¡s una misiÃ³n. Â¡Si la completas, ganas el TrÃ©bol Dorado de esa pista! Â¡Cuidado con tus vidasÃ­!';

  @override
  String get tutorialSpectatorTitle => 'ESTÃS OBSERVANDO';

  @override
  String get tutorialSpectatorDesc =>
      'En el modo espectador puedes seguir la carrera de otros jugadores en tiempo real. Â¡Elige a tu favorito!';

  @override
  String get tutorialBettingTitle => 'POTE DE APUESTAS';

  @override
  String get tutorialBettingDesc =>
      'Puedes apostar trÃ©boles a tu jugador favorito. Si Ã©l gana, tÃº tambiÃ©n ganas. Â¡Mira cÃ³mo sube el premio total!';

  @override
  String get tutorialSabotageTitle => 'SABOTAJE TÃCTICO';

  @override
  String get tutorialSabotageDesc =>
      'Desde la tienda de espectador puedes comprar poderes para frenar a los jugadores que no quieres que ganen. Â¡TÃº controlas el caos!';

  @override
  String get tutorialPodioTitle => 'EL PODIO';

  @override
  String get tutorialPodioDesc =>
      'Sigue el ranking en tiempo real. Los tres primeros lugares recibirÃ¡n los mayores premios del evento.';

  @override
  String get minigameSuccess => 'Â¡MisiÃ³n completada!';

  @override
  String get minijuego => 'MISIÃ“N';

  @override
  String get minigameFailure => 'Â¡FALLASTE!';

  @override
  String get minigameTimeUp => 'Â¡Se acabÃ³ el tiempo!';

  @override
  String get minigameNoLives =>
      'Te has quedado sin vidas. No puedes continuar.';

  @override
  String get retry => 'REINTENTAR';

  @override
  String get exit => 'SALIR';

  @override
  String get shop => 'TIENDA';

  @override
  String get back => 'ATRÃS';

  @override
  String get next => 'SIGUIENTE';

  @override
  String get readyToPlay => 'Â¡LISTO PARA JUGAR!';

  @override
  String get skipTutorial => 'OMITIR TUTORIAL';

  @override
  String get identityConfirmed => 'IDENTIDAD CONFIRMADA';

  @override
  String get pistas => 'PISTAS';

  @override
  String get items => 'ITEMS';

  @override
  String get rank => 'RANK';

  @override
  String get racePosition => 'POSICIÃ“N EN CARRERA';

  @override
  String get active => 'ACTIVO';

  @override
  String get pending => 'Pendiente';

  @override
  String get completed => 'Completada';

  @override
  String get congelado => 'CONGELADO';

  @override
  String get frozenEffectTitle => 'Â¡CONGELADO!';

  @override
  String get frio => 'FRÃO';

  @override
  String get tibio => 'TIBIO';

  @override
  String get caliente => 'CALIENTE';

  @override
  String get aquiEsta => 'Â¡AQUÃ ESTÃ!';

  @override
  String get presencial => 'PRESENCIAL';

  @override
  String get online => 'ONLINE';

  @override
  String get actual => 'ACTUAL';

  @override
  String get escanearAhora => 'ESCANEAR AHORA';

  @override
  String get escanearCodigo => 'ESCANEAR CÃ“DIGO';

  @override
  String get vigilanciaActiva => 'VIGILANCIA ACTIVA';

  @override
  String get poteTotal => 'POTE TOTAL';

  @override
  String get apostarAhora => 'APOSTAR AHORA';

  @override
  String get congelar => 'CONGELAR';

  @override
  String get difuminar => 'DIFUMINAR';

  @override
  String get saboteaRivales => 'SABOTEA A LOS RIVALES';

  @override
  String get oneLifeRemaining => '1 VIDA RESTANTE';

  @override
  String get playerID => 'ID DE JUGADOR';

  @override
  String get whatDoYouWantToDo => 'Â¿QuÃ© deseas hacer?';

  @override
  String get changeMode => 'CAMBIAR MODO';

  @override
  String get logout => 'CERRAR SESIÃ“N';

  @override
  String get continueAsAdmin => 'CONTINUAR COMO ADMIN';

  @override
  String get cancel => 'Cancelar';

  @override
  String get experienceXP => 'EXPERIENCIA (XP)';

  @override
  String get totalXP => 'XP Total';

  @override
  String get clovers => 'TrÃ©boles';

  @override
  String get won => 'Ganados';

  @override
  String get visualization => 'VISUALIZACIÃ“N';

  @override
  String get autoTheme => 'Tema AutomÃ¡tico';

  @override
  String get autoThemeDesc => 'Cambia segÃºn la hora del dÃ­a';

  @override
  String get darkMode => 'Modo Oscuro';

  @override
  String get activated => 'Activado';

  @override
  String get disabled => 'Desactivado';

  @override
  String get profileManagement => 'GESTIÃ“N DE PERFIL';

  @override
  String get changeAvatar => 'Cambiar Personaje / Avatar';

  @override
  String get editInfo => 'Editar InformaciÃ³n';

  @override
  String get adminPanel => 'Panel de AdministraciÃ³n';

  @override
  String get supportAndAccount => 'SOPORTE Y CUENTA';

  @override
  String get supportCenter => 'Centro de Soporte';

  @override
  String get supportCenterDesc =>
      'Para dudas tÃ©cnicas o problemas con tu cuenta, contacta a nuestro equipo de soporte.';

  @override
  String get deleteAccount => 'Eliminar Cuenta Permanentemente';

  @override
  String get language => 'Idioma';

  @override
  String get dontHaveAccount => 'Â¿No tienes cuenta? ';

  @override
  String get register => 'RegÃ­strate';

  @override
  String get selectYourMode => 'SELECCIONA TU MODO';

  @override
  String get howDoYouWantToParticipate => 'Â¿CÃ³mo deseas participar hoy?';

  @override
  String get presentialMode => 'MODO PRESENCIAL';

  @override
  String get presentialModeDesc =>
      'Vive la aventura en el mundo real. Requiere GPS y escanear cÃ³digos QR en ubicaciones fÃ­sicas.';

  @override
  String get onlineMode => 'MODO ONLINE';

  @override
  String get onlineModeDesc =>
      'Participa desde cualquier lugar. Acceso mediante cÃ³digo PIN y multijuegos digitales.';

  @override
  String get localMode => 'MODO LOCAL';

  @override
  String get localModeDesc => 'Juega en casa con amigos. PrÃ³ximamente.';

  @override
  String get comingSoon => 'PrÃ³ximamente';

  @override
  String featureComingSoon(String name) {
    return 'La secciÃ³n \"$name\" estarÃ¡ disponible muy pronto. Â¡Mantente atento a las actualizaciones!';
  }

  @override
  String get logoutConfirmTitle => 'Â¿CERRAR SESIÃ“N?';

  @override
  String get logoutConfirmDesc =>
      'Â¿EstÃ¡s seguro de que deseas salir? TendrÃ¡s que iniciar sesiÃ³n de nuevo para jugar.';

  @override
  String get logoutOptionsDesc =>
      'Puedes cambiar de modo de juego o cerrar tu sesiÃ³n.';

  @override
  String get confirmExit => 'SALIR';

  @override
  String get chooseYourAdventure => 'ELIGE TU AVENTURA';

  @override
  String get treasureHuntDesc =>
      'Â¡EmbÃ¡rcate en una emocionante bÃºsqueda del tesoro resolviendo pistas intrigantes para descubrir el gran premio oculto!';

  @override
  String get all => 'Todos';

  @override
  String get inProgress => 'En Curso';

  @override
  String get upcoming => 'PrÃ³ximos';

  @override
  String get finished => 'Finalizado';

  @override
  String get noCompetitionsAvailable => 'No hay competencias disponibles';

  @override
  String get gameModes => 'Modos';

  @override
  String get scenarios => 'Escenarios';

  @override
  String get wallet => 'Wallet';

  @override
  String get aboutUs => 'ConÃ³cenos';

  @override
  String get terms => 'TÃ©rminos';

  @override
  String get support => 'Soporte';

  @override
  String get knowUsTitle => 'ConÃ³cenos';

  @override
  String get knowUsDesc =>
      'MapHunter es una experiencia de bÃºsqueda del tesoro con realidad aumentada. Â¡Explora, resuelve pistas y compite por premios increÃ­bles!';

  @override
  String get totalXPLabel => 'XP Total';

  @override
  String get cloversLabel => 'TrÃ©boles';

  @override
  String get wonEventsLabel => 'Ganados';

  @override
  String get rankNovice => 'Novato';

  @override
  String get rankSpeedrunner => 'Velocista';

  @override
  String get rankWarrior => 'Guerrero';

  @override
  String get rankStrategist => 'Estratega';

  @override
  String get rankBalanced => 'Equilibrado';

  @override
  String get inventory => 'Inventario';

  @override
  String get liveFeed => 'En Vivo';

  @override
  String get sabotage => 'SABOTEA';

  @override
  String get profile => 'Perfil';

  @override
  String get local => 'Local';

  @override
  String get exitEvent => 'Salir del Evento';

  @override
  String get exitEventDesc =>
      'Â¿EstÃ¡s seguro de que deseas salir del evento actual? Tu progreso se guardarÃ¡, pero dejarÃ¡s la carrera momentÃ¡neamente.';

  @override
  String get understood => 'ENTENDIDO';

  @override
  String get helpCenter => 'Centro de Ayuda';

  @override
  String get needHelp => 'Â¿Necesitas ayuda con el protocolo Asthoria?';

  @override
  String get contactSupport => 'Contactar Soporte TÃ©cnico';

  @override
  String get termsAndConditions => 'tÃ©rminos y condiciones de uso.';

  @override
  String get contactingSystem => 'Contactando con el sistema central...';

  @override
  String get saveChanges => 'GUARDAR CAMBIOS';

  @override
  String get profileUpdated => 'Perfil actualizado correctamente';

  @override
  String get emailChangeTitle => 'Cambio de Email';

  @override
  String get emailChangeDesc =>
      'Al cambiar tu correo, se enviarÃ¡ un email de verificaciÃ³n. No podrÃ¡s participar en eventos hasta que lo verifiques.\\n\\nÂ¿Deseas continuar?';

  @override
  String get yesChange => 'SÃ, CAMBIAR';

  @override
  String get emailVerificationSent =>
      'Se enviÃ³ un email de verificaciÃ³n a tu nuevo correo. VerifÃ­calo para continuar jugando.';

  @override
  String get enterPassword => 'Debes ingresar tu contraseÃ±a';

  @override
  String get delete => 'Borrar';

  @override
  String get temporaryStamps => 'SELLOS TEMPORALES';

  @override
  String get collectStampsHint => 'Inicia una visiÃ³n para recolectar sellos';

  @override
  String get editProfile => 'EDITAR PERFIL';

  @override
  String get fullName => 'NOMBRE COMPLETO';

  @override
  String get enterName => 'Ingresa tu nombre';

  @override
  String get bannedWordsError => 'El nombre contiene palabras no permitidas';

  @override
  String get invalidEmailFormat => 'Formato de email invÃ¡lido';

  @override
  String get enterEmail => 'Ingresa tu email';

  @override
  String get errorTitle => 'Error';

  @override
  String get errorDesc =>
      'Hemos detectado una anomalÃ­a en el sistema. Estamos trabajando para restaurar la conexiÃ³n.';

  @override
  String get completedClue => 'Pista Completada';

  @override
  String get clueAlreadyCompleted => 'Â¡Ya completaste este desafÃ­o!';

  @override
  String get missionCompleted => 'MISIÃ“N CUMPLIDA';

  @override
  String get clueLoadError => 'Error al cargar pistas';

  @override
  String get noCluesAvailable => 'No hay pistas disponibles';

  @override
  String get completePreviousClueFirst =>
      'Debes completar la pista anterior primero.';

  @override
  String get unlock => 'DESBLOQUEAR';

  @override
  String get scanQrToUnlockDesc =>
      'Para acceder a esta misiÃ³n, debes encontrar el cÃ³digo QR en la ubicaciÃ³n real.';

  @override
  String get scanQr => 'ESCANEAR QR';

  @override
  String get incorrectQrCode => 'CÃ³digo QR incorrecto para esta misiÃ³n.';

  @override
  String get competitionFinished => 'Â¡COMPETENCIA FINALIZADA!';

  @override
  String get podiumSyncWait =>
      'La sincronizaciÃ³n del podio puede tardar unos momentos. Sal y vuelve a entrar al evento para ver los resultados actualizados.';

  @override
  String get yourPosition => 'TU POSICIÃ“N';

  @override
  String get loadingYourPosition => 'Cargando tu posiciÃ³n...';

  @override
  String get didNotParticipate => 'No participaste en este evento';

  @override
  String get racePodium => 'PODIO DE LA CARRERA';

  @override
  String get podiumSyncError =>
      'Fallo en la sincronizaciÃ³n del podio. Sal y vuelve a entrar a la competencia para ver las posiciones respectivas.';

  @override
  String cluesCompleted(Object count) {
    return '$count pistas completadas';
  }

  @override
  String get backToStart => 'VOLVER AL INICIO';

  @override
  String get syncingPodium => 'Sincronizando resultados del podio...';

  @override
  String get betOutcomeLoadError => 'Error al cargar resultado de apuesta';

  @override
  String get calculatingBetOutcome => 'Calculando resultado de apuesta...';

  @override
  String get wonTheBet => 'Â¡GANASTE LA APUESTA! ðŸŽ‰';

  @override
  String get lostTheBet => 'APUESTA PERDIDA ðŸ€';

  @override
  String get pool => 'Pozo';

  @override
  String get winnersLabel => 'Ganadores';

  @override
  String get payoutPerTicket => 'Pago/Ticket';

  @override
  String get runnerCommission => 'Com. Runner';

  @override
  String get yourWinnings => 'Tus Ganancias';

  @override
  String get champion => 'Â¡Eres el CampeÃ³n!';

  @override
  String get podiumDeserved => 'Â¡Podio Merecido!';

  @override
  String get raceCompleted => 'Â¡Carrera Completada!';

  @override
  String get exitCompetitionTitle => 'Abandonar Competencia';

  @override
  String get exitCompetitionDesc =>
      'Â¿EstÃ¡s seguro de que deseas abandonar? Tu progreso se guardarÃ¡ pero no podrÃ¡s ganar premios si la carrera termina mientras estÃ¡s fuera.';

  @override
  String get challengeCompleted => 'Â¡Reto Superado!';

  @override
  String get waitingForFinalResults => 'Esperando resultados finales...';

  @override
  String get rankLabel => 'PUESTO';

  @override
  String get liveLeaderboard => 'TABLA EN VIVO';

  @override
  String get live => 'EN VIVO';

  @override
  String get liveActivity => 'ACTIVIDAD EN VIVO';

  @override
  String get updating => 'Actualizando...';

  @override
  String get noRecentActivity => 'Sin actividad reciente';

  @override
  String get locked => 'Bloqueada';

  @override
  String get resetEmailSent => 'TransmisiÃ³n enviada. Revisa tu correo.';

  @override
  String get yourIdentity => 'TU IDENTIDAD';

  @override
  String get identityTutorialDesc =>
      'Ingresa tu cÃ©dula y telÃ©fono correctamente. Estos datos son vitales para validar tu identidad en el gremio.';

  @override
  String get accessData => 'DATOS DE ACCESO';

  @override
  String get accessDataTutorialDesc =>
      'Tu correo y contraseÃ±a serÃ¡n tus credenciales Ãºnicas para entrar al mundo de MapHunter. Â¡No las compartasÃ­!';

  @override
  String get guildTerms => 'TÃ‰RMINOS DEL GREMIO';

  @override
  String get guildTermsTutorialDesc =>
      'Lee con atenciÃ³n y acepta las reglas del juego para poder registrarte y comenzar tu aventura.';

  @override
  String get acceptTermsWarning =>
      'Debes aceptar los tÃ©rminos y condiciones para continuar.';

  @override
  String get registrationSuccess => 'Â¡Registro exitoso!';

  @override
  String get checkEmailToActivate =>
      'Por favor, revisa tu correo para activar tu cuenta antes de iniciar sesiÃ³n.';

  @override
  String get existingData => 'Datos Existentes';

  @override
  String get existingDataDesc =>
      'Ya existe una cuenta registrada con este correo o telÃ©fono. Por favor, intenta iniciar sesiÃ³n o recupera tu contraseÃ±a.';

  @override
  String get createAccount => 'CREAR CUENTA';

  @override
  String get joinAdventure => 'Ãšnete a la aventura â˜˜ï¸';

  @override
  String get idPassportLabel => 'CÃ‰DULA / PASAPORTE';

  @override
  String get idHint => 'Ingresa tu identificaciÃ³n';

  @override
  String get idTooShort => 'MÃ­nimo 5 caracteres';

  @override
  String get fullNameLabel => 'NOMBRE COMPLETO';

  @override
  String get fullNameHint => 'Ingresa tu nombre';

  @override
  String get fullNameInvalid => 'Ingresa Nombre y Apellido';

  @override
  String get nameBannedWords => 'El nombre contiene palabras no permitidas';

  @override
  String get confirmPasswordLabel => 'CONFIRMAR CONTRASEÃ‘A';

  @override
  String get confirmPasswordHint => 'Confirma tu contraseÃ±a';

  @override
  String get passwordsDoNotMatch => 'Las contraseÃ±as no coinciden';

  @override
  String get iAcceptThe => 'Acepto los ';

  @override
  String get explorerName => 'EXPLORADOR';

  @override
  String get explorerDesc => 'Experto en mapas y brÃºjulas legendarias.';

  @override
  String get hackerName => 'HACKER';

  @override
  String get hackerDesc => 'Capaz de descifrar cualquier cÃ³digo de red.';

  @override
  String get warriorName => 'CYBER GUERRERO';

  @override
  String get warriorDesc => 'Fuerza bruta y reflejos aumentados.';

  @override
  String get specialistName => 'ESPECIALISTA';

  @override
  String get specialistDesc => 'Usa visiÃ³n VR para ver lo invisible.';

  @override
  String get explorerFemaleName => 'EXPLORADORA';

  @override
  String get explorerFemaleDesc => 'Busca reliquias en lo desconocido.';

  @override
  String get hackerFemaleName => 'CIBER-HACKER';

  @override
  String get hackerFemaleDesc => 'Domina la red con elegancia letal.';

  @override
  String get warriorFemaleName => 'ASESINA NEON';

  @override
  String get warriorFemaleDesc => 'Silenciosa como una sombra elÃ©ctrica.';

  @override
  String get specialistFemaleName => 'ESPECIALISTA';

  @override
  String get specialistFemaleDesc => 'TecnologÃ­a de punta a su servicio.';

  @override
  String get chooseYourIdentity => 'ELIGE TU IDENTIDAD';

  @override
  String get confirmIdentity => 'CONFIRMAR IDENTIDAD';

  @override
  String get storyLine1 =>
      'AÃ±o 2084. El mundo digital y el fÃ­sico se han fusionado.';

  @override
  String get storyLine2 =>
      'Bajo las calles neÃ³n de la ciudad, se ocultan secretos de una era olvidada.';

  @override
  String get storyLine3 =>
      'TÃº, un Cazador de Ã©lite, has sido convocado para recuperar las Reliquias de Red.';

  @override
  String get storyLine4 =>
      'El administrador ha aprobado tu incursiÃ³n. EstÃ¡s dentro.';

  @override
  String get storyLine5 =>
      'Recuerda: El tiempo es dinero, y los rivales no perdonan.';

  @override
  String get storyLine6 => 'Â¡Tu bÃºsqueda comienza ahora!';

  @override
  String get incomingMailContinue => 'CORREO ENTRANTE... [CONTINUAR]';

  @override
  String get startMission => 'INICIAR MISIÃ“N';

  @override
  String get passwordUpdatedSuccess => 'Â¡ContraseÃ±a actualizada con Ã©xito!';

  @override
  String get resetAccess => 'RESTABLECER ACCESO';

  @override
  String get enterNewSecurityKey => 'Ingresa tu nueva clave de seguridad';

  @override
  String get newPasswordLabel => 'NUEVA CONTRASEÃ‘A';

  @override
  String get updatePasswordButton => 'ACTUALIZAR CONTRASEÃ‘A';

  @override
  String get cancelAndBackToLogin => 'CANCELAR Y VOLVER AL LOGIN';

  @override
  String get requiredField => 'Campo requerido';

  @override
  String get verificationRequired => 'VERIFICACIÃ“N REQUERIDA';

  @override
  String get verificationEmailDesc =>
      'Debes verificar tu correo electrÃ³nico antes de participar en eventos. Revisa tu bandeja de entrada.';

  @override
  String get editEmail => 'EDITAR CORREO';

  @override
  String get iVerified => 'YA VERIFIQUÃ‰';

  @override
  String get emailVerifiedSuccess =>
      'Â¡Email verificado! Ya puedes participar.';

  @override
  String get emailNotVerified =>
      'Tu email aÃºn no estÃ¡ verificado. Revisa tu bandeja.';

  @override
  String get joinAsPlayer => 'INSCRIBIRSE JUGADOR';

  @override
  String get playerMode => 'MODO JUGADOR';

  @override
  String get spectatorMode => 'MODO ESPECTADOR';

  @override
  String get warning => 'Â¡ADVERTENCIA!';

  @override
  String get enterAsSpectator => 'ENTRAR COMO ESPECTADOR';

  @override
  String get viewPodium => 'VER PODIO';

  @override
  String get enterEvent => 'ENTRAR AL EVENTO';

  @override
  String get registerFree => 'INSCRIBETE (GRATIS)';

  @override
  String get registerWithFee => 'INSCRIBETE';

  @override
  String get loot => 'BOTÃN';

  @override
  String get bets => 'APUESTAS';

  @override
  String get inProgressCaps => 'EN CURSO';

  @override
  String get waitingAdmin => 'ESPERANDO AL ADMINISTRADOR';

  @override
  String get maxPlayersLabel => 'Max. Jugadores';

  @override
  String get finishedCaps => 'FINALIZADA';

  @override
  String get phoneNumberLabel => 'NÃšMERO DE TELÃ‰FONO';

  @override
  String get selectCountry => 'SELECCIONA TU PAÃS';

  @override
  String get searchCountry => 'Buscar paÃ­s o cÃ³digo...';

  @override
  String get protocolVersion => 'ASTHORIA PROTOCOL v1.0.5';

  @override
  String get by => 'POR';

  @override
  String get createAccountCaps => 'CREAR CUENTA';

  @override
  String get treasureHuntEmoji => 'BÃºsqueda del tesoro â˜˜ï¸';

  @override
  String get trainingMode => 'MODO ENTRENAMIENTO';

  @override
  String get playPractice => 'JUGAR PRÃCTICA';

  @override
  String get missionTraining => 'MISIÃ“N: ENTRENAMIENTO';

  @override
  String get practiceArena => 'Arena de PrÃ¡ctica';

  @override
  String get currentStation => 'ESTACIÃ“N ACTUAL';

  @override
  String get scanningStation => 'ESCANEANDO ESTACIÃ“N...';

  @override
  String get yourEquipment => 'TU EQUIPO';

  @override
  String get selectTacticalModule =>
      'Selecciona un mÃ³dulo tÃ¡ctico para activarlo.';

  @override
  String get digitalShield => 'Escudo Digital';

  @override
  String get blockNextSabotage =>
      'Bloquea el prÃ³ximo sabotaje de un oponente.';

  @override
  String get use => 'USAR';

  @override
  String get emptyInventory => 'Inventario vacÃ­o';

  @override
  String get defenseModuleActivated => 'Â¡MÃ³dulo de Defensa Activado!';

  @override
  String get system => 'SISTEMA';

  @override
  String get continue_ => 'CONTINUAR';

  @override
  String get playMinigame => 'JUGAR MISIÃ“N';

  @override
  String get viewRanking => 'VER RANKING';

  @override
  String get okLetsGo => 'OK, VAMOS';

  @override
  String get finishAndPlay => 'FINALIZAR Y JUGAR';

  @override
  String get welcomeRecruit =>
      'Â¡Bienvenido, Recluta! Esta es una simulaciÃ³n de un evento real. Tu objetivo es encontrar estaciones y ganar XP.';

  @override
  String get readRiddle =>
      'Primero, lee el acertijo en la pestaÃ±a de \'Pistas\'. Te dirÃ¡ dÃ³nde estÃ¡ el nodo de red oculto.';

  @override
  String get reachedStation =>
      'Â¡Has llegado a la estaciÃ³n! Simula el escaneo del cÃ³digo QR para desbloquear el misiÃ³n.';

  @override
  String get overcomeChallenge =>
      'Supera este desafÃ­o para avanzar. Los bots estÃ¡n jugando al mismo tiempo, Â¡no te demores!';

  @override
  String get excellentXP =>
      'Â¡Excelente! Has ganado XP. Mira cÃ³mo has subido en el Ranking contra los otros bots.';

  @override
  String get realGamePowers =>
      'En el juego real, otros pueden atacarte. Te he dado un \'Escudo\' en tu inventario. ProtÃ©gete.';

  @override
  String get readyForRealArena =>
      'EstÃ¡s listo para la arena real. Completa tu entrenamiento y domina la red.';

  @override
  String get sabotageBlocked =>
      'ðŸ›¡ï¸ Â¡SABOTAJE BLOQUEADO! Tu escudo te protegiÃ³ del ataque.';

  @override
  String get frozenBotAttack =>
      'âš ï¸ Â¡CONGELADO! No te protegiste a tiempo del ataque del bot.';

  @override
  String get accountBlocked => 'CUENTA BLOQUEADA';

  @override
  String get accountBlockedDesc =>
      'Su cuenta ha sido bloqueada por 5 minutos debido a actividad sospechosa. No podrÃ¡s participar en misiÃ³ns durante este tiempo.';

  @override
  String get removeBanAdmin => 'Quitar Ban (Admin)';

  @override
  String get serverError => 'Error de servidor, reintente';

  @override
  String couldNotStartMinigame(Object error) {
    return 'No se pudo iniciar el minijuego: $error';
  }

  @override
  String get accessDenied => 'â›” Acceso Denegado';

  @override
  String get bannedFromCompetition =>
      'Has sido baneado de esta competencia por un administrador.';

  @override
  String get changeClue => 'Cambiar Pista';

  @override
  String get surrenderTitle => 'Â¿RENDIRSE?';

  @override
  String get surrenderDesc =>
      'Â¡LÃ¡stima! Si te rindes, NO podrÃ¡s desbloquear la siguiente pista porque no resolviste este desafÃ­o.';

  @override
  String get missionCanceled => 'MISIÃ“N CANCELADA';

  @override
  String get lostLifeDesc =>
      'Has perdido una vida (-1 â¤ï¸). ReintÃ©ntalo cuando estÃ©s listo.';

  @override
  String get validatingResult => 'Validando resultado...';

  @override
  String get connectionError => 'Error de conexion';

  @override
  String get couldNotValidateResult =>
      'No se pudo validar el resultado. Debes reintentar el misiÃ³n.';

  @override
  String get suspiciousActivity => 'Actividad Sospechosa';

  @override
  String get suspiciousActivityDesc =>
      'Se ha detectado algo sospechoso, que no lo vuelva a intentar o serÃ¡ baneado permanentemente.';

  @override
  String get removeBansFlagsAdmin => 'REMOVER BANS / FLAGS (ADMIN)';

  @override
  String get permanentlyBanned => 'Baneado Permanentemente';

  @override
  String get permanentlyBannedDesc =>
      'Has sido baneado permanentemente del sistema por actividad sospechosa reiterada. Esta es una medida definitiva.';

  @override
  String get sessionExpired => 'Sesion expirada';

  @override
  String get sessionExpiredDesc =>
      'Tu sesion expiro. Debes reintentar el misiÃ³n.';

  @override
  String get unstableConnection => 'Conexion inestable';

  @override
  String get unstableConnectionDesc =>
      'Tu conexion cambio durante el misiÃ³n. Asegurate de tener una conexion estable e intentalo de nuevo.';

  @override
  String get validationFailed => 'Validacion fallida';

  @override
  String get decipherCode => 'Descifra el cÃ³digo';

  @override
  String get guessImage => 'Adivina la imagen';

  @override
  String get solveChallenge => 'Â¡Resuelve el desafÃ­o!';

  @override
  String get instrSlidingPuzzle => 'Ordena los nÃºmeros (1 al 8)';

  @override
  String get instrTicTacToe => 'Tic Tac Toe';

  @override
  String get instrHangman => 'Adivina la palabra';

  @override
  String get instrTetris => 'Completa las lÃ­neas';

  @override
  String get instrFindDifference =>
      'Encuentra el icono extra y toca ese cuadro';

  @override
  String get instrFlags => 'Adivina las banderas';

  @override
  String get instrMinesweeper => 'Limpia las minas';

  @override
  String get instrSnake => 'Maneja la culebrita';

  @override
  String get instrBlockFill => 'Rellena los bloques';

  @override
  String get instrMemorySequence => 'Recuerda la secuencia';

  @override
  String get instrDrinkMixer => 'Iguala el cÃ³ctel';

  @override
  String get instrFastNumber => 'Captura el nÃºmero';

  @override
  String get instrBagShuffle => 'Sigue la bolsa';

  @override
  String get instrEmojiMovie => 'Adivina la pelÃ­cula';

  @override
  String get instrVirusTap => 'Â¡Aplasta los virus!';

  @override
  String get instrDroneDodge => 'Esquiva obstÃ¡culos';

  @override
  String get instrHolographicPanels => 'Elige el mayor valor';

  @override
  String get instrMissingOperator => 'Completa la ecuaciÃ³n';

  @override
  String get instrPrimeNetwork => 'Solo nÃºmeros primos';

  @override
  String get instrPercentageCalculation => 'Calcula el porcentaje';

  @override
  String get instrChronologicalOrder => 'Ordena por fecha';

  @override
  String get instrCapitalCities => 'Selecciona la capital';

  @override
  String get instrTrueFalse => 'Verdadero o Falso';

  @override
  String get deleteAccountConfirmTitle => 'Borrar Cuenta Permanentemente';

  @override
  String get deleteAccountWarning => 'Esta acciÃ³n ELIMINARÃ permanentemente:';

  @override
  String get deleteAccountItems =>
      'â€¢ Todo tu progreso\nâ€¢ Tus Ã­tems y monedas\nâ€¢ Tu historial de eventos\nâ€¢ Todos tus datos';

  @override
  String get enterPasswordToDelete => 'Ingresa tu contraseÃ±a:';

  @override
  String get passwordHintDelete => 'ContraseÃ±a';

  @override
  String get accountDeletedSuccess =>
      'Tu cuenta ha sido eliminada permanentemente.';

  @override
  String get wrongPassword => 'ContraseÃ±a incorrecta';

  @override
  String get spectatorWarningTitle => 'Â¡ADVERTENCIA!';

  @override
  String get spectatorWarningDesc =>
      'En el modo espectador no puedes ganar premios ni completar pistas. Solo serÃ¡s testigo de la carrera. Â¿Deseas continuar?';

  @override
  String get howToParticipate => 'Â¿CÃ³mo deseas participar en esta aventura?';

  @override
  String get recharge => 'RECARGAR';

  @override
  String get withdraw => 'RETIRAR';

  @override
  String get recentHistory => 'HISTORIAL RECIENTE';

  @override
  String get viewAll => 'Ver Todo';

  @override
  String get noRecentTransactions => 'No hay transacciones recientes';

  @override
  String get cancelOrder => 'Cancelar Orden';

  @override
  String get cancelOrderConfirm =>
      'Â¿EstÃ¡s seguro de que quieres cancelar esta orden pendiente?';

  @override
  String get yesCancel => 'SÃ­, Cancelar';

  @override
  String get orderCancelled => 'Orden cancelada';

  @override
  String get withdrawalCancelled => 'Retiro cancelado y trÃ©boles devueltos';

  @override
  String get cancelError => 'Error al cancelar';

  @override
  String get rechargeMaintenance => 'Mantenimiento de Recargas';

  @override
  String get rechargeMaintenanceDesc =>
      'El sistema de recargas estÃ¡ temporalmente en mantenimiento. IntÃ©ntalo de nuevo mÃ¡s tarde.';

  @override
  String get trebolesTitle => 'TRÃ‰BOLES:';

  @override
  String get underMaintenance => 'En Mantenimiento';

  @override
  String get appMaintenanceDesc =>
      'La aplicaciÃ³n estÃ¡ en mantenimiento temporalmente.\nIntenta nuevamente en unos minutos.';

  @override
  String get maintenanceMessage =>
      'El sistema de recargas estÃ¡ temporalmente en mantenimiento.\n\nPronto estarÃ¡ disponible nuevamente. Disculpa las molestias.';

  @override
  String get buyClovers => 'Comprar TrÃ©boles';

  @override
  String get selectPlan => 'Selecciona un plan de trÃ©boles:';

  @override
  String get pay => 'Pagar';

  @override
  String get payWithCard => 'Pagar con Tarjeta';

  @override
  String get savedCardUsed => 'Se usarÃ¡ tu tarjeta guardada';

  @override
  String get useAnother => 'Usar otra';

  @override
  String get useSaved => 'Usar guardada';

  @override
  String get saveCard => 'Guardar tarjeta para futuros pagos';

  @override
  String get saveCardSub => 'Tu prÃ³xima recarga serÃ¡ mÃ¡s rÃ¡pida';

  @override
  String get withdrawClovers => 'Retirar TrÃ©boles';

  @override
  String get selectWithdrawAmount =>
      'Selecciona cuÃ¡ntos trÃ©boles quieres retirar:';

  @override
  String get cost => 'Costo';

  @override
  String get no => 'No';

  @override
  String get completeData => 'COMPLETAR DATOS';

  @override
  String get paymentProfileUpdateDesc =>
      'Para realizar operaciones de pago mÃ³vil, necesitamos completar tu perfil con datos vÃ¡lidos.';

  @override
  String get typeLabel => 'Tipo';

  @override
  String get idRifNumbers => 'CÃ©dula / RIF (NÃºmeros)';

  @override
  String get required => 'Requerido';

  @override
  String get invalid => 'InvÃ¡lido';

  @override
  String get save => 'GUARDAR';

  @override
  String get paymentProfileUpdated => 'Perfil de pago actualizado';

  @override
  String get addPagoMovil => 'AÃ‘ADIR PAGO MÃ“VIL';

  @override
  String get addPaypal => 'AÃ‘ADIR PAYPAL';

  @override
  String get pagoMovil => 'PAGO MÃ“VIL';

  @override
  String get paypal => 'PAYPAL';

  @override
  String get linkedDataDesc => 'Se vincularÃ¡n estos datos para tus retiros:';

  @override
  String get selectBank => 'Selecciona tu banco';

  @override
  String get issuingBank => 'Banco Emisor';

  @override
  String get enterPaypalEmail =>
      'Ingresa el correo electrÃ³nico de tu cuenta PayPal:';

  @override
  String get paypalEmailLabel => 'Correo de PayPal';

  @override
  String get paypalEmailRequired => 'El correo es obligatorio';

  @override
  String get paypalEmailInvalid => 'Email invÃ¡lido';

  @override
  String get paypalEmailWarning =>
      'AsegÃºrate de que sea tu correo principal de PayPal para evitar retrasos.';

  @override
  String get selectBankError => 'Por favor selecciona un banco';

  @override
  String get paymentMethodAdded => 'MÃ©todo de pago agregado correctamente';

  @override
  String get editPagoMovil => 'EDITAR PAGO MÃ“VIL';

  @override
  String get changeBank => 'Cambiar banco';

  @override
  String get selectBankLabel => 'Selecciona Banco';

  @override
  String get update => 'ACTUALIZAR';

  @override
  String get pagoMovilUpdated => 'Pago MÃ³vil actualizado';

  @override
  String get selectWithdrawalMethod => 'Selecciona MÃ©todo de Retiro';

  @override
  String get noWithdrawalMethods => 'No hay mÃ©todos de retiro disponibles';

  @override
  String get addMethod => 'Agregar MÃ©todo';

  @override
  String get addStripe => 'Agregar Stripe';

  @override
  String get stripeConfigSubtitle =>
      'Configura tu email para retiros internacionales';

  @override
  String get linkedStripeAccount => 'Cuenta vinculada de Stripe';

  @override
  String get linkedStripeSubtitle => 'Transferencia automÃ¡tica directa';

  @override
  String get stripe => 'Stripe';

  @override
  String get emailNotConfigured => 'Email no configurado';

  @override
  String get phoneNotConfigured => 'TelÃ©fono no configurado';

  @override
  String get pagoMovilBank => 'Pago MÃ³vil - Banco';

  @override
  String get addStripeTitle => 'CONFIGURACIÃ“N STRIPE';

  @override
  String get addPaypalTitle => 'CONFIGURACIÃ“N PAYPAL';

  @override
  String emailLabelWithPlatform(String platform) {
    return 'Email de tu cuenta $platform';
  }

  @override
  String get securityWithdrawalWarning =>
      'Por seguridad, solo puedes retirar a cuentas asociadas a tu identidad registrada.';

  @override
  String get incompleteProfileError =>
      'Perfil incompleto (DNI y TelÃ©fono requeridos para Pago MÃ³vil)';

  @override
  String get withdrawalMethodAdded => 'MÃ©todo de retiro agregado';

  @override
  String get deleteMethodError => 'Error eliminando mÃ©todo';

  @override
  String get buyCoins => 'Comprar Monedas';

  @override
  String get buyCoinsSubtitle => 'Usa tus trÃ©boles para obtener monedas';

  @override
  String get notEnoughClovers =>
      'No tienes trÃ©boles suficientes para este plan.';

  @override
  String obtainedCoins(String amount) {
    return 'Â¡Has obtenido $amount monedasÃ­!';
  }

  @override
  String transactionError(String error) {
    return 'Error en la transacciÃ³n: $error';
  }

  @override
  String get confirmPurchase => 'Confirmar Compra';

  @override
  String exchangeConfirm(String clovers, String coins) {
    return 'Â¿Deseas canjear $clovers trÃ©boles por $coins monedas?';
  }

  @override
  String get exchange => 'Canjear';

  @override
  String get placeBets => 'Realizar Apuestas';

  @override
  String get insufficientCloversForBet =>
      'Saldo insuficiente de trÃ©boles para esta apuesta.';

  @override
  String get betsPlacedSuccess => 'Â¡Apuestas realizadas con Ã©xito!';

  @override
  String get betFailed => 'FallÃ³ la apuesta';

  @override
  String get insufficientClovers =>
      'No tienes suficientes trÃ©boles para esta cantidad';

  @override
  String get invalidBetAmount => 'Monto de apuesta invÃ¡lido';

  @override
  String get noRacersAvailable => 'No hay corredores disponibles';

  @override
  String get cluesLabel => 'Pistas';

  @override
  String get betStatusBet => 'APOSTADO';

  @override
  String get totalToPay => 'Total a pagar:';

  @override
  String betButton(String count) {
    return 'APOSTAR ($count)';
  }

  @override
  String get updateRequiredTitle => 'Â¡ActualizaciÃ³n Requerida!';

  @override
  String updateRequiredDesc(String current, String min) {
    return 'Tu versiÃ³n actual ($current) ya no es compatible. Descarga la versiÃ³n $min o superior para seguir jugando.';
  }

  @override
  String get downloadNewVersion => 'DESCARGAR NUEVA VERSIÃ“N';

  @override
  String get contactAdminForLink =>
      'Contacta al administrador para obtener el enlace de descarga.';

  @override
  String get noLivesTitle => 'Â¡SIN VIDAS!';

  @override
  String get noLivesMessage =>
      'Â¡Te han robado tu Ãºltima vida!\nNecesitas comprar mÃ¡s vidas para continuar.';

  @override
  String lifeStealBanner(String name) {
    return 'Â¡$name te ha quitado una vida!';
  }

  @override
  String get giftReceivedBanner => 'ðŸŽ Â¡Has recibido un regalo!';

  @override
  String blurAttemptBanner(String name) {
    return 'ðŸŒ«ï¸ Â¡$name intentÃ³ nublarte!';
  }

  @override
  String blurSuccessBanner(String name) {
    return 'ðŸŒ«ï¸ Â¡$name te nublÃ³ la vista!';
  }

  @override
  String get spectatorName => 'Un espectador';

  @override
  String get accountSuspended => 'Cuenta Suspendida';

  @override
  String get verificationEmailResent => 'Correo de verificaciÃ³n reenviado';

  @override
  String get recoverAccess => 'RECUPERAR ACCESO';

  @override
  String get recoverAccessDesc =>
      'Si perdiste el acceso a tu cuenta, ingresa tu correo para recibir un enlace de recuperaciÃ³n.';

  @override
  String get guildEmail => 'CORREO DEL GREMIO';

  @override
  String get locationRequired =>
      'Se requieren permisos de ubicaciÃ³n para participar';

  @override
  String get locationRequiredDesc =>
      'Para identificar pistas y participar en eventos, necesitamos acceso a tu ubicaciÃ³n.';

  @override
  String get activateLocation => 'ACTIVAR UBICACIÃ“N';

  @override
  String get skipForNow => 'SALTAR POR AHORA';

  @override
  String get close => 'CERRAR';

  @override
  String get loading => 'CARGANDO...';

  @override
  String get reload => 'RECARGAR';

  @override
  String get missionAvailable => 'MISIÃ“N DISPONIBLE';

  @override
  String get sendLink => 'ENVIAR ENLACE';

  @override
  String get userNotIdentifiedError =>
      'Usuario no identificado. Inicia sesiÃ³n de nuevo.';

  @override
  String get paidEventTitle => 'ðŸ’° Evento de Pago';

  @override
  String get eventCostLabel => 'Este evento cuesta';

  @override
  String yourBalanceLabel(int amount) {
    return 'Tu saldo: $amount';
  }

  @override
  String get payAndEnter => 'PAGAR Y ENTRAR';

  @override
  String get insufficientBalanceTitle => 'Saldo Insuficiente';

  @override
  String get onlyHaveLabel => '.\nSolo tienes';

  @override
  String get availableLabel => 'Disponible';

  @override
  String get goToWallet => 'IR A BILLETERA';

  @override
  String get goToProfile => 'IR A MI PERFIL';

  @override
  String get alreadyVerified => 'YA VERIFIQUÃ‰';

  @override
  String get backToScenarios => 'VOLVER A ESCENARIOS';

  @override
  String get confirmEnrollment => 'Confirmar InscripciÃ³n';

  @override
  String get afterPaymentLabel => 'DespuÃ©s del pago:';

  @override
  String get minigameNotImplemented => 'Minijuego no implementado aÃºn';

  @override
  String get redirectingToPlayerMode =>
      'âš ï¸ Redirigiendo al modo Jugador...';

  @override
  String get redirectingToGameApproved =>
      'Redirigiendo a la competencia: solicitud aprobada...';

  @override
  String get eventNotFound => 'Evento no encontrado';

  @override
  String get gameFinished => 'Â¡JUEGO FINALIZADO!';

  @override
  String get waitingRaceStart => 'Esperando que comience la carrera...';

  @override
  String get spectatorTutorialTitle => 'MODO ESPECTADOR';

  @override
  String get spectatorTutorialWhatIs => 'ðŸ‘ï¸ Â¿QuÃ© es el Modo Espectador?';

  @override
  String get spectatorTutorialWhatIsDesc =>
      'Puedes ver la carrera en tiempo real, ver quiÃ©n va ganando y quÃ© estÃ¡ pasando en el feed de actividad en vivo.';

  @override
  String get spectatorTutorialPowers => 'âš¡ Poderes y Sabotaje';

  @override
  String get spectatorTutorialPowersDesc =>
      'Ayuda a tu jugador favorito con escudos o sabotea a sus rivales con hielo, apagones o desenfoque. Â¡Compra poderes en la tienda!';

  @override
  String get spectatorTutorialCurrency => 'ðŸ€ TrÃ©boles';

  @override
  String get spectatorTutorialCurrencyDesc =>
      'La moneda oficial de la red. Ãšsala para comprar poderes y sabotear jugadores. ConsÃ­guelos ganando apuestas o comprando en el mall.';

  @override
  String get activityTab => 'Actividad';

  @override
  String get rankingTab => 'Ranking';

  @override
  String get storeTab => 'Tienda';

  @override
  String get myPowersTitle => 'MIS PODERES (Toca para usar)';

  @override
  String get sendHelpTitle => 'ENVIAR AYUDA';

  @override
  String get sabotagePlayerTitle => 'SABOTEAR JUGADOR';

  @override
  String chooseAllyToHelp(String power) {
    return 'Elige un aliado para enviar $power';
  }

  @override
  String chooseVictimToSabotage(String power) {
    return 'Elige una vÃ­ctima para $power';
  }

  @override
  String get noPlayersAvailable => 'No hay jugadores disponibles';

  @override
  String giftSentTo(String name) {
    return 'ðŸŽ Â¡Regalo enviado a $name!';
  }

  @override
  String get attackBlockedByShield => 'ðŸ›¡ï¸ Â¡Ataque bloqueado por escudo!';

  @override
  String sabotagedPlayerWith(String name, String power) {
    return 'Â¡Has saboteado a $name con $power!';
  }

  @override
  String attackReflected(String name) {
    return 'Â¡El ataque a $name fue reflejado!';
  }

  @override
  String get liveActivityTitle => 'ACTIVIDAD EN VIVO';

  @override
  String get waitingActivity => 'Esperando actividad...';

  @override
  String get noActivePlayers => 'No hay jugadores activos';

  @override
  String get eventStatusActive => 'En Curso';

  @override
  String get eventStatusPending => 'Pendiente';

  @override
  String get eventStatusFinished => 'Finalizado';

  @override
  String get powerStore => 'TIENDA DE PODERES';

  @override
  String get maxLimitReached => 'MÃXIMO';

  @override
  String buyPowerConfirm(String name) {
    return 'Â¿Comprar $name?';
  }

  @override
  String cloversPrice(int amount) {
    return '$amount trÃ©boles';
  }

  @override
  String get premiumCurrencyDisclaimer => 'Los trÃ©boles son moneda premium';

  @override
  String get insufficientCloversStoreMsg =>
      'TrÃ©boles insuficientes. Recarga en la tienda.';

  @override
  String get confirmPurchaseButton => 'CONFIRMAR COMPRA';

  @override
  String get noBalanceButton => 'SIN SALDO';

  @override
  String get transactionFailedError => 'La transacciÃ³n no pudo completarse';

  @override
  String get rankingHeader => 'RANKING';

  @override
  String get betResultsHeader => 'Resultados';

  @override
  String youWonAmount(String amount) {
    return 'Has ganado $amount';
  }

  @override
  String get noWinningsMessage => 'No obtuviste premios en este evento.';

  @override
  String get exitSpectatorTitle => 'Â¿Salir del modo espectador?';

  @override
  String get bannedFromCompetitionMessage =>
      'Has sido baneado de la competencia.';

  @override
  String get sessionResetByAdminMessage =>
      'Tu sesiÃ³n en el evento ha sido reiniciada por un administrador.';

  @override
  String get exitSpectatorDesc =>
      'PerderÃ¡s la vista en tiempo real de la carrera.';

  @override
  String get exitSpectatorDescBet =>
      'Si tienes apuestas activas, seguirÃ¡n vigentes. PodrÃ¡s volver a entrar en cualquier momento.';

  @override
  String get myActiveBets => 'Mis Apuestas Activas';

  @override
  String get noBetsPlaced => 'No has realizado apuestas en este evento.';

  @override
  String get unknownRacer => 'Corredor Desconocido';

  @override
  String get betAmountLabel => 'Apuesta:';

  @override
  String get fakeGpsDetectedTitle => 'UbicaciÃ³n Falsa Detectada';

  @override
  String get fakeGpsDetectedDesc =>
      'Para jugar limpio, debes desactivar las aplicaciones de ubicaciÃ³n falsa (Fake GPS).\n\nEl juego se detendrÃ¡ hasta que uses tu ubicaciÃ³n real.';

  @override
  String get exitGame => 'SALIR DEL JUEGO';

  @override
  String get scannedCodeNotMatch => 'El cÃ³digo escaneado no coincide.';

  @override
  String get codeNotMatch => 'El cÃ³digo no coincide.';

  @override
  String get tempFrozen => 'CONGELADO';

  @override
  String get tempCold => 'FRÃO';

  @override
  String get tempWarm => 'TIBIO';

  @override
  String get tempHot => 'CALIENTE';

  @override
  String get tempFound => 'Â¡AQUÃ ESTÃ!';

  @override
  String get enterSixDigits => 'Ingresa los 6 dÃ­gitos';

  @override
  String get codeFoundTitle => 'Â¡CÃ“DIGO ENCONTRADO!';

  @override
  String get codeFoundDesc =>
      'Has descifrado el cÃ³digo de seguridad. Â¡MisiÃ³n cumplida!';

  @override
  String get unlockedScenarioDesc => 'Has desbloqueado el acceso al escenario.';

  @override
  String get requestAccess => 'SOLICITAR ACCESO';

  @override
  String get confirmRequestTitle => 'Confirmar Solicitud';

  @override
  String get eventCostPrefix => 'Este evento tiene un costo de ';

  @override
  String get requestButton => 'SOLICITAR';

  @override
  String get stopSearchTitle => 'Â¿DETENER BÃšSQUEDA?';

  @override
  String get stopSearchDesc =>
      'Si sales ahora, podrÃ­as perder el progreso de tu bÃºsqueda actual.';

  @override
  String get initialClueTitle => 'PISTA INICIAL';

  @override
  String metersFromTarget(String meters) {
    return '${meters}m del objetivo';
  }

  @override
  String get restoreRealGps => 'RESTAURAR GPS REAL';

  @override
  String get gpsIssuesPrompt => 'Â¿PROBLEMAS CON EL GPS? ESTOY AQUÃ';

  @override
  String get youAreInZone => 'Â¡ESTÃS EN LA ZONA!';

  @override
  String get scanEventQr => 'Escanea el QR del evento';

  @override
  String get waitingRoom => 'SALA DE ESPERA';

  @override
  String get countdownFinished => 'CUENTA REGRESIVA FINALIZADA';

  @override
  String get getReady => 'PREPÃRATE';

  @override
  String get waitingPlayers => 'ESPERANDO JUGADORES...';

  @override
  String get adventureStartsSoon => 'LA AVENTURA COMIENZA PRONTO';

  @override
  String waitingPlayersDesc(String min) {
    return 'Iniciamos cuando lleguen $min jugadores\no cuando la sala estÃ© llena.';
  }

  @override
  String get waitingAdminDesc =>
      'El contador ha terminado.\nEsperando seÃ±al del administrador para iniciar el evento...';

  @override
  String get treasureAwaitsDesc =>
      'El tesoro aguarda por el mÃ¡s valiente.\nMantÃ©nte alerta.';

  @override
  String get waitingManualStart => 'ESPERANDO INICIO MANUAL';

  @override
  String get startingSoon => 'Iniciando...';

  @override
  String get minPlayersToStartLabel => 'jugadores mÃ­nimos para comenzar';

  @override
  String get adminMustPressPlay => 'El administrador debe presionar ';

  @override
  String participantsCount(String count, String max) {
    return 'Participantes: $count / $max';
  }

  @override
  String get eventCancelled => 'Evento Cancelado';

  @override
  String get eventCanceledByAdminDesc =>
      'La partida ha sido cancelada por un administrador.';

  @override
  String notEnoughPlayersDesc(String min, String count) {
    return 'No se inscribieron suficientes jugadores antes de que finalizara el tiempo.\n\nSe necesitaban $min jugadores y solo se inscribieron $count.';
  }

  @override
  String get backToRooms => 'VOLVER A SALAS';

  @override
  String get daysLabel => 'DÃAS';

  @override
  String get hoursLabel => 'HRS';

  @override
  String get minutesLabel => 'MIN';

  @override
  String get secondsLabel => 'SEG';

  @override
  String get timeRemaining => 'TIEMPO RESTANTE';

  @override
  String get daysShort => 'd';

  @override
  String get hoursShort => 'h';

  @override
  String get minutesShort => 'm';

  @override
  String get secondsShort => 's';

  @override
  String get requestSentMsg =>
      'Â¡Solicitud enviada! Espera la aprobaciÃ³n del administrador.';

  @override
  String get alreadyRequestedMsg =>
      'Ya tienes una solicitud pendiente para este evento.';

  @override
  String get alreadyParticipantMsg =>
      'Â¡Ya eres participante de este evento! Puedes empezar a jugar.';

  @override
  String eventFullMsg(String max) {
    return 'Â¡Evento lleno! El lÃ­mite es de $max participantes. Puedes entrar como espectador.';
  }

  @override
  String get enterButton => 'ENTRAR';

  @override
  String get suspendedMsg =>
      'Has sido suspendido de esta competencia. No puedes participar.';

  @override
  String unexpectedError(String error) {
    return 'Error inesperado: $error';
  }

  @override
  String get requestStatusTitle => 'Estado de la solicitud';

  @override
  String get enterGame => 'ENTRAR AL JUEGO';

  @override
  String get newRadioMessage => 'Â¡NUEVO MENSAJE DE RADIO!';

  @override
  String get tuningFrequency => 'Sintonizando frecuencia...';

  @override
  String get requestedAccessTo => 'Has solicitado acceso a:';

  @override
  String get statusLabel => 'ESTADO:';

  @override
  String get participantsLabel => 'PARTICIPANTES:';

  @override
  String get pendingStatus => 'PENDIENTE';

  @override
  String get rejectedStatus => 'RECHAZADA';

  @override
  String get requestToJoin => 'SOLICITAR UNIRME';

  @override
  String get viewStatus => 'VER ESTADO';

  @override
  String get requestApproved => 'Â¡SOLICITUD APROBADA!';

  @override
  String get enteringEvent => 'Entrando al evento...';

  @override
  String welcomePlayer(String name) {
    return 'Â¡Bienvenido $name!';
  }

  @override
  String get competitionStartsIn => 'LA COMPETENCIA INICIA EN:';

  @override
  String get competitionInProgress => 'Â¡COMPETENCIA EN CURSO!';

  @override
  String get runForClues => 'Â¡Corre a buscar las pistasÃ­!';

  @override
  String get wouldYouLikeToParticipate => 'Â¿Te gustarÃ­a participar?';

  @override
  String get sendRequestToAdmin =>
      'EnvÃ­a tu solicitud para que el administrador la revise.';

  @override
  String get sendRequestButton => 'ENVIAR SOLICITUD';

  @override
  String get viewRequestStatus => 'VER ESTADO DE SOLICITUD';

  @override
  String get playerAlreadyFinished =>
      'â›” Este jugador ya terminÃ³ la carrera.';

  @override
  String get couldNotLaunchPower => 'No se pudo lanzar el poder';

  @override
  String get raceFinishedNoPowers =>
      'Â¡Carrera terminada! No puedes usar poderes.';

  @override
  String get targetFinishedRace => 'El objetivo ya terminÃ³ la carrera.';

  @override
  String get previousButton => 'Anterior';

  @override
  String get cancelButton => 'CANCELAR';

  @override
  String get notEnoughCloves =>
      'No tienes trÃ©boles suficientes. Recarga en la tienda.';

  @override
  String get invalidQrCode => 'CÃ³digo QR no vÃ¡lido';

  @override
  String get gameInitError => 'Error al inicializar el juego.';

  @override
  String get emailVerifiedMsg =>
      'Email verificado correctamente. Â¡Bienvenido!';

  @override
  String get emailNotVerifiedMsg => 'AÃºn no has verificado tu email.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get locationSearch => 'BÃºsqueda por UbicaciÃ³n';

  @override
  String get physicalPresenceRequired =>
      'Esta pista requiere presencia fÃ­sica.';

  @override
  String get clueCompletedMsg => 'Â¡Pista completada correctamente!';

  @override
  String get turboModeActivated => 'Â¡MODO TURBO ACTIVADO! ðŸŠðŸ’¨';

  @override
  String get notPrimeAlarm => 'Â¡ALARMA! No es Primo. -1 Vida';

  @override
  String get calculationError => 'Â¡ERROR DE CÃLCULO! -1 Vida';

  @override
  String get incorrectAlarm => 'Â¡INCORRECTO! -1 Vida';

  @override
  String get noFlagsLeft => 'No quedan banderas ðŸš©';

  @override
  String get errorMinusLife => 'Â¡ERROR! -1 Vida';

  @override
  String get failedKeepSearching => 'Â¡Fallaste! Sigue buscando.';

  @override
  String get speedIncreased => 'Â¡VELOCIDAD AUMENTADA!';

  @override
  String get crashMinusLife => 'Â¡CRASH! -1 Vida. Tiempo reiniciado.';

  @override
  String get modesTitle => 'MODOS';

  @override
  String get howToPlayToday => 'Â¿CÃ³mo deseas jugar hoy?';

  @override
  String get presencialMode => 'MODO PRESENCIAL';

  @override
  String get presencialDesc => 'Aventura real con GPS y cÃ³digos QR.';

  @override
  String get onlineDesc => 'Juega desde cualquier lugar.';

  @override
  String get verificationRequiredTitle => 'VERIFICACIÃ“N REQUERIDA';

  @override
  String get verificationRequiredDesc =>
      'Debes verificar tu correo electrÃ³nico antes de acceder a las diferentes secciones.\n\nRevisa tu bandeja de entrada o dirÃ­gete a tu perfil para actualizar o reenviar el enlace de verificaciÃ³n.';

  @override
  String get trainingDesc => 'Practica y sube de nivel.';

  @override
  String get noCoordsError => 'Error: La pista no tiene coordenadas definidas.';

  @override
  String get clueNotFoundError => 'Error: Pista no encontrada.';

  @override
  String get locationDisabled =>
      'Los servicios de ubicaciÃ³n estÃ¡n desactivados.';

  @override
  String get locationDenied => 'Permiso de ubicaciÃ³n denegado.';

  @override
  String get locationPermanentlyDenied =>
      'Los permisos de ubicaciÃ³n estÃ¡n denegados permanentemente.';

  @override
  String get locationFound => 'Â¡UbicaciÃ³n Encontrada!';

  @override
  String get coldLabel => 'â„ï¸ FRÃO';

  @override
  String get lukewarmLabel => 'ðŸŒ¡ï¸ TIBIO';

  @override
  String get hotLabel => 'ðŸ”¥ CALIENTE';

  @override
  String get veryNearLabel => 'ðŸŽ¯ Â¡MUY CERCA!';

  @override
  String get metersLabel => 'metros';

  @override
  String get approachLocationHint =>
      'AcÃ©rcate a la ubicaciÃ³n indicada para desbloquear.';

  @override
  String get scanQrTitle => 'ESCANEAR QR';

  @override
  String get findClueQrHint => 'Busca el cÃ³digo QR de la pista';

  @override
  String get pointCameraQrHint => 'Apunta la cÃ¡mara al cÃ³digo QR';

  @override
  String get automaticScanHint => 'El escaneo es automÃ¡tico';

  @override
  String get processingLabel => 'Procesando...';

  @override
  String minigameLoadError(String error) {
    return 'Error: No se pudo cargar el misiÃ³n. $error';
  }

  @override
  String get cooldownActiveTitle => 'Cooldown activo';

  @override
  String waitCooldownDesc(String seconds) {
    return 'Espera $seconds s para volver a entrar al misiÃ³n.';
  }

  @override
  String get nextButton => 'Siguiente';

  @override
  String get storyTitle => 'Protocolo Asthoria';

  @override
  String get storySubtitle => 'El Salto del Tiempo';

  @override
  String get storyDescription =>
      'AÃ±o 2412. Te despiertas en una ciudad de neÃ³n y metal frÃ­o. No recuerdas cÃ³mo llegaste aquÃ­, pero tu armadura de caballero desentona con las pantallas hologrÃ¡ficas que te rodean.\n\nUn anciano que se hace llamar \"El Arquitecto\" te contacta por un visor: un experimento de alquimia prohibida te lanzÃ³ al futuro.\n\nPara volver a tu hogar en el Reino de Asthoria, debes localizar 9 Fallas Temporales (cÃ³digos QR) y extraer su energÃ­a a travÃ©s de simulaciones de datos.';

  @override
  String get skipButton => 'Saltar';

  @override
  String get startButton => 'COMENZAR';

  @override
  String get noBalance => 'Sin Saldo';

  @override
  String limitReachedMsg(String count, String name) {
    return 'LÃ­mite alcanzado: mÃ¡ximo $count $name por evento.';
  }

  @override
  String purchaseSuccessMsg(String name, String price) {
    return 'Â¡$name comprado con $price trÃ©boles!';
  }

  @override
  String get historyTitle => 'HISTORIAL';

  @override
  String get filterSuccessful => 'Exitoso';

  @override
  String get filterPending => 'Pendiente';

  @override
  String get filterCancelled => 'Cancelado';

  @override
  String get filterExpired => 'Expirado';

  @override
  String get paymentCompleted => 'Pago completado. Actualizando...';

  @override
  String get stripeNotAvailable =>
      'Los pagos no estÃ¡n disponibles en esta plataforma.';

  @override
  String get resumingPayment => 'Retomando pago...';

  @override
  String get unknownError => 'Error desconocido';

  @override
  String get invalidServerResponse => 'Respuesta invÃ¡lida del servidor';

  @override
  String get couldNotOpenPaymentUrl => 'No se pudo abrir la URL de pago';

  @override
  String get couldNotRecoverPaymentData =>
      'No se pudo recuperar los datos de pago. Intenta crear una nueva compra.';

  @override
  String get completePaymentWebWarning =>
      'Para completar este pago en web, por favor crea una nueva compra.';

  @override
  String get paymentCompletedSuccess =>
      'Pago completado exitosamente. Actualizando...';

  @override
  String get paymentVerified => 'Â¡Pago verificado! Actualizando saldo...';

  @override
  String get expiresShort => 'Expira';

  @override
  String get noMovementsYet => 'No tienes movimientos aÃºn.';

  @override
  String get noTransactionsFilter => 'No hay transacciones';

  @override
  String get cancellingWithdrawal => 'Cancelando retiro y devolviendo saldo...';

  @override
  String get cancellingOrder => 'Cancelando orden...';

  @override
  String errorLoadingHistory(String error) {
    return 'Error cargando historial: $error';
  }

  @override
  String get completePayment => 'Completar Pago';

  @override
  String get viewInvoice => 'Ver Factura';

  @override
  String get openPaymentGateway => 'Abrir pasarela de pago';

  @override
  String get iAlreadyCompletedPayment => 'Ya completÃ© mi pago';

  @override
  String get initializingPaymentEngine => 'Inicializando motor de pagos...';

  @override
  String get welcomeTitle => 'Â¡Bienvenido!';

  @override
  String get shopWelcomeDesc => 'Compra poderes para tu aventura';

  @override
  String get insufficientCoins =>
      'No tienes suficientes monedas para esta cantidad';

  @override
  String get purchaseSuccess => 'Â¡Compra Exitosa!';

  @override
  String get purchasesSuccess => 'Â¡Compras ExitosasÃ­!';

  @override
  String obtainedItem(String count, String name) {
    return 'Has obtenido $count x $name';
  }

  @override
  String get shopErrorEvent => 'Error: Debes estar en un evento para comprar.';

  @override
  String get somePurchasesFailed =>
      'Algunas compras fallaron o alcanzaste un lÃ­mite.';

  @override
  String get betVictoryCommission => 'COMISION POR APUESTAS A TU VICTORIA';

  @override
  String get attackCommission => 'COMISIÃ“N POR ATAQUE';

  @override
  String get prizeObtained => 'PREMIO OBTENIDO';

  @override
  String get betWinnings => 'GANANCIA DE APUESTA';

  @override
  String get powerPurchase => 'COMPRA DE PODER';

  @override
  String get eventEntry => 'ENTRADA A EVENTO';

  @override
  String get cloverPayment => 'PAGO CON TRÃ‰BOLES';

  @override
  String get cloverPurchase => 'COMPRA DE TRÃ‰BOLES';

  @override
  String get balanceWithdrawal => 'RETIRO DE SALDO';

  @override
  String get balanceRecharge => 'RECARGA DE SALDO';

  @override
  String get genericTransaction => 'TRANSACCIÃ“N';

  @override
  String get securePayment => 'Pago Seguro';

  @override
  String get webviewWebNotice =>
      'La pasarela de pagos se abre en una pestaÃ±a nueva por seguridad del navegador.';

  @override
  String get webviewLaunchErrorManual =>
      'No se pudo abrir automÃ¡ticamente la pasarela. Usa el botÃ³n para reintentar.';

  @override
  String get webviewLaunchErrorTabs =>
      'No se pudo abrir la pasarela en una nueva pestaÃ±a. Usa el botÃ³n para reintentar.';

  @override
  String get availableProducts => 'Productos Disponibles';

  @override
  String get noProductsAvailable =>
      'No hay productos disponibles por el momento.';

  @override
  String get insufficientBalanceToProcess =>
      'Saldo insuficiente al procesar el pago.';

  @override
  String get errorProcessingPayment => 'Error procesando el pago.';

  @override
  String get bet => 'Apostar';

  @override
  String get myBets => 'Mis Apuestas';

  @override
  String get devBypassTitle => 'Bypass de Desarrollo';

  @override
  String get devBypassDesc =>
      'Â¿Saltar la validaciÃ³n QR? Este bypass solo estÃ¡ disponible para administradores.';

  @override
  String get devSkipQR => 'DEV: Saltar QR';

  @override
  String get confirm => 'Confirmar';

  @override
  String get cancelOrderTitle => 'Cancelar Orden';

  @override
  String get yesCancelLabel => 'SÃ, CANCELAR';

  @override
  String get upsSomethingFailed => 'Â¡UPS! ALGO FALLÃ“';

  @override
  String get anomalyDetected => 'ANOMALÃA DETECTADA';

  @override
  String get userNotIdentified => 'Usuario no identificado';

  @override
  String get errorUpdating => 'Error actualizando';

  @override
  String get defenseInUse => 'OTRA DEFENSA EN USO';

  @override
  String get globalStoreName => 'Tienda Global';

  @override
  String get globalStoreDesc =>
      'CatÃ¡logo de poderes disponibles para el evento online.';

  @override
  String get mall => 'Mall';

  @override
  String get goToMall => 'Ir al Mall';

  @override
  String get noGamePlayerIdTitle => 'Sin gamePlayerId';

  @override
  String get noGamePlayerIdMessage => 'AÃºn no entras al evento activo';

  @override
  String errorSendingBlur(String error) {
    return 'Error enviando Pantalla Borrosa: $error';
  }

  @override
  String get noVictimsTitle => 'Sin VÃ­ctimas';

  @override
  String get noVictimsMessage =>
      'No hay otros jugadores disponibles para sabotear.';

  @override
  String get selectYourVictim => 'SELECCIONA TU VÃCTIMA';

  @override
  String get rivalNoGamePlayerId => 'El rival no tiene gamePlayerId';

  @override
  String attackSentTo(String name) {
    return 'Â¡Ataque enviado correctamente a $name!';
  }

  @override
  String powerActivated(String name) {
    return 'Â¡$name activado correctamente!';
  }

  @override
  String get cannotUsePowerFinished =>
      'âš ï¸ No puedes usar poderes porque ya terminaste la carrera.';

  @override
  String get targetFinished => 'âš ï¸ El objetivo ya terminÃ³ la carrera.';

  @override
  String get errorUsingItem =>
      'Error: No se pudo usar el objeto (Â¿Sin municiÃ³n o error de conexiÃ³n?)';

  @override
  String get visitStoreToBuy => 'Visita La Tiendita para comprar poderes';

  @override
  String get attackSent => 'Â¡ATAQUE ENVIADO!';

  @override
  String get usedLabel => 'Â¡USADO!';

  @override
  String get launchedLabel => 'Â¡LANZADO!';

  @override
  String targetLabel(Object name) {
    return 'Objetivo: $name';
  }

  @override
  String get operationCancelled => 'OperaciÃ³n cancelada o pendiente.';

  @override
  String get notAuthenticated => 'Error: No hay usuario autenticado.';

  @override
  String get scanQR => 'ESCANEAR QR';

  @override
  String get errorCreatingStripeAccount =>
      'No se pudo crear la cuenta de Stripe';

  @override
  String get errorGeneratingOnboardingLink =>
      'No se pudo generar el enlace de registro';

  @override
  String get errorOpeningBrowser => 'No se pudo abrir el navegador';

  @override
  String get errorCancelling => 'Error al cancelar';

  @override
  String get paymentMethodNotAvailable =>
      'MÃ©todo no disponible por el momento';

  @override
  String get noWithdrawalPlans => 'No hay planes de retiro disponibles';

  @override
  String get exchangeMaintenanceTitle =>
      'El sistema de cambio estÃ¡ en mantenimiento temporal.';

  @override
  String get exchangeMaintenanceDesc =>
      'Los retiros no estÃ¡n disponibles en este momento.';

  @override
  String get confirmWithdrawal => 'Confirmar Retiro';

  @override
  String get inMaintenance => 'En Mantenimiento';

  @override
  String get withdrawalInProcess => 'Retiro en proceso. Se confirmara pronto.';

  @override
  String get withdrawalSuccess => 'Â¡Retiro procesado exitosamente!';

  @override
  String get stripeVerified => 'Cuenta de Stripe Verificada';

  @override
  String get completeStripeRegistration => 'COMPLETAR REGISTRO STRIPE';

  @override
  String get receiveStripePayments => 'RECIBIR PAGOS POR STRIPE';

  @override
  String get missingStripeData =>
      'Faltan datos para habilitar tus cobros automÃ¡ticamente.';

  @override
  String get linkStripeAccount =>
      'Vincula tu cuenta para retirar tus premios de forma instantÃ¡nea.';

  @override
  String get continueLabel => 'CONTINUAR';

  @override
  String get linkNow => 'VINCULAR AHORA';

  @override
  String get automatedStripeNote =>
      'Tu cuenta estÃ¡ vinculada. El dinero se enviarÃ¡ automÃ¡ticamente a tu balance de Stripe.';

  @override
  String get fakeGpsTitle => 'â›” UbicaciÃ³n Falsa';

  @override
  String get errorJoiningEvent => 'Error al inscribirse. Intenta de nuevo.';

  @override
  String get eventFullTitle => 'Â¡EVENTO LLENO!';

  @override
  String eventFullDesc(Object val) {
    return 'El cupo de jugadores activos ($val) ha sido alcanzado.';
  }

  @override
  String get spectatorAlternative =>
      'No te preocupes, aÃºn puedes vivir la experiencia desde el modo espectador.';

  @override
  String get spectatorModeCaps => 'MODO ESPECTADOR';

  @override
  String get backToHomeCaps => 'VOLVER AL INICIO';

  @override
  String get suspendedObserve => 'ðŸš« SUSPENDIDO - OBSERVAR';

  @override
  String get allModality => 'Todos';

  @override
  String get presencialModality => 'Presencial';

  @override
  String get onlineModality => 'Online';

  @override
  String get modes => 'Modalidades';

  @override
  String get store => 'Tienda';

  @override
  String get exitApp => 'Salir de la App';

  @override
  String get comingSoonCaps => 'PRÃ“XIMAMENTE';

  @override
  String get errorUsingPower => 'Error al usar el poder';

  @override
  String get congratulations => 'Â¡FELICIDADES!';

  @override
  String get results => 'Resultados';

  @override
  String youHaveWon(String amount) {
    return 'Has ganado $amount';
  }

  @override
  String get noPrizesWon => 'No obtuviste premios en este evento.';

  @override
  String get powerShop => 'TIENDA DE PODERES';

  @override
  String get noPowersAvailable => 'No hay poderes disponibles';

  @override
  String get maxed => 'MÃXIMO';

  @override
  String buyPowerQuestion(String name) {
    return 'Â¿Comprar $name?';
  }

  @override
  String priceWithClovers(String amount) {
    return '$amount trÃ©boles';
  }

  @override
  String yourBalance(String amount) {
    return 'Tu saldo: $amount';
  }

  @override
  String get cloversPremiumWarning => 'Los trÃ©boles son moneda premium';

  @override
  String get insufficientCloversStore =>
      'TrÃ©boles insuficientes. Recarga en la tienda.';

  @override
  String get transactionFailed => 'La transacciÃ³n no pudo completarse';

  @override
  String get powerFreeze => 'Congelar';

  @override
  String get powerShield => 'Escudo';

  @override
  String get powerInvisibility => 'Invisible';

  @override
  String get powerLifeSteal => 'Robar Vida';

  @override
  String get powerBlurScreen => 'Difuminar';

  @override
  String get powerReturn => 'Retornar';

  @override
  String get powerBlackScreen => 'Pantalla Negra';

  @override
  String get powerExtraLife => 'Vida Extra';

  @override
  String get powerBlackScreenDesc => 'Ciega al rival por 25s';

  @override
  String get powerBlurScreenDesc =>
      'Aplica un efecto borroso sobre la pantalla de todos los rivales.';

  @override
  String get powerExtraLifeDesc => 'Recupera una vida perdida';

  @override
  String get powerReturnDesc => 'Devuelve el ataque al origen';

  @override
  String get powerFreezeDesc => 'Congela al rival por 30s';

  @override
  String get powerShieldDesc => 'Bloquea sabotajes por 120s';

  @override
  String get powerLifeStealDesc => 'Roba una vida a un rival';

  @override
  String get powerInvisibilityDesc => 'Te vuelve invisible por 45s';

  @override
  String get trainingCompleted => 'Entrenamiento Completado';

  @override
  String get quickShopTitle => 'TIENDA RÃPIDA';

  @override
  String cloverCollectedMsg(Object current, Object total) {
    return 'Has recolectado el trÃ©bol $current de $total.';
  }

  @override
  String get nextLocation => 'PRÃ“XIMA UBICACIÃ“N';

  @override
  String get masteredMinigameTraining =>
      'Has dominado el entrenamiento de este minijuego.';

  @override
  String get nextMissionUnlocked =>
      'Â¡Siguiente misiÃ³n desbloqueada en el mapa!';

  @override
  String get backToMap => 'VOLVER AL MAPA';

  @override
  String get errorLabel => 'Error';

  @override
  String get quickShop => 'TIENDA RÃPIDA';

  @override
  String get player => 'Jugador';

  @override
  String itemPurchasedMsg(String icon, String name) {
    return '$icon $name comprado';
  }

  @override
  String get max => 'MÃX';

  @override
  String get allMissionsCompleted => 'Has completado todas las misiones.';

  @override
  String get go => 'Â¡YA!';

  @override
  String get letsPlay => 'Â¡A JUGAR!';

  @override
  String get errorNetwork =>
      'Revisa tu conexiÃ³n a internet, la aventura no puede comenzar sin conexiÃ³n.';

  @override
  String get errorEmailRegistered =>
      'Este correo ya estÃ¡ registrado. Intenta iniciar sesiÃ³n.';

  @override
  String get errorInvalidCredentials =>
      'Credenciales incorrectas. Verifica tu email y contraseÃ±a.';

  @override
  String get errorUserNotFound =>
      'No existe una cuenta con este correo electrÃ³nico.';

  @override
  String get errorPasswordTooShort => 'La contraseÃ±a es muy corta.';

  @override
  String get errorPasswordSameAsOld =>
      'La nueva contraseÃ±a debe ser diferente a la anterior.';

  @override
  String get errorAccountSuspended =>
      'Tu cuenta ha sido suspendida permanentemente.';

  @override
  String errorUnexpected(String message) {
    return 'OcurriÃ³ un error inesperado ($message)';
  }

  @override
  String stripePaymentFailed(String message) {
    return 'El pago fallÃ³: $message';
  }

  @override
  String get stripeViewMore => 'VER MÃS';

  @override
  String get stripeRejectionDetail => 'Detalle del Rechazo';

  @override
  String stripeErrorCode(String code) {
    return 'CÃ³digo de Error: $code';
  }

  @override
  String stripeDeclineReason(String reason) {
    return 'RazÃ³n del Rechazo: $reason';
  }

  @override
  String stripeStripeMessage(String message) {
    return 'Mensaje de la Pasarela: $message';
  }

  @override
  String get stripeSuggestion => 'Verifica tu saldo o contacta a tu banco.';

  @override
  String get stripeUnderstood => 'ENTENDIDO';

  @override
  String get stripeProcessError => 'Error de Procesamiento';

  @override
  String get stripeUnexpectedError =>
      'OcurriÃ³ un error inesperado durante el pago.';

  @override
  String get missionUnlocked => 'MisiÃ³n desbloqueada';

  @override
  String mineDetonated(String count) {
    return 'Â¡Mina detonada! Escudos restantes: $count';
  }

  @override
  String get genericErrorMinusLife => 'Â¡ERROR! -1 Vida';

  @override
  String get incorrectMinusLife => 'Â¡INCORRECTO! -1 Vida';

  @override
  String get targetAlreadyFinished => 'El objetivo ya terminÃ³ la carrera.';

  @override
  String get noMoreFlags => 'No quedan banderas ðŸš©';

  @override
  String get timeUp => 'Â¡Tiempo agotado!';

  @override
  String get boomNoShields => 'Â¡BOOM! Te quedaste sin escudos.';

  @override
  String get outOfGlobalLives => 'Te has quedado sin vidas globales.';

  @override
  String get explosionTitle => 'Â¡EXPLOSIÃ“N!';

  @override
  String lostALifeMsg(String reason) {
    return '$reason\nHas perdido 1 vida.';
  }

  @override
  String get livesObtained => 'Â¡VIDAS OBTENIDAS!';

  @override
  String get canContinuePlaying => 'Puedes continuar jugando.';

  @override
  String get tapToOpenLongPressToFlag =>
      'Toca para abrir. MantÃ©n para marcar ðŸš©';

  @override
  String get tapOnlyPrimeNumbers => 'TOCA SOLO LOS NÃšMEROS PRIMOS';

  @override
  String figuresLabel(String count, String total) {
    return 'Cifras: $count / $total';
  }

  @override
  String get outOfTime => 'Se acabÃ³ el tiempo.';

  @override
  String get alarmNotPrime => 'Activaste una alarma (No primo).';

  @override
  String get lostLifeReason => 'Has perdido 1 vida.';

  @override
  String get liveRace => 'ðŸ CARRERA EN VIVO';

  @override
  String get surrender => 'RENDIRSE';

  @override
  String get tapAvatarHint => 'ðŸ‘† Toca un avatar para usar poderes';

  @override
  String get finishLine => 'META';

  @override
  String get startLine => 'START';

  @override
  String get executingPower => 'Ejecutando poder...';

  @override
  String get powerLaunchError => 'No se pudo lanzar el poder';

  @override
  String get youLabel => 'TÃš';

  @override
  String get yourself => 'Ti mismo';

  @override
  String get rival => 'Rival';

  @override
  String get waitingRoomNoPowers =>
      'â›” Ya terminaste la carrera. No puedes usar poderes en la sala de espera.';

  @override
  String get hitWall => 'Â¡Chocaste con la pared!';

  @override
  String get hitSelf => 'Â¡Te mordiste la cola!';

  @override
  String get hitRock => 'Â¡Chocaste con una roca!';

  @override
  String crashAttemptsLeft(String count) {
    return 'Â¡Choque! Intentos restantes: $count. Reiniciando...';
  }

  @override
  String get outOfAttempts => 'Â¡Agotaste tus intentos!';

  @override
  String get failedTitle => 'Â¡FALLASTE!';

  @override
  String get howMuchIs => 'CUÃNTO ES';

  @override
  String get ofLabel => 'DE';

  @override
  String get chooseResult => 'ELIGE EL RESULTADO';

  @override
  String get progressHeader => 'PROGRESO';

  @override
  String get timeHeader => 'TIEMPO';

  @override
  String get wrongCalculationNoLives => 'CÃ¡lculo errÃ³neo. Sin vidas.';

  @override
  String versionLabel(String number) {
    return 'VersiÃ³n $number';
  }

  @override
  String get updatesTitle => 'Â¿QuÃ© hay de nuevo?';

  @override
  String get anomaliesDetected =>
      'DetecciÃ³n de nuevas anomalÃ­as corregidas y optimizaciones de red completadas:';

  @override
  String get performanceImprovements =>
      'Mejoras de rendimiento y correcciÃ³n de errores generales.';

  @override
  String get cloverObtained => 'TRÃ‰BOL OBTENIDO';

  @override
  String goldenClover(String number) {
    return 'TrÃ©bol Dorado $number';
  }

  @override
  String get skipLabel => 'SALTAR';

  @override
  String get systemUpdated => 'SISTEMA ACTUALIZADO';

  @override
  String get receivedAndUnderstood => 'RECIBIDO Y ENTENDIDO';

  @override
  String get incorrectAnswer => 'RESPUESTA INCORRECTA';

  @override
  String get guessTheMovie => 'ADIVINA LA PELÃCULA';

  @override
  String get failTryAgain => 'Â¡Fallaste! Sigue buscando.';

  @override
  String get avoidBombs => 'Â¡Evita las bombasÃ­!';

  @override
  String get drawTitle => 'Â¡EMPATE!';

  @override
  String get drawMessage => 'Nadie gana esta ronda.\nÂ¡IntÃ©ntalo de nuevo!';

  @override
  String get fakeGpsDetected => 'UbicaciÃ³n Falsa Detectada';

  @override
  String get verifyCode => 'VERIFICAR CÃ“DIGO';

  @override
  String giftReceived(String name, String power) {
    return 'Â¡$name te ha regalado un $power!';
  }

  @override
  String get invalidSession => 'SesiÃ³n no vÃ¡lida.';

  @override
  String get suspendedMessage =>
      'EstÃ¡s suspendido de esta competencia. Solo puedes observar.';

  @override
  String entryFeeMessage(String fee) {
    return 'Este evento requiere una inscripciÃ³n de $fee trÃ©boles';
  }

  @override
  String get serveCocktail => 'SERVIR CÃ“CTEL';

  @override
  String get criticalError => 'ERROR CRÃTICO';

  @override
  String get syncFailure => 'FALLO DE SINCRONÃA';

  @override
  String get captureTheNumber => 'CAPTURA EL NÃšMERO';

  @override
  String get avoidTheBombs => 'Â¡Evita las bombasÃ­!';

  @override
  String get loadingChallenge => 'Cargando desafÃ­o...';

  @override
  String get whatIsTheCapital => 'Â¿CUÃL ES LA CAPITAL DE ESTA BANDERA?';

  @override
  String get activeShieldMsg => 'Escudo Activo: BloquearÃ¡ el prÃ³ximo ataque';

  @override
  String get mustLoginToSpectate => 'Debes iniciar sesiÃ³n para observar.';

  @override
  String get droneCrash => 'Â¡Dron estrellado!';

  @override
  String get whichResultIsGreater => 'Â¿CuÃ¡l resultado es MAYOR?';

  @override
  String get wrongChoiceNoLives => 'ElecciÃ³n incorrecta. Sin vidas.';

  @override
  String get changeModeOrExit =>
      'Puedes cambiar de modo de juego o salir de la aplicaciÃ³n.';

  @override
  String get storyTitle1 => 'TrÃ©bol Dorado 1';

  @override
  String get storySubtitle1 => 'El Despertar';

  @override
  String get storyTitle2 => 'TrÃ©bol Dorado 2';

  @override
  String get storySubtitle2 => 'El CÃ³digo de Acceso';

  @override
  String get storyTitle3 => 'TrÃ©bol Dorado 3';

  @override
  String get storySubtitle3 => 'Archivos HistÃ³ricos';

  @override
  String get storyTitle4 => 'TrÃ©bol Dorado 4';

  @override
  String get storySubtitle4 => 'La SeÃ±al Oculta';

  @override
  String get storyTitle5 => 'TrÃ©bol Dorado 5';

  @override
  String get storySubtitle5 => 'Laberinto Urbano';

  @override
  String get storyTitle6 => 'TrÃ©bol Dorado 6';

  @override
  String get storySubtitle6 => 'Realidad Codificada';

  @override
  String get storyTitle7 => 'TrÃ©bol Dorado 7';

  @override
  String get storySubtitle7 => 'El Nexo';

  @override
  String get storyTitle8 => 'TrÃ©bol Dorado 8';

  @override
  String get storySubtitle8 => 'Paradoja Final';

  @override
  String get storyTitle9 => 'TrÃ©bol Dorado 9';

  @override
  String get storySubtitle9 => 'SoberanÃ­a Global';

  @override
  String get storyDesc1 =>
      'El mapa de tu reino estÃ¡ corrupto en la base de datos del futuro. DeberÃ¡s reconstruirlo pieza por pieza para calibrar tu brÃºjula temporal.';

  @override
  String get storyDesc2 =>
      'La terminal de seguridad no reconoce tu lenguaje antiguo. DeberÃ¡s descifrar las palabras clave antes de que el sistema te bloquee permanentemente.';

  @override
  String get storyDesc3 =>
      'Para confirmar tu procedencia, el ordenador central te pondrÃ¡ a prueba sobre los sÃ­mbolos de los reinos que dejaron de existir hace siglos.';

  @override
  String get storyDesc4 =>
      'El camino hacia la zona de carga estÃ¡ plagado de peligros ocultos. DeberÃ¡s avanzar con extrema precauciÃ³n para no activar las defensas automÃ¡ticas.';

  @override
  String get storyDesc5 =>
      'Los circuitos de la ciudad estÃ¡n al lÃ­mite. DeberÃ¡s navegar por el flujo de informaciÃ³n sin tocar las paredes de datos o el sistema colapsarÃ¡.';

  @override
  String get storyDesc6 =>
      'Una imagen de tu castillo estÃ¡ fragmentada por el tiempo. DeberÃ¡s restaurarla completamente para anclar tu mente al pasado.';

  @override
  String get storyDesc7 =>
      'El futuro estÃ¡ intentando engaÃ±arte con una copia falsa de tu realidad. DeberÃ¡s encontrar las anomalÃ­as en la matriz para romper el encantamiento.';

  @override
  String get storyDesc8 =>
      'Un Ãºltimo ajuste de sistemas antes de la gran apertura del portal. Cada segundo cuenta.';

  @override
  String get storyDesc9 =>
      'La realidad se estÃ¡ desmoronando mientras el portal se abre. DeberÃ¡s estabilizar la brecha cuÃ¡ntica con precisiÃ³n perfecta para permitir tu regreso a Asthoria.';

  @override
  String get establishConnection => 'ESTABLECER CONEXIÃ“N';

  @override
  String get calibratingSystems => 'SISTEMAS CALIBRANDO...';

  @override
  String get calculationErrorMinusLife => 'Â¡Error de cÃ¡lculo! -1 vida';

  @override
  String incorrectAttemptsLeft(int count) {
    return 'Incorrecto. Te quedan $count intentos.';
  }

  @override
  String merchandiseError(String message) {
    return 'Error de MercancÃ­a: $message';
  }

  @override
  String errorGeneral(String message) {
    return 'Error: $message';
  }

  @override
  String get moduleUnderDevelopment => 'MÃ³dulo en desarrollo';

  @override
  String get noProductsConfigured => 'No hay productos configurados aÃºn.';

  @override
  String get deleteProduct => 'Eliminar Producto';

  @override
  String deleteProductConfirm(String name) {
    return 'Â¿EstÃ¡s seguro de que deseas eliminar \'$name\'?';
  }

  @override
  String get saveLabel => 'GUARDAR';

  @override
  String get cancelLabel => 'Cancelar';

  @override
  String get approveLabel => 'APROBAR';

  @override
  String get rejectLabel => 'RECHAZAR';

  @override
  String get markAsSent => 'MARCAR ENVIADO';

  @override
  String get markAsDelivered => 'MARCAR ENTREGADO';

  @override
  String get whatCountryIsThisFlag => 'Â¿DE QUÃ‰ PAÃS ES ESTA BANDERA?';

  @override
  String get eventLocationNotDefined =>
      'El evento no tiene ubicaciÃ³n definida.';

  @override
  String get noRedemptionsInStatus => 'No hay solicitudes en este estado.';

  @override
  String get bronzeLevel => 'Bronce';

  @override
  String get silverLevel => 'Plata';

  @override
  String get goldLevel => 'Oro';

  @override
  String get saveSponsor => 'GUARDAR SPONSOR';

  @override
  String get redemptionRequests => 'Solicitudes de Canje';

  @override
  String get processProductRequests =>
      'Procesa las solicitudes de productos de los usuarios.';

  @override
  String get attackBlocked => 'Â¡ATAQUE BLOQUEADO!';

  @override
  String get shieldBroken => 'Â¡ESCUDO ROTO!';

  @override
  String get attackWasBlocked => 'Â¡TU ATAQUE FUE BLOQUEADO!';

  @override
  String get exitEventTitle => 'Â¿Salir del Evento?';

  @override
  String get connectionLostDuringMinigame =>
      'Â¡Perdiste conexiÃ³n durante el misiÃ³n!\nHas perdido una vida.';

  @override
  String get shieldBrokenToast => 'ðŸ›¡ï¸ðŸ’” Â¡ESCUDO ROTO!';

  @override
  String get attackBlockedToast => 'ðŸ›¡ï¸ Â¡ATAQUE BLOQUEADO!';

  @override
  String get attackBlockedByEnemyToast => 'â›” Â¡TU ATAQUE FUE BLOQUEADO!';

  @override
  String get targetHadShield => 'El objetivo tenÃ­a un escudo activo';

  @override
  String youHaveLivesNow(int count) {
    return 'Ahora tienes $count vidas.\nPuedes continuar jugando.';
  }

  @override
  String get stillNoLives =>
      'AÃºn no tienes vidas.\nNecesitas comprar mÃ¡s vidas para continuar.';

  @override
  String get noLivesTitleLabel => 'Â¡SIN VIDAS!';

  @override
  String get exitEventMessage =>
      'Si sales ahora, podrÃ­as perder tu progreso o tu posiciÃ³n en el ranking.';

  @override
  String get connectionLostGeneral =>
      'Perdiste conexiÃ³n a internet.\nPor favor, reconÃ©ctate e inicia sesiÃ³n.';

  @override
  String get lowSignalLabel => 'SEÃ‘AL BAJA';

  @override
  String get reconnectingLabel => 'RECONECTANDO...';

  @override
  String get reconnectionFailedLabel => 'RECONEXIÃ“N FALLIDA';

  @override
  String get willBeDisconnected =>
      'SerÃ¡s desconectado si no se recupera la conexiÃ³n';

  @override
  String get exitLabel => 'SALIR';

  @override
  String get merchandiseManagementTitle => 'GestiÃ³n de MercancÃ­a';

  @override
  String get merchandiseManagementSubtitle =>
      'GestiÃ³n de imÃ¡genes y recursos de marca';

  @override
  String get newProduct => 'Nuevo Producto';

  @override
  String get editProduct => 'Editar Producto';

  @override
  String get deleteLabel => 'ELIMINAR';

  @override
  String get nameLabel => 'Nombre';

  @override
  String get subtitleLabel => 'SubtÃ­tulo (Opcional)';

  @override
  String get categoryLabel => 'CategorÃ­a';

  @override
  String get priceLabel => 'Precio (PTS)';

  @override
  String get imageUrlLabel => 'URL Imagen';

  @override
  String get descriptionLabel => 'DescripciÃ³n';

  @override
  String get stockLabel => 'Stock Disponible';

  @override
  String get sponsorSavedSuccessfully => 'Sponsor guardado correctamente';

  @override
  String get recommendedFormats => 'Formatos Recomendados';

  @override
  String get bannerGuideline => 'Banner: 1200x400px';

  @override
  String get logoGuideline => 'Logo: 512x512px';

  @override
  String get minigameAssetGuideline => 'Recurso Minijuego: PNG transparente';

  @override
  String get basicInformation => 'InformaciÃ³n BÃ¡sica';

  @override
  String get imagesAndAssets => 'ImÃ¡genes y Recursos';

  @override
  String get brandNameLabel => 'Nombre de Marca';

  @override
  String get activeVisibleInGame => 'Activo (visible en juego)';

  @override
  String get inactiveLabel => 'Inactivo';

  @override
  String get deleteSponsor => 'Eliminar Patrocinador';

  @override
  String get sponsorDeletedSuccessfully =>
      'Patrocinador eliminado correctamente';

  @override
  String get newSponsor => 'Nuevo Patrocinador';

  @override
  String get manageSponsors => 'Gestionar Patrocinadores';

  @override
  String get noSponsorsRegistered => 'No hay patrocinadores registrados';

  @override
  String get activeLabel => 'ACTIVO';

  @override
  String get auditTitle => 'AuditorÃ­a';

  @override
  String get errorLoadingLogs => 'Error cargando logs';

  @override
  String get actionLabel => 'AcciÃ³n';

  @override
  String get allLabel => 'Todas/os';

  @override
  String get adminLabel => 'Admin';

  @override
  String get anyDateLabel => 'Cualquier Fecha';

  @override
  String get noLogsFound => 'No se encontraron registros';

  @override
  String get registrationApproved => 'âœ… InscripciÃ³n aprobada';

  @override
  String get registrationRejected => 'ðŸš« InscripciÃ³n rechazada';

  @override
  String get droneCrashNoLives => 'Â¡Te estrellaste! Sin vidas.';

  @override
  String get youLost => 'Has perdido';

  @override
  String get surviveLabel => 'SOBREVIVE';

  @override
  String get timerLabel => 'TIEMPO';

  @override
  String get goalLabel => 'META';

  @override
  String get trueFalseChallenge => 'DESAFÃO VERDADERO O FALSO';

  @override
  String get aboutLabel => 'SOBRE:';

  @override
  String get realityLabel => 'LA REALIDAD:';

  @override
  String get timeOut => 'Se acabÃ³ el tiempo.';

  @override
  String get statementTrue => 'Â¡Correcto! Es verdad.';

  @override
  String get statementFalse => 'Â¡Correcto! Es falso.';

  @override
  String get incorrectAnswerMsg => 'Esa respuesta fue incorrecta.';

  @override
  String get tryAgainTitle => 'REINTENTAR';

  @override
  String get deleteClueTitle => 'Eliminar Pista';

  @override
  String get deleteClueConfirm =>
      'Â¿EstÃ¡s seguro de que quieres eliminar esta pista? Esta acciÃ³n no se puede deshacer.';

  @override
  String get clueDeleted => 'Pista eliminada';

  @override
  String get titleRequired => 'El tÃ­tulo es requerido';

  @override
  String get clueUpdated => 'Pista actualizada';

  @override
  String get clueAdded => 'Pista agregada';

  @override
  String get configTitle => 'CONFIGURACIÃ“N';

  @override
  String get minigameType => 'Tipo de MisiÃ³n';

  @override
  String get clueTitle => 'TÃ­tulo de la Pista';

  @override
  String get playerInstruction => 'InstrucciÃ³n para el Jugador';

  @override
  String get secretAnswer => 'Respuesta Secreta';

  @override
  String get xpReward => 'Recompensa XP';

  @override
  String get locationOptional => 'UBICACIÃ“N (OPCIONAL)';

  @override
  String get visualReference => 'Referencia Visual (ej: Planta)';

  @override
  String get eventLocation => 'EVENTO';

  @override
  String get myGps => 'MI GPS';

  @override
  String get createClue => 'CREAR PISTA';

  @override
  String get editClue => 'Editar Pista / MisiÃ³n';

  @override
  String get newClue => 'Nueva Pista';

  @override
  String get historicalEventUnknown => 'Evento Desconocido';

  @override
  String ancientLabel(String year) {
    return '$year a.C.';
  }

  @override
  String currentEraLabel(String year) {
    return '$year d.C.';
  }

  @override
  String get orderEventsTitle => 'ORDENA LOS EVENTOS';

  @override
  String get orderEventsInstructions =>
      'Selecciona dos tarjetas para intercambiar su posiciÃ³n.\nEl mÃ¡s antiguo debe ir arriba.';

  @override
  String get checkOrderButton => 'VERIFICAR ORDEN';

  @override
  String get correctOrderWas => 'El orden correcto era:';

  @override
  String get wrongOrder => 'Orden Incorrecto';

  @override
  String get hangmanTitle => 'AHORCADO';

  @override
  String hintLabel(String hint) {
    return 'Pista: $hint';
  }

  @override
  String get youWereHanged => 'Â¡Te han ahorcado!';

  @override
  String get systemBlockedTitle => 'SISTEMA BLOQUEADO';

  @override
  String get outOfLivesMessage =>
      'Te has quedado sin vidas. No puedes continuar en este misiÃ³n.';

  @override
  String failedWithLivesLost(String reason) {
    return '$reason\nHas perdido 1 vida.';
  }

  @override
  String get slidingPuzzleTitle => 'ORDENA EL ROMPECABEZAS';

  @override
  String get gaveUpReason => 'Te has rendido.';

  @override
  String get goalLabelShort => 'META';

  @override
  String get nextLabel => 'SIGUIENTE';

  @override
  String get tetrisControlsInstructions =>
      'Desliza para mover â€¢ Toca para rotar';

  @override
  String get stateLabel => 'ESTADO:';

  @override
  String get watchTheNumber => 'Â¡ATENTO AL NÃšMERO!';

  @override
  String get enterTheNumber => 'INGRESA EL NÃšMERO';

  @override
  String get preparingLabel => 'PREPARANDO...';

  @override
  String get fastCaptureLabel => 'CAPTURA VELOZ';

  @override
  String get wrongCodeLabel => 'CÃ“DIGO INCORRECTO';

  @override
  String get attemptsExhaustedReason => 'Se agotaron los intentos.';

  @override
  String get surrenderReason => 'Abandono.';

  @override
  String get bombExplodedReason => 'Â¡ExplotÃ³ una bomba! ðŸ’¥';

  @override
  String get lostReason => 'Perdiste';

  @override
  String get trueLabel => 'VERDADERO';

  @override
  String get falseLabel => 'FALSO';

  @override
  String get restartLevelTitle => 'Â¿REINICIAR NIVEL?';

  @override
  String get restartLevelCostMessage =>
      'Reiniciar el nivel te costarÃ¡ 1 VIDA.\nÂ¿Deseas continuar?';

  @override
  String get restartLabel => 'REINICIAR';

  @override
  String get systemRestartedTitle => 'SISTEMA REINICIADO';

  @override
  String get lifeDeductedMessage => 'Se ha descontado -1 â¤ï¸ de tu cuenta';

  @override
  String get blockFillInstructions =>
      'Desliza el dedo para rellenar todo el camino';

  @override
  String get waitingLabel => 'ESPERANDO...';

  @override
  String get memorizeLabel => 'MEMORIZA...';

  @override
  String get observeLabel => 'OBSERVA';

  @override
  String get yourTurnLabel => 'TU TURNO';

  @override
  String get goodJobLabel => 'Â¡BIEN!';

  @override
  String get wrongSequenceReason => 'Secuencia Incorrecta.';

  @override
  String get levelLabelShort => 'NIVEL';

  @override
  String get ticTacToeTitle => 'TIC TAC TOE';

  @override
  String get aiWinReason => 'Â¡La vieja te ha ganado!';

  @override
  String get capitalOfThisFlag => 'La capital de esta bandera:';

  @override
  String get isLabel => 'es:';

  @override
  String get matchCocktailTitle => 'IGUALA EL CÃ“CTEL';

  @override
  String get mixIngredientsHint =>
      'Mezcla los ingredientes para igualar el color objetivo.';

  @override
  String get targetLabelShort => 'OBJETIVO';

  @override
  String get yourMixLabel => 'TU MEZCLA';

  @override
  String get colorErrorTitle => 'ERROR DE COLOR';

  @override
  String get theMovieFor => 'La pelÃ­cula para';

  @override
  String get anomalyMode => 'MODO ANOMALÃA';

  @override
  String get findDifferentIcon => 'ENCUENTRA EL ICONO DIFERENTE';

  @override
  String get tooManyErrors => 'Demasiados errores';

  @override
  String get systemMissingOperator => 'SISTEMA: OPERADOR FALTANTE';

  @override
  String get timeLabel => 'TIEMPO';

  @override
  String timeLabelWithSeconds(String seconds) {
    return 'TIEMPO: $seconds';
  }

  @override
  String progressLabel(Object val) {
    return 'Progreso: $val%';
  }

  @override
  String get objectiveLabel => 'OBJETIVO';

  @override
  String get wrongOperatorNoLives => 'Operador incorrecto. Sin vidas.';

  @override
  String get calculationErrorNoLives => 'Sin vidas para continuar el cÃ¡lculo';

  @override
  String get gameOverReason => 'El juego ha terminado.';

  @override
  String get bagShuffleTitle => 'EL TRILE: SIGUE EL COLOR';

  @override
  String get memorizePosition => 'MEMORIZA LA POSICIÃ“N';

  @override
  String get hereTheyGo => 'Â¡AQUÃ VAN!';

  @override
  String get tapCorrectBag => 'TOCA LA BOLSA CORRECTA';

  @override
  String get lookFor => 'BUSCA: ';

  @override
  String get shuffling => 'MEZCLANDO...';

  @override
  String get incorrectSelection => 'SelecciÃ³n incorrecta';

  @override
  String get redColor => 'ROJO';

  @override
  String get greenColor => 'VERDE';

  @override
  String get blueColor => 'AZUL';

  @override
  String get systemLocked => 'SISTEMA BLOQUEADO';

  @override
  String get targetLost => 'OBJETIVO PERDIDO';

  @override
  String get abandonReason => 'Abandono.';

  @override
  String get powerActivatedLabel => 'Â¡PODER ACTIVADO!';

  @override
  String appliedToLabel(String name) {
    return 'Aplicado a: $name';
  }

  @override
  String get liveLabel => 'EN VIVO';

  @override
  String get gameOverTitle => 'FIN DEL JUEGO';

  @override
  String outOfGlobalLivesWithReason(String reason) {
    return '$reason\nTe has quedado sin vidas globales.';
  }

  @override
  String failedWithReason(String reason) {
    return '$reason\nHas perdido 1 vida.';
  }

  @override
  String correctAnswers(int count, int total) {
    return 'Correctas: $count / $total';
  }

  @override
  String get enterStore => 'Entrar a Tienda';

  @override
  String get scanToEnterHint => 'Escanea para entrar al evento';

  @override
  String get devBypassQr => 'DEV: Entrar sin QR';

  @override
  String get scanQrButton => 'ESCANEAR QR';

  @override
  String get incorrectQrCodeTitle => 'CÃ“DIGO INCORRECTO';

  @override
  String get incorrectQrDetail =>
      'El cÃ³digo QR escaneado no pertenece a esta tienda. Intenta de nuevo.';

  @override
  String get understoodButton => 'ENTENDIDO';

  @override
  String get onlineStoreTitle => 'Tienda Online';

  @override
  String get alliedStoresTitle => 'Tiendas Aliadas';

  @override
  String get storeDirectoryTitle => 'Directorio de Tiendas';

  @override
  String get searchSabotagesHint =>
      'Busca sabotajes y vidas en las tiendas aliadas.';

  @override
  String get loadingStores => 'Cargando...';

  @override
  String get noStoresAvailableTitle => 'No hay tiendas disponibles';

  @override
  String get noStoresAvailableDetail =>
      'AÃºn no se han registrado tiendas para este evento';

  @override
  String get merchandiseStoreTitle => 'TIENDA';

  @override
  String get merchandiseCategories => 'CATEGORÃAS';

  @override
  String get merchandiseAllCategory => 'Todos';

  @override
  String get premiumStoreTitle => 'PREMIUM STORE';

  @override
  String get redeemCloversHint => 'Canjea tus TrÃ©boles';

  @override
  String get noProductsInCategory => 'No hay productos en esta categorÃ­a.';

  @override
  String get outOfStock => 'AGOTADO';

  @override
  String get availableLabelStatus => 'DISPONIBLE';

  @override
  String missingCloversCount(int count) {
    return 'FALTAN $count';
  }

  @override
  String get redeemButton => 'CANJEAR';

  @override
  String get lockedButton => 'BLOQUEADO';

  @override
  String get confirmRedemptionTitle => 'Confirmar Canje';

  @override
  String confirmRedemptionDetail(String item) {
    return 'Â¿Deseas canjear \'$item\'?';
  }

  @override
  String get costLabel => 'Costo:';

  @override
  String get yesRedeemButton => 'SÃ, CANJEAR';

  @override
  String get redemptionSentMessage =>
      'â³ Solicitud enviada. Un administrador revisarÃ¡ tu canje pronto.';

  @override
  String get tf_q1 => 'El Sol es una estrella.';

  @override
  String get tf_q2 => 'La Gran Muralla China es visible desde la Luna.';

  @override
  String get tf_q2_c => 'Es un mito; no se ve a simple vista.';

  @override
  String get tf_q3 => 'El agua hierve a 90Â°C a nivel del mar.';

  @override
  String get tf_q3_c => 'Hierve a 100Â°C.';

  @override
  String get tf_q4 => 'Los delfines son mamÃ­feros.';

  @override
  String get tf_q5 => 'El cuerpo humano adulto tiene 206 huesos.';

  @override
  String get tf_q6 => 'El sonido viaja mÃ¡s rÃ¡pido que la luz.';

  @override
  String get tf_q6_c => 'La luz es 1 millÃ³n de veces mÃ¡s rÃ¡pida.';

  @override
  String get tf_q7 => 'Los pingÃ¼inos pueden volar.';

  @override
  String get tf_q7_c => 'Son aves nadadoras, no voladoras.';

  @override
  String get tf_q8 => 'El elemento quÃ­mico del oro es Au.';

  @override
  String get tf_q9 => 'JÃºpiter es el planeta mÃ¡s grande del Sistema Solar.';

  @override
  String get tf_q10 => 'Las nubes estÃ¡n hechas de algodÃ³n.';

  @override
  String get tf_q10_c => 'EstÃ¡n hechas de vapor y gotas de agua.';

  @override
  String get tf_q11 => 'El diamante es el material natural mÃ¡s duro.';

  @override
  String get tf_q12 => 'La ballena azul es el animal mÃ¡s grande del mundo.';

  @override
  String get tf_q13 => 'Los gatos siempre caen de pie.';

  @override
  String get tf_q13_c => 'Tienen gran equilibrio, pero no siempre.';

  @override
  String get tf_q14 => 'La atmÃ³sfera tiene mÃ¡s oxÃ­geno que nitrÃ³geno.';

  @override
  String get tf_q14_c => 'Tiene un 78% de nitrÃ³geno.';

  @override
  String get tf_q15 => 'Venus es el planeta mÃ¡s caliente del Sistema Solar.';

  @override
  String get selectPaymentMethod => 'Selecciona el MÃ©todo de Pago';

  @override
  String get creditDebitCard => 'Tarjeta de CrÃ©dito / DÃ©bito';

  @override
  String get internationalTransfer => 'Transferencia internacional';

  @override
  String get cardDescription => 'Visa, Mastercard, Amex â€” pago en USD';

  @override
  String get noPaymentMethods =>
      'No hay mÃ©todos de pago disponibles por ahora';

  @override
  String get soldOut => 'AGOTADO';

  @override
  String get buyButton => 'COMPRAR';

  @override
  String get adminControlPanelAccess => 'Acceso al panel de control';

  @override
  String get adminEmailLabel => 'Email Administrativo';

  @override
  String get adminPleaseEnterEmail => 'Por favor ingresa tu email';

  @override
  String get adminEnterPanelButton => 'INGRESAR AL PANEL';

  @override
  String get adminEnterAsPlayer => 'Entrar como Jugador';

  @override
  String get closeLabel => 'Cerrar';

  @override
  String get reloadLabel => 'Recargar';

  @override
  String get retryLabel => 'Reintentar';

  @override
  String get editLabel => 'Editar';

  @override
  String get adminByLabel => 'Realizado por';

  @override
  String get adminSystemLabel => 'Sistema';

  @override
  String get adminTableLabel => 'Tabla';

  @override
  String get adminPriceLabel => 'Precio (USD)';

  @override
  String get adminCloversQuantityLabel => 'Cantidad de TrÃ©boles';

  @override
  String get adminActivePlan => 'Plan Activo';

  @override
  String get adminVisibleToUsers => 'Visible para los usuarios';

  @override
  String get adminHiddenFromUsers => 'Oculto para los usuarios';

  @override
  String get adminInvalidPrice => 'Precio invÃ¡lido';

  @override
  String get adminInvalidQuantity => 'Cantidad invÃ¡lida';

  @override
  String get adminPlansManagementTitle => 'GestiÃ³n de Planes de TrÃ©boles';

  @override
  String get adminCloverPlansTitle => 'Planes Disponibles';

  @override
  String get adminInactiveStatus => 'INACTIVO';

  @override
  String get adminSavePinFirst =>
      'Debes guardar el PIN antes de comenzar el evento';

  @override
  String get adminAccessQrTitle => 'QR de Acceso';

  @override
  String get adminAccessQrHint => 'Escanea para entrar';

  @override
  String get adminManageCompetitionsTitle => 'Gestionar Competencias';

  @override
  String get adminStatusInProgress => 'En Progreso';

  @override
  String get adminStatusUpcoming => 'PrÃ³ximos';

  @override
  String get adminStatusFinished => 'Finalizados';

  @override
  String get adminFilterEventType => 'Tipo de Evento';

  @override
  String get adminFilterAll => 'Todos los tipos';

  @override
  String get adminFilterOnline => 'Online';

  @override
  String get adminFilterOnSite => 'Presencial';

  @override
  String get adminSearchHint => 'Buscar por tÃ­tulo...';

  @override
  String get adminNoCompetitionsFound => 'No se encontraron competencias';

  @override
  String get adminNoLocation => 'UbicaciÃ³n no especificada';

  @override
  String get adminViewDetailsAndRequests => 'VER DETALLES Y SOLICITUDES';

  @override
  String get adminLogoutConfirmTitle => 'Cerrar SesiÃ³n';

  @override
  String get adminLogoutConfirmDesc =>
      'Â¿EstÃ¡s seguro de que deseas salir del panel de administraciÃ³n?';

  @override
  String get adminRoleAdmin => 'ADMINISTRADOR';

  @override
  String get adminRoleStaff => 'STAFF';

  @override
  String get adminPlayerModeTooltip => 'Ir a Modo Jugador';

  @override
  String get adminLogoutTooltip => 'Cerrar SesiÃ³n';

  @override
  String get adminStatActiveUsers => 'Usuarios Activos';

  @override
  String get adminStatCreatedEvents => 'Eventos Creados';

  @override
  String get adminStatTreasury => 'TesorerÃ­a';

  @override
  String get adminStatTreasuryDesc => 'Fondos acumulados en la plataforma.';

  @override
  String get adminStatGrossIncome => 'Ingresos Brutos';

  @override
  String get adminStatGrossIncomeDesc => 'Total recaudado por la plataforma.';

  @override
  String get adminStatPendingRequests => 'Solicitudes Pendientes';

  @override
  String get adminMinigameMemoryTitle => 'Secuencia de Memoria';

  @override
  String get adminMinigameMemorySubtitle =>
      'DesafÃ­o de repeticiÃ³n de patrones';

  @override
  String get adminMinigameCocktailTitle => 'Mezclador de CÃ³cteles';

  @override
  String get adminMinigameCocktailSubtitle => 'Juego de mezcla de colores';

  @override
  String get adminMinigamesTitle => 'GestiÃ³n de Minijuegos';

  @override
  String get adminMinigamesSubtitle =>
      'Configura los parÃ¡metros de los juegos incluidos en las competencias.';

  @override
  String get adminCreateEventTitle => 'Crear Evento';

  @override
  String get adminCreateEventSubtitle =>
      'Configura los detalles de tu nueva competencia.';

  @override
  String get adminEventModality => 'Modalidad del Evento';

  @override
  String get adminEventOnSite => 'Presencial';

  @override
  String get adminEventOnline => 'Online';

  @override
  String get adminBasicInfo => 'InformaciÃ³n BÃ¡sica';

  @override
  String get adminEventTitleLabel => 'TÃ­tulo del Evento';

  @override
  String get adminEventTitleHint => 'Ej. Gran Carrera Asthoria';

  @override
  String get adminDescriptionLabel => 'DescripciÃ³n';

  @override
  String get adminDescriptionHint => 'Explica de quÃ© trata el evento...';

  @override
  String get adminSponsorsLabel => 'Patrocinadores';

  @override
  String get adminSponsorsSubtitleEnabled => 'Patrocinadores habilitados';

  @override
  String get adminSponsorsSubtitleDisabled => 'Sin patrocinadores';

  @override
  String get adminSelectiveSponsorsLabel => 'SelecciÃ³n Manual de Sponsors';

  @override
  String get adminSelectiveSponsorsSubtitleEnabled =>
      'Sponsors seleccionados manualmente';

  @override
  String get adminSelectiveSponsorsSubtitleDisabled =>
      'Se usarÃ¡n todos los sponsors activos';

  @override
  String get adminNoActiveSponsors => 'No hay patrocinadores activos';

  @override
  String get adminDateTimeLabel => 'Fecha y Hora de Inicio';

  @override
  String get adminImageSelected => 'Imagen seleccionada';

  @override
  String get adminSelectCoverImage => 'Seleccionar imagen de portada';

  @override
  String get adminGameConfig => 'ConfiguraciÃ³n del Juego';

  @override
  String get adminMaxParticipants => 'MÃ¡ximo de Participantes';

  @override
  String get adminRequiredField => 'Campo requerido';

  @override
  String get adminInvalidVal => 'Valor invÃ¡lido';

  @override
  String get adminBetPrice => 'Precio de Apuesta';

  @override
  String get adminEntryFee => 'Precio de Entrada';

  @override
  String get adminFreeEntry => 'Deja vacÃ­o para GRATIS';

  @override
  String get adminCreateEventSuccess => 'Evento creado con Ã©xito';

  @override
  String get adminClueType => 'Tipo de Pista';

  @override
  String get adminMinigameType => 'Tipo de Minijuego';

  @override
  String get adminEventTitle => 'TÃ­tulo del Evento';

  @override
  String get adminSummaryTab => 'Resumen';

  @override
  String get adminSettingsTab => 'Ajustes';

  @override
  String get adminLocationsTab => 'Ubicaciones';

  @override
  String get adminBasicInfoTab => 'Info BÃ¡sica';

  @override
  String get adminWinnersCount => 'Cantidad de Ganadores';

  @override
  String adminPlanUpdated(String name) {
    return 'Plan $name actualizado';
  }

  @override
  String adminEditCloverPlan(String name) {
    return 'Editar Plan: $name';
  }

  @override
  String adminCloversLabelCount(int count) {
    return '$count Clovers';
  }

  @override
  String adminPlanLabel(String type) {
    return 'Plan: $type';
  }

  @override
  String adminMinVal(int n) {
    return 'MÃ­nimo: $n';
  }

  @override
  String adminMaxVal(int n) {
    return 'MÃ¡ximo: $n';
  }

  @override
  String adminCreateEventError(String msg) {
    return 'Error al crear evento: $msg';
  }

  @override
  String adminClueStep(String type, int current, int total) {
    return '$type $current de $total';
  }

  @override
  String adminPrizeLabel(int number) {
    return 'Premio #$number';
  }

  @override
  String get adminPrizesConfig => 'ConfiguraciÃ³n de Premios';

  @override
  String get adminAccessPin => 'PIN de Acceso';

  @override
  String get adminGenerateQR => 'Generar QR';

  @override
  String get adminInitialClue => 'Pista Inicial';

  @override
  String get adminMinigameGenerator => 'Generador de Minijuegos';

  @override
  String get adminClueGenerator => 'Generador de Pistas';

  @override
  String get adminGenerate => 'GENERAR';

  @override
  String get adminChallengeType => 'Tipo de DesafÃ­o';

  @override
  String get adminClueTitle => 'TÃ­tulo de la Pista';

  @override
  String get adminHangmanClue => 'Pista de Ahorcado';

  @override
  String get adminClueInstruction => 'InstrucciÃ³n de la Pista';

  @override
  String get adminXpReward => 'Recompensa XP';

  @override
  String get adminGeolocation => 'GeolocalizaciÃ³n';

  @override
  String get adminLocationHintLabel => 'Referencia de UbicaciÃ³n';

  @override
  String get adminLatitude => 'Latitud';

  @override
  String get adminLongitude => 'Longitud';

  @override
  String get adminUseEventLocation => 'Usar UbicaciÃ³n del Evento';

  @override
  String get adminMyLocation => 'Mi UbicaciÃ³n';

  @override
  String get adminAlliedStores => 'Tiendas Aliadas';

  @override
  String get adminNoStoresAdded => 'No hay tiendas aÃ±adidas';

  @override
  String get adminViewStoreQR => 'Ver QR de Tienda';

  @override
  String get adminAddStore => 'AÃ±adir Tienda';

  @override
  String get adminPlayerStorePrices => 'Precios de Tienda Jugador';

  @override
  String get adminPlayerStoreSubtitle =>
      'Configura los costos de los poderes para los jugadores';

  @override
  String get adminSpectatorPrices => 'Precios de Espectador';

  @override
  String get adminSpectatorPricesSubtitle =>
      'Configura los costos para los espectadores';

  @override
  String get adminPublishButton => 'PUBLICAR COMPETENCIA';

  @override
  String get adminSystemTitle => 'SISTEMA DE ADMINISTRACIÃ“N';

  @override
  String get adminSystemSubtitle => 'Panel de control y gestiÃ³n global';

  @override
  String get adminWelcomeTitle => 'Bienvenido al Panel de Control';

  @override
  String get adminWelcomeSubtitle =>
      'Gestiona eventos, usuarios y la economÃ­a de la plataforma';

  @override
  String get adminDashboard => 'Dashboard';

  @override
  String get adminCompetitions => 'Competencias';

  @override
  String get adminOnlineMode => 'Modo Online';

  @override
  String get adminUsers => 'Usuarios';

  @override
  String get adminCloverPlans => 'Planes de TrÃ©boles';

  @override
  String get adminWithdrawalPlans => 'Retiros';

  @override
  String get adminGameRequests => 'Solicitudes';

  @override
  String get adminOutflow => 'Egresos';

  @override
  String get adminStripeOrders => 'Ã“rdenes Stripe';

  @override
  String get adminMerchandise => 'MercancÃ­a';

  @override
  String get adminMetrics => 'MÃ©tricas';

  @override
  String get adminMinigames => 'Minijuegos';

  @override
  String get adminSponsors => 'Sponsors';

  @override
  String get adminAuditLogs => 'AuditorÃ­a';

  @override
  String get adminSettings => 'Ajustes';

  @override
  String adminWinnerRecommendation(int rec, int max) {
    return 'Recomendado: $rec ganadores para $max participantes';
  }

  @override
  String adminPinGenerated(String pin) {
    return 'PIN Generado: $pin';
  }

  @override
  String adminMinClueWarning(String type) {
    return 'Se requiere al menos un $type';
  }

  @override
  String adminProductsCount(int count) {
    return '$count productos';
  }

  @override
  String adminDefaultPrice(int price) {
    return 'Precio base: $price â˜˜ï¸';
  }

  @override
  String adminUnsupportedFormat(String ext) {
    return 'Formato no soportado: $ext';
  }

  @override
  String adminClueLabel(int index) {
    return 'Pista $index';
  }

  @override
  String get adminStoreQrTitle => 'QR de la Tienda';

  @override
  String adminPdfGenerationError(String e) {
    return 'Error al generar PDF: $e';
  }

  @override
  String get adminEditBlockedNotPending =>
      'No se puede editar un evento que ya no estÃ¡ pendiente';

  @override
  String get adminCompetitionUpdated => 'Competencia actualizada';

  @override
  String get adminAcceptAllRequestsConfirm => 'Â¿Aprobar todas?';

  @override
  String get adminAcceptAllRequestsDesc =>
      'Se aprobarÃ¡n todas las solicitudes de registro pendientes.';

  @override
  String get adminAcceptAllButton => 'Aprobar Todo';

  @override
  String adminRequestsApprovedCount(int successCount, String failedPart) {
    return 'Se aprobaron $successCount solicitudes.$failedPart';
  }

  @override
  String adminRequestsFailedPart(int count) {
    return ' Fallaron $count.';
  }

  @override
  String adminAccumulatedPot(int pot) {
    return 'Bote acumulado: $pot';
  }

  @override
  String get adminPrizeDistributionDesc =>
      'Distribuir el pozo acumulado entre los ganadores.';

  @override
  String get adminActionIrreversibleWarning => 'Esta acciÃ³n es irreversible.';

  @override
  String get adminDistributePrizesButton => 'Distribuir Premios';

  @override
  String get adminPrizesDeliveredTitle => 'Premios Entregados';

  @override
  String adminTotalPotLabel(String amount) {
    return 'Pozo Total: $amount';
  }

  @override
  String get adminFlowAnalysis => 'AnÃ¡lisis de Flujo';

  @override
  String get adminStartEventButton => 'Iniciar Evento';

  @override
  String get adminStartEventNowConfirm => 'Â¿Iniciar ahora?';

  @override
  String get adminStartEventDesc =>
      'El evento comenzarÃ¡ inmediatamente para todos los participantes.';

  @override
  String get adminStartEventSuccess => 'Evento iniciado con Ã©xito';

  @override
  String get adminResetCompetitionTitle => 'Reiniciar Competencia';

  @override
  String get adminTabDetails => 'Detalles';

  @override
  String get adminTabParticipants => 'Participantes';

  @override
  String get adminTabClues => 'Pistas';

  @override
  String get adminTabStores => 'Tiendas';

  @override
  String get adminTabFinancials => 'Finanzas';

  @override
  String get adminResetCompetitionDesc =>
      'Se borrarÃ¡ todo el progreso y se devolverÃ¡ a estado pendiente.';

  @override
  String get adminResetSuccess => 'Competencia reiniciada';

  @override
  String get adminResetNowButton => 'Reiniciar Ahora';

  @override
  String adminPricesUpdated(String type) {
    return 'Precios actualizados: $type';
  }

  @override
  String get adminGlobalPrices => 'Precios Globales';

  @override
  String get adminStoreCreated => 'Tienda creada';

  @override
  String get adminStoreUpdated => 'Tienda actualizada';

  @override
  String get adminConfirmDeleteStoreTitle => 'Eliminar Tienda';

  @override
  String adminConfirmDeleteStoreDesc(String name) {
    return 'Â¿EstÃ¡s seguro de eliminar la tienda $name?';
  }

  @override
  String get adminStoreDeleted => 'Tienda eliminada';

  @override
  String get adminDeleteEventConfirmTitle => 'Eliminar Evento';

  @override
  String adminDeleteEventConfirmDesc(String name) {
    return 'Â¿Seguro que desea eliminar el evento $name?';
  }

  @override
  String get adminDeleteEventSuccess => 'Evento eliminado';

  @override
  String adminDeleteEventError(String error) {
    return 'Error al eliminar evento: $error';
  }

  @override
  String get adminTimeFilterToday => 'Hoy';

  @override
  String get adminTimeFilterWeek => 'Semana';

  @override
  String get adminOnlineEventHistory => 'Historial de Eventos Online';

  @override
  String adminEventsAtHour(int real, int avg) {
    return 'Real: $real | Promedio: $avg';
  }

  @override
  String get adminClearFilter => 'Limpiar Filtro';

  @override
  String get adminHourlyDistributionReal => 'DistribuciÃ³n Real';

  @override
  String get adminHourlyDistributionAvg => 'Promedio Diario';

  @override
  String get adminHourlyChartTapTooltip => 'Eventos';

  @override
  String get adminHourlyChartAvgTooltip => 'Promedio';

  @override
  String get adminParticipantsLabel => 'Participantes';

  @override
  String get averageLabel => 'Promedio';

  @override
  String get adminEventMetricsTitle => 'MÃ©tricas de Eventos';

  @override
  String get adminTotalEvents => 'Total de Eventos';

  @override
  String get adminPeakHourVzla => 'Hora Pico (Vzla)';

  @override
  String get adminTimeFilterAll => 'Todo';

  @override
  String get adminNoEventsForFilter => 'No hay eventos para este filtro';

  @override
  String get adminExchangeRateTitle => 'Tasa de Cambio';

  @override
  String get adminGatewayFeeTitle => 'ComisiÃ³n de Pasarela';

  @override
  String get adminRechargeButtonTitle => 'Recargas de Saldo';

  @override
  String get adminMerchandiseStoreTitle => 'Tienda de MercancÃ­a';

  @override
  String get adminPaymentMethodsTitle => 'MÃ©todos de Pago';

  @override
  String get adminPagoMovilTitle => 'Datos de Pago MÃ³vil';

  @override
  String get adminVersionControlTitle => 'Control de Versiones';

  @override
  String get adminPowerBasePricesTitle => 'Precios Base de Poderes';

  @override
  String get adminMinigameTimingTitle => 'Tiempos de Minijuegos';

  @override
  String get adminPaymentMethodsUpdated => 'MÃ©todos de pago actualizados';

  @override
  String get adminPaymentMethodsUpdateError =>
      'Error al actualizar mÃ©todos de pago';

  @override
  String get adminInvalidFormat => 'Formato invÃ¡lido';

  @override
  String get adminVersionConfigUpdated =>
      'ConfiguraciÃ³n de versiÃ³n actualizada';

  @override
  String get adminVersionConfigUpdateError =>
      'Error al actualizar configuraciÃ³n de versiÃ³n';

  @override
  String get adminRechargeEnabled => 'Recargas habilitadas';

  @override
  String get adminRechargeDisabled => 'Recargas deshabilitadas';

  @override
  String get adminRechargeUpdateError => 'Error al actualizar recargas';

  @override
  String get adminStoreEnabled => 'Tienda habilitada';

  @override
  String get adminStoreDisabled => 'Tienda deshabilitada';

  @override
  String get adminStoreUpdateError => 'Error al actualizar tienda';

  @override
  String get adminMinigameTimeInvalid => 'Tiempos de minijuego invÃ¡lidos';

  @override
  String get adminConfigSavedSuccess => 'ConfiguraciÃ³n guardada';

  @override
  String get adminConfigSavedError => 'Error al guardar configuraciÃ³n';

  @override
  String get adminGlobalConfigTitle => 'ConfiguraciÃ³n Global';

  @override
  String get adminGlobalConfigSubtitle =>
      'Ajustes del sistema y parÃ¡metros generales';

  @override
  String get adminExpandAll => 'Expandir todo';

  @override
  String get adminCollapseAll => 'Contraer todo';

  @override
  String get adminSearchSectionHint => 'Buscar secciÃ³n...';

  @override
  String get adminSaveConfig => 'Guardar ConfiguraciÃ³n';

  @override
  String get adminExchangeRateDesc =>
      'Tasa de cambio oficial para conversiones Bs/USD.';

  @override
  String get adminEnterValidValue => 'Ingrese un valor vÃ¡lido';

  @override
  String get adminGatewayFeeDesc =>
      'Porcentaje de comisiÃ³n cobrado por la pasarela de pagos.';

  @override
  String get adminGatewayFeeWarning =>
      'Este valor afecta directamente el costo final para el usuario.';

  @override
  String get adminRechargeAvailable => 'Recargas Disponibles';

  @override
  String get adminRechargeMaintenance => 'Recargas en Mantenimiento';

  @override
  String get adminStoreVisible => 'Tienda Visible';

  @override
  String get adminStoreHidden => 'Tienda Oculta';

  @override
  String get adminStoreVisibilityControl =>
      'Controla si los usuarios ven la pestaÃ±a de tienda.';

  @override
  String get adminEnableDisableMethods => 'Habilitar/Deshabilitar MÃ©todos';

  @override
  String get adminPurchaseFlow => 'Flujo de Compra (Ingreso)';

  @override
  String get adminWithdrawalFlow => 'Flujo de Retiro (Egreso)';

  @override
  String get adminPagoMovilDataDesc =>
      'Datos para que los usuarios realicen el pago mÃ³vil.';

  @override
  String get adminBankCodeLabel => 'CÃ³digo del Banco';

  @override
  String get adminIdCardLabel => 'CÃ©dula/RIF';

  @override
  String get adminPhoneLabel => 'TelÃ©fono';

  @override
  String get adminVersionInfoDesc =>
      'Control de la versiÃ³n mÃ­nima requerida para jugar.';

  @override
  String get adminPublishedVersion => 'VersiÃ³n Publicada';

  @override
  String get adminPublishedVersionDesc =>
      'Ãšltima versiÃ³n disponible en tiendas.';

  @override
  String get adminMinVersionRequired => 'VersiÃ³n MÃ­nima';

  @override
  String get adminMinVersionDesc =>
      'Los usuarios por debajo de esta versiÃ³n serÃ¡n bloqueados.';

  @override
  String get adminApkUrlLabel => 'URL de Descarga APK';

  @override
  String get adminOfficialStoreUrls => 'URLs de Tiendas Oficiales';

  @override
  String get adminStoreUrlsDesc => 'Enlaces directos a Play Store y App Store.';

  @override
  String get adminPlayStoreUrl => 'URL Play Store';

  @override
  String get adminAppStoreUrl => 'URL App Store';

  @override
  String get adminMaintenanceMode => 'Modo Mantenimiento';

  @override
  String get adminMaintenanceModeActive => 'Activo';

  @override
  String get adminMaintenanceModeInactive => 'Inactivo';

  @override
  String get adminSaveVersion => 'Guardar VersiÃ³n';

  @override
  String get adminPowerPricesDesc => 'Costo base en crÃ©ditos para cada poder.';

  @override
  String get adminSecondsHint => 'segundos';

  @override
  String get adminMinigameTimingDesc =>
      'Tiempo mÃ­nimo de espera para completar minijuegos por dificultad.';

  @override
  String get adminEnableMinTimings => 'Habilitar ValidaciÃ³n de Tiempo';

  @override
  String get adminValidationActive => 'Activada';

  @override
  String get adminValidationInactive => 'Desactivada';

  @override
  String get adminEasy => 'FÃ¡cil';

  @override
  String get adminMedium => 'Medio';

  @override
  String get adminHard => 'DifÃ­cil';

  @override
  String get adminApproveRegistrationTitle => 'Aprobar Registro';

  @override
  String get adminRejectRegistrationTitle => 'Rechazar Registro';

  @override
  String adminApproveRegistrationConfirm(String user) {
    return 'Â¿Desea aprobar el registro de $user?';
  }

  @override
  String adminRejectRegistrationConfirm(String user) {
    return 'Â¿Desea rechazar el registro de $user?';
  }

  @override
  String get adminFilterChipPending => 'Pendientes';

  @override
  String get adminFilterChipApproved => 'Aprobados';

  @override
  String get adminFilterChipPaid => 'Pagados';

  @override
  String get adminFilterChipRejected => 'Rechazados';

  @override
  String get adminFilterChipAll => 'Todos';

  @override
  String get adminNoRequestsWithFilter => 'No hay solicitudes con este filtro';

  @override
  String get adminSwipeDownToUpdate => 'Desliza hacia abajo para actualizar';

  @override
  String get noEmailLabel => 'Sin correo';

  @override
  String get adminUnknownEvent => 'Evento Desconocido';

  @override
  String adminStockLabelCount(int count) {
    return 'Stock: $count';
  }

  @override
  String get adminUnknownUser => 'Usuario Desconocido';

  @override
  String get adminStatusPendingLower => 'pendiente';

  @override
  String get adminStatusApprovedLower => 'aprobado';

  @override
  String get adminStatusShippedLower => 'enviado';

  @override
  String get adminStatusDeliveredLower => 'entregado';

  @override
  String get adminStatusRejectedLower => 'rechazado';

  @override
  String get adminStatusCancelledLower => 'cancelado';

  @override
  String get adminConfigSaved => 'ConfiguraciÃ³n guardada';

  @override
  String get adminErrorSaving => 'Error al guardar';

  @override
  String adminEventGenerated(String id) {
    return 'Evento generado con ID: $id';
  }

  @override
  String get adminGenerationFailed => 'Fallo en la generaciÃ³n';

  @override
  String get adminNetworkError => 'Error de red';

  @override
  String get adminOnlineAutomationTitle => 'AutomatizaciÃ³n Online';

  @override
  String get adminOnlineAutomationSubtitle =>
      'ProgramaciÃ³n de eventos automÃ¡ticos';

  @override
  String get adminGenerateNow => 'Generar Ahora';

  @override
  String get adminAutomationActive => 'AutomatizaciÃ³n Activa';

  @override
  String get adminAutomationDisabled => 'AutomatizaciÃ³n Desactivada';

  @override
  String get adminAutomationDesc =>
      'Si estÃ¡ activa, el sistema generarÃ¡ eventos automÃ¡ticamente.';

  @override
  String get adminCreationModeTitle => 'Modo de CreaciÃ³n';

  @override
  String get adminCreationModeDesc =>
      'CÃ³mo se deben crear los nuevos eventos.';

  @override
  String get adminAutomaticLabel => 'AutomÃ¡tico';

  @override
  String get adminScheduledLabel => 'Programado';

  @override
  String get adminScheduledHoursLabel => 'Horas Programadas';

  @override
  String get adminNoSchedulesConfigured => 'No hay horarios configurados';

  @override
  String get adminSelectVenezuelaTime => 'Seleccionar hora (Vzla)';

  @override
  String adminNextEventLabel(String time) {
    return 'PrÃ³ximo evento: $time';
  }

  @override
  String get adminGenerationParamsTitle => 'ParÃ¡metros de GeneraciÃ³n';

  @override
  String get adminIntervalMinutesLabel => 'Intervalo (min)';

  @override
  String get adminMinCupPlayersLabel => 'Min Jugadores';

  @override
  String get adminMaxCupPlayersLabel => 'Max Jugadores';

  @override
  String get adminMinMinigamesLabel => 'Min Minijuegos';

  @override
  String get adminMaxMinigamesLabel => 'Max Minijuegos';

  @override
  String get adminMinEntryFeeLabel => 'Min Entrada';

  @override
  String get adminMaxEntryFeeLabel => 'Max Entrada';

  @override
  String get adminRandomFeeHint => 'Costo aleatorio entre min y max';

  @override
  String get adminRoomStartTitle => 'Inicio de Sala';

  @override
  String get adminWaitBeforeStartLabel => 'Espera (seg)';

  @override
  String get adminMinPlayersToStartLabel => 'Min para Iniciar';

  @override
  String get adminMerchRedemptionsTab => 'Canjes de MercancÃ­a';

  @override
  String get adminImageTooLarge => 'Imagen demasiado grande (mÃ¡x 2MB)';

  @override
  String adminImageSelectError(Object error) {
    return 'Error al seleccionar imagen: $error';
  }

  @override
  String adminSaveSponsorError(Object error) {
    return 'Error al guardar sponsor: $error';
  }

  @override
  String get adminNewSponsorTitle => 'Nuevo Sponsor';

  @override
  String get adminEditSponsorTitle => 'Editar Sponsor';

  @override
  String get adminBrandNameHint => 'Ingresa el nombre de la marca';

  @override
  String planLabel(Object plan) {
    return 'Plan: $plan';
  }

  @override
  String get adminBrandLogoLabel => 'Logo de Marca';

  @override
  String get adminBrandLogoDesc => 'Logo que aparece en menÃºs';

  @override
  String get adminAdBannerLabel => 'Banner Publicitario';

  @override
  String get adminAdBannerDesc => 'Banner que aparece en el juego';

  @override
  String get adminCriticalRequirement => 'REQUISITO CRÃTICO';

  @override
  String get adminMinigamePngRequirement =>
      'Los recursos de minijuegos DEBEN ser PNG transparentes';

  @override
  String get adminMinigameAssetLabel => 'Recurso de Minijuego';

  @override
  String get adminMinigameAssetDesc => 'Recurso usado en minijuegos';

  @override
  String get adminTapToUpload => 'Toca para subir';

  @override
  String get adminBannerPreviewTitle => 'Vista Previa del Banner';

  @override
  String get adminUploadBannerToPreview =>
      'Sube un banner para ver la vista previa';

  @override
  String get adminErrorLoadingSponsors => 'Error al cargar patrocinadores';

  @override
  String adminDeleteSponsorConfirm(String name) {
    return 'Â¿Desea eliminar a $name?';
  }

  @override
  String get adminErrorDeletingSponsor => 'Error al eliminar patrocinador';

  @override
  String get adminVerifyAndCredit => 'Verificar y Acreditar';

  @override
  String get adminVerifyAndCreditDesc =>
      'Verifica el pago en Stripe y acredita los trÃ©boles';

  @override
  String get adminVerifyStripeWarning =>
      'AtenciÃ³n: Verifica cuidadosamente en el dashboard de Stripe';

  @override
  String get adminVerifyingStripe => 'Verificando con Stripe...';

  @override
  String get adminStripeSuccess => 'Pago de Stripe verificado';

  @override
  String get adminStripeFailed => 'VerificaciÃ³n de Stripe fallida';

  @override
  String adminStripeStatus(Object status) {
    return 'Estado de Stripe: $status';
  }

  @override
  String adminCopied(Object label) {
    return 'Copiado: $label';
  }

  @override
  String get adminLongPressCopy => 'MantÃ©n presionado para copiar';

  @override
  String get adminCloseLabel => 'Cerrar';

  @override
  String get adminStatusSuccessful => 'Exitoso';

  @override
  String get adminStatusPending => 'Pendiente';

  @override
  String get adminStatusExpired => 'Expirado';

  @override
  String get adminStatusError => 'Error';

  @override
  String get adminStatusCancelled => 'Cancelado';

  @override
  String get unknownLabel => 'Desconocido';

  @override
  String get adminTotalLabel => 'Total';

  @override
  String get adminSuccessfulLabel => 'Exitosos';

  @override
  String get adminPendingLabel => 'Pendientes';

  @override
  String get adminExpiredLabel => 'Expirados';

  @override
  String get adminErrorsLabel => 'Errores';

  @override
  String get adminRevenueLabel => 'Ingresos';

  @override
  String get adminStateLabel => 'Estado';

  @override
  String get adminVerifyBeforeComplete => 'Verifica el pago antes de completar';

  @override
  String get adminCreditManually => 'Acreditar Manualmente';

  @override
  String get adminViewStripeInvoice => 'Ver Factura de Stripe';

  @override
  String get adminStatusAll => 'Todos';

  @override
  String get adminStripeOrdersTitle => 'Ã“rdenes de Stripe';

  @override
  String get adminUserManagementTitle => 'GestiÃ³n de Usuarios';

  @override
  String get adminSearchUserHint => 'Buscar por nombre o correo...';

  @override
  String get adminFilterStatusAll => 'Todos los estados';

  @override
  String get adminFilterStatusActive => 'Activos';

  @override
  String get adminFilterStatusBanned => 'Baneados';

  @override
  String get adminNoUsersFound => 'No se encontraron usuarios';

  @override
  String get adminUserNoName => 'Sin nombre';

  @override
  String get adminUserStatusBanned => 'Baneado';

  @override
  String get adminUserStatusActive => 'Activo';

  @override
  String get adminTooltipUnban => 'Desbanear';

  @override
  String get adminTooltipBan => 'Banear';

  @override
  String get adminTooltipChangeRole => 'Cambiar Rol';

  @override
  String get adminRoleUser => 'Usuario';

  @override
  String get adminRoleStaffShort => 'Staff';

  @override
  String get adminRoleAdminShort => 'Admin';

  @override
  String get adminTooltipDeleteUser => 'Eliminar Usuario';

  @override
  String get adminDeleteUserTitle => 'Eliminar Usuario';

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Â¿EstÃ¡ seguro de eliminar a $name?';
  }

  @override
  String get adminDeleteUserSuccess => 'Usuario eliminado';

  @override
  String get adminCreateEvent => 'Crear Evento';

  @override
  String get adminAddClue => 'Agregar Pista';

  @override
  String get adminNoCluesFound => 'No hay pistas configuradas';

  @override
  String get adminEditClue => 'Editar Pista';

  @override
  String get adminClueDeleted => 'Pista eliminada';

  @override
  String get adminClueUpdated => 'Pista actualizada';

  @override
  String get adminClueCreated => 'Pista creada';

  @override
  String get adminAddSegment => 'Agregar Segmento';

  @override
  String get adminEditSegment => 'Editar Segmento';

  @override
  String get adminSegmentDeleted => 'Segmento eliminado';

  @override
  String get adminSegmentUpdated => 'Segmento actualizado';

  @override
  String get adminSegmentCreated => 'Segmento creado';

  @override
  String get adminMixerPerfect => 'Â¡Perfecto! Has dominado la mezcla.';

  @override
  String get adminNeonMixologyTitle => 'ConfiguraciÃ³n: Neon Mixology';

  @override
  String get adminMinigameSettings => 'Ajustes del Minijuego';

  @override
  String adminTimeLimitLabel(int seconds) {
    return 'LÃ­mite de tiempo: ${seconds}s';
  }

  @override
  String get adminTestMixerButton => 'Probar Mezclador';

  @override
  String get adminMixerDescription =>
      'En este minijuego, los jugadores deben mezclar colores bÃ¡sicos para igualar el cÃ³ctel objetivo.';

  @override
  String get adminSequenceConfigTitle => 'ConfiguraciÃ³n: Secuencia';

  @override
  String adminSequenceLengthLabel(int length) {
    return 'Longitud de secuencia: $length';
  }

  @override
  String get adminTestMiniguardButton => 'Probar Miniguard';

  @override
  String get adminMinigameSuccess => 'Â¡Minijuego completado!';

  @override
  String get adminBanUserTitle => 'Banear Usuario';

  @override
  String adminBanUserConfirm(String action, String name) {
    return 'Â¿EstÃ¡s seguro que deseas $action a $name?';
  }

  @override
  String adminBanUserSuccess(String status) {
    return 'Usuario $status exitosamente';
  }

  @override
  String get adminBanUserStatusUnbanned => 'No baneado';

  @override
  String get adminBanUserStatusBanned => 'Baneado';

  @override
  String get adminBanUserActionUnban => 'Desbanear';

  @override
  String get adminBanUserActionBan => 'Banear';

  @override
  String get adminChangeRoleTitle => 'Cambiar Rol';

  @override
  String adminChangeRoleConfirm(String name, String role) {
    return 'Â¿Cambiar rol de $name a $role?';
  }

  @override
  String adminChangeRoleSuccess(String role) {
    return 'Rol cambiado a $role';
  }

  @override
  String get adminEnterValidRate => 'Ingresa una tasa vÃ¡lida';

  @override
  String get adminRateUpdated => 'Tasa actualizada';

  @override
  String get adminErrorUpdatingRate => 'Error actualizando tasa';

  @override
  String get adminEditPlan => 'Editar Plan';

  @override
  String get adminCloversCost => 'Costo (Clovers)';

  @override
  String get adminAmountToReceive => 'Monto a recibir';

  @override
  String get adminReceptionSimulation => 'SimulaciÃ³n de recepciÃ³n';

  @override
  String get adminInvalidCloversCost => 'Costo invÃ¡lido';

  @override
  String get adminInvalidUsdAmount => 'Monto USD invÃ¡lido';

  @override
  String get adminWithdrawalPlansTitle => 'Planes de Retiro';

  @override
  String get adminAvailablePlans => 'Planes disponibles';

  @override
  String get adminBcvExchangeRate => 'Tasa BCV';

  @override
  String get adminBcvRateDesc => 'Tasa de cambio actual';

  @override
  String get adminOutdatedRateWarning => 'La tasa puede estar desactualizada';

  @override
  String get adminNewRateLabel => 'Nueva tasa';

  @override
  String get adminUpdateRateButton => 'Actualizar Tasa';

  @override
  String get adminNewBcvRateLabel => 'Nueva Tasa BCV';

  @override
  String get adminConfirmWithdrawal => 'Confirmar Retiro';

  @override
  String get adminRejectWithdrawal => 'Rechazar Retiro';

  @override
  String adminWithdrawalConfirmDesc(String action, String amount, String name) {
    return 'Confirmar $action para $amount USD de $name';
  }

  @override
  String get adminActionConfirm => 'Confirmar';

  @override
  String get adminActionReject => 'Rechazar';

  @override
  String get userLabel => 'Usuario';

  @override
  String get adminConfirmLabel => 'Confirmar';

  @override
  String get adminRejectLabel => 'Rechazar';

  @override
  String get adminPendingRequestsTab => 'Pendientes';

  @override
  String get adminCompletedRequestsTab => 'Completados';

  @override
  String get adminFailedRequestsTab => 'Fallidos';

  @override
  String get adminAllRequestsTab => 'Todos';

  @override
  String get adminNoRequests => 'Sin solicitudes';

  @override
  String get adminMethodLabel => 'MÃ©todo';

  @override
  String get adminDateLabel => 'Fecha';

  @override
  String get adminConfirmPayment => 'Confirmar Pago';

  @override
  String get adminGameRequestApproved => 'Solicitud aprobada';

  @override
  String get adminGameRequestRejected => 'Solicitud rechazada';

  @override
  String adminGameRequestApprovedDesc(String id) {
    return 'Solicitud $id aprobada';
  }

  @override
  String adminGameRequestRejectedDesc(String id) {
    return 'Solicitud $id rechazada';
  }

  @override
  String get adminProcessedManuallyNote => 'Procesado manualmente por el admin';

  @override
  String get adminRejectedByAdminReason => 'Rechazado por el admin';

  @override
  String get adminSelectedLocation => 'UbicaciÃ³n seleccionada';

  @override
  String get adminDefaultMaxParticipants => 'Default: 100';

  @override
  String get youHaveBeenBlinded => 'Â¡TE HAN CEGADO!';

  @override
  String get shieldActive => 'ESCUDO ACTIVO';

  @override
  String get lifeStolenFromYou => 'Â¡TE HA ROBADO UNA VIDA!';

  @override
  String get sabotageSuccessful => 'Â¡SABOTAJE EXITOSO!';

  @override
  String get noLivesToSteal => 'Â¡No tiene vidas que robar!';

  @override
  String get shieldActiveSubtitle => 'El objetivo tenÃ­a un escudo activo';

  @override
  String get reverse => 'REVERSO';

  @override
  String get returnFrom => 'DEVOLUCIÃ“N DE:';

  @override
  String get aRival => 'UN RIVAL';

  @override
  String get youSufferYourPower => 'Â¡SUFRES TU PODER!';

  @override
  String get reverseSuccessful => 'Â¡REBOTE EXITOSO!';

  @override
  String returnedAttackTo(String power, String attacker) {
    return 'Has devuelto $power a $attacker.';
  }

  @override
  String get keepPlaying => 'Â¡Sigue jugando!';

  @override
  String get cloversObtained => 'TRÃ‰BOLES OBTENIDOS';

  @override
  String get invisibilityMode => 'MODO INVISIBLE';

  @override
  String get returnActive => 'ðŸ”„ DevoluciÃ³n activa';

  @override
  String congratulationsWinner(String name) {
    return 'Â¡FELICIDADES $name!';
  }

  @override
  String get allCloversCollected => 'Ha recolectado TODOS los trÃ©boles';

  @override
  String get rankingTitle => 'Ranking';

  @override
  String get moreCluesCompleted => 'MÃ¡s pistas completadas';

  @override
  String get loadingRanking => 'Cargando ranking...';

  @override
  String cluesCount(int count) {
    return '$count Pistas';
  }

  @override
  String get errorSavingAvatar => 'Error al guardar el avatar';

  @override
  String get validatePagoMovil => 'Validar Pago MÃ³vil';

  @override
  String get amountLabel => 'Monto';

  @override
  String get recipientDataTitle => 'DATOS DEL DESTINATARIO';

  @override
  String get bankLabel => 'Banco';

  @override
  String get cedulaLabel => 'CÃ©dula';

  @override
  String get phoneLabel => 'TelÃ©fono';

  @override
  String get copyData => 'Copiar datos';

  @override
  String get dataCopiedLabel => 'Copiado';

  @override
  String get pagoMovilIssuer => 'PAGO MÃ“VIL EMISOR';

  @override
  String get addNew => 'AÃ±adir nuevo';

  @override
  String get noPagoMovilRegistered => 'No tienes pago mÃ³vil registrado';

  @override
  String get aPlayer => 'un jugador';

  @override
  String get allRivals => 'todos los rivales';

  @override
  String get errorLoadingStore => 'Error cargando tienda';

  @override
  String get unbanFromCompetition => 'Desbanear de Competencia';

  @override
  String get banFromCompetition => 'Banear de Competencia';

  @override
  String get unbanConfirmation =>
      'Â¿Permitir el acceso nuevamente a este usuario a esta competencia?';

  @override
  String get banConfirmation =>
      'Â¿EstÃ¡s seguro? El usuario serÃ¡ expulsado de esta competencia.';

  @override
  String get userUnbannedMsg => 'Usuario desbaneado de competencia';

  @override
  String get userBannedMsg => 'Usuario baneado de competencia';

  @override
  String get unbanButtonLabel => 'DESBANEAR';

  @override
  String get banButtonLabel => 'BANEAR';

  @override
  String approvedAndCharged(String amount) {
    return 'âœ… Aprobado y cobrado: $amount ';
  }

  @override
  String get approvedFreeEvent => 'âœ… Aprobado (evento gratuito)';

  @override
  String get insufficientUserBalance => 'âŒ Saldo insuficiente del usuario';

  @override
  String get tapToAddOne => 'Toca para aÃ±adir uno';

  @override
  String get last4DigitsReference => 'Ãšltimos 4 dÃ­gitos de la referencia';

  @override
  String get enterLast4Digits => 'Ingresa los Ãºltimos 4 dÃ­gitos';

  @override
  String get mustEnter4Digits => 'Debes ingresar 4 dÃ­gitos';

  @override
  String get validateWithCedula => 'Validar con cÃ©dula';

  @override
  String get validatePayment => 'Validar Pago';

  @override
  String get paymentNotFound =>
      'No se encontrÃ³ un pago con esos datos. Verifica la referencia y el telÃ©fono.';

  @override
  String get paymentFoundNotProcessed =>
      'Pago encontrado pero aÃºn no procesado. Intenta de nuevo en unos minutos.';

  @override
  String get paymentAlreadyProcessed =>
      'Este pago ya fue procesado anteriormente. Usa otra referencia.';

  @override
  String get amountLessThenRequired =>
      'El monto pagado es menor al requerido. La orden no fue completada.';

  @override
  String get noCedulaInProfile => 'No tienes cÃ©dula registrada en tu perfil.';

  @override
  String get selectAPagoMovil => 'Selecciona un pago mÃ³vil';

  @override
  String get validationError => 'Error al validar el pago';

  @override
  String errorInPayment(String error) {
    return 'âŒ Error en el pago: $error';
  }

  @override
  String requestNotPending(String status) {
    return 'âš ï¸ La solicitud ya no estÃ¡ pendiente ($status)';
  }

  @override
  String get requestNotFound => 'âš ï¸ Solicitud no encontrada';

  @override
  String get errorApproving => 'Error al aprobar';

  @override
  String adjustLabel(String label) {
    return 'Ajustar $label';
  }

  @override
  String get coinsLabel => 'Monedas';

  @override
  String get livesLabel => 'Vidas';

  @override
  String get maxLivesNote => 'MÃ¡ximo: 3 vidas';

  @override
  String get affectPlayer => 'Afectar Jugador';

  @override
  String powerAppliedTo(String power, String player) {
    return 'âš¡ $power aplicado a $player';
  }

  @override
  String get suspendedStatus => 'SUSPENDIDO';

  @override
  String get requestLabel => 'Solicitud';

  @override
  String completedClues(int count) {
    return 'Pistas completadas: $count';
  }

  @override
  String get updateSuccessful => 'ActualizaciÃ³n exitosa';

  @override
  String get searchAddressHint => 'Buscar direcciÃ³n...';

  @override
  String get selectLocationWithinCountryError =>
      'Selecciona una ubicaciÃ³n dentro del paÃ­s';

  @override
  String get selectThisLocationButton => 'SELECCIONAR ESTA UBICACIÃ“N';

  @override
  String get liveBetsPotTitle => 'POTE DE APUESTAS EN VIVO';

  @override
  String get bettorsLabel => 'Apostadores';

  @override
  String get ticketsLabel => 'Tickets';

  @override
  String get noBetsYet => 'Sin apuestas aÃºn';

  @override
  String get betOnLabel => 'ApostÃ³ a';

  @override
  String get racerLabel => 'Corredor';

  @override
  String get prizeLabel => 'Premio';

  @override
  String get bettingCommissionLabel => 'ComisiÃ³n de Apuestas';

  @override
  String get bettingBreakdownTitle => 'DESGLOSE DE APUESTAS';

  @override
  String get noBetsInEvent => 'No hubieron apuestas en este evento.';

  @override
  String get wonLabel => 'GANÃ“';

  @override
  String get lostLabel => 'PERDIÃ“';

  @override
  String get distributionPendingDesc =>
      'La distribuciÃ³n estÃ¡ pendiente hasta que termine la carrera';

  @override
  String get distributionInstructions => 'Instrucciones para la distribuciÃ³n';

  @override
  String loadingResultsError(Object error) {
    return 'Error al cargar resultados: $error';
  }

  @override
  String get bettingPotTitle => 'POTE DE APUESTAS';

  @override
  String get competitionPotTitle => 'POTE DE COMPETENCIA';

  @override
  String get winnersPodiumTitle => 'PODIO DE GANADORES';

  @override
  String positionLabel(Object rank) {
    return 'PosiciÃ³n #$rank';
  }

  @override
  String get betAmountLabelShort => 'Apostado';

  @override
  String get noParticipantsOrRequests => 'No hay participantes ni solicitudes.';

  @override
  String get searchByNameOrEmailHint => 'Buscar por nombre o email...';

  @override
  String get pendingRequestsTitle => 'Solicitudes Pendientes';

  @override
  String get approveAllButton => 'ACEPTAR TODOS';

  @override
  String get enrolledParticipantsRanking => 'Participantes Inscritos (Ranking)';

  @override
  String get noEnrolledYet => 'Nadie inscrito aÃºn.';

  @override
  String get noCluesConfigured =>
      'No hay pistas configuradas para este evento.';

  @override
  String get viewQR => 'Ver QR';

  @override
  String clueTypeLabel(Object label) {
    return 'Pista: $label';
  }

  @override
  String get viewEventQR => 'Ver QR del Evento';

  @override
  String get saveAllQRsPDF => 'Guardar Todos los QRs (PDF)';

  @override
  String get prizesConfigTitle => 'ConfiguraciÃ³n de Premios';

  @override
  String get winnersCountLabel => 'Cantidad de Ganadores:';

  @override
  String get storeAndPricesTitle => 'Tienda y Precios';

  @override
  String get playerPricesLabel => 'Precios Jugadores';

  @override
  String get spectatorPricesLabel => 'Precios Espectadores';

  @override
  String get selectOnMapButton => 'Seleccionar en Mapa';

  @override
  String get qrStationTitle => 'EstaciÃ³n QR (Tablets)';

  @override
  String get stationCodeLabel => 'CÃ³digo de EstaciÃ³n';

  @override
  String get copyCodeButton => 'Copiar cÃ³digo';

  @override
  String get codeCopiedMessage => 'CÃ³digo copiado';

  @override
  String get noStoresRegistered => 'No hay tiendas registradas';

  @override
  String get onlineEventLabel => 'EVENTO ONLINE';

  @override
  String get onSiteEventLabel => 'EVENTO PRESENCIAL';

  @override
  String get automatedLabel => 'AUTOMATIZADO';

  @override
  String get titleLabel => 'TÃ­tulo';

  @override
  String get sponsorsLabel => 'Patrocinadores';

  @override
  String get sponsorsActiveDesc =>
      'Sponsors activos habilitados en este evento';

  @override
  String get noSponsorsDesc => 'Sin patrocinadores en este evento';

  @override
  String get onlySpecificSponsors => 'Solo ciertos patrocinadores';

  @override
  String get selectSponsorsManualDesc => 'Selecciona manualmente los sponsors';

  @override
  String get activateSponsorsFirstDesc => 'Activa patrocinadores primero';

  @override
  String get noActiveSponsorsAvailable => 'No hay sponsors activos disponibles';

  @override
  String get pinLabel => 'PIN (6 dÃ­gitos)';

  @override
  String get mustBe6DigitsError => 'Debe tener 6 dÃ­gitos';

  @override
  String get entryFeeLabel => 'Precio Entrada';

  @override
  String get zeroForFreeDesc => '0 para GRATIS';

  @override
  String get betPriceLabel => 'Precio Apuesta';

  @override
  String get pricesOverrideDesc =>
      'Estos precios sobrescriben los valores por defecto de los poderes en este evento.';

  @override
  String get victoryClueLabel => 'Pista de Victoria / Final';

  @override
  String get locationNameLabel => 'Nombre de UbicaciÃ³n';

  @override
  String get storeQRLabel => 'QR de Tienda';

  @override
  String get shareCodeWithOperatorsDesc =>
      'Comparte este cÃ³digo con los operadores de las tablets.';

  @override
  String get generateCodeButton => 'Generar CÃ³digo';

  @override
  String get regenerateCodeButton => 'Regenerar CÃ³digo';

  @override
  String get saveChangesButton => 'Guardar Cambios';

  @override
  String get eventNotEditableLabel => 'Evento No Editable';

  @override
  String get activeStatus => 'En Curso';

  @override
  String get completedStatus => 'Completado';

  @override
  String get blockedStatus => 'Bloqueado';

  @override
  String get mustBeInEventToBuy => 'Debes estar en un evento para comprar.';

  @override
  String get notEnoughCoins => 'No tienes suficientes monedas.';

  @override
  String get outOfLives => 'Â¡Te has quedado sin vidas!';

  @override
  String get buyLivesToContinue =>
      'Compra vidas en la tienda para seguir jugando';

  @override
  String get buyCoinsButton => 'COMPRAR MONEDAS';

  @override
  String get buyLivesButton => 'COMPRAR VIDAS';

  @override
  String get exitButton => 'SALIR';

  @override
  String get accountBlockedMsg =>
      'Su cuenta ha sido bloqueada por 5 minutos debido a actividad sospechosa. No podrÃ¡s participar en minijuegos durante este tiempo.';

  @override
  String get protectYourself => 'PROTÃ‰GETE';

  @override
  String get noDefensePowers => 'Sin poderes defensivos';

  @override
  String get noAttackPowers => 'Sin poderes de ataque';

  @override
  String get whoDoYouChoose => 'Â¿A QUIÃ‰N ELIGES?';

  @override
  String get multiplePlayersSamePos => 'Varios jugadores en la misma posiciÃ³n';

  @override
  String get leaderLabel => 'LÃDER';

  @override
  String get powerError => 'Error al usar el poder';

  @override
  String get eventFull => 'Â¡EVENTO LLENO!';

  @override
  String get eventFullSpectatorDesc =>
      'No te preocupes, aÃºn puedes vivir la experiencia desde el modo espectador.';

  @override
  String get playerLabel => 'Jugador';

  @override
  String get calculatingBetOutcomeSmall => 'Calculando apuesta...';

  @override
  String get bettorLabel => 'Apostador';

  @override
  String get betLabel => 'Apuesta';

  @override
  String get earningsLabel => 'Ganancias';

  @override
  String get you => 'TÃº';

  @override
  String get visitShopToGetMore => 'Visita la tienda para obtener mÃ¡s';

  @override
  String get planTitle => 'Plan';

  @override
  String get cluesTab => 'Pistas';

  @override
  String get participantsTab => 'Participantes';

  @override
  String get storesTab => 'Tiendas';

  @override
  String get financialsTab => 'Finanzas';

  @override
  String get editEventLabel => 'Editar Evento';

  @override
  String get prizesConfigLabel => 'Config. Premios';

  @override
  String get prizesConfigDesc => 'Configura los premios para los ganadores';

  @override
  String get totalPrizePoolLabel => 'Pozo Total de Premios';

  @override
  String get platformFeeLabel => 'ComisiÃ³n Plataforma';

  @override
  String get distributionLabel => 'DistribuciÃ³n';

  @override
  String get distributionDesc =>
      'CÃ³mo se reparten los premios entre los ganadores';

  @override
  String get addStoreButton => 'AGREGAR TIENDA';

  @override
  String get addClueButton => 'AGREGAR PISTA';

  @override
  String get eventUpdatedSuccess => 'Evento actualizado correctamente';

  @override
  String get eventUpdateError => 'Error al actualizar el evento';

  @override
  String get confirmDeleteStoreTitle => 'Â¿Eliminar Tienda?';

  @override
  String get confirmDeleteStoreMessage =>
      'Â¿EstÃ¡s seguro de que deseas eliminar esta tienda?';

  @override
  String get deleteButton => 'ELIMINAR';

  @override
  String get storeDeletedSuccess => 'Tienda eliminada correctamente';

  @override
  String get storeDeleteError => 'Error al eliminar la tienda';

  @override
  String get allRequestsApprovedSuccess =>
      'Todas las solicitudes aprobadas correctamente';

  @override
  String get approveError => 'Error al aprobar solicitud';

  @override
  String get progressTitle => 'PROGRESO';

  @override
  String get myself => 'MÃ­ mismo';

  @override
  String get loadingRivalsError => 'cargando rivales';

  @override
  String get debugInfo => 'InformaciÃ³n de DepuraciÃ³n';

  @override
  String get okButton => 'Aceptar';

  @override
  String get gatewayLabel => 'Pasarela';

  @override
  String get cloversUnit => 'trÃ©boles';

  @override
  String get bsUnit => 'Bs';

  @override
  String get bankPrefix => 'Banco';

  @override
  String get emptyPaymentResponseError =>
      'Respuesta vacÃ­a del servicio de pagos';

  @override
  String get paymentServiceNotConfigured => 'Servicio de pagos no configurado';

  @override
  String get spanish => 'EspaÃ±ol';

  @override
  String get english => 'InglÃ©s';

  @override
  String get criticalErrorLabel => 'Error crÃ­tico';

  @override
  String get adminEntryFeeRequired =>
      'Los eventos de pago requieren una cuota mayor a 0 trÃ©boles';

  @override
  String get adminEntryFeeMax => 'La cuota mÃ¡xima es 1.000 trÃ©boles';

  @override
  String get adminAtLeastOneClue => 'Debes agregar al menos un minijuego/pista';

  @override
  String get adminMissingFields => 'Faltan campos por completar';

  @override
  String adminRegistrationFailed(String error) {
    return 'No se pudo registrar al administrador para realizar esta acciÃ³n: $error';
  }

  @override
  String get adminTargetPlayerNotFound =>
      'Jugador objetivo no encontrado o no estÃ¡ inscrito en este evento';

  @override
  String get safeResetTitle => 'Reinicio Seguro';

  @override
  String get safeResetWillBeDeleted => 'SE ELIMINARÃ:';

  @override
  String get safeResetPlayerRegistrations => 'Inscripciones de jugadores';

  @override
  String get safeResetClueProgressAll =>
      'Progreso de pistas de todos los usuarios';

  @override
  String get safeResetPowersTxCombat => 'Poderes, transacciones y combates';

  @override
  String get safeResetBetsAwards => 'Apuestas y distribuciones de premios';

  @override
  String get safeResetJoinRequests => 'Solicitudes de ingreso';

  @override
  String get safeResetWillBePreserved => 'SE PRESERVARÃ:';

  @override
  String get safeResetAllClues => 'Todas las pistas y sus ubicaciones';

  @override
  String get safeResetEventConfig => 'ConfiguraciÃ³n del evento';

  @override
  String get safeResetMallStores => 'Tiendas del centro comercial';

  @override
  String get safeResetTypeToConfirm => 'Escribe REINICIAR para confirmar:';

  @override
  String get safeResetConfirmWord => 'REINICIAR';

  @override
  String get safeResetButton => 'REINICIAR EVENTO';

  @override
  String get safeResetTypePlaceholder => 'Escribe REINICIAR...';

  @override
  String get resetCompletedTitle => 'Reinicio Completado';

  @override
  String resetCluesIntact(int count) {
    return '$count pistas intactas e Ã­ntegras';
  }

  @override
  String get resetCleanupDetails => 'DETALLES DE LIMPIEZA:';

  @override
  String get resetPlayersRemoved => 'Jugadores expulsados';

  @override
  String get resetRequestsCleaned => 'Solicitudes limpiadas';

  @override
  String get resetClueProgress => 'Progreso de pistas';

  @override
  String get resetPowersCleaned => 'Poderes limpiados';

  @override
  String get resetTransactions => 'Transacciones';

  @override
  String get resetCombatLogs => 'Logs de combate';

  @override
  String get resetBets => 'Apuestas';

  @override
  String get resetPrizes => 'Premios';

  @override
  String get storeGlobalPrices => 'Precios Globales';

  @override
  String get storeNewStore => 'Nueva Tienda';

  @override
  String get storeEditStore => 'Editar Tienda';

  @override
  String get storeImageLabel => 'Imagen de la Tienda';

  @override
  String get storeNameLabel => 'Nombre de la Tienda';

  @override
  String get storeEnterName => 'Por favor ingresa un nombre';

  @override
  String get storeDescriptionOptional => 'DescripciÃ³n (Opcional)';

  @override
  String get storeDefaultPrices => 'PRECIOS POR DEFECTO';

  @override
  String get storeAvailableProducts => 'PRODUCTOS DISPONIBLES';

  @override
  String get storeCostClovers => 'Costo (TrÃ©boles)';

  @override
  String get storeCostCoins => 'Costo (Monedas)';

  @override
  String get storeSaveChanges => 'GUARDAR CAMBIOS';

  @override
  String storeCurrentPrice(Object current, Object base) {
    return 'Precio actual: $current (Base: $base)';
  }

  @override
  String get locationSelectThisLocation => 'SELECCIONAR ESTA UBICACIÃ“N';

  @override
  String locationSelectedAddress(String address) {
    return 'UbicaciÃ³n: $address';
  }

  @override
  String get locationSelectLocation => 'SELECCIONAR UBICACIÃ“N';

  @override
  String get participantLabel => 'Participante';

  @override
  String get defaultOnlineStoreName => 'Tienda Online Oficial';

  @override
  String get defaultOnlineStoreDescription =>
      'Tienda oficial para este evento online. Â¡Adquiere poderes aquÃ­!';

  @override
  String get defaultOnlineClueText => 'Pista Online';

  @override
  String get validatorEnterValidValue => 'Ingrese un valor válido (0 o más)';

  @override
  String get validatorPercentageMax => 'El porcentaje no puede ser mayor a 100';

  @override
  String get pinMustBeSixDigits => '6 dígitos';

  @override
  String qrOf(String label) {
    return 'QR DE: $label';
  }

  @override
  String get qrClueLabel => 'QR Pista';

  @override
  String get adminWordToGuessLabel => 'Palabra a Adivinar';

  @override
  String get adminNoSpacesHelper => 'Sin espacios';

  @override
  String get shieldActiveTooltip =>
      'Escudo Activo: Bloqueará el próximo ataque';

  @override
  String emojiMoviePlaceholderOption(int number) {
    return 'Película $number';
  }
}
