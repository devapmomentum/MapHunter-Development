// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get languageChanged => 'Idioma cambiado a Español';

  @override
  String get loginTitle => 'INICIA TU AVENTURA';

  @override
  String get emailLabel => 'EMAIL';

  @override
  String get passwordLabel => 'CONTRASEÑA';

  @override
  String get forgotPassword => '¿¿Olvidaste tu contraseña?';

  @override
  String get loginButton => 'INICIAR SESIÓN';

  @override
  String get level => 'Nivel';

  @override
  String get progress => 'Progreso';

  @override
  String get raceStart => '¡¡La carrera comienza! 🏃💨';

  @override
  String get raceFinish => '¡¡META ALCANZADA! 🎉';

  @override
  String get raceLeader => '¡Vas LÍDER! 🏆';

  @override
  String get raceClose => '¡Te estás acercando!';

  @override
  String raceProgress(String current, String total) {
    return 'Pista $current de $total. ¡Sigue así! 🚀';
  }

  @override
  String get objective => 'OBJETIVO';

  @override
  String get findLocation => 'Encuentra la ubicación...';

  @override
  String get searchingGps =>
      'Buscando señal GPS... Esto puede tardar unos segundos dependiendo de tu ubicación.';

  @override
  String get scanNow => 'ESCANEAR AHORA';

  @override
  String get loadingPhrases =>
      'Calibrando brújula...,Descifrando mapas antiguos...,Escondiendo tesoros...,Convocando a los espíritus...,Afilando espadas...';

  @override
  String get treasureHunt => 'Búsqueda del tesoro ☘️';

  @override
  String get emailHint => 'Ingresa tu email';

  @override
  String get emailInvalid => 'Email inválido';

  @override
  String get passwordHint => 'Ingresa tu contraseña';

  @override
  String get passwordTooShort => 'Mínimo 6 caracteres';

  @override
  String get tutorialWelcomeTitle => '¡BIENVENIDO AGENTE!';

  @override
  String get tutorialWelcomeDesc =>
      'Estás dentro del Protocolo Asthoria. Tu objetivo: recolectar los Tréboles Dorados antes que tus rivales.';

  @override
  String get tutorialBaseTitle => 'ESTA ES TU BASE';

  @override
  String get tutorialBaseDesc =>
      'Aquí verás tu progreso, vidas y el acceso a todas las secciones del sistema: Pistas, Inventario y Ranking.';

  @override
  String get tutorialCluesTitle => 'RUIDO EN EL MAPA';

  @override
  String get tutorialCluesDesc =>
      'Cada punto el mapa es una pista. Algunas son online (hackeo directo) y otras físicas (debes buscar el QR real).';

  @override
  String get tutorialRaceTitle => 'LA CARRERA';

  @override
  String get tutorialRaceDesc =>
      'Observa la pista superior: muestra en tiempo real tu posición respecto a los demás jugadores. ¡No te dejes alcanzar!';

  @override
  String get tutorialShopTitle => 'MERCADO DE PODERES';

  @override
  String get tutorialShopDesc =>
      'Usa tus monedas para comprar ventajas tácticas. Los Escudos bloquean ataques y los Sabotajes frenan a otros.';

  @override
  String get tutorialArsenalTitle => 'TU ARSENAL';

  @override
  String get tutorialArsenalDesc =>
      'Desde aquí puedes activar tus poderes. Toca un ítem para usarlo en el momento justo del juego.';

  @override
  String get tutorialHackTitle => 'SISTEMA DE HACKEO';

  @override
  String get tutorialHackDesc =>
      'Cada pista es una misión diferente. Resuélvelo rápido para obtener el Trébol Dorado de esta zona.';

  @override
  String get tutorialDangerTitle => 'ZONA DE PELIGRO';

  @override
  String get tutorialDangerDesc =>
      'Si fallas o el tiempo se acaba, perderás una vida. Al llegar a 0 vidas, quedarás fuera de la pista temporalmente.';

  @override
  String get tutorialRankingTitle => 'TABLA DE LÍDERES';

  @override
  String get tutorialRankingDesc =>
      'Aquí verás quién domina la ciudad. El XP acumulado determina tu nivel y prestigio como Agente.';

  @override
  String get tutorialScenariosTitle => 'PANTALLA DE ESCENARIOS';

  @override
  String get tutorialScenariosDesc =>
      'Aquí aparecen todos los eventos disponibles. Selecciona uno para entrar a la carrera.';

  @override
  String get tutorialEventStatusTitle => 'ESTADO DEL EVENTO';

  @override
  String get tutorialEventStatusDesc =>
      'Los eventos pueden estar ACTIVOS (puedes jugar ya), PENDIENTES (aún no comienzan) o COMPLETADOS (ya finalizaron).';

  @override
  String get tutorialGeoTitle => 'GEOLOCALIZACIÓN';

  @override
  String get tutorialGeoDesc =>
      'Algunos eventos requieren que estés cerca del lugar físico para poder entrar. Si aparece \'Fuera de Rango\', acércate al punto de inicio.';

  @override
  String get tutorialFrozenTitle => 'CONGELADO/DESCONGELADO';

  @override
  String get tutorialFrozenDesc =>
      'Si un evento aparece congelado (con icono de candado), significa que aún no cumples los requisitos para entrar (puede ser por distancia, cupo lleno, o que aún no inicia).';

  @override
  String get tutorialModeTitle => 'SELECCIÓN DE MODO';

  @override
  String get tutorialModeDesc =>
      'MapHunter tiene dos modos de juego: PRESENCIAL (debes estar en el lugar físico) y ONLINE (juega desde cualquier parte).';

  @override
  String get tutorialPresentialTitle => 'MODO PRESENCIAL';

  @override
  String get tutorialPresentialDesc =>
      'Este modo requiere que estés físicamente en los lugares de las pistas. Usa tu GPS para navegar y encontrar los códigos QR reales.';

  @override
  String get tutorialOnlineTitle => 'MODO ONLINE';

  @override
  String get tutorialOnlineDesc =>
      'Juega desde tu casa. Todas las misiones son digitales y no requieren moverte. Perfecto para practicar o competir a distancia.';

  @override
  String get tutorialHotColdTitle => 'SISTEMA FRÍO/CALIENTE';

  @override
  String get tutorialHotColdDesc =>
      'En modo presencial, tu pantalla te dirá qué tan cerca estás del código QR. Sigue las indicaciones de temperatura para encontrarlo.';

  @override
  String get tutorialNavigationTitle => 'NAVEGANDO AL OBJETIVO';

  @override
  String get tutorialNavigationDesc =>
      'CONGELADO significa muy lejos (500m+), FRÍO (200m+), TIBIO (50m+), CALIENTE (10m+). Cuando veas \'¡AQUÍ ESTÁ!\' significa que llegaste.';

  @override
  String get tutorialInZoneTitle => 'EN LA ZONA';

  @override
  String get tutorialInZoneDesc =>
      'Cuando estés a menos de 20 metros, aparecerá el botón \'ESCANEAR AHORA\'. Busca el código QR físico y escanéalo para desbloquear el evento.';

  @override
  String get tutorialClueScannerTitle => 'ESCANEANDO PISTAS';

  @override
  String get tutorialClueScannerDesc =>
      'Ya estás en el juego. Cada punto del mapa es una pista que debes completar. Navega hacia ella usando el sistema frío/caliente.';

  @override
  String get tutorialLlegasteTitle => 'LLEGASTE A LA ZONA';

  @override
  String get tutorialLlegasteDesc =>
      'Cuando estés cerca (menos de 35m), aparecerá el botón \'ESCANEAR CÓDIGO\'. Busca el QR físico y escanéalo para desbloquear el misión.';

  @override
  String get tutorialChallengeTitle => 'COMPLETA EL DESAFÍO';

  @override
  String get tutorialChallengeDesc =>
      'Después de escanear, resolverás una misión. ¡Si la completas, ganas el Trébol Dorado de esa pista! ¡Cuidado con tus vidasí!';

  @override
  String get tutorialSpectatorTitle => 'ESTÁS OBSERVANDO';

  @override
  String get tutorialSpectatorDesc =>
      'En el modo espectador puedes seguir la carrera de otros jugadores en tiempo real. ¡Elige a tu favorito!';

  @override
  String get tutorialBettingTitle => 'POTE DE APUESTAS';

  @override
  String get tutorialBettingDesc =>
      'Puedes apostar tréboles a tu jugador favorito. Si él gana, tú también ganas. ¡Mira cómo sube el premio total!';

  @override
  String get tutorialSabotageTitle => 'SABOTAJE TÁCTICO';

  @override
  String get tutorialSabotageDesc =>
      'Desde la tienda de espectador puedes comprar poderes para frenar a los jugadores que no quieres que ganen. ¡Tú controlas el caos!';

  @override
  String get tutorialPodioTitle => 'EL PODIO';

  @override
  String get tutorialPodioDesc =>
      'Sigue el ranking en tiempo real. Los tres primeros lugares recibirán los mayores premios del evento.';

  @override
  String get minigameSuccess => '¡Misión completada!';

  @override
  String get minijuego => 'MISIÓN';

  @override
  String get minigameFailure => '¡FALLASTE!';

  @override
  String get minigameTimeUp => '¡Se acabó el tiempo!';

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
  String get back => 'ATRÁS';

  @override
  String get next => 'SIGUIENTE';

  @override
  String get readyToPlay => '¡LISTO PARA JUGAR!';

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
  String get racePosition => 'POSICIÓN EN CARRERA';

  @override
  String get active => 'ACTIVO';

  @override
  String get pending => 'Pendiente';

  @override
  String get completed => 'Completada';

  @override
  String get congelado => 'CONGELADO';

  @override
  String get frozenEffectTitle => '¡CONGELADO!';

  @override
  String get frio => 'FRÍO';

  @override
  String get tibio => 'TIBIO';

  @override
  String get caliente => 'CALIENTE';

  @override
  String get aquiEsta => '¡AQUÍ ESTÁ!';

  @override
  String get presencial => 'PRESENCIAL';

  @override
  String get online => 'ONLINE';

  @override
  String get actual => 'ACTUAL';

  @override
  String get escanearAhora => 'ESCANEAR AHORA';

  @override
  String get escanearCodigo => 'ESCANEAR CÓDIGO';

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
  String get whatDoYouWantToDo => '¿Qué deseas hacer?';

  @override
  String get changeMode => 'CAMBIAR MODO';

  @override
  String get logout => 'CERRAR SESIÓN';

  @override
  String get continueAsAdmin => 'CONTINUAR COMO ADMIN';

  @override
  String get cancel => 'Cancelar';

  @override
  String get experienceXP => 'EXPERIENCIA (XP)';

  @override
  String get totalXP => 'XP Total';

  @override
  String get clovers => 'Tréboles';

  @override
  String get won => 'Ganados';

  @override
  String get visualization => 'VISUALIZACIÓN';

  @override
  String get autoTheme => 'Tema Automático';

  @override
  String get autoThemeDesc => 'Cambia según la hora del día';

  @override
  String get darkMode => 'Modo Oscuro';

  @override
  String get activated => 'Activado';

  @override
  String get disabled => 'Desactivado';

  @override
  String get profileManagement => 'GESTIÓN DE PERFIL';

  @override
  String get changeAvatar => 'Cambiar Personaje / Avatar';

  @override
  String get editInfo => 'Editar Información';

  @override
  String get adminPanel => 'Panel de Administración';

  @override
  String get supportAndAccount => 'SOPORTE Y CUENTA';

  @override
  String get supportCenter => 'Centro de Soporte';

  @override
  String get supportCenterDesc =>
      'Para dudas técnicas o problemas con tu cuenta, contacta a nuestro equipo de soporte.';

  @override
  String get deleteAccount => 'Eliminar Cuenta Permanentemente';

  @override
  String get language => 'Idioma';

  @override
  String get dontHaveAccount => '¿No tienes cuenta? ';

  @override
  String get register => 'Regístrate';

  @override
  String get selectYourMode => 'SELECCIONA TU MODO';

  @override
  String get howDoYouWantToParticipate => '¿Cómo deseas participar hoy?';

  @override
  String get presentialMode => 'MODO PRESENCIAL';

  @override
  String get presentialModeDesc =>
      'Vive la aventura en el mundo real. Requiere GPS y escanear códigos QR en ubicaciones físicas.';

  @override
  String get onlineMode => 'MODO ONLINE';

  @override
  String get onlineModeDesc =>
      'Participa desde cualquier lugar. Acceso mediante código PIN y multijuegos digitales.';

  @override
  String get localMode => 'MODO LOCAL';

  @override
  String get localModeDesc =>
      'Únete a una competencia privada con tu PIN o escaneando el QR del organizador.';

  @override
  String get comingSoon => 'Próximamente';

  @override
  String featureComingSoon(String name) {
    return 'La sección \"$name\" estará disponible muy pronto. ¡Mantente atento a las actualizaciones!';
  }

  @override
  String get logoutConfirmTitle => '¿CERRAR SESIÓN?';

  @override
  String get logoutConfirmDesc =>
      '¿Estás seguro de que deseas salir? Tendrás que iniciar sesión de nuevo para jugar.';

  @override
  String get logoutOptionsDesc =>
      'Puedes cambiar de modo de juego o cerrar tu sesión.';

  @override
  String get confirmExit => 'SALIR';

  @override
  String get chooseYourAdventure => 'ELIGE TU AVENTURA';

  @override
  String get treasureHuntDesc =>
      '¡Embárcate en una emocionante búsqueda del tesoro resolviendo pistas intrigantes para descubrir el gran premio oculto!';

  @override
  String get all => 'Todos';

  @override
  String get inProgress => 'En Curso';

  @override
  String get upcoming => 'Próximos';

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
  String get aboutUs => 'Conócenos';

  @override
  String get terms => 'Términos';

  @override
  String get support => 'Soporte';

  @override
  String get knowUsTitle => 'Conócenos';

  @override
  String get knowUsDesc =>
      'MapHunter es una experiencia de búsqueda del tesoro con realidad aumentada. ¡Explora, resuelve pistas y compite por premios increíbles!';

  @override
  String get totalXPLabel => 'XP Total';

  @override
  String get cloversLabel => 'Tréboles';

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
      '¿Estás seguro de que deseas salir del evento actual? Tu progreso se guardará, pero dejarás la carrera momentáneamente.';

  @override
  String get understood => 'ENTENDIDO';

  @override
  String get helpCenter => 'Centro de Ayuda';

  @override
  String get needHelp => '¿Necesitas ayuda con el protocolo Asthoria?';

  @override
  String get contactSupport => 'Contactar Soporte Técnico';

  @override
  String get termsAndConditions => 'términos y condiciones de uso.';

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
      'Al cambiar tu correo, se enviará un email de verificación. No podrás participar en eventos hasta que lo verifiques.\\n\\n¿Deseas continuar?';

  @override
  String get yesChange => 'SÍ, CAMBIAR';

  @override
  String get emailVerificationSent =>
      'Se envió un email de verificación a tu nuevo correo. Verifícalo para continuar jugando.';

  @override
  String get enterPassword => 'Debes ingresar tu contraseña';

  @override
  String get delete => 'Borrar';

  @override
  String get temporaryStamps => 'SELLOS TEMPORALES';

  @override
  String get collectStampsHint => 'Inicia una visión para recolectar sellos';

  @override
  String get editProfile => 'EDITAR PERFIL';

  @override
  String get fullName => 'NOMBRE COMPLETO';

  @override
  String get enterName => 'Ingresa tu nombre';

  @override
  String get bannedWordsError => 'El nombre contiene palabras no permitidas';

  @override
  String get invalidEmailFormat => 'Formato de email inválido';

  @override
  String get enterEmail => 'Ingresa tu email';

  @override
  String get errorTitle => 'Error';

  @override
  String get errorDesc =>
      'Hemos detectado una anomalía en el sistema. Estamos trabajando para restaurar la conexión.';

  @override
  String get completedClue => 'Pista Completada';

  @override
  String get clueAlreadyCompleted => '¡Ya completaste este desafío!';

  @override
  String get missionCompleted => 'MISIÓN CUMPLIDA';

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
      'Para acceder a esta misión, debes encontrar el código QR en la ubicación real.';

  @override
  String get scanQr => 'ESCANEAR QR';

  @override
  String get incorrectQrCode => 'Código QR incorrecto para esta misión.';

  @override
  String get competitionFinished => '¡COMPETENCIA FINALIZADA!';

  @override
  String get podiumSyncWait =>
      'La sincronización del podio puede tardar unos momentos. Sal y vuelve a entrar al evento para ver los resultados actualizados.';

  @override
  String get yourPosition => 'TU POSICIÓN';

  @override
  String get loadingYourPosition => 'Cargando tu posición...';

  @override
  String get didNotParticipate => 'No participaste en este evento';

  @override
  String get racePodium => 'PODIO DE LA CARRERA';

  @override
  String get podiumSyncError =>
      'Fallo en la sincronización del podio. Sal y vuelve a entrar a la competencia para ver las posiciones respectivas.';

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
  String get wonTheBet => '¡GANASTE LA APUESTA! 🎉';

  @override
  String get lostTheBet => 'APUESTA PERDIDA 🍀';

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
  String get champion => '¡Eres el Campeón!';

  @override
  String get podiumDeserved => '¡Podio Merecido!';

  @override
  String get raceCompleted => '¡Carrera Completada!';

  @override
  String get exitCompetitionTitle => 'Abandonar Competencia';

  @override
  String get exitCompetitionDesc =>
      '¿Estás seguro de que deseas abandonar? Tu progreso se guardará pero no podrás ganar premios si la carrera termina mientras estás fuera.';

  @override
  String get challengeCompleted => '¡Reto Superado!';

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
  String get resetEmailSent => 'Transmisión enviada. Revisa tu correo.';

  @override
  String get yourIdentity => 'TU IDENTIDAD';

  @override
  String get identityTutorialDesc =>
      'Ingresa tu cédula y teléfono correctamente. Estos datos son vitales para validar tu identidad en el gremio.';

  @override
  String get accessData => 'DATOS DE ACCESO';

  @override
  String get accessDataTutorialDesc =>
      'Tu correo y contraseña serán tus credenciales únicas para entrar al mundo de MapHunter. ¡No las compartasí!';

  @override
  String get guildTerms => 'TÉRMINOS DEL GREMIO';

  @override
  String get guildTermsTutorialDesc =>
      'Lee con atención y acepta las reglas del juego para poder registrarte y comenzar tu aventura.';

  @override
  String get acceptTermsWarning =>
      'Debes aceptar los términos y condiciones para continuar.';

  @override
  String get registrationSuccess => '¡Registro exitoso!';

  @override
  String get checkEmailToActivate =>
      'Por favor, revisa tu correo para activar tu cuenta antes de iniciar sesión.';

  @override
  String get existingData => 'Datos Existentes';

  @override
  String get existingDataDesc =>
      'Ya existe una cuenta registrada con este correo o teléfono. Por favor, intenta iniciar sesión o recupera tu contraseña.';

  @override
  String get createAccount => 'CREAR CUENTA';

  @override
  String get joinAdventure => 'Únete a la aventura ☘️';

  @override
  String get idPassportLabel => 'CÉDULA / PASAPORTE';

  @override
  String get idHint => 'Ingresa tu identificación';

  @override
  String get idTooShort => 'Mínimo 5 caracteres';

  @override
  String get fullNameLabel => 'NOMBRE COMPLETO';

  @override
  String get fullNameHint => 'Ingresa tu nombre';

  @override
  String get fullNameInvalid => 'Ingresa Nombre y Apellido';

  @override
  String get nameBannedWords => 'El nombre contiene palabras no permitidas';

  @override
  String get confirmPasswordLabel => 'CONFIRMAR CONTRASEÑA';

  @override
  String get confirmPasswordHint => 'Confirma tu contraseña';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get iAcceptThe => 'Acepto los ';

  @override
  String get explorerName => 'EXPLORADOR';

  @override
  String get explorerDesc => 'Experto en mapas y brújulas legendarias.';

  @override
  String get hackerName => 'HACKER';

  @override
  String get hackerDesc => 'Capaz de descifrar cualquier código de red.';

  @override
  String get warriorName => 'CYBER GUERRERO';

  @override
  String get warriorDesc => 'Fuerza bruta y reflejos aumentados.';

  @override
  String get specialistName => 'ESPECIALISTA';

  @override
  String get specialistDesc => 'Usa visión VR para ver lo invisible.';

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
  String get warriorFemaleDesc => 'Silenciosa como una sombra eléctrica.';

  @override
  String get specialistFemaleName => 'ESPECIALISTA';

  @override
  String get specialistFemaleDesc => 'Tecnología de punta a su servicio.';

  @override
  String get chooseYourIdentity => 'ELIGE TU IDENTIDAD';

  @override
  String get confirmIdentity => 'CONFIRMAR IDENTIDAD';

  @override
  String get storyLine1 =>
      'Año 2084. El mundo digital y el físico se han fusionado.';

  @override
  String get storyLine2 =>
      'Bajo las calles neón de la ciudad, se ocultan secretos de una era olvidada.';

  @override
  String get storyLine3 =>
      'Tú, un Cazador de élite, has sido convocado para recuperar las Reliquias de Red.';

  @override
  String get storyLine4 =>
      'El administrador ha aprobado tu incursión. Estás dentro.';

  @override
  String get storyLine5 =>
      'Recuerda: El tiempo es dinero, y los rivales no perdonan.';

  @override
  String get storyLine6 => '¡Tu búsqueda comienza ahora!';

  @override
  String get incomingMailContinue => 'CORREO ENTRANTE... [CONTINUAR]';

  @override
  String get startMission => 'INICIAR MISIÓN';

  @override
  String get passwordUpdatedSuccess => '¡Contraseña actualizada con éxito!';

  @override
  String get resetAccess => 'RESTABLECER ACCESO';

  @override
  String get enterNewSecurityKey => 'Ingresa tu nueva clave de seguridad';

  @override
  String get newPasswordLabel => 'NUEVA CONTRASEÑA';

  @override
  String get updatePasswordButton => 'ACTUALIZAR CONTRASEÑA';

  @override
  String get cancelAndBackToLogin => 'CANCELAR Y VOLVER AL LOGIN';

  @override
  String get requiredField => 'Campo requerido';

  @override
  String get verificationRequired => 'VERIFICACIÓN REQUERIDA';

  @override
  String get verificationEmailDesc =>
      'Debes verificar tu correo electrónico antes de participar en eventos. Revisa tu bandeja de entrada.';

  @override
  String get editEmail => 'EDITAR CORREO';

  @override
  String get iVerified => 'YA VERIFIQUÉ';

  @override
  String get emailVerifiedSuccess => '¡Email verificado! Ya puedes participar.';

  @override
  String get emailNotVerified =>
      'Tu email aún no está verificado. Revisa tu bandeja.';

  @override
  String get joinAsPlayer => 'INSCRIBIRSE JUGADOR';

  @override
  String get playerMode => 'MODO JUGADOR';

  @override
  String get spectatorMode => 'MODO ESPECTADOR';

  @override
  String get warning => '¡ADVERTENCIA!';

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
  String get loot => 'BOTÍN';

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
  String get phoneNumberLabel => 'NÚMERO DE TELÉFONO';

  @override
  String get selectCountry => 'SELECCIONA TU PAÍS';

  @override
  String get searchCountry => 'Buscar país o código...';

  @override
  String get protocolVersion => 'ASTHORIA PROTOCOL v1.0.5';

  @override
  String get by => 'POR';

  @override
  String get createAccountCaps => 'CREAR CUENTA';

  @override
  String get treasureHuntEmoji => 'Búsqueda del tesoro ☘️';

  @override
  String get trainingMode => 'MODO ENTRENAMIENTO';

  @override
  String get playPractice => 'JUGAR PRÁCTICA';

  @override
  String get missionTraining => 'MISIÓN: ENTRENAMIENTO';

  @override
  String get practiceArena => 'Arena de Práctica';

  @override
  String get currentStation => 'ESTACIÓN ACTUAL';

  @override
  String get scanningStation => 'ESCANEANDO ESTACIÓN...';

  @override
  String get yourEquipment => 'TU EQUIPO';

  @override
  String get selectTacticalModule =>
      'Selecciona un módulo táctico para activarlo.';

  @override
  String get digitalShield => 'Escudo Digital';

  @override
  String get blockNextSabotage => 'Bloquea el próximo sabotaje de un oponente.';

  @override
  String get use => 'USAR';

  @override
  String get emptyInventory => 'Inventario vacío';

  @override
  String get defenseModuleActivated => '¡Módulo de Defensa Activado!';

  @override
  String get system => 'SISTEMA';

  @override
  String get continue_ => 'CONTINUAR';

  @override
  String get playMinigame => 'JUGAR MISIÓN';

  @override
  String get viewRanking => 'VER RANKING';

  @override
  String get okLetsGo => 'OK, VAMOS';

  @override
  String get finishAndPlay => 'FINALIZAR Y JUGAR';

  @override
  String get welcomeRecruit =>
      '¡Bienvenido, Recluta! Esta es una simulación de un evento real. Tu objetivo es encontrar estaciones y ganar XP.';

  @override
  String get readRiddle =>
      'Primero, lee el acertijo en la pestaña de \'Pistas\'. Te dirá dónde está el nodo de red oculto.';

  @override
  String get reachedStation =>
      '¡Has llegado a la estación! Simula el escaneo del código QR para desbloquear el misión.';

  @override
  String get overcomeChallenge =>
      'Supera este desafío para avanzar. Los bots están jugando al mismo tiempo, ¡no te demores!';

  @override
  String get excellentXP =>
      '¡Excelente! Has ganado XP. Mira cómo has subido en el Ranking contra los otros bots.';

  @override
  String get realGamePowers =>
      'En el juego real, otros pueden atacarte. Te he dado un \'Escudo\' en tu inventario. Protégete.';

  @override
  String get readyForRealArena =>
      'Estás listo para la arena real. Completa tu entrenamiento y domina la red.';

  @override
  String get sabotageBlocked =>
      '🛡️ ¡SABOTAJE BLOQUEADO! Tu escudo te protegió del ataque.';

  @override
  String get frozenBotAttack =>
      '⚠️ ¡CONGELADO! No te protegiste a tiempo del ataque del bot.';

  @override
  String get accountBlocked => 'CUENTA BLOQUEADA';

  @override
  String get accountBlockedDesc =>
      'Su cuenta ha sido bloqueada por 5 minutos debido a actividad sospechosa. No podrás participar en misións durante este tiempo.';

  @override
  String get removeBanAdmin => 'Quitar Ban (Admin)';

  @override
  String get serverError => 'Error de servidor, reintente';

  @override
  String couldNotStartMinigame(Object error) {
    return 'No se pudo iniciar el minijuego: $error';
  }

  @override
  String get accessDenied => '⛔ Acceso Denegado';

  @override
  String get bannedFromCompetition =>
      'Has sido baneado de esta competencia por un administrador.';

  @override
  String get changeClue => 'Cambiar Pista';

  @override
  String get surrenderTitle => '¿RENDIRSE?';

  @override
  String get surrenderDesc =>
      '¡Lástima! Si te rindes, NO podrás desbloquear la siguiente pista porque no resolviste este desafío.';

  @override
  String get missionCanceled => 'MISIÓN CANCELADA';

  @override
  String get lostLifeDesc =>
      'Has perdido una vida (-1 ❤️). Reinténtalo cuando estés listo.';

  @override
  String get validatingResult => 'Validando resultado...';

  @override
  String get connectionError => 'Error de conexion';

  @override
  String get couldNotValidateResult =>
      'No se pudo validar el resultado. Debes reintentar el misión.';

  @override
  String get suspiciousActivity => 'Actividad Sospechosa';

  @override
  String get suspiciousActivityDesc =>
      'Se ha detectado algo sospechoso, que no lo vuelva a intentar o será baneado permanentemente.';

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
      'Tu sesion expiro. Debes reintentar el misión.';

  @override
  String get unstableConnection => 'Conexion inestable';

  @override
  String get unstableConnectionDesc =>
      'Tu conexion cambio durante el misión. Asegurate de tener una conexion estable e intentalo de nuevo.';

  @override
  String get validationFailed => 'Validacion fallida';

  @override
  String get decipherCode => 'Descifra el código';

  @override
  String get guessImage => 'Adivina la imagen';

  @override
  String get solveChallenge => '¡Resuelve el desafío!';

  @override
  String get instrSlidingPuzzle => 'Ordena los números (1 al 8)';

  @override
  String get instrTicTacToe => 'Tic Tac Toe';

  @override
  String get instrHangman => 'Adivina la palabra';

  @override
  String get instrTetris => 'Completa las líneas';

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
  String get instrDrinkMixer => 'Iguala el cóctel';

  @override
  String get instrFastNumber => 'Captura el número';

  @override
  String get instrBagShuffle => 'Sigue la bolsa';

  @override
  String get instrEmojiMovie => 'Adivina la película';

  @override
  String get instrVirusTap => '¡Aplasta los virus!';

  @override
  String get instrDroneDodge => 'Esquiva obstáculos';

  @override
  String get instrHolographicPanels => 'Elige el mayor valor';

  @override
  String get instrMissingOperator => 'Completa la ecuación';

  @override
  String get instrPrimeNetwork => 'Solo números primos';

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
  String get deleteAccountWarning => 'Esta acción ELIMINARÁ permanentemente:';

  @override
  String get deleteAccountItems =>
      '• Todo tu progreso\n• Tus ítems y monedas\n• Tu historial de eventos\n• Todos tus datos';

  @override
  String get enterPasswordToDelete => 'Ingresa tu contraseña:';

  @override
  String get passwordHintDelete => 'Contraseña';

  @override
  String get accountDeletedSuccess =>
      'Tu cuenta ha sido eliminada permanentemente.';

  @override
  String get wrongPassword => 'Contraseña incorrecta';

  @override
  String get spectatorWarningTitle => '¡ADVERTENCIA!';

  @override
  String get spectatorWarningDesc =>
      'En el modo espectador no puedes ganar premios ni completar pistas. Solo serás testigo de la carrera. ¿Deseas continuar?';

  @override
  String get howToParticipate => '¿Cómo deseas participar en esta aventura?';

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
      '¿Estás seguro de que quieres cancelar esta orden pendiente?';

  @override
  String get yesCancel => 'Sí, Cancelar';

  @override
  String get orderCancelled => 'Orden cancelada';

  @override
  String get withdrawalCancelled => 'Retiro cancelado y tréboles devueltos';

  @override
  String get cancelError => 'Error al cancelar';

  @override
  String get rechargeMaintenance => 'Mantenimiento de Recargas';

  @override
  String get rechargeMaintenanceDesc =>
      'El sistema de recargas está temporalmente en mantenimiento. Inténtalo de nuevo más tarde.';

  @override
  String get trebolesTitle => 'TRÉBOLES:';

  @override
  String get underMaintenance => 'En Mantenimiento';

  @override
  String get appMaintenanceDesc =>
      'La aplicación está en mantenimiento temporalmente.\nIntenta nuevamente en unos minutos.';

  @override
  String get maintenanceMessage =>
      'El sistema de recargas está temporalmente en mantenimiento.\n\nPronto estará disponible nuevamente. Disculpa las molestias.';

  @override
  String get buyClovers => 'Comprar Tréboles';

  @override
  String get selectPlan => 'Selecciona un plan de tréboles:';

  @override
  String get pay => 'Pagar';

  @override
  String get payWithCard => 'Pagar con Tarjeta';

  @override
  String get savedCardUsed => 'Se usará tu tarjeta guardada';

  @override
  String get useAnother => 'Usar otra';

  @override
  String get useSaved => 'Usar guardada';

  @override
  String get saveCard => 'Guardar tarjeta para futuros pagos';

  @override
  String get saveCardSub => 'Tu próxima recarga será más rápida';

  @override
  String get withdrawClovers => 'Retirar Tréboles';

  @override
  String get selectWithdrawAmount =>
      'Selecciona cuántos tréboles quieres retirar:';

  @override
  String get cost => 'Costo';

  @override
  String get no => 'No';

  @override
  String get completeData => 'COMPLETAR DATOS';

  @override
  String get paymentProfileUpdateDesc =>
      'Para realizar operaciones de pago móvil, necesitamos completar tu perfil con datos válidos.';

  @override
  String get typeLabel => 'Tipo';

  @override
  String get idRifNumbers => 'Cédula / RIF (Números)';

  @override
  String get required => 'Requerido';

  @override
  String get invalid => 'Inválido';

  @override
  String get save => 'GUARDAR';

  @override
  String get paymentProfileUpdated => 'Perfil de pago actualizado';

  @override
  String get addPagoMovil => 'AÑADIR PAGO MÓVIL';

  @override
  String get addPaypal => 'AÑADIR PAYPAL';

  @override
  String get pagoMovil => 'PAGO MÓVIL';

  @override
  String get paypal => 'PAYPAL';

  @override
  String get linkedDataDesc => 'Se vincularán estos datos para tus retiros:';

  @override
  String get selectBank => 'Selecciona tu banco';

  @override
  String get issuingBank => 'Banco Emisor';

  @override
  String get enterPaypalEmail =>
      'Ingresa el correo electrónico de tu cuenta PayPal:';

  @override
  String get paypalEmailLabel => 'Correo de PayPal';

  @override
  String get paypalEmailRequired => 'El correo es obligatorio';

  @override
  String get paypalEmailInvalid => 'Email inválido';

  @override
  String get paypalEmailWarning =>
      'Asegúrate de que sea tu correo principal de PayPal para evitar retrasos.';

  @override
  String get selectBankError => 'Por favor selecciona un banco';

  @override
  String get paymentMethodAdded => 'Método de pago agregado correctamente';

  @override
  String get editPagoMovil => 'EDITAR PAGO MÓVIL';

  @override
  String get changeBank => 'Cambiar banco';

  @override
  String get selectBankLabel => 'Selecciona Banco';

  @override
  String get update => 'ACTUALIZAR';

  @override
  String get pagoMovilUpdated => 'Pago Móvil actualizado';

  @override
  String get selectWithdrawalMethod => 'Selecciona Método de Retiro';

  @override
  String get noWithdrawalMethods => 'No hay métodos de retiro disponibles';

  @override
  String get addMethod => 'Agregar Método';

  @override
  String get addStripe => 'Agregar Stripe';

  @override
  String get stripeConfigSubtitle =>
      'Configura tu email para retiros internacionales';

  @override
  String get linkedStripeAccount => 'Cuenta vinculada de Stripe';

  @override
  String get linkedStripeSubtitle => 'Transferencia automática directa';

  @override
  String get stripe => 'Stripe';

  @override
  String get emailNotConfigured => 'Email no configurado';

  @override
  String get phoneNotConfigured => 'Teléfono no configurado';

  @override
  String get pagoMovilBank => 'Pago Móvil - Banco';

  @override
  String get addStripeTitle => 'CONFIGURACIÓN STRIPE';

  @override
  String get addPaypalTitle => 'CONFIGURACIÓN PAYPAL';

  @override
  String emailLabelWithPlatform(String platform) {
    return 'Email de tu cuenta $platform';
  }

  @override
  String get securityWithdrawalWarning =>
      'Por seguridad, solo puedes retirar a cuentas asociadas a tu identidad registrada.';

  @override
  String get incompleteProfileError =>
      'Perfil incompleto (DNI y Teléfono requeridos para Pago Móvil)';

  @override
  String get withdrawalMethodAdded => 'Método de retiro agregado';

  @override
  String get deleteMethodError => 'Error eliminando método';

  @override
  String get buyCoins => 'Comprar Monedas';

  @override
  String get buyCoinsSubtitle => 'Usa tus tréboles para obtener monedas';

  @override
  String get notEnoughClovers =>
      'No tienes tréboles suficientes para este plan.';

  @override
  String obtainedCoins(String amount) {
    return '¡Has obtenido $amount monedasí!';
  }

  @override
  String transactionError(String error) {
    return 'Error en la transacción: $error';
  }

  @override
  String get confirmPurchase => 'Confirmar Compra';

  @override
  String exchangeConfirm(String clovers, String coins) {
    return '¿Deseas canjear $clovers tréboles por $coins monedas?';
  }

  @override
  String get exchange => 'Canjear';

  @override
  String get placeBets => 'Realizar Apuestas';

  @override
  String get insufficientCloversForBet =>
      'Saldo insuficiente de tréboles para esta apuesta.';

  @override
  String get betsPlacedSuccess => '¡Apuestas realizadas con éxito!';

  @override
  String get betFailed => 'Falló la apuesta';

  @override
  String get insufficientClovers =>
      'No tienes suficientes tréboles para esta cantidad';

  @override
  String get invalidBetAmount => 'Monto de apuesta inválido';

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
  String get updateRequiredTitle => '¡Actualización Requerida!';

  @override
  String updateRequiredDesc(String current, String min) {
    return 'Tu versión actual ($current) ya no es compatible. Descarga la versión $min o superior para seguir jugando.';
  }

  @override
  String get downloadNewVersion => 'DESCARGAR NUEVA VERSIÓN';

  @override
  String get contactAdminForLink =>
      'Contacta al administrador para obtener el enlace de descarga.';

  @override
  String get noLivesTitle => '¡SIN VIDAS!';

  @override
  String get noLivesMessage =>
      '¡Te han robado tu última vida!\nNecesitas comprar más vidas para continuar.';

  @override
  String lifeStealBanner(String name) {
    return '¡$name te ha quitado una vida!';
  }

  @override
  String get giftReceivedBanner => '🎁 ¡Has recibido un regalo!';

  @override
  String blurAttemptBanner(String name) {
    return '🌫️ ¡$name intentó nublarte!';
  }

  @override
  String blurSuccessBanner(String name) {
    return '🌫️ ¡$name te nubló la vista!';
  }

  @override
  String get spectatorName => 'Un espectador';

  @override
  String get accountSuspended => 'Cuenta Suspendida';

  @override
  String get verificationEmailResent => 'Correo de verificación reenviado';

  @override
  String get recoverAccess => 'RECUPERAR ACCESO';

  @override
  String get recoverAccessDesc =>
      'Si perdiste el acceso a tu cuenta, ingresa tu correo para recibir un enlace de recuperación.';

  @override
  String get guildEmail => 'CORREO DEL GREMIO';

  @override
  String get locationRequired =>
      'Se requieren permisos de ubicación para participar';

  @override
  String get locationRequiredDesc =>
      'Para identificar pistas y participar en eventos, necesitamos acceso a tu ubicación.';

  @override
  String get activateLocation => 'ACTIVAR UBICACIÓN';

  @override
  String get skipForNow => 'SALTAR POR AHORA';

  @override
  String get close => 'CERRAR';

  @override
  String get loading => 'CARGANDO...';

  @override
  String get reload => 'RECARGAR';

  @override
  String get missionAvailable => 'MISIÓN DISPONIBLE';

  @override
  String get sendLink => 'ENVIAR ENLACE';

  @override
  String get userNotIdentifiedError =>
      'Usuario no identificado. Inicia sesión de nuevo.';

  @override
  String get paidEventTitle => '💰 Evento de Pago';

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
  String get alreadyVerified => 'YA VERIFIQUÉ';

  @override
  String get backToScenarios => 'VOLVER A ESCENARIOS';

  @override
  String get confirmEnrollment => 'Confirmar Inscripción';

  @override
  String get afterPaymentLabel => 'Después del pago:';

  @override
  String get minigameNotImplemented => 'Minijuego no implementado aún';

  @override
  String get redirectingToPlayerMode => '⚠️ Redirigiendo al modo Jugador...';

  @override
  String get redirectingToGameApproved =>
      'Redirigiendo a la competencia: solicitud aprobada...';

  @override
  String get eventNotFound => 'Evento no encontrado';

  @override
  String get gameFinished => '¡JUEGO FINALIZADO!';

  @override
  String get waitingRaceStart => 'Esperando que comience la carrera...';

  @override
  String get spectatorTutorialTitle => 'MODO ESPECTADOR';

  @override
  String get spectatorTutorialWhatIs => '👁️ ¿Qué es el Modo Espectador?';

  @override
  String get spectatorTutorialWhatIsDesc =>
      'Puedes ver la carrera en tiempo real, ver quién va ganando y qué está pasando en el feed de actividad en vivo.';

  @override
  String get spectatorTutorialPowers => '⚡ Poderes y Sabotaje';

  @override
  String get spectatorTutorialPowersDesc =>
      'Ayuda a tu jugador favorito con escudos o sabotea a sus rivales con hielo, apagones o desenfoque. ¡Compra poderes en la tienda!';

  @override
  String get spectatorTutorialCurrency => '🍀 Tréboles';

  @override
  String get spectatorTutorialCurrencyDesc =>
      'La moneda oficial de la red. Úsala para comprar poderes y sabotear jugadores. Consíguelos ganando apuestas o comprando en el mall.';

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
    return 'Elige una víctima para $power';
  }

  @override
  String get noPlayersAvailable => 'No hay jugadores disponibles';

  @override
  String giftSentTo(String name) {
    return '🎁 ¡Regalo enviado a $name!';
  }

  @override
  String get attackBlockedByShield => '🛡️ ¡Ataque bloqueado por escudo!';

  @override
  String sabotagedPlayerWith(String name, String power) {
    return '¡Has saboteado a $name con $power!';
  }

  @override
  String attackReflected(String name) {
    return '¡El ataque a $name fue reflejado!';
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
  String get maxLimitReached => 'MÁXIMO';

  @override
  String buyPowerConfirm(String name) {
    return '¿Comprar $name?';
  }

  @override
  String cloversPrice(int amount) {
    return '$amount tréboles';
  }

  @override
  String get premiumCurrencyDisclaimer => 'Los tréboles son moneda premium';

  @override
  String get insufficientCloversStoreMsg =>
      'Tréboles insuficientes. Recarga en la tienda.';

  @override
  String get confirmPurchaseButton => 'CONFIRMAR COMPRA';

  @override
  String get noBalanceButton => 'SIN SALDO';

  @override
  String get transactionFailedError => 'La transacción no pudo completarse';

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
  String get exitSpectatorTitle => '¿Salir del modo espectador?';

  @override
  String get bannedFromCompetitionMessage =>
      'Has sido baneado de la competencia.';

  @override
  String get sessionResetByAdminMessage =>
      'Tu sesión en el evento ha sido reiniciada por un administrador.';

  @override
  String get exitSpectatorDesc =>
      'Perderás la vista en tiempo real de la carrera.';

  @override
  String get exitSpectatorDescBet =>
      'Si tienes apuestas activas, seguirán vigentes. Podrás volver a entrar en cualquier momento.';

  @override
  String get myActiveBets => 'Mis Apuestas Activas';

  @override
  String get noBetsPlaced => 'No has realizado apuestas en este evento.';

  @override
  String get unknownRacer => 'Corredor Desconocido';

  @override
  String get betAmountLabel => 'Apuesta:';

  @override
  String get fakeGpsDetectedTitle => 'Ubicación Falsa Detectada';

  @override
  String get fakeGpsDetectedDesc =>
      'Para jugar limpio, debes desactivar las aplicaciones de ubicación falsa (Fake GPS).\n\nEl juego se detendrá hasta que uses tu ubicación real.';

  @override
  String get exitGame => 'SALIR DEL JUEGO';

  @override
  String get scannedCodeNotMatch => 'El código escaneado no coincide.';

  @override
  String get codeNotMatch => 'El código no coincide.';

  @override
  String get tempFrozen => 'CONGELADO';

  @override
  String get tempCold => 'FRÍO';

  @override
  String get tempWarm => 'TIBIO';

  @override
  String get tempHot => 'CALIENTE';

  @override
  String get tempFound => '¡AQUÍ ESTÁ!';

  @override
  String get enterSixDigits => 'Ingresa los 6 dígitos';

  @override
  String get codeFoundTitle => '¡CÓDIGO ENCONTRADO!';

  @override
  String get codeFoundDesc =>
      'Has descifrado el código de seguridad. ¡Misión cumplida!';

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
  String get stopSearchTitle => '¿DETENER BÚSQUEDA?';

  @override
  String get stopSearchDesc =>
      'Si sales ahora, podrías perder el progreso de tu búsqueda actual.';

  @override
  String get initialClueTitle => 'PISTA INICIAL';

  @override
  String metersFromTarget(String meters) {
    return '${meters}m del objetivo';
  }

  @override
  String get restoreRealGps => 'RESTAURAR GPS REAL';

  @override
  String get gpsIssuesPrompt => '¿PROBLEMAS CON EL GPS? ESTOY AQUÍ';

  @override
  String get youAreInZone => '¡ESTÁS EN LA ZONA!';

  @override
  String get scanEventQr => 'Escanea el QR del evento';

  @override
  String get waitingRoom => 'SALA DE ESPERA';

  @override
  String get countdownFinished => 'CUENTA REGRESIVA FINALIZADA';

  @override
  String get getReady => 'PREPÁRATE';

  @override
  String get waitingPlayers => 'ESPERANDO JUGADORES...';

  @override
  String get adventureStartsSoon => 'LA AVENTURA COMIENZA PRONTO';

  @override
  String waitingPlayersDesc(String min) {
    return 'Iniciamos cuando lleguen $min jugadores\no cuando la sala esté llena.';
  }

  @override
  String get waitingAdminDesc =>
      'El contador ha terminado.\nEsperando señal del administrador para iniciar el evento...';

  @override
  String get waitingCreator => 'ESPERANDO AL CREADOR';

  @override
  String get privateAllReady => '¡TODO LISTO!';

  @override
  String get privateOwnerStartHint => 'Pulsa INICIAR cuando quieras.';

  @override
  String get privateWaitingCreatorDesc =>
      'El creador iniciará la competencia\nen cualquier momento.';

  @override
  String get treasureAwaitsDesc =>
      'El tesoro aguarda por el más valiente.\nManténte alerta.';

  @override
  String get waitingManualStart => 'ESPERANDO INICIO MANUAL';

  @override
  String get startingSoon => 'Iniciando...';

  @override
  String get minPlayersToStartLabel => 'jugadores mínimos para comenzar';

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
  String get daysLabel => 'DÍAS';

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
      '¡Solicitud enviada! Espera la aprobación del administrador.';

  @override
  String get alreadyRequestedMsg =>
      'Ya tienes una solicitud pendiente para este evento.';

  @override
  String get alreadyParticipantMsg =>
      '¡Ya eres participante de este evento! Puedes empezar a jugar.';

  @override
  String eventFullMsg(String max) {
    return '¡Evento lleno! El límite es de $max participantes. Puedes entrar como espectador.';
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
  String get newRadioMessage => '¡NUEVO MENSAJE DE RADIO!';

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
  String get requestApproved => '¡SOLICITUD APROBADA!';

  @override
  String get enteringEvent => 'Entrando al evento...';

  @override
  String welcomePlayer(String name) {
    return '¡Bienvenido $name!';
  }

  @override
  String get competitionStartsIn => 'LA COMPETENCIA INICIA EN:';

  @override
  String get competitionInProgress => '¡COMPETENCIA EN CURSO!';

  @override
  String get runForClues => '¡Corre a buscar las pistasí!';

  @override
  String get wouldYouLikeToParticipate => '¿Te gustaría participar?';

  @override
  String get sendRequestToAdmin =>
      'Envía tu solicitud para que el administrador la revise.';

  @override
  String get sendRequestButton => 'ENVIAR SOLICITUD';

  @override
  String get viewRequestStatus => 'VER ESTADO DE SOLICITUD';

  @override
  String get playerAlreadyFinished => '⛔ Este jugador ya terminó la carrera.';

  @override
  String get couldNotLaunchPower => 'No se pudo lanzar el poder';

  @override
  String get raceFinishedNoPowers =>
      '¡Carrera terminada! No puedes usar poderes.';

  @override
  String get targetFinishedRace => 'El objetivo ya terminó la carrera.';

  @override
  String get previousButton => 'Anterior';

  @override
  String get cancelButton => 'CANCELAR';

  @override
  String get notEnoughCloves =>
      'No tienes tréboles suficientes. Recarga en la tienda.';

  @override
  String get invalidQrCode => 'Código QR no válido';

  @override
  String get gameInitError => 'Error al inicializar el juego.';

  @override
  String get emailVerifiedMsg => 'Email verificado correctamente. ¡Bienvenido!';

  @override
  String get emailNotVerifiedMsg => 'Aún no has verificado tu email.';

  @override
  String get continueButton => 'Continuar';

  @override
  String get locationSearch => 'Búsqueda por Ubicación';

  @override
  String get physicalPresenceRequired =>
      'Esta pista requiere presencia física.';

  @override
  String get clueCompletedMsg => '¡Pista completada correctamente!';

  @override
  String get turboModeActivated => '¡MODO TURBO ACTIVADO! 🍊💨';

  @override
  String get notPrimeAlarm => '¡ALARMA! No es Primo. -1 Vida';

  @override
  String get calculationError => '¡ERROR DE CÁLCULO! -1 Vida';

  @override
  String get incorrectAlarm => '¡INCORRECTO! -1 Vida';

  @override
  String get noFlagsLeft => 'No quedan banderas 🚩';

  @override
  String get errorMinusLife => '¡ERROR! -1 Vida';

  @override
  String get failedKeepSearching => '¡Fallaste! Sigue buscando.';

  @override
  String get speedIncreased => '¡VELOCIDAD AUMENTADA!';

  @override
  String get crashMinusLife => '¡CRASH! -1 Vida. Tiempo reiniciado.';

  @override
  String get modesTitle => 'MODOS';

  @override
  String get howToPlayToday => '¿Cómo deseas jugar hoy?';

  @override
  String get presencialMode => 'MODO PRESENCIAL';

  @override
  String get presencialDesc => 'Aventura real con GPS y códigos QR.';

  @override
  String get onlineDesc => 'Juega desde cualquier lugar.';

  @override
  String get verificationRequiredTitle => 'VERIFICACIÓN REQUERIDA';

  @override
  String get verificationRequiredDesc =>
      'Debes verificar tu correo electrónico antes de acceder a las diferentes secciones.\n\nRevisa tu bandeja de entrada o dirígete a tu perfil para actualizar o reenviar el enlace de verificación.';

  @override
  String get trainingDesc => 'Practica y sube de nivel.';

  @override
  String get noCoordsError => 'Error: La pista no tiene coordenadas definidas.';

  @override
  String get clueNotFoundError => 'Error: Pista no encontrada.';

  @override
  String get locationDisabled =>
      'Los servicios de ubicación están desactivados.';

  @override
  String get locationDenied => 'Permiso de ubicación denegado.';

  @override
  String get locationPermanentlyDenied =>
      'Los permisos de ubicación están denegados permanentemente.';

  @override
  String get locationFound => '¡Ubicación Encontrada!';

  @override
  String get coldLabel => '❄️ FRÍO';

  @override
  String get lukewarmLabel => '🌡️ TIBIO';

  @override
  String get hotLabel => '🔥 CALIENTE';

  @override
  String get veryNearLabel => '🎯 ¡MUY CERCA!';

  @override
  String get metersLabel => 'metros';

  @override
  String get approachLocationHint =>
      'Acércate a la ubicación indicada para desbloquear.';

  @override
  String get scanQrTitle => 'ESCANEAR QR';

  @override
  String get findClueQrHint => 'Busca el código QR de la pista';

  @override
  String get pointCameraQrHint => 'Apunta la cámara al código QR';

  @override
  String get automaticScanHint => 'El escaneo es automático';

  @override
  String get processingLabel => 'Procesando...';

  @override
  String minigameLoadError(String error) {
    return 'Error: No se pudo cargar el misión. $error';
  }

  @override
  String get cooldownActiveTitle => 'Cooldown activo';

  @override
  String waitCooldownDesc(String seconds) {
    return 'Espera $seconds s para volver a entrar al misión.';
  }

  @override
  String get nextButton => 'Siguiente';

  @override
  String get storyTitle => 'Protocolo Asthoria';

  @override
  String get storySubtitle => 'El Salto del Tiempo';

  @override
  String get storyDescription =>
      'Año 2412. Te despiertas en una ciudad de neón y metal frío. No recuerdas cómo llegaste aquí, pero tu armadura de caballero desentona con las pantallas holográficas que te rodean.\n\nUn anciano que se hace llamar \"El Arquitecto\" te contacta por un visor: un experimento de alquimia prohibida te lanzó al futuro.\n\nPara volver a tu hogar en el Reino de Asthoria, debes localizar 9 Fallas Temporales (códigos QR) y extraer su energía a través de simulaciones de datos.';

  @override
  String get skipButton => 'Saltar';

  @override
  String get startButton => 'COMENZAR';

  @override
  String get noBalance => 'Sin Saldo';

  @override
  String limitReachedMsg(String count, String name) {
    return 'Límite alcanzado: máximo $count $name por evento.';
  }

  @override
  String purchaseSuccessMsg(String name, String price) {
    return '¡$name comprado con $price tréboles!';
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
      'Los pagos no están disponibles en esta plataforma.';

  @override
  String get resumingPayment => 'Retomando pago...';

  @override
  String get unknownError => 'Error desconocido';

  @override
  String get invalidServerResponse => 'Respuesta inválida del servidor';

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
  String get paymentVerified => '¡Pago verificado! Actualizando saldo...';

  @override
  String get expiresShort => 'Expira';

  @override
  String get noMovementsYet => 'No tienes movimientos aún.';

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
  String get iAlreadyCompletedPayment => 'Ya completé mi pago';

  @override
  String get initializingPaymentEngine => 'Inicializando motor de pagos...';

  @override
  String get welcomeTitle => '¡Bienvenido!';

  @override
  String get shopWelcomeDesc => 'Compra poderes para tu aventura';

  @override
  String get insufficientCoins =>
      'No tienes suficientes monedas para esta cantidad';

  @override
  String get purchaseSuccess => '¡Compra Exitosa!';

  @override
  String get purchasesSuccess => '¡Compras Exitosasí!';

  @override
  String obtainedItem(String count, String name) {
    return 'Has obtenido $count x $name';
  }

  @override
  String get shopErrorEvent => 'Error: Debes estar en un evento para comprar.';

  @override
  String get somePurchasesFailed =>
      'Algunas compras fallaron o alcanzaste un límite.';

  @override
  String get betVictoryCommission => 'COMISION POR APUESTAS A TU VICTORIA';

  @override
  String get attackCommission => 'COMISIÓN POR ATAQUE';

  @override
  String get prizeObtained => 'PREMIO OBTENIDO';

  @override
  String get betWinnings => 'GANANCIA DE APUESTA';

  @override
  String get powerPurchase => 'COMPRA DE PODER';

  @override
  String get eventEntry => 'ENTRADA A EVENTO';

  @override
  String get cloverPayment => 'PAGO CON TRÉBOLES';

  @override
  String get cloverPurchase => 'COMPRA DE TRÉBOLES';

  @override
  String get balanceWithdrawal => 'RETIRO DE SALDO';

  @override
  String get balanceRecharge => 'RECARGA DE SALDO';

  @override
  String get genericTransaction => 'TRANSACCIÓN';

  @override
  String get securePayment => 'Pago Seguro';

  @override
  String get webviewWebNotice =>
      'La pasarela de pagos se abre en una pestaña nueva por seguridad del navegador.';

  @override
  String get webviewLaunchErrorManual =>
      'No se pudo abrir automáticamente la pasarela. Usa el botón para reintentar.';

  @override
  String get webviewLaunchErrorTabs =>
      'No se pudo abrir la pasarela en una nueva pestaña. Usa el botón para reintentar.';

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
      '¿Saltar la validación QR? Este bypass solo está disponible para administradores.';

  @override
  String get devSkipQR => 'DEV: Saltar QR';

  @override
  String get confirm => 'Confirmar';

  @override
  String get cancelOrderTitle => 'Cancelar Orden';

  @override
  String get yesCancelLabel => 'SÍ, CANCELAR';

  @override
  String get upsSomethingFailed => '¡UPS! ALGO FALLÓ';

  @override
  String get anomalyDetected => 'ANOMALÍA DETECTADA';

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
      'Catálogo de poderes disponibles para el evento online.';

  @override
  String get mall => 'Mall';

  @override
  String get goToMall => 'Ir al Mall';

  @override
  String get noGamePlayerIdTitle => 'Sin gamePlayerId';

  @override
  String get noGamePlayerIdMessage => 'Aún no entras al evento activo';

  @override
  String errorSendingBlur(String error) {
    return 'Error enviando Pantalla Borrosa: $error';
  }

  @override
  String get noVictimsTitle => 'Sin Víctimas';

  @override
  String get noVictimsMessage =>
      'No hay otros jugadores disponibles para sabotear.';

  @override
  String get selectYourVictim => 'SELECCIONA TU VÍCTIMA';

  @override
  String get rivalNoGamePlayerId => 'El rival no tiene gamePlayerId';

  @override
  String attackSentTo(String name) {
    return '¡Ataque enviado correctamente a $name!';
  }

  @override
  String powerActivated(String name) {
    return '¡$name activado correctamente!';
  }

  @override
  String get cannotUsePowerFinished =>
      '⚠️ No puedes usar poderes porque ya terminaste la carrera.';

  @override
  String get targetFinished => '⚠️ El objetivo ya terminó la carrera.';

  @override
  String get errorUsingItem =>
      'Error: No se pudo usar el objeto (¿Sin munición o error de conexión?)';

  @override
  String get visitStoreToBuy => 'Visita La Tiendita para comprar poderes';

  @override
  String get attackSent => '¡ATAQUE ENVIADO!';

  @override
  String get usedLabel => '¡USADO!';

  @override
  String get launchedLabel => '¡LANZADO!';

  @override
  String targetLabel(Object name) {
    return 'Objetivo: $name';
  }

  @override
  String get operationCancelled => 'Operación cancelada o pendiente.';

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
  String get paymentMethodNotAvailable => 'Método no disponible por el momento';

  @override
  String get noWithdrawalPlans => 'No hay planes de retiro disponibles';

  @override
  String get exchangeMaintenanceTitle =>
      'El sistema de cambio está en mantenimiento temporal.';

  @override
  String get exchangeMaintenanceDesc =>
      'Los retiros no están disponibles en este momento.';

  @override
  String get confirmWithdrawal => 'Confirmar Retiro';

  @override
  String get inMaintenance => 'En Mantenimiento';

  @override
  String get withdrawalInProcess => 'Retiro en proceso. Se confirmara pronto.';

  @override
  String get withdrawalSuccess => '¡Retiro procesado exitosamente!';

  @override
  String get stripeVerified => 'Cuenta de Stripe Verificada';

  @override
  String get completeStripeRegistration => 'COMPLETAR REGISTRO STRIPE';

  @override
  String get receiveStripePayments => 'RECIBIR PAGOS POR STRIPE';

  @override
  String get missingStripeData =>
      'Faltan datos para habilitar tus cobros automáticamente.';

  @override
  String get linkStripeAccount =>
      'Vincula tu cuenta para retirar tus premios de forma instantánea.';

  @override
  String get continueLabel => 'CONTINUAR';

  @override
  String get linkNow => 'VINCULAR AHORA';

  @override
  String get automatedStripeNote =>
      'Tu cuenta está vinculada. El dinero se enviará automáticamente a tu balance de Stripe.';

  @override
  String get fakeGpsTitle => '⛔ Ubicación Falsa';

  @override
  String get errorJoiningEvent => 'Error al inscribirse. Intenta de nuevo.';

  @override
  String get eventFullTitle => '¡EVENTO LLENO!';

  @override
  String eventFullDesc(Object val) {
    return 'El cupo de jugadores activos ($val) ha sido alcanzado.';
  }

  @override
  String get spectatorAlternative =>
      'No te preocupes, aún puedes vivir la experiencia desde el modo espectador.';

  @override
  String get spectatorModeCaps => 'MODO ESPECTADOR';

  @override
  String get backToHomeCaps => 'VOLVER AL INICIO';

  @override
  String get suspendedObserve => '🚫 SUSPENDIDO - OBSERVAR';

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
  String get comingSoonCaps => 'PRÓXIMAMENTE';

  @override
  String get errorUsingPower => 'Error al usar el poder';

  @override
  String get congratulations => '¡FELICIDADES!';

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
  String get maxed => 'MÁXIMO';

  @override
  String buyPowerQuestion(String name) {
    return '¿Comprar $name?';
  }

  @override
  String priceWithClovers(String amount) {
    return '$amount tréboles';
  }

  @override
  String yourBalance(String amount) {
    return 'Tu saldo: $amount';
  }

  @override
  String get cloversPremiumWarning => 'Los tréboles son moneda premium';

  @override
  String get insufficientCloversStore =>
      'Tréboles insuficientes. Recarga en la tienda.';

  @override
  String get transactionFailed => 'La transacción no pudo completarse';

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
  String get quickShopTitle => 'TIENDA RÁPIDA';

  @override
  String cloverCollectedMsg(Object current, Object total) {
    return 'Has recolectado el trébol $current de $total.';
  }

  @override
  String get nextLocation => 'PRÓXIMA UBICACIÓN';

  @override
  String get masteredMinigameTraining =>
      'Has dominado el entrenamiento de este minijuego.';

  @override
  String get nextMissionUnlocked =>
      '¡Siguiente misión desbloqueada en el mapa!';

  @override
  String get backToMap => 'VOLVER AL MAPA';

  @override
  String get errorLabel => 'Error';

  @override
  String get quickShop => 'TIENDA RÁPIDA';

  @override
  String get player => 'Jugador';

  @override
  String itemPurchasedMsg(String icon, String name) {
    return '$icon $name comprado';
  }

  @override
  String get max => 'MÁX';

  @override
  String get allMissionsCompleted => 'Has completado todas las misiones.';

  @override
  String get go => '¡YA!';

  @override
  String get letsPlay => '¡A JUGAR!';

  @override
  String get errorNetwork =>
      'Revisa tu conexión a internet, la aventura no puede comenzar sin conexión.';

  @override
  String get errorEmailRegistered =>
      'Este correo ya está registrado. Intenta iniciar sesión.';

  @override
  String get errorInvalidCredentials =>
      'Credenciales incorrectas. Verifica tu email y contraseña.';

  @override
  String get errorUserNotFound =>
      'No existe una cuenta con este correo electrónico.';

  @override
  String get errorPasswordTooShort => 'La contraseña es muy corta.';

  @override
  String get errorPasswordSameAsOld =>
      'La nueva contraseña debe ser diferente a la anterior.';

  @override
  String get errorAccountSuspended =>
      'Tu cuenta ha sido suspendida permanentemente.';

  @override
  String errorUnexpected(String message) {
    return 'Ocurrió un error inesperado ($message)';
  }

  @override
  String stripePaymentFailed(String message) {
    return 'El pago falló: $message';
  }

  @override
  String get stripeViewMore => 'VER MÁS';

  @override
  String get stripeRejectionDetail => 'Detalle del Rechazo';

  @override
  String stripeErrorCode(String code) {
    return 'Código de Error: $code';
  }

  @override
  String stripeDeclineReason(String reason) {
    return 'Razón del Rechazo: $reason';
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
      'Ocurrió un error inesperado durante el pago.';

  @override
  String get missionUnlocked => 'Misión desbloqueada';

  @override
  String mineDetonated(String count) {
    return '¡Mina detonada! Escudos restantes: $count';
  }

  @override
  String get genericErrorMinusLife => '¡ERROR! -1 Vida';

  @override
  String get incorrectMinusLife => '¡INCORRECTO! -1 Vida';

  @override
  String get targetAlreadyFinished => 'El objetivo ya terminó la carrera.';

  @override
  String get noMoreFlags => 'No quedan banderas 🚩';

  @override
  String get timeUp => '¡Tiempo agotado!';

  @override
  String get boomNoShields => '¡BOOM! Te quedaste sin escudos.';

  @override
  String get outOfGlobalLives => 'Te has quedado sin vidas globales.';

  @override
  String get explosionTitle => '¡EXPLOSIÓN!';

  @override
  String lostALifeMsg(String reason) {
    return '$reason\nHas perdido 1 vida.';
  }

  @override
  String get livesObtained => '¡VIDAS OBTENIDAS!';

  @override
  String get canContinuePlaying => 'Puedes continuar jugando.';

  @override
  String get tapToOpenLongPressToFlag =>
      'Toca para abrir. Mantén para marcar 🚩';

  @override
  String get tapOnlyPrimeNumbers => 'TOCA SOLO LOS NÚMEROS PRIMOS';

  @override
  String figuresLabel(String count, String total) {
    return 'Cifras: $count / $total';
  }

  @override
  String get outOfTime => 'Se acabó el tiempo.';

  @override
  String get alarmNotPrime => 'Activaste una alarma (No primo).';

  @override
  String get lostLifeReason => 'Has perdido 1 vida.';

  @override
  String get liveRace => '🏁 CARRERA EN VIVO';

  @override
  String get surrender => 'RENDIRSE';

  @override
  String get tapAvatarHint => '👆 Toca un avatar para usar poderes';

  @override
  String get finishLine => 'META';

  @override
  String get startLine => 'START';

  @override
  String get executingPower => 'Ejecutando poder...';

  @override
  String get powerLaunchError => 'No se pudo lanzar el poder';

  @override
  String get youLabel => 'TÚ';

  @override
  String get yourself => 'Ti mismo';

  @override
  String get rival => 'Rival';

  @override
  String get waitingRoomNoPowers =>
      '⛔ Ya terminaste la carrera. No puedes usar poderes en la sala de espera.';

  @override
  String get hitWall => '¡Chocaste con la pared!';

  @override
  String get hitSelf => '¡Te mordiste la cola!';

  @override
  String get hitRock => '¡Chocaste con una roca!';

  @override
  String crashAttemptsLeft(String count) {
    return '¡Choque! Intentos restantes: $count. Reiniciando...';
  }

  @override
  String get outOfAttempts => '¡Agotaste tus intentos!';

  @override
  String get failedTitle => '¡FALLASTE!';

  @override
  String get howMuchIs => 'CUÁNTO ES';

  @override
  String get ofLabel => 'DE';

  @override
  String get chooseResult => 'ELIGE EL RESULTADO';

  @override
  String get progressHeader => 'PROGRESO';

  @override
  String get timeHeader => 'TIEMPO';

  @override
  String get wrongCalculationNoLives => 'Cálculo erróneo. Sin vidas.';

  @override
  String versionLabel(String number) {
    return 'Versión $number';
  }

  @override
  String get updatesTitle => '¿Qué hay de nuevo?';

  @override
  String get anomaliesDetected =>
      'Detección de nuevas anomalías corregidas y optimizaciones de red completadas:';

  @override
  String get performanceImprovements =>
      'Mejoras de rendimiento y corrección de errores generales.';

  @override
  String get cloverObtained => 'TRÉBOL OBTENIDO';

  @override
  String goldenClover(String number) {
    return 'Trébol Dorado $number';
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
  String get guessTheMovie => 'ADIVINA LA PELÍCULA';

  @override
  String get failTryAgain => '¡Fallaste! Sigue buscando.';

  @override
  String get avoidBombs => '¡Evita las bombasí!';

  @override
  String get drawTitle => '¡EMPATE!';

  @override
  String get drawMessage => 'Nadie gana esta ronda.\n¡Inténtalo de nuevo!';

  @override
  String get fakeGpsDetected => 'Ubicación Falsa Detectada';

  @override
  String get verifyCode => 'VERIFICAR CÓDIGO';

  @override
  String giftReceived(String name, String power) {
    return '¡$name te ha regalado un $power!';
  }

  @override
  String get invalidSession => 'Sesión no válida.';

  @override
  String get suspendedMessage =>
      'Estás suspendido de esta competencia. Solo puedes observar.';

  @override
  String entryFeeMessage(String fee) {
    return 'Este evento requiere una inscripción de $fee tréboles';
  }

  @override
  String get serveCocktail => 'SERVIR CÓCTEL';

  @override
  String get criticalError => 'ERROR CRÍTICO';

  @override
  String get syncFailure => 'FALLO DE SINCRONÍA';

  @override
  String get captureTheNumber => 'CAPTURA EL NÚMERO';

  @override
  String get avoidTheBombs => '¡Evita las bombasí!';

  @override
  String get loadingChallenge => 'Cargando desafío...';

  @override
  String get whatIsTheCapital => '¿CUÁL ES LA CAPITAL DE ESTA BANDERA?';

  @override
  String get activeShieldMsg => 'Escudo Activo: Bloqueará el próximo ataque';

  @override
  String get mustLoginToSpectate => 'Debes iniciar sesión para observar.';

  @override
  String get droneCrash => '¡Dron estrellado!';

  @override
  String get whichResultIsGreater => '¿Cuál resultado es MAYOR?';

  @override
  String get wrongChoiceNoLives => 'Elección incorrecta. Sin vidas.';

  @override
  String get changeModeOrExit =>
      'Puedes cambiar de modo de juego o salir de la aplicación.';

  @override
  String get storyTitle1 => 'Trébol Dorado 1';

  @override
  String get storySubtitle1 => 'El Despertar';

  @override
  String get storyTitle2 => 'Trébol Dorado 2';

  @override
  String get storySubtitle2 => 'El Código de Acceso';

  @override
  String get storyTitle3 => 'Trébol Dorado 3';

  @override
  String get storySubtitle3 => 'Archivos Históricos';

  @override
  String get storyTitle4 => 'Trébol Dorado 4';

  @override
  String get storySubtitle4 => 'La Señal Oculta';

  @override
  String get storyTitle5 => 'Trébol Dorado 5';

  @override
  String get storySubtitle5 => 'Laberinto Urbano';

  @override
  String get storyTitle6 => 'Trébol Dorado 6';

  @override
  String get storySubtitle6 => 'Realidad Codificada';

  @override
  String get storyTitle7 => 'Trébol Dorado 7';

  @override
  String get storySubtitle7 => 'El Nexo';

  @override
  String get storyTitle8 => 'Trébol Dorado 8';

  @override
  String get storySubtitle8 => 'Paradoja Final';

  @override
  String get storyTitle9 => 'Trébol Dorado 9';

  @override
  String get storySubtitle9 => 'Soberanía Global';

  @override
  String get storyDesc1 =>
      'El mapa de tu reino está corrupto en la base de datos del futuro. Deberás reconstruirlo pieza por pieza para calibrar tu brújula temporal.';

  @override
  String get storyDesc2 =>
      'La terminal de seguridad no reconoce tu lenguaje antiguo. Deberás descifrar las palabras clave antes de que el sistema te bloquee permanentemente.';

  @override
  String get storyDesc3 =>
      'Para confirmar tu procedencia, el ordenador central te pondrá a prueba sobre los símbolos de los reinos que dejaron de existir hace siglos.';

  @override
  String get storyDesc4 =>
      'El camino hacia la zona de carga está plagado de peligros ocultos. Deberás avanzar con extrema precaución para no activar las defensas automáticas.';

  @override
  String get storyDesc5 =>
      'Los circuitos de la ciudad están al límite. Deberás navegar por el flujo de información sin tocar las paredes de datos o el sistema colapsará.';

  @override
  String get storyDesc6 =>
      'Una imagen de tu castillo está fragmentada por el tiempo. Deberás restaurarla completamente para anclar tu mente al pasado.';

  @override
  String get storyDesc7 =>
      'El futuro está intentando engañarte con una copia falsa de tu realidad. Deberás encontrar las anomalías en la matriz para romper el encantamiento.';

  @override
  String get storyDesc8 =>
      'Un último ajuste de sistemas antes de la gran apertura del portal. Cada segundo cuenta.';

  @override
  String get storyDesc9 =>
      'La realidad se está desmoronando mientras el portal se abre. Deberás estabilizar la brecha cuántica con precisión perfecta para permitir tu regreso a Asthoria.';

  @override
  String get establishConnection => 'ESTABLECER CONEXIÓN';

  @override
  String get calibratingSystems => 'SISTEMAS CALIBRANDO...';

  @override
  String get calculationErrorMinusLife => '¡Error de cálculo! -1 vida';

  @override
  String incorrectAttemptsLeft(int count) {
    return 'Incorrecto. Te quedan $count intentos.';
  }

  @override
  String merchandiseError(String message) {
    return 'Error de Mercancía: $message';
  }

  @override
  String errorGeneral(String message) {
    return 'Error: $message';
  }

  @override
  String get moduleUnderDevelopment => 'Módulo en desarrollo';

  @override
  String get noProductsConfigured => 'No hay productos configurados aún.';

  @override
  String get deleteProduct => 'Eliminar Producto';

  @override
  String deleteProductConfirm(String name) {
    return '¿Estás seguro de que deseas eliminar \'$name\'?';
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
  String get whatCountryIsThisFlag => '¿DE QUÉ PAÍS ES ESTA BANDERA?';

  @override
  String get eventLocationNotDefined =>
      'El evento no tiene ubicación definida.';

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
  String get attackBlocked => '¡ATAQUE BLOQUEADO!';

  @override
  String get shieldBroken => '¡ESCUDO ROTO!';

  @override
  String get attackWasBlocked => '¡TU ATAQUE FUE BLOQUEADO!';

  @override
  String get exitEventTitle => '¿Salir del Evento?';

  @override
  String get connectionLostDuringMinigame =>
      '¡Perdiste conexión durante el misión!\nHas perdido una vida.';

  @override
  String get shieldBrokenToast => '🛡️💔 ¡ESCUDO ROTO!';

  @override
  String get attackBlockedToast => '🛡️ ¡ATAQUE BLOQUEADO!';

  @override
  String get attackBlockedByEnemyToast => '⛔ ¡TU ATAQUE FUE BLOQUEADO!';

  @override
  String get targetHadShield => 'El objetivo tenía un escudo activo';

  @override
  String youHaveLivesNow(int count) {
    return 'Ahora tienes $count vidas.\nPuedes continuar jugando.';
  }

  @override
  String get stillNoLives =>
      'Aún no tienes vidas.\nNecesitas comprar más vidas para continuar.';

  @override
  String get noLivesTitleLabel => '¡SIN VIDAS!';

  @override
  String get exitEventMessage =>
      'Si sales ahora, podrías perder tu progreso o tu posición en el ranking.';

  @override
  String get connectionLostGeneral =>
      'Perdiste conexión a internet.\nPor favor, reconéctate e inicia sesión.';

  @override
  String get lowSignalLabel => 'SEÑAL BAJA';

  @override
  String get reconnectingLabel => 'RECONECTANDO...';

  @override
  String get reconnectionFailedLabel => 'RECONEXIÓN FALLIDA';

  @override
  String get willBeDisconnected =>
      'Serás desconectado si no se recupera la conexión';

  @override
  String get exitLabel => 'SALIR';

  @override
  String get merchandiseManagementTitle => 'Gestión de Mercancía';

  @override
  String get merchandiseManagementSubtitle =>
      'Gestión de imágenes y recursos de marca';

  @override
  String get newProduct => 'Nuevo Producto';

  @override
  String get editProduct => 'Editar Producto';

  @override
  String get deleteLabel => 'ELIMINAR';

  @override
  String get nameLabel => 'Nombre';

  @override
  String get subtitleLabel => 'Subtítulo (Opcional)';

  @override
  String get categoryLabel => 'Categoría';

  @override
  String get priceLabel => 'Precio (PTS)';

  @override
  String get imageUrlLabel => 'URL Imagen';

  @override
  String get descriptionLabel => 'Descripción';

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
  String get basicInformation => 'Información Básica';

  @override
  String get imagesAndAssets => 'Imágenes y Recursos';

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
  String get auditTitle => 'Auditoría';

  @override
  String get errorLoadingLogs => 'Error cargando logs';

  @override
  String get actionLabel => 'Acción';

  @override
  String get allLabel => 'Todas/os';

  @override
  String get adminLabel => 'Admin';

  @override
  String get anyDateLabel => 'Cualquier Fecha';

  @override
  String get noLogsFound => 'No se encontraron registros';

  @override
  String get registrationApproved => '✅ Inscripción aprobada';

  @override
  String get registrationRejected => '🚫 Inscripción rechazada';

  @override
  String get droneCrashNoLives => '¡Te estrellaste! Sin vidas.';

  @override
  String get youLost => 'Has perdido';

  @override
  String get surviveLabel => 'SOBREVIVE';

  @override
  String get timerLabel => 'TIEMPO';

  @override
  String get goalLabel => 'META';

  @override
  String get trueFalseChallenge => 'DESAFÍO VERDADERO O FALSO';

  @override
  String get aboutLabel => 'SOBRE:';

  @override
  String get realityLabel => 'LA REALIDAD:';

  @override
  String get timeOut => 'Se acabó el tiempo.';

  @override
  String get statementTrue => '¡Correcto! Es verdad.';

  @override
  String get statementFalse => '¡Correcto! Es falso.';

  @override
  String get incorrectAnswerMsg => 'Esa respuesta fue incorrecta.';

  @override
  String get tryAgainTitle => 'REINTENTAR';

  @override
  String get deleteClueTitle => 'Eliminar Pista';

  @override
  String get deleteClueConfirm =>
      '¿Estás seguro de que quieres eliminar esta pista? Esta acción no se puede deshacer.';

  @override
  String get clueDeleted => 'Pista eliminada';

  @override
  String get titleRequired => 'El título es requerido';

  @override
  String get clueUpdated => 'Pista actualizada';

  @override
  String get clueAdded => 'Pista agregada';

  @override
  String get configTitle => 'CONFIGURACIÓN';

  @override
  String get minigameType => 'Tipo de Misión';

  @override
  String get clueTitle => 'Título de la Pista';

  @override
  String get playerInstruction => 'Instrucción para el Jugador';

  @override
  String get secretAnswer => 'Respuesta Secreta';

  @override
  String get xpReward => 'Recompensa XP';

  @override
  String get locationOptional => 'UBICACIÓN (OPCIONAL)';

  @override
  String get visualReference => 'Referencia Visual (ej: Planta)';

  @override
  String get eventLocation => 'EVENTO';

  @override
  String get myGps => 'MI GPS';

  @override
  String get createClue => 'CREAR PISTA';

  @override
  String get editClue => 'Editar Pista / Misión';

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
      'Selecciona dos tarjetas para intercambiar su posición.\nEl más antiguo debe ir arriba.';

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
  String get youWereHanged => '¡Te han ahorcado!';

  @override
  String get systemBlockedTitle => 'SISTEMA BLOQUEADO';

  @override
  String get outOfLivesMessage =>
      'Te has quedado sin vidas. No puedes continuar en este misión.';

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
      'Desliza para mover • Toca para rotar';

  @override
  String get stateLabel => 'ESTADO:';

  @override
  String get watchTheNumber => '¡ATENTO AL NÚMERO!';

  @override
  String get enterTheNumber => 'INGRESA EL NÚMERO';

  @override
  String get preparingLabel => 'PREPARANDO...';

  @override
  String get fastCaptureLabel => 'CAPTURA VELOZ';

  @override
  String get wrongCodeLabel => 'CÓDIGO INCORRECTO';

  @override
  String get attemptsExhaustedReason => 'Se agotaron los intentos.';

  @override
  String get surrenderReason => 'Abandono.';

  @override
  String get bombExplodedReason => '¡Explotó una bomba! 💥';

  @override
  String get lostReason => 'Perdiste';

  @override
  String get trueLabel => 'VERDADERO';

  @override
  String get falseLabel => 'FALSO';

  @override
  String get restartLevelTitle => '¿REINICIAR NIVEL?';

  @override
  String get restartLevelCostMessage =>
      'Reiniciar el nivel te costará 1 VIDA.\n¿Deseas continuar?';

  @override
  String get restartLabel => 'REINICIAR';

  @override
  String get systemRestartedTitle => 'SISTEMA REINICIADO';

  @override
  String get lifeDeductedMessage => 'Se ha descontado -1 ❤️ de tu cuenta';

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
  String get goodJobLabel => '¡BIEN!';

  @override
  String get wrongSequenceReason => 'Secuencia Incorrecta.';

  @override
  String get levelLabelShort => 'NIVEL';

  @override
  String get ticTacToeTitle => 'TIC TAC TOE';

  @override
  String get aiWinReason => '¡La vieja te ha ganado!';

  @override
  String get capitalOfThisFlag => 'La capital de esta bandera:';

  @override
  String get isLabel => 'es:';

  @override
  String get matchCocktailTitle => 'IGUALA EL CÓCTEL';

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
  String get theMovieFor => 'La película para';

  @override
  String get anomalyMode => 'MODO ANOMALÍA';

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
  String get calculationErrorNoLives => 'Sin vidas para continuar el cálculo';

  @override
  String get gameOverReason => 'El juego ha terminado.';

  @override
  String get bagShuffleTitle => 'EL TRILE: SIGUE EL COLOR';

  @override
  String get memorizePosition => 'MEMORIZA LA POSICIÓN';

  @override
  String get hereTheyGo => '¡AQUÍ VAN!';

  @override
  String get tapCorrectBag => 'TOCA LA BOLSA CORRECTA';

  @override
  String get lookFor => 'BUSCA: ';

  @override
  String get shuffling => 'MEZCLANDO...';

  @override
  String get incorrectSelection => 'Selección incorrecta';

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
  String get powerActivatedLabel => '¡PODER ACTIVADO!';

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
  String get incorrectQrCodeTitle => 'CÓDIGO INCORRECTO';

  @override
  String get incorrectQrDetail =>
      'El código QR escaneado no pertenece a esta tienda. Intenta de nuevo.';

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
      'Aún no se han registrado tiendas para este evento';

  @override
  String get merchandiseStoreTitle => 'TIENDA';

  @override
  String get merchandiseCategories => 'CATEGORÍAS';

  @override
  String get merchandiseAllCategory => 'Todos';

  @override
  String get premiumStoreTitle => 'PREMIUM STORE';

  @override
  String get redeemCloversHint => 'Canjea tus Tréboles';

  @override
  String get noProductsInCategory => 'No hay productos en esta categoría.';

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
    return '¿Deseas canjear \'$item\'?';
  }

  @override
  String get costLabel => 'Costo:';

  @override
  String get yesRedeemButton => 'SÍ, CANJEAR';

  @override
  String get redemptionSentMessage =>
      '⏳ Solicitud enviada. Un administrador revisará tu canje pronto.';

  @override
  String get tf_q1 => 'El Sol es una estrella.';

  @override
  String get tf_q2 => 'La Gran Muralla China es visible desde la Luna.';

  @override
  String get tf_q2_c => 'Es un mito; no se ve a simple vista.';

  @override
  String get tf_q3 => 'El agua hierve a 90°C a nivel del mar.';

  @override
  String get tf_q3_c => 'Hierve a 100°C.';

  @override
  String get tf_q4 => 'Los delfines son mamíferos.';

  @override
  String get tf_q5 => 'El cuerpo humano adulto tiene 206 huesos.';

  @override
  String get tf_q6 => 'El sonido viaja más rápido que la luz.';

  @override
  String get tf_q6_c => 'La luz es 1 millón de veces más rápida.';

  @override
  String get tf_q7 => 'Los pingüinos pueden volar.';

  @override
  String get tf_q7_c => 'Son aves nadadoras, no voladoras.';

  @override
  String get tf_q8 => 'El elemento químico del oro es Au.';

  @override
  String get tf_q9 => 'Júpiter es el planeta más grande del Sistema Solar.';

  @override
  String get tf_q10 => 'Las nubes están hechas de algodón.';

  @override
  String get tf_q10_c => 'Están hechas de vapor y gotas de agua.';

  @override
  String get tf_q11 => 'El diamante es el material natural más duro.';

  @override
  String get tf_q12 => 'La ballena azul es el animal más grande del mundo.';

  @override
  String get tf_q13 => 'Los gatos siempre caen de pie.';

  @override
  String get tf_q13_c => 'Tienen gran equilibrio, pero no siempre.';

  @override
  String get tf_q14 => 'La atmósfera tiene más oxígeno que nitrógeno.';

  @override
  String get tf_q14_c => 'Tiene un 78% de nitrógeno.';

  @override
  String get tf_q15 => 'Venus es el planeta más caliente del Sistema Solar.';

  @override
  String get selectPaymentMethod => 'Selecciona el Método de Pago';

  @override
  String get creditDebitCard => 'Tarjeta de Crédito / Débito';

  @override
  String get internationalTransfer => 'Transferencia internacional';

  @override
  String get cardDescription => 'Visa, Mastercard, Amex — pago en USD';

  @override
  String get noPaymentMethods => 'No hay métodos de pago disponibles por ahora';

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
  String get adminCloversQuantityLabel => 'Cantidad de Tréboles';

  @override
  String get adminActivePlan => 'Plan Activo';

  @override
  String get adminVisibleToUsers => 'Visible para los usuarios';

  @override
  String get adminHiddenFromUsers => 'Oculto para los usuarios';

  @override
  String get adminInvalidPrice => 'Precio inválido';

  @override
  String get adminInvalidQuantity => 'Cantidad inválida';

  @override
  String get adminPlansManagementTitle => 'Gestión de Planes de Tréboles';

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
  String get adminStatusUpcoming => 'Próximos';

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
  String get adminSearchHint => 'Buscar por título...';

  @override
  String get adminNoCompetitionsFound => 'No se encontraron competencias';

  @override
  String get adminNoLocation => 'Ubicación no especificada';

  @override
  String get adminViewDetailsAndRequests => 'VER DETALLES Y SOLICITUDES';

  @override
  String get adminLogoutConfirmTitle => 'Cerrar Sesión';

  @override
  String get adminLogoutConfirmDesc =>
      '¿Estás seguro de que deseas salir del panel de administración?';

  @override
  String get adminRoleAdmin => 'ADMINISTRADOR';

  @override
  String get adminRoleStaff => 'STAFF';

  @override
  String get adminPlayerModeTooltip => 'Ir a Modo Jugador';

  @override
  String get adminLogoutTooltip => 'Cerrar Sesión';

  @override
  String get adminStatActiveUsers => 'Usuarios Activos';

  @override
  String get adminStatCreatedEvents => 'Eventos Creados';

  @override
  String get adminStatTreasury => 'Tesorería';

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
  String get adminMinigameMemorySubtitle => 'Desafío de repetición de patrones';

  @override
  String get adminMinigameCocktailTitle => 'Mezclador de Cócteles';

  @override
  String get adminMinigameCocktailSubtitle => 'Juego de mezcla de colores';

  @override
  String get adminMinigamesTitle => 'Gestión de Minijuegos';

  @override
  String get adminMinigamesSubtitle =>
      'Configura los parámetros de los juegos incluidos en las competencias.';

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
  String get adminBasicInfo => 'Información Básica';

  @override
  String get adminEventTitleLabel => 'Título del Evento';

  @override
  String get adminEventTitleHint => 'Ej. Gran Carrera Asthoria';

  @override
  String get adminDescriptionLabel => 'Descripción';

  @override
  String get adminDescriptionHint => 'Explica de qué trata el evento...';

  @override
  String get adminSponsorsLabel => 'Patrocinadores';

  @override
  String get adminSponsorsSubtitleEnabled => 'Patrocinadores habilitados';

  @override
  String get adminSponsorsSubtitleDisabled => 'Sin patrocinadores';

  @override
  String get adminSelectiveSponsorsLabel => 'Selección Manual de Sponsors';

  @override
  String get adminSelectiveSponsorsSubtitleEnabled =>
      'Sponsors seleccionados manualmente';

  @override
  String get adminSelectiveSponsorsSubtitleDisabled =>
      'Se usarán todos los sponsors activos';

  @override
  String get adminNoActiveSponsors => 'No hay patrocinadores activos';

  @override
  String get adminDateTimeLabel => 'Fecha y Hora de Inicio';

  @override
  String get adminImageSelected => 'Imagen seleccionada';

  @override
  String get adminSelectCoverImage => 'Seleccionar imagen de portada';

  @override
  String get adminGameConfig => 'Configuración del Juego';

  @override
  String get adminMaxParticipants => 'Máximo de Participantes';

  @override
  String get adminRequiredField => 'Campo requerido';

  @override
  String get adminInvalidVal => 'Valor inválido';

  @override
  String get adminBetPrice => 'Precio de Apuesta';

  @override
  String get adminEntryFee => 'Precio de Entrada';

  @override
  String get adminFreeEntry => 'Deja vacío para GRATIS';

  @override
  String get adminCreateEventSuccess => 'Evento creado con éxito';

  @override
  String get adminClueType => 'Tipo de Pista';

  @override
  String get adminMinigameType => 'Tipo de Minijuego';

  @override
  String get adminEventTitle => 'Título del Evento';

  @override
  String get adminSummaryTab => 'Resumen';

  @override
  String get adminSettingsTab => 'Ajustes';

  @override
  String get adminLocationsTab => 'Ubicaciones';

  @override
  String get adminBasicInfoTab => 'Info Básica';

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
    return 'Mínimo: $n';
  }

  @override
  String adminMaxVal(int n) {
    return 'Máximo: $n';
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
  String get adminPrizesConfig => 'Configuración de Premios';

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
  String get adminChallengeType => 'Tipo de Desafío';

  @override
  String get adminClueTitle => 'Título de la Pista';

  @override
  String get adminHangmanClue => 'Pista de Ahorcado';

  @override
  String get adminClueInstruction => 'Instrucción de la Pista';

  @override
  String get adminXpReward => 'Recompensa XP';

  @override
  String get adminGeolocation => 'Geolocalización';

  @override
  String get adminLocationHintLabel => 'Referencia de Ubicación';

  @override
  String get adminLatitude => 'Latitud';

  @override
  String get adminLongitude => 'Longitud';

  @override
  String get adminUseEventLocation => 'Usar Ubicación del Evento';

  @override
  String get adminMyLocation => 'Mi Ubicación';

  @override
  String get adminAlliedStores => 'Tiendas Aliadas';

  @override
  String get adminNoStoresAdded => 'No hay tiendas añadidas';

  @override
  String get adminViewStoreQR => 'Ver QR de Tienda';

  @override
  String get adminAddStore => 'Añadir Tienda';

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
  String get adminSystemTitle => 'SISTEMA DE ADMINISTRACIÓN';

  @override
  String get adminSystemSubtitle => 'Panel de control y gestión global';

  @override
  String get adminWelcomeTitle => 'Bienvenido al Panel de Control';

  @override
  String get adminWelcomeSubtitle =>
      'Gestiona eventos, usuarios y la economía de la plataforma';

  @override
  String get adminDashboard => 'Dashboard';

  @override
  String get adminCompetitions => 'Competencias';

  @override
  String get adminOnlineMode => 'Modo Online';

  @override
  String get adminUsers => 'Usuarios';

  @override
  String get adminCloverPlans => 'Planes de Tréboles';

  @override
  String get adminWithdrawalPlans => 'Retiros';

  @override
  String get adminGameRequests => 'Solicitudes';

  @override
  String get adminOutflow => 'Egresos';

  @override
  String get adminStripeOrders => 'Órdenes Stripe';

  @override
  String get adminMerchandise => 'Mercancía';

  @override
  String get adminMetrics => 'Métricas';

  @override
  String get adminMinigames => 'Minijuegos';

  @override
  String get adminSponsors => 'Sponsors';

  @override
  String get adminAuditLogs => 'Auditoría';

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
    return 'Precio base: $price ☘️';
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
      'No se puede editar un evento que ya no está pendiente';

  @override
  String get adminCompetitionUpdated => 'Competencia actualizada';

  @override
  String get adminAcceptAllRequestsConfirm => '¿Aprobar todas?';

  @override
  String get adminAcceptAllRequestsDesc =>
      'Se aprobarán todas las solicitudes de registro pendientes.';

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
  String get adminActionIrreversibleWarning => 'Esta acción es irreversible.';

  @override
  String get adminDistributePrizesButton => 'Distribuir Premios';

  @override
  String get adminPrizesDeliveredTitle => 'Premios Entregados';

  @override
  String adminTotalPotLabel(String amount) {
    return 'Pozo Total: $amount';
  }

  @override
  String get adminFlowAnalysis => 'Análisis de Flujo';

  @override
  String get adminStartEventButton => 'Iniciar Evento';

  @override
  String get adminStartEventNowConfirm => '¿Iniciar ahora?';

  @override
  String get adminStartEventDesc =>
      'El evento comenzará inmediatamente para todos los participantes.';

  @override
  String get adminStartEventSuccess => 'Evento iniciado con éxito';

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
      'Se borrará todo el progreso y se devolverá a estado pendiente.';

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
    return '¿Estás seguro de eliminar la tienda $name?';
  }

  @override
  String get adminStoreDeleted => 'Tienda eliminada';

  @override
  String get adminDeleteEventConfirmTitle => 'Eliminar Evento';

  @override
  String adminDeleteEventConfirmDesc(String name) {
    return '¿Seguro que desea eliminar el evento $name?';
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
  String get adminHourlyDistributionReal => 'Distribución Real';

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
  String get adminEventMetricsTitle => 'Métricas de Eventos';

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
  String get adminGatewayFeeTitle => 'Comisión de Pasarela';

  @override
  String get adminRechargeButtonTitle => 'Recargas de Saldo';

  @override
  String get adminMerchandiseStoreTitle => 'Tienda de Mercancía';

  @override
  String get adminPaymentMethodsTitle => 'Métodos de Pago';

  @override
  String get adminPagoMovilTitle => 'Datos de Pago Móvil';

  @override
  String get adminVersionControlTitle => 'Control de Versiones';

  @override
  String get adminPowerBasePricesTitle => 'Precios Base de Poderes';

  @override
  String get adminMinigameTimingTitle => 'Tiempos de Minijuegos';

  @override
  String get adminPrivateMinigamesTitle =>
      'Minijuegos de Competencias Privadas';

  @override
  String get adminPaymentMethodsUpdated => 'Métodos de pago actualizados';

  @override
  String get adminPaymentMethodsUpdateError =>
      'Error al actualizar métodos de pago';

  @override
  String get adminInvalidFormat => 'Formato inválido';

  @override
  String get adminVersionConfigUpdated =>
      'Configuración de versión actualizada';

  @override
  String get adminVersionConfigUpdateError =>
      'Error al actualizar configuración de versión';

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
  String get adminMinigameTimeInvalid => 'Tiempos de minijuego inválidos';

  @override
  String get adminConfigSavedSuccess => 'Configuración guardada';

  @override
  String get adminConfigSavedError => 'Error al guardar configuración';

  @override
  String get adminGlobalConfigTitle => 'Configuración Global';

  @override
  String get adminGlobalConfigSubtitle =>
      'Ajustes del sistema y parámetros generales';

  @override
  String get adminExpandAll => 'Expandir todo';

  @override
  String get adminCollapseAll => 'Contraer todo';

  @override
  String get adminSearchSectionHint => 'Buscar sección...';

  @override
  String get adminSaveConfig => 'Guardar Configuración';

  @override
  String get adminExchangeRateDesc =>
      'Tasa de cambio oficial para conversiones Bs/USD.';

  @override
  String get adminEnterValidValue => 'Ingrese un valor válido';

  @override
  String get adminGatewayFeeDesc =>
      'Porcentaje de comisión cobrado por la pasarela de pagos.';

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
      'Controla si los usuarios ven la pestaña de tienda.';

  @override
  String get adminEnableDisableMethods => 'Habilitar/Deshabilitar Métodos';

  @override
  String get adminPurchaseFlow => 'Flujo de Compra (Ingreso)';

  @override
  String get adminWithdrawalFlow => 'Flujo de Retiro (Egreso)';

  @override
  String get adminPagoMovilDataDesc =>
      'Datos para que los usuarios realicen el pago móvil.';

  @override
  String get adminBankCodeLabel => 'Código del Banco';

  @override
  String get adminIdCardLabel => 'Cédula/RIF';

  @override
  String get adminPhoneLabel => 'Teléfono';

  @override
  String get adminVersionInfoDesc =>
      'Control de la versión mínima requerida para jugar.';

  @override
  String get adminPublishedVersion => 'Versión Publicada';

  @override
  String get adminPublishedVersionDesc =>
      'Última versión disponible en tiendas.';

  @override
  String get adminMinVersionRequired => 'Versión Mínima';

  @override
  String get adminMinVersionDesc =>
      'Los usuarios por debajo de esta versión serán bloqueados.';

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
  String get adminSaveVersion => 'Guardar Versión';

  @override
  String get adminPowerPricesDesc => 'Costo base en créditos para cada poder.';

  @override
  String get adminSecondsHint => 'segundos';

  @override
  String get adminMinigameTimingDesc =>
      'Tiempo mínimo de espera para completar minijuegos por dificultad.';

  @override
  String get adminEnableMinTimings => 'Habilitar Validación de Tiempo';

  @override
  String get adminValidationActive => 'Activada';

  @override
  String get adminValidationInactive => 'Desactivada';

  @override
  String get adminEasy => 'Fácil';

  @override
  String get adminMedium => 'Medio';

  @override
  String get adminHard => 'Difícil';

  @override
  String get adminApproveRegistrationTitle => 'Aprobar Registro';

  @override
  String get adminRejectRegistrationTitle => 'Rechazar Registro';

  @override
  String adminApproveRegistrationConfirm(String user) {
    return '¿Desea aprobar el registro de $user?';
  }

  @override
  String adminRejectRegistrationConfirm(String user) {
    return '¿Desea rechazar el registro de $user?';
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
  String get adminConfigSaved => 'Configuración guardada';

  @override
  String get adminErrorSaving => 'Error al guardar';

  @override
  String adminEventGenerated(String id) {
    return 'Evento generado con ID: $id';
  }

  @override
  String get adminGenerationFailed => 'Fallo en la generación';

  @override
  String get adminNetworkError => 'Error de red';

  @override
  String get adminOnlineAutomationTitle => 'Automatización Online';

  @override
  String get adminOnlineAutomationSubtitle =>
      'Programación de eventos automáticos';

  @override
  String get adminGenerateNow => 'Generar Ahora';

  @override
  String get adminAutomationActive => 'Automatización Activa';

  @override
  String get adminAutomationDisabled => 'Automatización Desactivada';

  @override
  String get adminAutomationDesc =>
      'Si está activa, el sistema generará eventos automáticamente.';

  @override
  String get adminCreationModeTitle => 'Modo de Creación';

  @override
  String get adminCreationModeDesc => 'Cómo se deben crear los nuevos eventos.';

  @override
  String get adminAutomaticLabel => 'Automático';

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
    return 'Próximo evento: $time';
  }

  @override
  String get adminGenerationParamsTitle => 'Parámetros de Generación';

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
  String get adminMerchRedemptionsTab => 'Canjes de Mercancía';

  @override
  String get adminImageTooLarge => 'Imagen demasiado grande (máx 2MB)';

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
  String get adminBrandLogoDesc => 'Logo que aparece en menús';

  @override
  String get adminAdBannerLabel => 'Banner Publicitario';

  @override
  String get adminAdBannerDesc => 'Banner que aparece en el juego';

  @override
  String get adminCriticalRequirement => 'REQUISITO CRÍTICO';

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
    return '¿Desea eliminar a $name?';
  }

  @override
  String get adminErrorDeletingSponsor => 'Error al eliminar patrocinador';

  @override
  String get adminVerifyAndCredit => 'Verificar y Acreditar';

  @override
  String get adminVerifyAndCreditDesc =>
      'Verifica el pago en Stripe y acredita los tréboles';

  @override
  String get adminVerifyStripeWarning =>
      'Atención: Verifica cuidadosamente en el dashboard de Stripe';

  @override
  String get adminVerifyingStripe => 'Verificando con Stripe...';

  @override
  String get adminStripeSuccess => 'Pago de Stripe verificado';

  @override
  String get adminStripeFailed => 'Verificación de Stripe fallida';

  @override
  String adminStripeStatus(Object status) {
    return 'Estado de Stripe: $status';
  }

  @override
  String adminCopied(Object label) {
    return 'Copiado: $label';
  }

  @override
  String get adminLongPressCopy => 'Mantén presionado para copiar';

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
  String get adminStripeOrdersTitle => 'Órdenes de Stripe';

  @override
  String get adminUserManagementTitle => 'Gestión de Usuarios';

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
    return '¿Está seguro de eliminar a $name?';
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
  String get adminMixerPerfect => '¡Perfecto! Has dominado la mezcla.';

  @override
  String get adminNeonMixologyTitle => 'Configuración: Neon Mixology';

  @override
  String get adminMinigameSettings => 'Ajustes del Minijuego';

  @override
  String adminTimeLimitLabel(int seconds) {
    return 'Límite de tiempo: ${seconds}s';
  }

  @override
  String get adminTestMixerButton => 'Probar Mezclador';

  @override
  String get adminMixerDescription =>
      'En este minijuego, los jugadores deben mezclar colores básicos para igualar el cóctel objetivo.';

  @override
  String get adminSequenceConfigTitle => 'Configuración: Secuencia';

  @override
  String adminSequenceLengthLabel(int length) {
    return 'Longitud de secuencia: $length';
  }

  @override
  String get adminTestMiniguardButton => 'Probar Miniguard';

  @override
  String get adminMinigameSuccess => '¡Minijuego completado!';

  @override
  String get adminBanUserTitle => 'Banear Usuario';

  @override
  String adminBanUserConfirm(String action, String name) {
    return '¿Estás seguro que deseas $action a $name?';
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
    return '¿Cambiar rol de $name a $role?';
  }

  @override
  String adminChangeRoleSuccess(String role) {
    return 'Rol cambiado a $role';
  }

  @override
  String get adminEnterValidRate => 'Ingresa una tasa válida';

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
  String get adminReceptionSimulation => 'Simulación de recepción';

  @override
  String get adminInvalidCloversCost => 'Costo inválido';

  @override
  String get adminInvalidUsdAmount => 'Monto USD inválido';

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
  String get adminMethodLabel => 'Método';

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
  String get adminSelectedLocation => 'Ubicación seleccionada';

  @override
  String get adminDefaultMaxParticipants => 'Default: 100';

  @override
  String get youHaveBeenBlinded => '¡TE HAN CEGADO!';

  @override
  String get shieldActive => 'ESCUDO ACTIVO';

  @override
  String get lifeStolenFromYou => '¡TE HA ROBADO UNA VIDA!';

  @override
  String get sabotageSuccessful => '¡SABOTAJE EXITOSO!';

  @override
  String get noLivesToSteal => '¡No tiene vidas que robar!';

  @override
  String get shieldActiveSubtitle => 'El objetivo tenía un escudo activo';

  @override
  String get reverse => 'REVERSO';

  @override
  String get returnFrom => 'DEVOLUCIÓN DE:';

  @override
  String get aRival => 'UN RIVAL';

  @override
  String get youSufferYourPower => '¡SUFRES TU PODER!';

  @override
  String get reverseSuccessful => '¡REBOTE EXITOSO!';

  @override
  String returnedAttackTo(String power, String attacker) {
    return 'Has devuelto $power a $attacker.';
  }

  @override
  String get keepPlaying => '¡Sigue jugando!';

  @override
  String get cloversObtained => 'TRÉBOLES OBTENIDOS';

  @override
  String get invisibilityMode => 'MODO INVISIBLE';

  @override
  String get returnActive => '🔄 Devolución activa';

  @override
  String congratulationsWinner(String name) {
    return '¡FELICIDADES $name!';
  }

  @override
  String get allCloversCollected => 'Ha recolectado TODOS los tréboles';

  @override
  String get rankingTitle => 'Ranking';

  @override
  String get moreCluesCompleted => 'Más pistas completadas';

  @override
  String get loadingRanking => 'Cargando ranking...';

  @override
  String cluesCount(int count) {
    return '$count Pistas';
  }

  @override
  String get errorSavingAvatar => 'Error al guardar el avatar';

  @override
  String get validatePagoMovil => 'Validar Pago Móvil';

  @override
  String get amountLabel => 'Monto';

  @override
  String get recipientDataTitle => 'DATOS DEL DESTINATARIO';

  @override
  String get bankLabel => 'Banco';

  @override
  String get cedulaLabel => 'Cédula';

  @override
  String get phoneLabel => 'Teléfono';

  @override
  String get copyData => 'Copiar datos';

  @override
  String get dataCopiedLabel => 'Copiado';

  @override
  String get pagoMovilIssuer => 'PAGO MÓVIL EMISOR';

  @override
  String get addNew => 'Añadir nuevo';

  @override
  String get noPagoMovilRegistered => 'No tienes pago móvil registrado';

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
      '¿Permitir el acceso nuevamente a este usuario a esta competencia?';

  @override
  String get banConfirmation =>
      '¿Estás seguro? El usuario será expulsado de esta competencia.';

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
    return '✅ Aprobado y cobrado: $amount ';
  }

  @override
  String get approvedFreeEvent => '✅ Aprobado (evento gratuito)';

  @override
  String get insufficientUserBalance => '❌ Saldo insuficiente del usuario';

  @override
  String get tapToAddOne => 'Toca para añadir uno';

  @override
  String get last4DigitsReference => 'Últimos 4 dígitos de la referencia';

  @override
  String get enterLast4Digits => 'Ingresa los últimos 4 dígitos';

  @override
  String get mustEnter4Digits => 'Debes ingresar 4 dígitos';

  @override
  String get validateWithCedula => 'Validar con cédula';

  @override
  String get validatePayment => 'Validar Pago';

  @override
  String get paymentNotFound =>
      'No se encontró un pago con esos datos. Verifica la referencia y el teléfono.';

  @override
  String get paymentFoundNotProcessed =>
      'Pago encontrado pero aún no procesado. Intenta de nuevo en unos minutos.';

  @override
  String get paymentAlreadyProcessed =>
      'Este pago ya fue procesado anteriormente. Usa otra referencia.';

  @override
  String get amountLessThenRequired =>
      'El monto pagado es menor al requerido. La orden no fue completada.';

  @override
  String get noCedulaInProfile => 'No tienes cédula registrada en tu perfil.';

  @override
  String get selectAPagoMovil => 'Selecciona un pago móvil';

  @override
  String get validationError => 'Error al validar el pago';

  @override
  String errorInPayment(String error) {
    return '❌ Error en el pago: $error';
  }

  @override
  String requestNotPending(String status) {
    return '⚠️ La solicitud ya no está pendiente ($status)';
  }

  @override
  String get requestNotFound => '⚠️ Solicitud no encontrada';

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
  String get maxLivesNote => 'Máximo: 3 vidas';

  @override
  String get affectPlayer => 'Afectar Jugador';

  @override
  String powerAppliedTo(String power, String player) {
    return '⚡ $power aplicado a $player';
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
  String get updateSuccessful => 'Actualización exitosa';

  @override
  String get searchAddressHint => 'Buscar dirección...';

  @override
  String get selectLocationWithinCountryError =>
      'Selecciona una ubicación dentro del país';

  @override
  String get selectThisLocationButton => 'SELECCIONAR ESTA UBICACIÓN';

  @override
  String get liveBetsPotTitle => 'POTE DE APUESTAS EN VIVO';

  @override
  String get bettorsLabel => 'Apostadores';

  @override
  String get ticketsLabel => 'Tickets';

  @override
  String get noBetsYet => 'Sin apuestas aún';

  @override
  String get betOnLabel => 'Apostó a';

  @override
  String get racerLabel => 'Corredor';

  @override
  String get prizeLabel => 'Premio';

  @override
  String get bettingCommissionLabel => 'Comisión de Apuestas';

  @override
  String get bettingBreakdownTitle => 'DESGLOSE DE APUESTAS';

  @override
  String get noBetsInEvent => 'No hubieron apuestas en este evento.';

  @override
  String get wonLabel => 'GANÓ';

  @override
  String get lostLabel => 'PERDIÓ';

  @override
  String get distributionPendingDesc =>
      'La distribución está pendiente hasta que termine la carrera';

  @override
  String get distributionInstructions => 'Instrucciones para la distribución';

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
    return 'Posición #$rank';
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
  String get noEnrolledYet => 'Nadie inscrito aún.';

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
  String get prizesConfigTitle => 'Configuración de Premios';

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
  String get qrStationTitle => 'Estación QR (Tablets)';

  @override
  String get stationCodeLabel => 'Código de Estación';

  @override
  String get copyCodeButton => 'Copiar código';

  @override
  String get codeCopiedMessage => 'Código copiado';

  @override
  String get noStoresRegistered => 'No hay tiendas registradas';

  @override
  String get onlineEventLabel => 'EVENTO ONLINE';

  @override
  String get onSiteEventLabel => 'EVENTO PRESENCIAL';

  @override
  String get automatedLabel => 'AUTOMATIZADO';

  @override
  String get titleLabel => 'Título';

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
  String get pinLabel => 'PIN (6 dígitos)';

  @override
  String get mustBe6DigitsError => 'Debe tener 6 dígitos';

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
  String get locationNameLabel => 'Nombre de Ubicación';

  @override
  String get storeQRLabel => 'QR de Tienda';

  @override
  String get shareCodeWithOperatorsDesc =>
      'Comparte este código con los operadores de las tablets.';

  @override
  String get generateCodeButton => 'Generar Código';

  @override
  String get regenerateCodeButton => 'Regenerar Código';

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
  String get outOfLives => '¡Te has quedado sin vidas!';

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
      'Su cuenta ha sido bloqueada por 5 minutos debido a actividad sospechosa. No podrás participar en minijuegos durante este tiempo.';

  @override
  String get protectYourself => 'PROTÉGETE';

  @override
  String get noDefensePowers => 'Sin poderes defensivos';

  @override
  String get noAttackPowers => 'Sin poderes de ataque';

  @override
  String get whoDoYouChoose => '¿A QUIÉN ELIGES?';

  @override
  String get multiplePlayersSamePos => 'Varios jugadores en la misma posición';

  @override
  String get leaderLabel => 'LÍDER';

  @override
  String get powerError => 'Error al usar el poder';

  @override
  String get eventFull => '¡EVENTO LLENO!';

  @override
  String get eventFullSpectatorDesc =>
      'No te preocupes, aún puedes vivir la experiencia desde el modo espectador.';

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
  String get you => 'Tú';

  @override
  String get visitShopToGetMore => 'Visita la tienda para obtener más';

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
  String get platformFeeLabel => 'Comisión Plataforma';

  @override
  String get distributionLabel => 'Distribución';

  @override
  String get distributionDesc =>
      'Cómo se reparten los premios entre los ganadores';

  @override
  String get addStoreButton => 'AGREGAR TIENDA';

  @override
  String get addClueButton => 'AGREGAR PISTA';

  @override
  String get eventUpdatedSuccess => 'Evento actualizado correctamente';

  @override
  String get eventUpdateError => 'Error al actualizar el evento';

  @override
  String get confirmDeleteStoreTitle => '¿Eliminar Tienda?';

  @override
  String get confirmDeleteStoreMessage =>
      '¿Estás seguro de que deseas eliminar esta tienda?';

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
  String get myself => 'Mí mismo';

  @override
  String get loadingRivalsError => 'cargando rivales';

  @override
  String get debugInfo => 'Información de Depuración';

  @override
  String get okButton => 'Aceptar';

  @override
  String get gatewayLabel => 'Pasarela';

  @override
  String get cloversUnit => 'tréboles';

  @override
  String get bsUnit => 'Bs';

  @override
  String get bankPrefix => 'Banco';

  @override
  String get emptyPaymentResponseError =>
      'Respuesta vacía del servicio de pagos';

  @override
  String get paymentServiceNotConfigured => 'Servicio de pagos no configurado';

  @override
  String get spanish => 'Español';

  @override
  String get english => 'Inglés';

  @override
  String get criticalErrorLabel => 'Error crítico';

  @override
  String get adminEntryFeeRequired =>
      'Los eventos de pago requieren una cuota mayor a 0 tréboles';

  @override
  String get adminEntryFeeMax => 'La cuota máxima es 1.000 tréboles';

  @override
  String get adminAtLeastOneClue => 'Debes agregar al menos un minijuego/pista';

  @override
  String get adminMissingFields => 'Faltan campos por completar';

  @override
  String adminRegistrationFailed(String error) {
    return 'No se pudo registrar al administrador para realizar esta acción: $error';
  }

  @override
  String get adminTargetPlayerNotFound =>
      'Jugador objetivo no encontrado o no está inscrito en este evento';

  @override
  String get safeResetTitle => 'Reinicio Seguro';

  @override
  String get safeResetWillBeDeleted => 'SE ELIMINARÁ:';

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
  String get safeResetWillBePreserved => 'SE PRESERVARÁ:';

  @override
  String get safeResetAllClues => 'Todas las pistas y sus ubicaciones';

  @override
  String get safeResetEventConfig => 'Configuración del evento';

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
    return '$count pistas intactas e íntegras';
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
  String get storeDescriptionOptional => 'Descripción (Opcional)';

  @override
  String get storeDefaultPrices => 'PRECIOS POR DEFECTO';

  @override
  String get storeAvailableProducts => 'PRODUCTOS DISPONIBLES';

  @override
  String get storeCostClovers => 'Costo (Tréboles)';

  @override
  String get storeCostCoins => 'Costo (Monedas)';

  @override
  String get storeSaveChanges => 'GUARDAR CAMBIOS';

  @override
  String storeCurrentPrice(Object current, Object base) {
    return 'Precio actual: $current (Base: $base)';
  }

  @override
  String get locationSelectThisLocation => 'SELECCIONAR ESTA UBICACIÓN';

  @override
  String locationSelectedAddress(String address) {
    return 'Ubicación: $address';
  }

  @override
  String get locationSelectLocation => 'SELECCIONAR UBICACIÓN';

  @override
  String get participantLabel => 'Participante';

  @override
  String get defaultOnlineStoreName => 'Tienda Online Oficial';

  @override
  String get defaultOnlineStoreDescription =>
      'Tienda oficial para este evento online. ¡Adquiere poderes aquí!';

  @override
  String get defaultOnlineClueText => 'Pista Online';

  @override
  String get validatorEnterValidValue => 'Ingrese un valor v�lido (0 o m�s)';

  @override
  String get validatorPercentageMax => 'El porcentaje no puede ser mayor a 100';

  @override
  String get pinMustBeSixDigits => '6 d�gitos';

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
      'Escudo Activo: Bloquear� el pr�ximo ataque';

  @override
  String emojiMoviePlaceholderOption(int number) {
    return 'Pel�cula $number';
  }

  @override
  String get lcValidateTitleRequired => 'Ponle un título a tu competencia.';

  @override
  String get lcValidateWinnersRange =>
      'La cantidad de ganadores debe estar entre 1 y 3.';

  @override
  String lcValidateWinnersVsParticipants(int winners, int participants) {
    return 'Debe haber al menos un perdedor: los ganadores ($winners) no pueden igualar ni superar el máximo de participantes ($participants).';
  }

  @override
  String get lcValidateLocationRequired =>
      'Selecciona la ubicación de la competencia presencial.';

  @override
  String get lcValidateAddOneClue => 'Agrega al menos una pista.';

  @override
  String lcValidateWriteClueForMinigame(int index) {
    return 'Escribe la pista del minijuego $index.';
  }

  @override
  String get lcValidateSelectMinigame =>
      'Selecciona al menos un minijuego permitido.';

  @override
  String get lcValidateAtLeastOneClue => 'Debe haber al menos 1 pista.';

  @override
  String get lcChangesSaved => 'Cambios guardados';

  @override
  String get lcErrorCouldNotCreate => 'No se pudo crear la competencia.';

  @override
  String lcErrorSaving(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String lcErrorCreating(String error) {
    return 'Error al crear: $error';
  }

  @override
  String get lcEditCompetitionTitle => 'EDITAR COMPETENCIA';

  @override
  String get lcCreateCompetitionTitle => 'CREAR COMPETENCIA';

  @override
  String get lcTitleFieldLabel => 'Título *';

  @override
  String get lcDescriptionFieldLabel => 'Descripción (opcional)';

  @override
  String get lcSectionCompetitionType => 'Tipo de competencia';

  @override
  String get lcSectionLocation => 'Ubicación';

  @override
  String get lcSectionPowerStore => 'Tienda de poderes';

  @override
  String get lcPowerStoreDescription =>
      'Elige cómo comprarán poderes los jugadores. Los precios son los oficiales del juego y no se pueden modificar.';

  @override
  String get lcStepperMaxParticipants => 'Máx. participantes';

  @override
  String get lcStepperWinnersCount => 'Cantidad de ganadores';

  @override
  String get lcWinnersHint =>
      'Siempre debe haber al menos un perdedor: los ganadores no pueden igualar ni superar a los participantes.';

  @override
  String lcStepperNumberOfClues(int max) {
    return 'Número de pistas (máx $max)';
  }

  @override
  String get lcSectionMinigames => 'Minijuegos';

  @override
  String get lcMinigamesDescription =>
      'Activa los permitidos para tu competencia. Los marcados con 🔒 no están disponibles en el modo privado.';

  @override
  String get lcMinigamesRandomTitle => 'Minijuegos aleatorios';

  @override
  String get lcMinigamesRandomHint =>
      'Cada pista recibe un minijuego al azar entre todos los disponibles.';

  @override
  String get lcMinigamesRandomAllNote =>
      '🎲 Se usarán TODOS los minijuegos disponibles al azar. No necesitas elegir ninguno.';

  @override
  String lcMinigamesSelectedCount(int selected, int total) {
    return 'Seleccionados: $selected/$total';
  }

  @override
  String lcMinigamesCapReached(int count) {
    return 'Solo puedes elegir $count (el número de pistas). Desmarca uno o activa los aleatorios.';
  }

  @override
  String get lcSectionClues => 'Pistas';

  @override
  String get lcCluesDescription =>
      'Cada pista lleva a un minijuego. Escribe la pista que verán los jugadores para encontrarlo.';

  @override
  String get lcAddClueButton => 'Agregar pista';

  @override
  String lcMaxCluesButton(int max) {
    return 'Máximo $max pistas';
  }

  @override
  String get lcClueTileLabel => 'Pista';

  @override
  String get lcRemoveClueTooltip => 'Quitar pista';

  @override
  String get lcClueForPlayersLabel => 'Pista para los jugadores';

  @override
  String get lcTypeOnline => 'Online';

  @override
  String get lcTypeOnSite => 'Presencial';

  @override
  String get lcStoreModeOnline => 'Online';

  @override
  String get lcStoreModeOnlineHint => 'Compra directa en la app';

  @override
  String get lcStoreModeOnSite => 'Presencial';

  @override
  String get lcStoreModeOnSiteHint => 'Escaneando el QR de tienda';

  @override
  String get lcSubmitSaving => 'Guardando...';

  @override
  String get lcSubmitCreating => 'Creando...';

  @override
  String get lcSubmitSaveChanges => 'Guardar cambios';

  @override
  String get lcSubmitCreate => 'Crear competencia';

  @override
  String get lcCompetitionNoLongerAvailable =>
      'Esta competencia ya no está disponible.';

  @override
  String get lcCanOnlyEditPending =>
      'Solo puedes editar una competencia que aún no ha comenzado.';

  @override
  String lcCouldNotOpenEdit(String error) {
    return 'No se pudo abrir la edición: $error';
  }

  @override
  String get lcThisCompetitionFallback => 'esta competencia';

  @override
  String get lcDeleteCompetitionTitle => '¿Eliminar competencia?';

  @override
  String lcDeleteCompetitionContent(String title) {
    return 'Se eliminará \"$title\" de forma permanente, junto con sus participantes y resultados. Esta acción no se puede deshacer.';
  }

  @override
  String get lcCancel => 'Cancelar';

  @override
  String get lcDelete => 'Eliminar';

  @override
  String get lcCompetitionDeleted => 'Competencia eliminada';

  @override
  String get lcMyCompetitionsTitle => 'MIS COMPETENCIAS';

  @override
  String get lcEmptyStateTitle => 'No estás en ninguna competencia';

  @override
  String get lcEmptyStateSubtitle =>
      'Crea una competencia privada o únete con un PIN para verla aquí.';

  @override
  String get lcCompetitionFallback => 'Competencia';

  @override
  String get lcStatusActive => 'EN CURSO';

  @override
  String get lcStatusCompleted => 'FINALIZADA';

  @override
  String get lcStatusPending => 'EN ESPERA';

  @override
  String lcWinnerLabel(String name) {
    return '🏆 Ganador: $name';
  }

  @override
  String get lcSeeResults => '🏆 Ver resultados';

  @override
  String get lcWillBeDeletedSoon => 'Se eliminará pronto (1 h tras finalizar).';

  @override
  String lcParticipantsCount(int count) {
    return '$count participantes';
  }

  @override
  String get lcEditCompetitionTooltip => 'Editar competencia';

  @override
  String get lcDeleteCompetitionTooltip => 'Eliminar competencia';

  @override
  String get lcJoinErrorEmptyPin => 'Ingresa un PIN o escanea un código QR.';

  @override
  String get lcJoinErrorNotFound =>
      'No se encontró ninguna competencia privada con ese código.';

  @override
  String get lcJoinTitle => 'UNIRSE A COMPETENCIA';

  @override
  String get lcJoinSubtitle =>
      'Pídele el código al organizador o escanea el QR de la competencia.';

  @override
  String get lcJoinEnterPinLabel => 'INGRESA EL PIN DE ACCESO';

  @override
  String get lcJoinButton => 'Unirse';

  @override
  String get lcJoinOrDivider => 'o';

  @override
  String get lcJoinScanQr => 'Escanear QR';

  @override
  String get lcHubTitle => 'MODO LOCAL';

  @override
  String get lcHubSubtitle => 'Competencias privadas para jugar con amigos.';

  @override
  String get lcHubCreateTitle => 'CREAR COMPETENCIA';

  @override
  String get lcHubCreateDescription =>
      'Configura un torneo privado: pistas, minijuegos permitidos y código de acceso (PIN/QR).';

  @override
  String get lcHubJoinTitle => 'UNIRSE A COMPETENCIA';

  @override
  String get lcHubJoinDescription =>
      'Ingresa el PIN o escanea el QR que te compartió el organizador.';

  @override
  String get lcHubMineTitle => 'MIS COMPETENCIAS';

  @override
  String get lcHubMineDescription =>
      'Vuelve a las competencias activas o mira al ganador de las que terminaron.';

  @override
  String get wltUnknownError => 'Error desconocido';

  @override
  String get wltNotDefined => 'No definido';

  @override
  String get wltToLinkedStripeAccount => 'A: Tu cuenta Stripe vinculada';

  @override
  String wltToStripe(String email) {
    return 'A: Stripe ($email)';
  }

  @override
  String wltToPaypal(String email) {
    return 'A: PayPal ($email)';
  }

  @override
  String wltToBank(String bankCode, String phone) {
    return 'A: $bankCode - $phone';
  }

  @override
  String get svcEventFull => 'La competencia ya alcanzó su cupo máximo.';

  @override
  String get svcEventCompleted => 'Esta competencia ya finalizó.';

  @override
  String get svcEventNotFound => 'No se encontró la competencia.';

  @override
  String get svcAuthRequiredJoin => 'Debes iniciar sesión para unirte.';

  @override
  String get svcCouldNotJoin => 'No se pudo unir a la competencia.';

  @override
  String svcNotEnoughParticipants(int participants, int minNeeded) {
    return 'Necesitas más participantes para iniciar: hay $participants inscritos y necesitas al menos $minNeeded participantes. Debe quedar al menos un perdedor. Comparte el PIN para que se unan más.';
  }

  @override
  String get svcOnlyOwnerStart =>
      'Solo el creador puede iniciar esta competencia.';

  @override
  String get svcAuthRequiredStart =>
      'Debes iniciar sesión para iniciar la competencia.';

  @override
  String get svcNotEligibleStart =>
      'La competencia no se puede iniciar en su estado actual.';

  @override
  String get svcCouldNotStart => 'No se pudo iniciar la competencia.';

  @override
  String get svcOnlyOwnerDelete =>
      'Solo el creador puede eliminar esta competencia.';

  @override
  String get svcCannotDeleteEvent => 'Esta competencia no se puede eliminar.';

  @override
  String get svcAuthRequiredDelete =>
      'Debes iniciar sesión para eliminar la competencia.';

  @override
  String get svcCouldNotDelete => 'No se pudo eliminar la competencia.';

  @override
  String get svcShieldBroken => 'Escudo roto';

  @override
  String get svcNoPlayer => 'Sin jugador';

  @override
  String get svcEverythingAtMax => '¡Todo está ya al máximo!';

  @override
  String svcNotEnoughCoins(int cost, int coins) {
    return 'Monedas insuficientes. Costo: $cost, Tienes: $coins';
  }

  @override
  String svcBulkPurchaseComplete(int count, int cost) {
    return 'Compra masiva completada. Ítems comprados: $count por $cost monedas.';
  }

  @override
  String svcBulkPurchaseError(String error) {
    return 'Error durante la compra masiva: $error';
  }

  @override
  String get svcARival => 'Un rival';

  @override
  String get svcUnknownExecutionError => 'Error desconocido tras ejecución';

  @override
  String get svcBannedByAdmin => 'Has sido baneado por un administrador.';

  @override
  String get svcSessionOnAnotherDevice =>
      'Tu sesión se inició en otro dispositivo.';

  @override
  String svcConnectionError(String error) {
    return 'Error de conexión: $error';
  }

  @override
  String svcErrorStatusData(String status, String data) {
    return 'Error $status: $data';
  }

  @override
  String svcErrorFunctionException(String details, String reasonPhrase) {
    return 'Error: $details ($reasonPhrase)';
  }

  @override
  String svcException(String error) {
    return 'Excepción: $error';
  }

  @override
  String svcErrorStatus(String status) {
    return 'Error $status';
  }

  @override
  String svcNetworkError(String error) {
    return 'Error de red: $error';
  }

  @override
  String get svcSessionExpired =>
      'La sesión expiró. Por favor inicia sesión de nuevo.';

  @override
  String svcFailedToStartGame(String status) {
    return 'No se pudo iniciar el juego: $status';
  }

  @override
  String get svcUserNotAuthenticated => 'Usuario no autenticado';

  @override
  String get svcUnknownResetError => 'Error desconocido al reiniciar evento';

  @override
  String get svcEventNotFoundStream => 'Evento no encontrado';

  @override
  String get svcRpcReturnedFalse =>
      'La función RPC retornó false (no se encontró el registro o falló)';

  @override
  String get svcUnknownUser => 'Usuario desconocido';

  @override
  String get svcDistributionCompleted => 'Distribución completada';

  @override
  String get svcUnknownError => 'Error desconocido';

  @override
  String svcConnectionOrRpcError(String error) {
    return 'Error de conexión o RPC: $error';
  }

  @override
  String get svcPlayerNotFoundInEvent => 'Jugador no encontrado en el evento';

  @override
  String get svcNoAuthenticatedAdmin => 'No hay un administrador autenticado';

  @override
  String svcPowerNotFoundInDb(String powerSlug) {
    return 'Poder \"$powerSlug\" no encontrado en la base de datos.';
  }

  @override
  String get svcUser => 'Usuario';

  @override
  String get svcPlayerFallback => 'Jugador';

  @override
  String get svcBettor => 'Apostador';

  @override
  String get svcWinner => 'Ganador';

  @override
  String svcInvalidWinnersCount(int received) {
    return 'configuredWinners debe ser 1, 2 o 3 (recibido: $received).';
  }

  @override
  String svcWinnersMustBeLessThanMax(int winners, int maxParticipants) {
    return 'En competencias privadas los ganadores ($winners) deben ser menos que el máximo de participantes ($maxParticipants).';
  }

  @override
  String get svcAccountNotActive =>
      'Tu cuenta aún no está activa. Por favor verifica tu correo electrónico.';

  @override
  String svcCommunicationError(String message) {
    return 'Error de comunicación: el servidor envió una respuesta con formato inválido. ($message)';
  }

  @override
  String get svcIncorrectEmailOrPassword =>
      'Correo o contraseña incorrectos. Verifica tus credenciales e inténtalo de nuevo.';

  @override
  String get svcIncorrectPassword =>
      'Contraseña incorrecta. Verifica e inténtalo de nuevo.';

  @override
  String get svcIdAlreadyRegistered =>
      'Esta cédula ya está registrada. Por favor prueba con otra.';

  @override
  String get svcPhoneAlreadyRegistered =>
      'Este número de teléfono ya está registrado. Por favor prueba con otro.';

  @override
  String get svcInvalidIdFormat =>
      'Formato de cédula inválido. Usa V12345678 o E12345678.';

  @override
  String get svcInvalidPhoneFormat =>
      'Formato de teléfono inválido. Usa formato internacional (+584121234567) o local (04121234567).';

  @override
  String get svcEmailAlreadyRegistered =>
      'Este correo ya está registrado. Por favor inicia sesión.';

  @override
  String get svcRegistrationCouldNotComplete =>
      'No se pudo completar el registro. La cédula o el teléfono ya están en uso por otra cuenta.';

  @override
  String get svcNoAccountWithEmail =>
      'No se encontró ninguna cuenta con este correo electrónico.';

  @override
  String get svcPasswordMinLength =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get svcConnectionErrorRetry =>
      'Error de conexión. Verifica tu internet e inténtalo de nuevo.';

  @override
  String get svcMustConfirmEmail =>
      'Debes confirmar tu correo electrónico antes de iniciar sesión.';

  @override
  String get svcTooManyAttempts =>
      'Demasiados intentos. Espera unos minutos antes de intentarlo de nuevo.';

  @override
  String get svcNewPasswordMustDiffer =>
      'La nueva contraseña debe ser diferente de la anterior.';

  @override
  String get svcAccountSuspended =>
      'Tu cuenta ha sido suspendida permanentemente.';

  @override
  String gmPdfAccessPin(String pin) {
    return 'PIN de acceso: $pin';
  }

  @override
  String get gmPowersStore => 'Tienda de poderes';

  @override
  String get gmStoreQrHint =>
      'Coloca este QR en el punto de venta para entrar a la tienda.';

  @override
  String gmClueNumber(String number) {
    return 'Pista $number';
  }

  @override
  String gmPdfGenerationError(String error) {
    return 'No se pudo generar el PDF: $error';
  }

  @override
  String get gmConfirmStartAloneBody =>
      'Vas a iniciar la competencia tú solo. Aún no se ha unido nadie más.\n\n¿Deseas comenzar de todas formas?';

  @override
  String gmConfirmStartWithOthersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'jugadores',
      one: 'jugador',
    );
    return 'Se unirán $count $_temp0 además de ti.\n\nUna vez iniciada, el juego comenzará para todos. ¿Seguro que quieres iniciar?';
  }

  @override
  String get gmStartCompetitionQuestion => '¿Iniciar competencia?';

  @override
  String get gmYesStart => 'Sí, iniciar';

  @override
  String get gmNotEnoughParticipantsTitle => 'Faltan participantes';

  @override
  String gmNotEnoughParticipantsBody(
      int participants, int winners, int needed) {
    String _temp0 = intl.Intl.pluralLogic(
      participants,
      locale: localeName,
      other: 'participantes',
      one: 'participante',
    );
    String _temp1 = intl.Intl.pluralLogic(
      winners,
      locale: localeName,
      other: 'ganadores',
      one: 'ganador',
    );
    return 'Hay $participants $_temp0 y configuraste $winners $_temp1.\n\nSiempre debe quedar al menos un perdedor, así que necesitas al menos $needed participantes para iniciar. Comparte el PIN o el QR para que se unan más jugadores.';
  }

  @override
  String gmCouldNotStart(String error) {
    return 'No se pudo iniciar: $error';
  }

  @override
  String get gmAccessCode => 'CÓDIGO DE ACCESO';

  @override
  String get gmPinCopied => 'PIN copiado';

  @override
  String get gmCopyPin => 'Copiar PIN';

  @override
  String get gmShareCodeHint =>
      'Comparte este código o QR para que se unan los participantes.';

  @override
  String gmEnrolledCount(String count) {
    return 'INSCRITOS ($count)';
  }

  @override
  String get gmNobodyJoinedYet =>
      'Aún no se ha unido nadie. Puedes iniciar aunque estés solo.';

  @override
  String gmMoreCount(String count) {
    return '+$count más';
  }

  @override
  String get gmGeneratingPdf => 'Generando PDF...';

  @override
  String get gmDownloadAccessPdf => 'Descargar PDF de acceso';

  @override
  String get gmDownloadCluePdf => 'Descargar QRs de pista (PDF)';

  @override
  String gmEnrolledLabel(String count) {
    return 'INSCRITOS: $count';
  }

  @override
  String get gmStayTunedHint =>
      'Manténte atento, la partida está por comenzar.';

  @override
  String get gmStarting => 'INICIANDO...';

  @override
  String get gmStartCompetition => 'INICIAR COMPETENCIA';

  @override
  String get gmDevSkipWait => 'DEV: Saltar Espera';

  @override
  String get gmBuyAllDev => 'Comprar Todo (DEV)';

  @override
  String get admMaxCluesInvalid => 'Máximo de pistas inválido (mínimo 1)';

  @override
  String get admSelectAtLeastOneMinigame =>
      'Selecciona al menos un minijuego para las competencias privadas';

  @override
  String admErrorWithMessage(String message) {
    return 'Error: $message';
  }

  @override
  String get admExchangeRateHint => 'Ej: 56.50';

  @override
  String get admPerOneUsd => 'por 1 USD';

  @override
  String get admGatewayFeeHint => 'Ej: 3.0';

  @override
  String get admBankCodeHint => 'Ej: 0134';

  @override
  String get admIdCardHint => 'Ej: 12345678';

  @override
  String get admPhoneHint => 'Ej: 04121234567';

  @override
  String get admPrivateMinigamesDesc =>
      'Define qué minijuegos estarán disponibles para los usuarios que creen competencias privadas. Los no seleccionados aparecerán bloqueados (🔒).';

  @override
  String get admMaxCluesLabel => 'Máximo de pistas por competencia';

  @override
  String get admMinimumOne => 'Mínimo 1';

  @override
  String get admAvailableMinigames => 'Minijuegos disponibles';

  @override
  String admSelectedCount(int count) {
    return '($count seleccionados)';
  }

  @override
  String admCloversAmount(String amount) {
    return 'Tréboles: $amount';
  }

  @override
  String get admNoOrders => 'No hay órdenes';

  @override
  String admNoOrdersWithStatus(String status) {
    return 'No hay órdenes con estado \"$status\"';
  }

  @override
  String admQrHintLabel(String hint) {
    return 'Pista: $hint';
  }

  @override
  String get admQrScanToAccess => 'Escanea este código para acceder';

  @override
  String get admPrintButton => 'IMPRIMIR';

  @override
  String get admSaveButton => 'GUARDAR';

  @override
  String get admDoneButton => 'LISTO';

  @override
  String get authxResend => 'REENVIAR';

  @override
  String authxErrorWithDetail(String detail) {
    return 'Error: $detail';
  }

  @override
  String get hubmyLoginButton => 'ENTRAR CON HUBMY';

  @override
  String get hubmyManagedEmail => 'Gestionado por Hubmy';

  @override
  String get hubmyDeletePrompt => 'Escribe ELIMINAR para confirmar:';

  @override
  String get hubmyDeleteConfirmError => 'Escribe ELIMINAR para confirmar';

  @override
  String get hubmyProfileCompletionDescription =>
      'Entraste con Hubmy. Para jugar y cobrar premios necesitamos completar tu perfil con estos datos.';

  @override
  String get hubmyIdDigitsRange => 'Debe tener entre 6 y 9 dígitos';

  @override
  String get hubmyConnectedBadge => 'Cuenta Hubmy conectada';

  @override
  String get hubmyProfileDocumentSection => 'Documento de identidad';

  @override
  String get hubmyProfilePhoneSection => 'Teléfono de contacto';

  @override
  String get phoneRequired => 'Ingresa tu número de teléfono';

  @override
  String phoneMinDigits(int count) {
    return 'Mínimo $count dígitos';
  }

  @override
  String get hubmyErrorUnavailable => 'El login con Hubmy no está disponible.';

  @override
  String get hubmyErrorInvalidResponse =>
      'Respuesta de Hubmy inválida. Intenta de nuevo.';

  @override
  String get hubmyErrorStateMismatch =>
      'La respuesta de Hubmy no corresponde a este intento de login. Intenta de nuevo.';

  @override
  String get hubmyErrorMissingSession => 'Hubmy no devolvió una sesión válida.';

  @override
  String get hubmyErrorAccessExpired =>
      'El acceso de Hubmy expiró o ya fue usado. Intenta de nuevo.';

  @override
  String get hubmyErrorSignInFailed => 'No se pudo iniciar sesión con Hubmy.';

  @override
  String get hubmyErrorNotBetaTester =>
      'MapHunter está en revisión en Hubmy y tu cuenta no está habilitada como beta tester.';

  @override
  String get hubmyErrorSessionInvalid =>
      'La sesión de Hubmy expiró o no es válida. Intenta de nuevo.';

  @override
  String get hubmyErrorEmailMissing =>
      'Tu cuenta de Hubmy no tiene un correo asociado.';

  @override
  String get hubmyErrorEmailNotVerified =>
      'Verifica tu correo en Hubmy para poder entrar a MapHunter.';

  @override
  String get hubmyErrorAccountLinkedElsewhere =>
      'Este correo ya está vinculado a otra cuenta de Hubmy.';

  @override
  String get hubmyErrorBanned =>
      'Tu cuenta ha sido suspendida permanentemente.';

  @override
  String hubmyErrorUnknown(String code) {
    return 'No se pudo iniciar sesión con Hubmy ($code). Intenta de nuevo.';
  }

  @override
  String svcNotEnoughCloversDetail(String available, String required) {
    return 'No tienes suficientes tréboles (tienes: $available, necesitas: $required)';
  }

  @override
  String get svcNoServerResponse => 'No se recibió respuesta del servidor';

  @override
  String get svcInvalidServerJson =>
      'Respuesta inválida del servidor: se esperaba JSON';

  @override
  String get svcMissingRefreshToken =>
      'La sesión no contiene un token de actualización válido';

  @override
  String get svcNoUserInfo => 'No se recibió información del usuario';

  @override
  String get svcNoValidSession => 'No se recibió una sesión válida';

  @override
  String get svcAccessDeniedInsufficientPermissions =>
      'Acceso denegado: permisos insuficientes.';

  @override
  String reasonWithNoLivesLeft(String reason) {
    return '$reason - Sin vidas.';
  }

  @override
  String get minigameLockedTitle => 'Minijuego bloqueado';

  @override
  String get minigameNotEnabledInPrivateCompetition =>
      'Este minijuego no está habilitado en esta competencia privada.';

  @override
  String get understoodSentenceCase => 'Entendido';
}
