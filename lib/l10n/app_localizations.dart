import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es')
  ];

  /// No description provided for @languageChanged.
  ///
  /// In es, this message translates to:
  /// **'Idioma cambiado a Español'**
  String get languageChanged;

  /// No description provided for @loginTitle.
  ///
  /// In es, this message translates to:
  /// **'INICIA TU AVENTURA'**
  String get loginTitle;

  /// No description provided for @emailLabel.
  ///
  /// In es, this message translates to:
  /// **'EMAIL'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In es, this message translates to:
  /// **'CONTRASEÑA'**
  String get passwordLabel;

  /// No description provided for @forgotPassword.
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get forgotPassword;

  /// No description provided for @loginButton.
  ///
  /// In es, this message translates to:
  /// **'INICIAR SESIÓN'**
  String get loginButton;

  /// No description provided for @level.
  ///
  /// In es, this message translates to:
  /// **'Nivel'**
  String get level;

  /// No description provided for @progress.
  ///
  /// In es, this message translates to:
  /// **'Progreso'**
  String get progress;

  /// No description provided for @raceStart.
  ///
  /// In es, this message translates to:
  /// **'¡La carrera comienza! 🏃💨'**
  String get raceStart;

  /// No description provided for @raceFinish.
  ///
  /// In es, this message translates to:
  /// **'¡META ALCANZADA! 🎉'**
  String get raceFinish;

  /// No description provided for @raceLeader.
  ///
  /// In es, this message translates to:
  /// **'¡Vas LÍDER! 🏆'**
  String get raceLeader;

  /// No description provided for @raceClose.
  ///
  /// In es, this message translates to:
  /// **'¡Te estás acercando!'**
  String get raceClose;

  /// No description provided for @raceProgress.
  ///
  /// In es, this message translates to:
  /// **'Pista {current} de {total}. ¡Sigue así! 🚀'**
  String raceProgress(Object current, Object total);

  /// No description provided for @objective.
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO'**
  String get objective;

  /// No description provided for @findLocation.
  ///
  /// In es, this message translates to:
  /// **'Encuentra la ubicación...'**
  String get findLocation;

  /// No description provided for @searchingGps.
  ///
  /// In es, this message translates to:
  /// **'Buscando señal GPS... Esto puede tardar unos segundos dependiendo de tu ubicación.'**
  String get searchingGps;

  /// No description provided for @scanNow.
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR AHORA'**
  String get scanNow;

  /// No description provided for @loadingPhrases.
  ///
  /// In es, this message translates to:
  /// **'Calibrando brújula...,Descifrando mapas antiguos...,Escondiendo tesoros...,Convocando a los espíritus...,Afilando espadas...'**
  String get loadingPhrases;

  /// No description provided for @treasureHunt.
  ///
  /// In es, this message translates to:
  /// **'Búsqueda del tesoro ☘️'**
  String get treasureHunt;

  /// No description provided for @emailHint.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu email'**
  String get emailHint;

  /// No description provided for @emailInvalid.
  ///
  /// In es, this message translates to:
  /// **'Email inválido'**
  String get emailInvalid;

  /// No description provided for @passwordHint.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu contraseña'**
  String get passwordHint;

  /// No description provided for @passwordTooShort.
  ///
  /// In es, this message translates to:
  /// **'Mínimo 6 caracteres'**
  String get passwordTooShort;

  /// No description provided for @tutorialWelcomeTitle.
  ///
  /// In es, this message translates to:
  /// **'¡BIENVENIDO AGENTE!'**
  String get tutorialWelcomeTitle;

  /// No description provided for @tutorialWelcomeDesc.
  ///
  /// In es, this message translates to:
  /// **'Estás dentro del Protocolo Asthoria. Tu objetivo: recolectar los Tréboles Dorados antes que tus rivales.'**
  String get tutorialWelcomeDesc;

  /// No description provided for @tutorialBaseTitle.
  ///
  /// In es, this message translates to:
  /// **'ESTA ES TU BASE'**
  String get tutorialBaseTitle;

  /// No description provided for @tutorialBaseDesc.
  ///
  /// In es, this message translates to:
  /// **'Aquí verás tu progreso, vidas y el acceso a todas las secciones del sistema: Pistas, Inventario y Ranking.'**
  String get tutorialBaseDesc;

  /// No description provided for @tutorialCluesTitle.
  ///
  /// In es, this message translates to:
  /// **'RUIDO EN EL MAPA'**
  String get tutorialCluesTitle;

  /// No description provided for @tutorialCluesDesc.
  ///
  /// In es, this message translates to:
  /// **'Cada punto el mapa es una pista. Algunas son online (hackeo directo) y otras físicas (debes buscar el QR real).'**
  String get tutorialCluesDesc;

  /// No description provided for @tutorialRaceTitle.
  ///
  /// In es, this message translates to:
  /// **'LA CARRERA'**
  String get tutorialRaceTitle;

  /// No description provided for @tutorialRaceDesc.
  ///
  /// In es, this message translates to:
  /// **'Observa la pista superior: muestra en tiempo real tu posición respecto a los demás jugadores. ¡No te dejes alcanzar!'**
  String get tutorialRaceDesc;

  /// No description provided for @tutorialShopTitle.
  ///
  /// In es, this message translates to:
  /// **'MERCADO DE PODERES'**
  String get tutorialShopTitle;

  /// No description provided for @tutorialShopDesc.
  ///
  /// In es, this message translates to:
  /// **'Usa tus monedas para comprar ventajas tácticas. Los Escudos bloquean ataques y los Sabotajes frenan a otros.'**
  String get tutorialShopDesc;

  /// No description provided for @tutorialArsenalTitle.
  ///
  /// In es, this message translates to:
  /// **'TU ARSENAL'**
  String get tutorialArsenalTitle;

  /// No description provided for @tutorialArsenalDesc.
  ///
  /// In es, this message translates to:
  /// **'Desde aquí puedes activar tus poderes. Toca un ítem para usarlo en el momento justo del juego.'**
  String get tutorialArsenalDesc;

  /// No description provided for @tutorialHackTitle.
  ///
  /// In es, this message translates to:
  /// **'SISTEMA DE HACKEO'**
  String get tutorialHackTitle;

  /// No description provided for @tutorialHackDesc.
  ///
  /// In es, this message translates to:
  /// **'Cada pista es una misión diferente. Resuélvelo rápido para obtener el Trébol Dorado de esta zona.'**
  String get tutorialHackDesc;

  /// No description provided for @tutorialDangerTitle.
  ///
  /// In es, this message translates to:
  /// **'ZONA DE PELIGRO'**
  String get tutorialDangerTitle;

  /// No description provided for @tutorialDangerDesc.
  ///
  /// In es, this message translates to:
  /// **'Si fallas o el tiempo se acaba, perderás una vida. Al llegar a 0 vidas, quedarás fuera de la pista temporalmente.'**
  String get tutorialDangerDesc;

  /// No description provided for @tutorialRankingTitle.
  ///
  /// In es, this message translates to:
  /// **'TABLA DE LÍDERES'**
  String get tutorialRankingTitle;

  /// No description provided for @tutorialRankingDesc.
  ///
  /// In es, this message translates to:
  /// **'Aquí verás quién domina la ciudad. El XP acumulado determina tu nivel y prestigio como Agente.'**
  String get tutorialRankingDesc;

  /// No description provided for @tutorialScenariosTitle.
  ///
  /// In es, this message translates to:
  /// **'PANTALLA DE ESCENARIOS'**
  String get tutorialScenariosTitle;

  /// No description provided for @tutorialScenariosDesc.
  ///
  /// In es, this message translates to:
  /// **'Aquí aparecen todos los eventos disponibles. Selecciona uno para entrar a la carrera.'**
  String get tutorialScenariosDesc;

  /// No description provided for @tutorialEventStatusTitle.
  ///
  /// In es, this message translates to:
  /// **'ESTADO DEL EVENTO'**
  String get tutorialEventStatusTitle;

  /// No description provided for @tutorialEventStatusDesc.
  ///
  /// In es, this message translates to:
  /// **'Los eventos pueden estar ACTIVOS (puedes jugar ya), PENDIENTES (aún no comienzan) o COMPLETADOS (ya finalizaron).'**
  String get tutorialEventStatusDesc;

  /// No description provided for @tutorialGeoTitle.
  ///
  /// In es, this message translates to:
  /// **'GEOLOCALIZACIÓN'**
  String get tutorialGeoTitle;

  /// No description provided for @tutorialGeoDesc.
  ///
  /// In es, this message translates to:
  /// **'Algunos eventos requieren que estés cerca del lugar físico para poder entrar. Si aparece \'Fuera de Rango\', acércate al punto de inicio.'**
  String get tutorialGeoDesc;

  /// No description provided for @tutorialFrozenTitle.
  ///
  /// In es, this message translates to:
  /// **'CONGELADO/DESCONGELADO'**
  String get tutorialFrozenTitle;

  /// No description provided for @tutorialFrozenDesc.
  ///
  /// In es, this message translates to:
  /// **'Si un evento aparece congelado (con icono de candado), significa que aún no cumples los requisitos para entrar (puede ser por distancia, cupo lleno, o que aún no inicia).'**
  String get tutorialFrozenDesc;

  /// No description provided for @tutorialModeTitle.
  ///
  /// In es, this message translates to:
  /// **'SELECCIÓN DE MODO'**
  String get tutorialModeTitle;

  /// No description provided for @tutorialModeDesc.
  ///
  /// In es, this message translates to:
  /// **'MapHunter tiene dos modos de juego: PRESENCIAL (debes estar en el lugar físico) y ONLINE (juega desde cualquier parte).'**
  String get tutorialModeDesc;

  /// No description provided for @tutorialPresentialTitle.
  ///
  /// In es, this message translates to:
  /// **'MODO PRESENCIAL'**
  String get tutorialPresentialTitle;

  /// No description provided for @tutorialPresentialDesc.
  ///
  /// In es, this message translates to:
  /// **'Este modo requiere que estés físicamente en los lugares de las pistas. Usa tu GPS para navegar y encontrar los códigos QR reales.'**
  String get tutorialPresentialDesc;

  /// No description provided for @tutorialOnlineTitle.
  ///
  /// In es, this message translates to:
  /// **'MODO ONLINE'**
  String get tutorialOnlineTitle;

  /// No description provided for @tutorialOnlineDesc.
  ///
  /// In es, this message translates to:
  /// **'Juega desde tu casa. Todas las misiones son digitales y no requieren moverte. Perfecto para practicar o competir a distancia.'**
  String get tutorialOnlineDesc;

  /// No description provided for @tutorialHotColdTitle.
  ///
  /// In es, this message translates to:
  /// **'SISTEMA FRÍO/CALIENTE'**
  String get tutorialHotColdTitle;

  /// No description provided for @tutorialHotColdDesc.
  ///
  /// In es, this message translates to:
  /// **'En modo presencial, tu pantalla te dirá qué tan cerca estás del código QR. Sigue las indicaciones de temperatura para encontrarlo.'**
  String get tutorialHotColdDesc;

  /// No description provided for @tutorialNavigationTitle.
  ///
  /// In es, this message translates to:
  /// **'NAVEGANDO AL OBJETIVO'**
  String get tutorialNavigationTitle;

  /// No description provided for @tutorialNavigationDesc.
  ///
  /// In es, this message translates to:
  /// **'CONGELADO significa muy lejos (500m+), FRÍO (200m+), TIBIO (50m+), CALIENTE (10m+). Cuando veas \'¡AQUÍ ESTÁ!\' significa que llegaste.'**
  String get tutorialNavigationDesc;

  /// No description provided for @tutorialInZoneTitle.
  ///
  /// In es, this message translates to:
  /// **'EN LA ZONA'**
  String get tutorialInZoneTitle;

  /// No description provided for @tutorialInZoneDesc.
  ///
  /// In es, this message translates to:
  /// **'Cuando estés a menos de 20 metros, aparecerá el botón \'ESCANEAR AHORA\'. Busca el código QR físico y escanéalo para desbloquear el evento.'**
  String get tutorialInZoneDesc;

  /// No description provided for @tutorialClueScannerTitle.
  ///
  /// In es, this message translates to:
  /// **'ESCANEANDO PISTAS'**
  String get tutorialClueScannerTitle;

  /// No description provided for @tutorialClueScannerDesc.
  ///
  /// In es, this message translates to:
  /// **'Ya estás en el juego. Cada punto del mapa es una pista que debes completar. Navega hacia ella usando el sistema frío/caliente.'**
  String get tutorialClueScannerDesc;

  /// No description provided for @tutorialLlegasteTitle.
  ///
  /// In es, this message translates to:
  /// **'LLEGASTE A LA ZONA'**
  String get tutorialLlegasteTitle;

  /// No description provided for @tutorialLlegasteDesc.
  ///
  /// In es, this message translates to:
  /// **'Cuando estés cerca (menos de 35m), aparecerá el botón \'ESCANEAR CÓDIGO\'. Busca el QR físico y escanéalo para desbloquear el misión.'**
  String get tutorialLlegasteDesc;

  /// No description provided for @tutorialChallengeTitle.
  ///
  /// In es, this message translates to:
  /// **'COMPLETA EL DESAFÍO'**
  String get tutorialChallengeTitle;

  /// No description provided for @tutorialChallengeDesc.
  ///
  /// In es, this message translates to:
  /// **'Después de escanear, resolverás una misión. ¡Si la completas, ganas el Trébol Dorado de esa pista! ¡Cuidado con tus vidas!'**
  String get tutorialChallengeDesc;

  /// No description provided for @tutorialSpectatorTitle.
  ///
  /// In es, this message translates to:
  /// **'ESTÁS OBSERVANDO'**
  String get tutorialSpectatorTitle;

  /// No description provided for @tutorialSpectatorDesc.
  ///
  /// In es, this message translates to:
  /// **'En el modo espectador puedes seguir la carrera de otros jugadores en tiempo real. ¡Elige a tu favorito!'**
  String get tutorialSpectatorDesc;

  /// No description provided for @tutorialBettingTitle.
  ///
  /// In es, this message translates to:
  /// **'POTE DE APUESTAS'**
  String get tutorialBettingTitle;

  /// No description provided for @tutorialBettingDesc.
  ///
  /// In es, this message translates to:
  /// **'Puedes apostar tréboles a tu jugador favorito. Si él gana, tú también ganas. ¡Mira cómo sube el premio total!'**
  String get tutorialBettingDesc;

  /// No description provided for @tutorialSabotageTitle.
  ///
  /// In es, this message translates to:
  /// **'SABOTAJE TÁCTICO'**
  String get tutorialSabotageTitle;

  /// No description provided for @tutorialSabotageDesc.
  ///
  /// In es, this message translates to:
  /// **'Desde la tienda de espectador puedes comprar poderes para frenar a los jugadores que no quieres que ganen. ¡Tú controlas el caos!'**
  String get tutorialSabotageDesc;

  /// No description provided for @tutorialPodioTitle.
  ///
  /// In es, this message translates to:
  /// **'EL PODIO'**
  String get tutorialPodioTitle;

  /// No description provided for @tutorialPodioDesc.
  ///
  /// In es, this message translates to:
  /// **'Sigue el ranking en tiempo real. Los tres primeros lugares recibirán los mayores premios del evento.'**
  String get tutorialPodioDesc;

  /// No description provided for @minigameSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Misión completada!'**
  String get minigameSuccess;

  /// No description provided for @minijuego.
  ///
  /// In es, this message translates to:
  /// **'MISIÓN'**
  String get minijuego;

  /// No description provided for @minigameFailure.
  ///
  /// In es, this message translates to:
  /// **'¡FALLASTE!'**
  String get minigameFailure;

  /// No description provided for @minigameTimeUp.
  ///
  /// In es, this message translates to:
  /// **'¡Se acabó el tiempo!'**
  String get minigameTimeUp;

  /// No description provided for @minigameNoLives.
  ///
  /// In es, this message translates to:
  /// **'Te has quedado sin vidas. No puedes continuar.'**
  String get minigameNoLives;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'REINTENTAR'**
  String get retry;

  /// No description provided for @exit.
  ///
  /// In es, this message translates to:
  /// **'SALIR'**
  String get exit;

  /// No description provided for @shop.
  ///
  /// In es, this message translates to:
  /// **'TIENDA'**
  String get shop;

  /// No description provided for @back.
  ///
  /// In es, this message translates to:
  /// **'ATRÁS'**
  String get back;

  /// No description provided for @next.
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE'**
  String get next;

  /// No description provided for @readyToPlay.
  ///
  /// In es, this message translates to:
  /// **'¡LISTO PARA JUGAR!'**
  String get readyToPlay;

  /// No description provided for @skipTutorial.
  ///
  /// In es, this message translates to:
  /// **'OMITIR TUTORIAL'**
  String get skipTutorial;

  /// No description provided for @identityConfirmed.
  ///
  /// In es, this message translates to:
  /// **'IDENTIDAD CONFIRMADA'**
  String get identityConfirmed;

  /// No description provided for @pistas.
  ///
  /// In es, this message translates to:
  /// **'PISTAS'**
  String get pistas;

  /// No description provided for @items.
  ///
  /// In es, this message translates to:
  /// **'ITEMS'**
  String get items;

  /// No description provided for @rank.
  ///
  /// In es, this message translates to:
  /// **'RANK'**
  String get rank;

  /// No description provided for @racePosition.
  ///
  /// In es, this message translates to:
  /// **'POSICIÓN EN CARRERA'**
  String get racePosition;

  /// No description provided for @active.
  ///
  /// In es, this message translates to:
  /// **'ACTIVO'**
  String get active;

  /// No description provided for @pending.
  ///
  /// In es, this message translates to:
  /// **'PENDIENTE'**
  String get pending;

  /// No description provided for @completed.
  ///
  /// In es, this message translates to:
  /// **'Completada'**
  String get completed;

  /// No description provided for @congelado.
  ///
  /// In es, this message translates to:
  /// **'CONGELADO'**
  String get congelado;

  /// No description provided for @frio.
  ///
  /// In es, this message translates to:
  /// **'FRÍO'**
  String get frio;

  /// No description provided for @tibio.
  ///
  /// In es, this message translates to:
  /// **'TIBIO'**
  String get tibio;

  /// No description provided for @caliente.
  ///
  /// In es, this message translates to:
  /// **'CALIENTE'**
  String get caliente;

  /// No description provided for @aquiEsta.
  ///
  /// In es, this message translates to:
  /// **'¡AQUÍ ESTÁ!'**
  String get aquiEsta;

  /// No description provided for @presencial.
  ///
  /// In es, this message translates to:
  /// **'PRESENCIAL'**
  String get presencial;

  /// No description provided for @online.
  ///
  /// In es, this message translates to:
  /// **'ONLINE'**
  String get online;

  /// No description provided for @actual.
  ///
  /// In es, this message translates to:
  /// **'ACTUAL'**
  String get actual;

  /// No description provided for @escanearAhora.
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR AHORA'**
  String get escanearAhora;

  /// No description provided for @escanearCodigo.
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR CÓDIGO'**
  String get escanearCodigo;

  /// No description provided for @vigilanciaActiva.
  ///
  /// In es, this message translates to:
  /// **'VIGILANCIA ACTIVA'**
  String get vigilanciaActiva;

  /// No description provided for @poteTotal.
  ///
  /// In es, this message translates to:
  /// **'POTE TOTAL'**
  String get poteTotal;

  /// No description provided for @apostarAhora.
  ///
  /// In es, this message translates to:
  /// **'APOSTAR AHORA'**
  String get apostarAhora;

  /// No description provided for @congelar.
  ///
  /// In es, this message translates to:
  /// **'CONGELAR'**
  String get congelar;

  /// No description provided for @difuminar.
  ///
  /// In es, this message translates to:
  /// **'DIFUMINAR'**
  String get difuminar;

  /// No description provided for @saboteaRivales.
  ///
  /// In es, this message translates to:
  /// **'SABOTEA A LOS RIVALES'**
  String get saboteaRivales;

  /// No description provided for @oneLifeRemaining.
  ///
  /// In es, this message translates to:
  /// **'1 VIDA RESTANTE'**
  String get oneLifeRemaining;

  /// No description provided for @playerID.
  ///
  /// In es, this message translates to:
  /// **'ID DE JUGADOR'**
  String get playerID;

  /// No description provided for @whatDoYouWantToDo.
  ///
  /// In es, this message translates to:
  /// **'¿Qué deseas hacer?'**
  String get whatDoYouWantToDo;

  /// No description provided for @changeMode.
  ///
  /// In es, this message translates to:
  /// **'CAMBIAR MODO'**
  String get changeMode;

  /// No description provided for @logout.
  ///
  /// In es, this message translates to:
  /// **'CERRAR SESIÓN'**
  String get logout;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @experienceXP.
  ///
  /// In es, this message translates to:
  /// **'EXPERIENCIA (XP)'**
  String get experienceXP;

  /// No description provided for @totalXP.
  ///
  /// In es, this message translates to:
  /// **'XP Total'**
  String get totalXP;

  /// No description provided for @clovers.
  ///
  /// In es, this message translates to:
  /// **'Tréboles'**
  String get clovers;

  /// No description provided for @won.
  ///
  /// In es, this message translates to:
  /// **'Ganados'**
  String get won;

  /// No description provided for @visualization.
  ///
  /// In es, this message translates to:
  /// **'VISUALIZACIÓN'**
  String get visualization;

  /// No description provided for @autoTheme.
  ///
  /// In es, this message translates to:
  /// **'Tema Automático'**
  String get autoTheme;

  /// No description provided for @autoThemeDesc.
  ///
  /// In es, this message translates to:
  /// **'Cambia según la hora del día'**
  String get autoThemeDesc;

  /// No description provided for @darkMode.
  ///
  /// In es, this message translates to:
  /// **'Modo Oscuro'**
  String get darkMode;

  /// No description provided for @activated.
  ///
  /// In es, this message translates to:
  /// **'Activado'**
  String get activated;

  /// No description provided for @disabled.
  ///
  /// In es, this message translates to:
  /// **'Desactivado'**
  String get disabled;

  /// No description provided for @profileManagement.
  ///
  /// In es, this message translates to:
  /// **'GESTIÓN DE PERFIL'**
  String get profileManagement;

  /// No description provided for @changeAvatar.
  ///
  /// In es, this message translates to:
  /// **'Cambiar Personaje / Avatar'**
  String get changeAvatar;

  /// No description provided for @editInfo.
  ///
  /// In es, this message translates to:
  /// **'Editar Información'**
  String get editInfo;

  /// No description provided for @adminPanel.
  ///
  /// In es, this message translates to:
  /// **'Panel de Administración'**
  String get adminPanel;

  /// No description provided for @supportAndAccount.
  ///
  /// In es, this message translates to:
  /// **'SOPORTE Y CUENTA'**
  String get supportAndAccount;

  /// No description provided for @supportCenter.
  ///
  /// In es, this message translates to:
  /// **'Centro de Soporte'**
  String get supportCenter;

  /// No description provided for @supportCenterDesc.
  ///
  /// In es, this message translates to:
  /// **'Para dudas técnicas o problemas con tu cuenta, contacta a nuestro equipo de soporte.'**
  String get supportCenterDesc;

  /// No description provided for @deleteAccount.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Cuenta Permanentemente'**
  String get deleteAccount;

  /// No description provided for @language.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// No description provided for @dontHaveAccount.
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta? '**
  String get dontHaveAccount;

  /// No description provided for @register.
  ///
  /// In es, this message translates to:
  /// **'Regístrate'**
  String get register;

  /// No description provided for @selectYourMode.
  ///
  /// In es, this message translates to:
  /// **'SELECCIONA TU MODO'**
  String get selectYourMode;

  /// No description provided for @howDoYouWantToParticipate.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo deseas participar hoy?'**
  String get howDoYouWantToParticipate;

  /// No description provided for @presentialMode.
  ///
  /// In es, this message translates to:
  /// **'MODO PRESENCIAL'**
  String get presentialMode;

  /// No description provided for @presentialModeDesc.
  ///
  /// In es, this message translates to:
  /// **'Vive la aventura en el mundo real. Requiere GPS y escanear códigos QR en ubicaciones físicas.'**
  String get presentialModeDesc;

  /// No description provided for @onlineMode.
  ///
  /// In es, this message translates to:
  /// **'MODO ONLINE'**
  String get onlineMode;

  /// No description provided for @onlineModeDesc.
  ///
  /// In es, this message translates to:
  /// **'Participa desde cualquier lugar. Acceso mediante código PIN y multijuegos digitales.'**
  String get onlineModeDesc;

  /// No description provided for @localMode.
  ///
  /// In es, this message translates to:
  /// **'MODO LOCAL'**
  String get localMode;

  /// No description provided for @localModeDesc.
  ///
  /// In es, this message translates to:
  /// **'Juega en casa con amigos. Próximamente.'**
  String get localModeDesc;

  /// No description provided for @comingSoon.
  ///
  /// In es, this message translates to:
  /// **'Próximamente'**
  String get comingSoon;

  /// No description provided for @featureComingSoon.
  ///
  /// In es, this message translates to:
  /// **'La sección \"{name}\" estará disponible muy pronto. ¡Mantente atento a las actualizaciones!'**
  String featureComingSoon(String name);

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿CERRAR SESIÓN?'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutConfirmDesc.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas salir? Tendrás que iniciar sesión de nuevo para jugar.'**
  String get logoutConfirmDesc;

  /// No description provided for @logoutOptionsDesc.
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiar de modo de juego o cerrar tu sesión.'**
  String get logoutOptionsDesc;

  /// No description provided for @confirmExit.
  ///
  /// In es, this message translates to:
  /// **'SALIR'**
  String get confirmExit;

  /// No description provided for @chooseYourAdventure.
  ///
  /// In es, this message translates to:
  /// **'ELIGE TU AVENTURA'**
  String get chooseYourAdventure;

  /// No description provided for @treasureHuntDesc.
  ///
  /// In es, this message translates to:
  /// **'¡Embárcate en una emocionante búsqueda del tesoro resolviendo pistas intrigantes para descubrir el gran premio oculto!'**
  String get treasureHuntDesc;

  /// No description provided for @all.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get all;

  /// No description provided for @inProgress.
  ///
  /// In es, this message translates to:
  /// **'En curso'**
  String get inProgress;

  /// No description provided for @upcoming.
  ///
  /// In es, this message translates to:
  /// **'Próximos'**
  String get upcoming;

  /// No description provided for @finished.
  ///
  /// In es, this message translates to:
  /// **'Finalizados'**
  String get finished;

  /// No description provided for @noCompetitionsAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay competencias disponibles'**
  String get noCompetitionsAvailable;

  /// No description provided for @gameModes.
  ///
  /// In es, this message translates to:
  /// **'Modos'**
  String get gameModes;

  /// No description provided for @scenarios.
  ///
  /// In es, this message translates to:
  /// **'Escenarios'**
  String get scenarios;

  /// No description provided for @wallet.
  ///
  /// In es, this message translates to:
  /// **'Wallet'**
  String get wallet;

  /// No description provided for @aboutUs.
  ///
  /// In es, this message translates to:
  /// **'Conócenos'**
  String get aboutUs;

  /// No description provided for @terms.
  ///
  /// In es, this message translates to:
  /// **'Términos'**
  String get terms;

  /// No description provided for @support.
  ///
  /// In es, this message translates to:
  /// **'Soporte'**
  String get support;

  /// No description provided for @knowUsTitle.
  ///
  /// In es, this message translates to:
  /// **'Conócenos'**
  String get knowUsTitle;

  /// No description provided for @knowUsDesc.
  ///
  /// In es, this message translates to:
  /// **'MapHunter es una experiencia de búsqueda del tesoro con realidad aumentada. ¡Explora, resuelve pistas y compite por premios increíbles!'**
  String get knowUsDesc;

  /// No description provided for @totalXPLabel.
  ///
  /// In es, this message translates to:
  /// **'XP Total'**
  String get totalXPLabel;

  /// No description provided for @cloversLabel.
  ///
  /// In es, this message translates to:
  /// **'Tréboles'**
  String get cloversLabel;

  /// No description provided for @wonEventsLabel.
  ///
  /// In es, this message translates to:
  /// **'Ganados'**
  String get wonEventsLabel;

  /// No description provided for @rankNovice.
  ///
  /// In es, this message translates to:
  /// **'Novato'**
  String get rankNovice;

  /// No description provided for @rankSpeedrunner.
  ///
  /// In es, this message translates to:
  /// **'Velocista'**
  String get rankSpeedrunner;

  /// No description provided for @rankWarrior.
  ///
  /// In es, this message translates to:
  /// **'Guerrero'**
  String get rankWarrior;

  /// No description provided for @rankStrategist.
  ///
  /// In es, this message translates to:
  /// **'Estratega'**
  String get rankStrategist;

  /// No description provided for @rankBalanced.
  ///
  /// In es, this message translates to:
  /// **'Equilibrado'**
  String get rankBalanced;

  /// No description provided for @inventory.
  ///
  /// In es, this message translates to:
  /// **'Inventario'**
  String get inventory;

  /// No description provided for @liveFeed.
  ///
  /// In es, this message translates to:
  /// **'En Vivo'**
  String get liveFeed;

  /// No description provided for @sabotage.
  ///
  /// In es, this message translates to:
  /// **'Sabotajes'**
  String get sabotage;

  /// No description provided for @profile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get profile;

  /// No description provided for @local.
  ///
  /// In es, this message translates to:
  /// **'Local'**
  String get local;

  /// No description provided for @exitEvent.
  ///
  /// In es, this message translates to:
  /// **'Salir del Evento'**
  String get exitEvent;

  /// No description provided for @exitEventDesc.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas salir del evento actual? Tu progreso se guardará, pero dejarás la carrera momentáneamente.'**
  String get exitEventDesc;

  /// No description provided for @understood.
  ///
  /// In es, this message translates to:
  /// **'ENTENDIDO'**
  String get understood;

  /// No description provided for @helpCenter.
  ///
  /// In es, this message translates to:
  /// **'Centro de Ayuda'**
  String get helpCenter;

  /// No description provided for @needHelp.
  ///
  /// In es, this message translates to:
  /// **'¿Necesitas ayuda con el protocolo Asthoria?'**
  String get needHelp;

  /// No description provided for @contactSupport.
  ///
  /// In es, this message translates to:
  /// **'Contactar Soporte Técnico'**
  String get contactSupport;

  /// No description provided for @termsAndConditions.
  ///
  /// In es, this message translates to:
  /// **'términos y condiciones de uso.'**
  String get termsAndConditions;

  /// No description provided for @contactingSystem.
  ///
  /// In es, this message translates to:
  /// **'Contactando con el sistema central...'**
  String get contactingSystem;

  /// No description provided for @saveChanges.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR CAMBIOS'**
  String get saveChanges;

  /// No description provided for @profileUpdated.
  ///
  /// In es, this message translates to:
  /// **'Perfil actualizado correctamente'**
  String get profileUpdated;

  /// No description provided for @emailChangeTitle.
  ///
  /// In es, this message translates to:
  /// **'Cambio de Email'**
  String get emailChangeTitle;

  /// No description provided for @emailChangeDesc.
  ///
  /// In es, this message translates to:
  /// **'Al cambiar tu correo, se enviará un email de verificación. No podrás participar en eventos hasta que lo verifiques.\\n\\n¿Deseas continuar?'**
  String get emailChangeDesc;

  /// No description provided for @yesChange.
  ///
  /// In es, this message translates to:
  /// **'SÍ, CAMBIAR'**
  String get yesChange;

  /// No description provided for @emailVerificationSent.
  ///
  /// In es, this message translates to:
  /// **'Se envió un email de verificación a tu nuevo correo. Verifícalo para continuar jugando.'**
  String get emailVerificationSent;

  /// No description provided for @enterPassword.
  ///
  /// In es, this message translates to:
  /// **'Debes ingresar tu contraseña'**
  String get enterPassword;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get delete;

  /// No description provided for @temporaryStamps.
  ///
  /// In es, this message translates to:
  /// **'SELLOS TEMPORALES'**
  String get temporaryStamps;

  /// No description provided for @collectStampsHint.
  ///
  /// In es, this message translates to:
  /// **'Inicia una visión para recolectar sellos'**
  String get collectStampsHint;

  /// No description provided for @editProfile.
  ///
  /// In es, this message translates to:
  /// **'EDITAR PERFIL'**
  String get editProfile;

  /// No description provided for @fullName.
  ///
  /// In es, this message translates to:
  /// **'NOMBRE COMPLETO'**
  String get fullName;

  /// No description provided for @enterName.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu nombre'**
  String get enterName;

  /// No description provided for @bannedWordsError.
  ///
  /// In es, this message translates to:
  /// **'El nombre contiene palabras no permitidas'**
  String get bannedWordsError;

  /// No description provided for @invalidEmailFormat.
  ///
  /// In es, this message translates to:
  /// **'Formato de email inválido'**
  String get invalidEmailFormat;

  /// No description provided for @enterEmail.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu email'**
  String get enterEmail;

  /// No description provided for @errorTitle.
  ///
  /// In es, this message translates to:
  /// **'Error'**
  String get errorTitle;

  /// No description provided for @errorDesc.
  ///
  /// In es, this message translates to:
  /// **'Hemos detectado una anomalía en el sistema. Estamos trabajando para restaurar la conexión.'**
  String get errorDesc;

  /// No description provided for @completedClue.
  ///
  /// In es, this message translates to:
  /// **'Pista Completada'**
  String get completedClue;

  /// No description provided for @clueAlreadyCompleted.
  ///
  /// In es, this message translates to:
  /// **'¡Ya completaste este desafío!'**
  String get clueAlreadyCompleted;

  /// No description provided for @missionCompleted.
  ///
  /// In es, this message translates to:
  /// **'¡MISIÓN COMPLETADA!'**
  String get missionCompleted;

  /// No description provided for @clueLoadError.
  ///
  /// In es, this message translates to:
  /// **'Error al cargar pistas'**
  String get clueLoadError;

  /// No description provided for @noCluesAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay pistas disponibles'**
  String get noCluesAvailable;

  /// No description provided for @completePreviousClueFirst.
  ///
  /// In es, this message translates to:
  /// **'Debes completar la pista anterior primero.'**
  String get completePreviousClueFirst;

  /// No description provided for @unlock.
  ///
  /// In es, this message translates to:
  /// **'DESBLOQUEAR'**
  String get unlock;

  /// No description provided for @scanQrToUnlockDesc.
  ///
  /// In es, this message translates to:
  /// **'Para acceder a esta misión, debes encontrar el código QR en la ubicación real.'**
  String get scanQrToUnlockDesc;

  /// No description provided for @scanQr.
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR QR'**
  String get scanQr;

  /// No description provided for @incorrectQrCode.
  ///
  /// In es, this message translates to:
  /// **'Código QR incorrecto para esta misión.'**
  String get incorrectQrCode;

  /// No description provided for @competitionFinished.
  ///
  /// In es, this message translates to:
  /// **'¡COMPETENCIA FINALIZADA!'**
  String get competitionFinished;

  /// No description provided for @podiumSyncWait.
  ///
  /// In es, this message translates to:
  /// **'La sincronización del podio puede tardar unos momentos. Sal y vuelve a entrar al evento para ver los resultados actualizados.'**
  String get podiumSyncWait;

  /// No description provided for @yourPosition.
  ///
  /// In es, this message translates to:
  /// **'TU POSICIÓN'**
  String get yourPosition;

  /// No description provided for @loadingYourPosition.
  ///
  /// In es, this message translates to:
  /// **'Cargando tu posición...'**
  String get loadingYourPosition;

  /// No description provided for @didNotParticipate.
  ///
  /// In es, this message translates to:
  /// **'No participaste en esta competencia.\nAquí tienes el podio final:'**
  String get didNotParticipate;

  /// No description provided for @racePodium.
  ///
  /// In es, this message translates to:
  /// **'PODIO DE LA CARRERA'**
  String get racePodium;

  /// No description provided for @podiumSyncError.
  ///
  /// In es, this message translates to:
  /// **'Fallo en la sincronización del podio. Sal y vuelve a entrar a la competencia para ver las posiciones respectivas.'**
  String get podiumSyncError;

  /// No description provided for @cluesCompleted.
  ///
  /// In es, this message translates to:
  /// **'{count} Pistas completadas'**
  String cluesCompleted(String count);

  /// No description provided for @backToStart.
  ///
  /// In es, this message translates to:
  /// **'VOLVER AL INICIO'**
  String get backToStart;

  /// No description provided for @syncingPodium.
  ///
  /// In es, this message translates to:
  /// **'Sincronizando resultados del podio...'**
  String get syncingPodium;

  /// No description provided for @betOutcomeLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar el resultado de apuestas.'**
  String get betOutcomeLoadError;

  /// No description provided for @calculatingBetOutcome.
  ///
  /// In es, this message translates to:
  /// **'Calculando resultado de apuestas...'**
  String get calculatingBetOutcome;

  /// No description provided for @wonTheBet.
  ///
  /// In es, this message translates to:
  /// **'Ganaste la apuesta'**
  String get wonTheBet;

  /// No description provided for @lostTheBet.
  ///
  /// In es, this message translates to:
  /// **'Perdiste la apuesta'**
  String get lostTheBet;

  /// No description provided for @pool.
  ///
  /// In es, this message translates to:
  /// **'Pote'**
  String get pool;

  /// No description provided for @winnersLabel.
  ///
  /// In es, this message translates to:
  /// **'Ganadores'**
  String get winnersLabel;

  /// No description provided for @payoutPerTicket.
  ///
  /// In es, this message translates to:
  /// **'Pago por ticket'**
  String get payoutPerTicket;

  /// No description provided for @runnerCommission.
  ///
  /// In es, this message translates to:
  /// **'Comisión ganador'**
  String get runnerCommission;

  /// No description provided for @yourWinnings.
  ///
  /// In es, this message translates to:
  /// **'Tu ganancia'**
  String get yourWinnings;

  /// No description provided for @champion.
  ///
  /// In es, this message translates to:
  /// **'¡Eres el Campeón!'**
  String get champion;

  /// No description provided for @podiumDeserved.
  ///
  /// In es, this message translates to:
  /// **'¡Podio Merecido!'**
  String get podiumDeserved;

  /// No description provided for @raceCompleted.
  ///
  /// In es, this message translates to:
  /// **'¡Carrera Completada!'**
  String get raceCompleted;

  /// No description provided for @exitCompetitionTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Salir de la competencia?'**
  String get exitCompetitionTitle;

  /// No description provided for @exitCompetitionDesc.
  ///
  /// In es, this message translates to:
  /// **'No se perderá tu progreso.'**
  String get exitCompetitionDesc;

  /// No description provided for @challengeCompleted.
  ///
  /// In es, this message translates to:
  /// **'¡DESAFÍO COMPLETADO!'**
  String get challengeCompleted;

  /// No description provided for @waitingForFinalResults.
  ///
  /// In es, this message translates to:
  /// **'Esperando resultados finales...'**
  String get waitingForFinalResults;

  /// No description provided for @rankLabel.
  ///
  /// In es, this message translates to:
  /// **'RANK'**
  String get rankLabel;

  /// No description provided for @liveLeaderboard.
  ///
  /// In es, this message translates to:
  /// **'TABLA DE POSICIONES EN VIVO'**
  String get liveLeaderboard;

  /// No description provided for @live.
  ///
  /// In es, this message translates to:
  /// **'EN VIVO'**
  String get live;

  /// No description provided for @liveActivity.
  ///
  /// In es, this message translates to:
  /// **'ACTIVIDAD EN VIVO'**
  String get liveActivity;

  /// No description provided for @updating.
  ///
  /// In es, this message translates to:
  /// **'Actualizando...'**
  String get updating;

  /// No description provided for @noRecentActivity.
  ///
  /// In es, this message translates to:
  /// **'Sin actividad reciente'**
  String get noRecentActivity;

  /// No description provided for @locked.
  ///
  /// In es, this message translates to:
  /// **'Bloqueada'**
  String get locked;

  /// No description provided for @resetEmailSent.
  ///
  /// In es, this message translates to:
  /// **'Transmisión enviada. Revisa tu correo.'**
  String get resetEmailSent;

  /// No description provided for @yourIdentity.
  ///
  /// In es, this message translates to:
  /// **'TU IDENTIDAD'**
  String get yourIdentity;

  /// No description provided for @identityTutorialDesc.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu cédula y teléfono correctamente. Estos datos son vitales para validar tu identidad en el gremio.'**
  String get identityTutorialDesc;

  /// No description provided for @accessData.
  ///
  /// In es, this message translates to:
  /// **'DATOS DE ACCESO'**
  String get accessData;

  /// No description provided for @accessDataTutorialDesc.
  ///
  /// In es, this message translates to:
  /// **'Tu correo y contraseña serán tus credenciales únicas para entrar al mundo de MapHunter. ¡No las compartas!'**
  String get accessDataTutorialDesc;

  /// No description provided for @guildTerms.
  ///
  /// In es, this message translates to:
  /// **'TÉRMINOS DEL GREMIO'**
  String get guildTerms;

  /// No description provided for @guildTermsTutorialDesc.
  ///
  /// In es, this message translates to:
  /// **'Lee con atención y acepta las reglas del juego para poder registrarte y comenzar tu aventura.'**
  String get guildTermsTutorialDesc;

  /// No description provided for @acceptTermsWarning.
  ///
  /// In es, this message translates to:
  /// **'Debes aceptar los términos y condiciones para continuar.'**
  String get acceptTermsWarning;

  /// No description provided for @registrationSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Registro exitoso!'**
  String get registrationSuccess;

  /// No description provided for @checkEmailToActivate.
  ///
  /// In es, this message translates to:
  /// **'Por favor, revisa tu correo para activar tu cuenta antes de iniciar sesión.'**
  String get checkEmailToActivate;

  /// No description provided for @existingData.
  ///
  /// In es, this message translates to:
  /// **'Datos Existentes'**
  String get existingData;

  /// No description provided for @existingDataDesc.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una cuenta registrada con este correo o teléfono. Por favor, intenta iniciar sesión o recupera tu contraseña.'**
  String get existingDataDesc;

  /// No description provided for @createAccount.
  ///
  /// In es, this message translates to:
  /// **'CREAR CUENTA'**
  String get createAccount;

  /// No description provided for @joinAdventure.
  ///
  /// In es, this message translates to:
  /// **'Únete a la aventura ☘️'**
  String get joinAdventure;

  /// No description provided for @idPassportLabel.
  ///
  /// In es, this message translates to:
  /// **'CÉDULA / PASAPORTE'**
  String get idPassportLabel;

  /// No description provided for @idHint.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu identificación'**
  String get idHint;

  /// No description provided for @idTooShort.
  ///
  /// In es, this message translates to:
  /// **'Mínimo 5 caracteres'**
  String get idTooShort;

  /// No description provided for @fullNameLabel.
  ///
  /// In es, this message translates to:
  /// **'NOMBRE COMPLETO'**
  String get fullNameLabel;

  /// No description provided for @fullNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu nombre'**
  String get fullNameHint;

  /// No description provided for @fullNameInvalid.
  ///
  /// In es, this message translates to:
  /// **'Ingresa Nombre y Apellido'**
  String get fullNameInvalid;

  /// No description provided for @nameBannedWords.
  ///
  /// In es, this message translates to:
  /// **'El nombre contiene palabras no permitidas'**
  String get nameBannedWords;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'CONFIRMAR CONTRASEÑA'**
  String get confirmPasswordLabel;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In es, this message translates to:
  /// **'Confirma tu contraseña'**
  String get confirmPasswordHint;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden'**
  String get passwordsDoNotMatch;

  /// No description provided for @iAcceptThe.
  ///
  /// In es, this message translates to:
  /// **'Acepto los '**
  String get iAcceptThe;

  /// No description provided for @explorerName.
  ///
  /// In es, this message translates to:
  /// **'EXPLORADOR'**
  String get explorerName;

  /// No description provided for @explorerDesc.
  ///
  /// In es, this message translates to:
  /// **'Experto en mapas y brújulas legendarias.'**
  String get explorerDesc;

  /// No description provided for @hackerName.
  ///
  /// In es, this message translates to:
  /// **'HACKER'**
  String get hackerName;

  /// No description provided for @hackerDesc.
  ///
  /// In es, this message translates to:
  /// **'Capaz de descifrar cualquier código de red.'**
  String get hackerDesc;

  /// No description provided for @warriorName.
  ///
  /// In es, this message translates to:
  /// **'CYBER GUERRERO'**
  String get warriorName;

  /// No description provided for @warriorDesc.
  ///
  /// In es, this message translates to:
  /// **'Fuerza bruta y reflejos aumentados.'**
  String get warriorDesc;

  /// No description provided for @specialistName.
  ///
  /// In es, this message translates to:
  /// **'ESPECIALISTA'**
  String get specialistName;

  /// No description provided for @specialistDesc.
  ///
  /// In es, this message translates to:
  /// **'Usa visión VR para ver lo invisible.'**
  String get specialistDesc;

  /// No description provided for @explorerFemaleName.
  ///
  /// In es, this message translates to:
  /// **'EXPLORADORA'**
  String get explorerFemaleName;

  /// No description provided for @explorerFemaleDesc.
  ///
  /// In es, this message translates to:
  /// **'Busca reliquias en lo desconocido.'**
  String get explorerFemaleDesc;

  /// No description provided for @hackerFemaleName.
  ///
  /// In es, this message translates to:
  /// **'CIBER-HACKER'**
  String get hackerFemaleName;

  /// No description provided for @hackerFemaleDesc.
  ///
  /// In es, this message translates to:
  /// **'Domina la red con elegancia letal.'**
  String get hackerFemaleDesc;

  /// No description provided for @warriorFemaleName.
  ///
  /// In es, this message translates to:
  /// **'ASESINA NEON'**
  String get warriorFemaleName;

  /// No description provided for @warriorFemaleDesc.
  ///
  /// In es, this message translates to:
  /// **'Silenciosa como una sombra eléctrica.'**
  String get warriorFemaleDesc;

  /// No description provided for @specialistFemaleName.
  ///
  /// In es, this message translates to:
  /// **'ESPECIALISTA'**
  String get specialistFemaleName;

  /// No description provided for @specialistFemaleDesc.
  ///
  /// In es, this message translates to:
  /// **'Tecnología de punta a su servicio.'**
  String get specialistFemaleDesc;

  /// No description provided for @chooseYourIdentity.
  ///
  /// In es, this message translates to:
  /// **'ELIGE TU IDENTIDAD'**
  String get chooseYourIdentity;

  /// No description provided for @confirmIdentity.
  ///
  /// In es, this message translates to:
  /// **'CONFIRMAR IDENTIDAD'**
  String get confirmIdentity;

  /// No description provided for @storyLine1.
  ///
  /// In es, this message translates to:
  /// **'Año 2084. El mundo digital y el físico se han fusionado.'**
  String get storyLine1;

  /// No description provided for @storyLine2.
  ///
  /// In es, this message translates to:
  /// **'Bajo las calles neón de la ciudad, se ocultan secretos de una era olvidada.'**
  String get storyLine2;

  /// No description provided for @storyLine3.
  ///
  /// In es, this message translates to:
  /// **'Tú, un Cazador de élite, has sido convocado para recuperar las Reliquias de Red.'**
  String get storyLine3;

  /// No description provided for @storyLine4.
  ///
  /// In es, this message translates to:
  /// **'El administrador ha aprobado tu incursión. Estás dentro.'**
  String get storyLine4;

  /// No description provided for @storyLine5.
  ///
  /// In es, this message translates to:
  /// **'Recuerda: El tiempo es dinero, y los rivales no perdonan.'**
  String get storyLine5;

  /// No description provided for @storyLine6.
  ///
  /// In es, this message translates to:
  /// **'¡Tu búsqueda comienza ahora!'**
  String get storyLine6;

  /// No description provided for @incomingMailContinue.
  ///
  /// In es, this message translates to:
  /// **'CORREO ENTRANTE... [CONTINUAR]'**
  String get incomingMailContinue;

  /// No description provided for @startMission.
  ///
  /// In es, this message translates to:
  /// **'INICIAR MISIÓN'**
  String get startMission;

  /// No description provided for @passwordUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Contraseña actualizada con éxito!'**
  String get passwordUpdatedSuccess;

  /// No description provided for @resetAccess.
  ///
  /// In es, this message translates to:
  /// **'RESTABLECER ACCESO'**
  String get resetAccess;

  /// No description provided for @enterNewSecurityKey.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu nueva clave de seguridad'**
  String get enterNewSecurityKey;

  /// No description provided for @newPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'NUEVA CONTRASEÑA'**
  String get newPasswordLabel;

  /// No description provided for @updatePasswordButton.
  ///
  /// In es, this message translates to:
  /// **'ACTUALIZAR CONTRASEÑA'**
  String get updatePasswordButton;

  /// No description provided for @cancelAndBackToLogin.
  ///
  /// In es, this message translates to:
  /// **'CANCELAR Y VOLVER AL LOGIN'**
  String get cancelAndBackToLogin;

  /// No description provided for @requiredField.
  ///
  /// In es, this message translates to:
  /// **'Este campo es obligatorio'**
  String get requiredField;

  /// No description provided for @verificationRequired.
  ///
  /// In es, this message translates to:
  /// **'VERIFICACIÓN REQUERIDA'**
  String get verificationRequired;

  /// No description provided for @verificationEmailDesc.
  ///
  /// In es, this message translates to:
  /// **'Debes verificar tu correo electrónico antes de participar en eventos. Revisa tu bandeja de entrada.'**
  String get verificationEmailDesc;

  /// No description provided for @editEmail.
  ///
  /// In es, this message translates to:
  /// **'EDITAR CORREO'**
  String get editEmail;

  /// No description provided for @iVerified.
  ///
  /// In es, this message translates to:
  /// **'YA VERIFIQUÉ'**
  String get iVerified;

  /// No description provided for @emailVerifiedSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Email verificado! Ya puedes participar.'**
  String get emailVerifiedSuccess;

  /// No description provided for @emailNotVerified.
  ///
  /// In es, this message translates to:
  /// **'Tu email aún no está verificado. Revisa tu bandeja.'**
  String get emailNotVerified;

  /// No description provided for @joinAsPlayer.
  ///
  /// In es, this message translates to:
  /// **'INSCRIBIRSE JUGADOR'**
  String get joinAsPlayer;

  /// No description provided for @playerMode.
  ///
  /// In es, this message translates to:
  /// **'MODO JUGADOR'**
  String get playerMode;

  /// No description provided for @spectatorMode.
  ///
  /// In es, this message translates to:
  /// **'MODO ESPECTADOR'**
  String get spectatorMode;

  /// No description provided for @warning.
  ///
  /// In es, this message translates to:
  /// **'¡ADVERTENCIA!'**
  String get warning;

  /// No description provided for @enterAsSpectator.
  ///
  /// In es, this message translates to:
  /// **'ENTRAR COMO ESPECTADOR'**
  String get enterAsSpectator;

  /// No description provided for @viewPodium.
  ///
  /// In es, this message translates to:
  /// **'VER PODIO'**
  String get viewPodium;

  /// No description provided for @enterEvent.
  ///
  /// In es, this message translates to:
  /// **'ENTRAR AL EVENTO'**
  String get enterEvent;

  /// No description provided for @registerFree.
  ///
  /// In es, this message translates to:
  /// **'INSCRIBETE (GRATIS)'**
  String get registerFree;

  /// No description provided for @registerWithFee.
  ///
  /// In es, this message translates to:
  /// **'INSCRIBETE'**
  String get registerWithFee;

  /// No description provided for @loot.
  ///
  /// In es, this message translates to:
  /// **'BOTÍN'**
  String get loot;

  /// No description provided for @bets.
  ///
  /// In es, this message translates to:
  /// **'APUESTAS'**
  String get bets;

  /// No description provided for @inProgressCaps.
  ///
  /// In es, this message translates to:
  /// **'EN CURSO'**
  String get inProgressCaps;

  /// No description provided for @waitingAdmin.
  ///
  /// In es, this message translates to:
  /// **'ESPERANDO AL ADMINISTRADOR'**
  String get waitingAdmin;

  /// No description provided for @maxPlayersLabel.
  ///
  /// In es, this message translates to:
  /// **'MÁX'**
  String get maxPlayersLabel;

  /// No description provided for @finishedCaps.
  ///
  /// In es, this message translates to:
  /// **'FINALIZADA'**
  String get finishedCaps;

  /// No description provided for @phoneNumberLabel.
  ///
  /// In es, this message translates to:
  /// **'NÚMERO DE TELÉFONO'**
  String get phoneNumberLabel;

  /// No description provided for @selectCountry.
  ///
  /// In es, this message translates to:
  /// **'SELECCIONA TU PAÍS'**
  String get selectCountry;

  /// No description provided for @searchCountry.
  ///
  /// In es, this message translates to:
  /// **'Buscar país o código...'**
  String get searchCountry;

  /// No description provided for @protocolVersion.
  ///
  /// In es, this message translates to:
  /// **'ASTHORIA PROTOCOL v1.0.5'**
  String get protocolVersion;

  /// No description provided for @by.
  ///
  /// In es, this message translates to:
  /// **'POR'**
  String get by;

  /// No description provided for @createAccountCaps.
  ///
  /// In es, this message translates to:
  /// **'CREAR CUENTA'**
  String get createAccountCaps;

  /// No description provided for @treasureHuntEmoji.
  ///
  /// In es, this message translates to:
  /// **'Búsqueda del tesoro ☘️'**
  String get treasureHuntEmoji;

  /// No description provided for @trainingMode.
  ///
  /// In es, this message translates to:
  /// **'MODO ENTRENAMIENTO'**
  String get trainingMode;

  /// No description provided for @playPractice.
  ///
  /// In es, this message translates to:
  /// **'JUGAR PRÁCTICA'**
  String get playPractice;

  /// No description provided for @missionTraining.
  ///
  /// In es, this message translates to:
  /// **'MISIÓN: ENTRENAMIENTO'**
  String get missionTraining;

  /// No description provided for @practiceArena.
  ///
  /// In es, this message translates to:
  /// **'Arena de Práctica'**
  String get practiceArena;

  /// No description provided for @currentStation.
  ///
  /// In es, this message translates to:
  /// **'ESTACIÓN ACTUAL'**
  String get currentStation;

  /// No description provided for @scanningStation.
  ///
  /// In es, this message translates to:
  /// **'ESCANEANDO ESTACIÓN...'**
  String get scanningStation;

  /// No description provided for @yourEquipment.
  ///
  /// In es, this message translates to:
  /// **'TU EQUIPO'**
  String get yourEquipment;

  /// No description provided for @selectTacticalModule.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un módulo táctico para activarlo.'**
  String get selectTacticalModule;

  /// No description provided for @digitalShield.
  ///
  /// In es, this message translates to:
  /// **'Escudo Digital'**
  String get digitalShield;

  /// No description provided for @blockNextSabotage.
  ///
  /// In es, this message translates to:
  /// **'Bloquea el próximo sabotaje de un oponente.'**
  String get blockNextSabotage;

  /// No description provided for @use.
  ///
  /// In es, this message translates to:
  /// **'USAR'**
  String get use;

  /// No description provided for @emptyInventory.
  ///
  /// In es, this message translates to:
  /// **'Inventario vacío'**
  String get emptyInventory;

  /// No description provided for @defenseModuleActivated.
  ///
  /// In es, this message translates to:
  /// **'¡Módulo de Defensa Activado!'**
  String get defenseModuleActivated;

  /// No description provided for @system.
  ///
  /// In es, this message translates to:
  /// **'SISTEMA'**
  String get system;

  /// No description provided for @continue_.
  ///
  /// In es, this message translates to:
  /// **'CONTINUAR'**
  String get continue_;

  /// No description provided for @playMinigame.
  ///
  /// In es, this message translates to:
  /// **'JUGAR MISIÓN'**
  String get playMinigame;

  /// No description provided for @viewRanking.
  ///
  /// In es, this message translates to:
  /// **'VER RANKING'**
  String get viewRanking;

  /// No description provided for @okLetsGo.
  ///
  /// In es, this message translates to:
  /// **'OK, VAMOS'**
  String get okLetsGo;

  /// No description provided for @finishAndPlay.
  ///
  /// In es, this message translates to:
  /// **'FINALIZAR Y JUGAR'**
  String get finishAndPlay;

  /// No description provided for @welcomeRecruit.
  ///
  /// In es, this message translates to:
  /// **'¡Bienvenido, Recluta! Esta es una simulación de un evento real. Tu objetivo es encontrar estaciones y ganar XP.'**
  String get welcomeRecruit;

  /// No description provided for @readRiddle.
  ///
  /// In es, this message translates to:
  /// **'Primero, lee el acertijo en la pestaña de \'Pistas\'. Te dirá dónde está el nodo de red oculto.'**
  String get readRiddle;

  /// No description provided for @reachedStation.
  ///
  /// In es, this message translates to:
  /// **'¡Has llegado a la estación! Simula el escaneo del código QR para desbloquear el misión.'**
  String get reachedStation;

  /// No description provided for @overcomeChallenge.
  ///
  /// In es, this message translates to:
  /// **'Supera este desafío para avanzar. Los bots están jugando al mismo tiempo, ¡no te demores!'**
  String get overcomeChallenge;

  /// No description provided for @excellentXP.
  ///
  /// In es, this message translates to:
  /// **'¡Excelente! Has ganado XP. Mira cómo has subido en el Ranking contra los otros bots.'**
  String get excellentXP;

  /// No description provided for @realGamePowers.
  ///
  /// In es, this message translates to:
  /// **'En el juego real, otros pueden atacarte. Te he dado un \'Escudo\' en tu inventario. Protégete.'**
  String get realGamePowers;

  /// No description provided for @readyForRealArena.
  ///
  /// In es, this message translates to:
  /// **'Estás listo para la arena real. Completa tu entrenamiento y domina la red.'**
  String get readyForRealArena;

  /// No description provided for @sabotageBlocked.
  ///
  /// In es, this message translates to:
  /// **'🛡️ ¡SABOTAJE BLOQUEADO! Tu escudo te protegió del ataque.'**
  String get sabotageBlocked;

  /// No description provided for @frozenBotAttack.
  ///
  /// In es, this message translates to:
  /// **'⚠️ ¡CONGELADO! No te protegiste a tiempo del ataque del bot.'**
  String get frozenBotAttack;

  /// No description provided for @accountBlocked.
  ///
  /// In es, this message translates to:
  /// **'Cuenta Bloqueada'**
  String get accountBlocked;

  /// No description provided for @accountBlockedDesc.
  ///
  /// In es, this message translates to:
  /// **'Su cuenta ha sido bloqueada por 5 minutos debido a actividad sospechosa. No podrás participar en misións durante este tiempo.'**
  String get accountBlockedDesc;

  /// No description provided for @removeBanAdmin.
  ///
  /// In es, this message translates to:
  /// **'REMOVER BAN (ADMIN)'**
  String get removeBanAdmin;

  /// No description provided for @serverError.
  ///
  /// In es, this message translates to:
  /// **'Error del Servidor'**
  String get serverError;

  /// No description provided for @couldNotStartMinigame.
  ///
  /// In es, this message translates to:
  /// **'No pudimos iniciar el misión. Código: {error}'**
  String couldNotStartMinigame(String error);

  /// No description provided for @accessDenied.
  ///
  /// In es, this message translates to:
  /// **'⛔ Acceso Denegado'**
  String get accessDenied;

  /// No description provided for @bannedFromCompetition.
  ///
  /// In es, this message translates to:
  /// **'Has sido baneado de esta competencia por un administrador.'**
  String get bannedFromCompetition;

  /// No description provided for @changeClue.
  ///
  /// In es, this message translates to:
  /// **'Cambiar Pista'**
  String get changeClue;

  /// No description provided for @surrenderTitle.
  ///
  /// In es, this message translates to:
  /// **'¿RENDIRSE?'**
  String get surrenderTitle;

  /// No description provided for @surrenderDesc.
  ///
  /// In es, this message translates to:
  /// **'¡Lástima! Si te rindes, NO podrás desbloquear la siguiente pista porque no resolviste este desafío.'**
  String get surrenderDesc;

  /// No description provided for @missionCanceled.
  ///
  /// In es, this message translates to:
  /// **'MISIÓN CANCELADA'**
  String get missionCanceled;

  /// No description provided for @lostLifeDesc.
  ///
  /// In es, this message translates to:
  /// **'Has perdido una vida (-1 ❤️). Reinténtalo cuando estés listo.'**
  String get lostLifeDesc;

  /// No description provided for @validatingResult.
  ///
  /// In es, this message translates to:
  /// **'Validando resultado...'**
  String get validatingResult;

  /// No description provided for @connectionError.
  ///
  /// In es, this message translates to:
  /// **'Error de conexion'**
  String get connectionError;

  /// No description provided for @couldNotValidateResult.
  ///
  /// In es, this message translates to:
  /// **'No se pudo validar el resultado. Debes reintentar el misión.'**
  String get couldNotValidateResult;

  /// No description provided for @suspiciousActivity.
  ///
  /// In es, this message translates to:
  /// **'Actividad Sospechosa'**
  String get suspiciousActivity;

  /// No description provided for @suspiciousActivityDesc.
  ///
  /// In es, this message translates to:
  /// **'Se ha detectado algo sospechoso, que no lo vuelva a intentar o será baneado permanentemente.'**
  String get suspiciousActivityDesc;

  /// No description provided for @removeBansFlagsAdmin.
  ///
  /// In es, this message translates to:
  /// **'REMOVER BANS / FLAGS (ADMIN)'**
  String get removeBansFlagsAdmin;

  /// No description provided for @permanentlyBanned.
  ///
  /// In es, this message translates to:
  /// **'Baneado Permanentemente'**
  String get permanentlyBanned;

  /// No description provided for @permanentlyBannedDesc.
  ///
  /// In es, this message translates to:
  /// **'Has sido baneado permanentemente del sistema por actividad sospechosa reiterada. Esta es una medida definitiva.'**
  String get permanentlyBannedDesc;

  /// No description provided for @sessionExpired.
  ///
  /// In es, this message translates to:
  /// **'Sesion expirada'**
  String get sessionExpired;

  /// No description provided for @sessionExpiredDesc.
  ///
  /// In es, this message translates to:
  /// **'Tu sesion expiro. Debes reintentar el misión.'**
  String get sessionExpiredDesc;

  /// No description provided for @unstableConnection.
  ///
  /// In es, this message translates to:
  /// **'Conexion inestable'**
  String get unstableConnection;

  /// No description provided for @unstableConnectionDesc.
  ///
  /// In es, this message translates to:
  /// **'Tu conexion cambio durante el misión. Asegurate de tener una conexion estable e intentalo de nuevo.'**
  String get unstableConnectionDesc;

  /// No description provided for @validationFailed.
  ///
  /// In es, this message translates to:
  /// **'Validacion fallida'**
  String get validationFailed;

  /// No description provided for @decipherCode.
  ///
  /// In es, this message translates to:
  /// **'Descifra el código'**
  String get decipherCode;

  /// No description provided for @guessImage.
  ///
  /// In es, this message translates to:
  /// **'Adivina la imagen'**
  String get guessImage;

  /// No description provided for @solveChallenge.
  ///
  /// In es, this message translates to:
  /// **'¡Resuelve el desafío!'**
  String get solveChallenge;

  /// No description provided for @instrSlidingPuzzle.
  ///
  /// In es, this message translates to:
  /// **'Ordena los números (1 al 8)'**
  String get instrSlidingPuzzle;

  /// No description provided for @instrTicTacToe.
  ///
  /// In es, this message translates to:
  /// **'Gana a la Vieja'**
  String get instrTicTacToe;

  /// No description provided for @instrHangman.
  ///
  /// In es, this message translates to:
  /// **'Adivina la palabra'**
  String get instrHangman;

  /// No description provided for @instrTetris.
  ///
  /// In es, this message translates to:
  /// **'Completa las líneas'**
  String get instrTetris;

  /// No description provided for @instrFindDifference.
  ///
  /// In es, this message translates to:
  /// **'Encuentra el icono extra y toca ese cuadro'**
  String get instrFindDifference;

  /// No description provided for @instrFlags.
  ///
  /// In es, this message translates to:
  /// **'Adivina las banderas'**
  String get instrFlags;

  /// No description provided for @instrMinesweeper.
  ///
  /// In es, this message translates to:
  /// **'Limpia las minas'**
  String get instrMinesweeper;

  /// No description provided for @instrSnake.
  ///
  /// In es, this message translates to:
  /// **'Maneja la culebrita'**
  String get instrSnake;

  /// No description provided for @instrBlockFill.
  ///
  /// In es, this message translates to:
  /// **'Rellena los bloques'**
  String get instrBlockFill;

  /// No description provided for @instrMemorySequence.
  ///
  /// In es, this message translates to:
  /// **'Recuerda la secuencia'**
  String get instrMemorySequence;

  /// No description provided for @instrDrinkMixer.
  ///
  /// In es, this message translates to:
  /// **'Iguala el cóctel'**
  String get instrDrinkMixer;

  /// No description provided for @instrFastNumber.
  ///
  /// In es, this message translates to:
  /// **'Captura el número'**
  String get instrFastNumber;

  /// No description provided for @instrBagShuffle.
  ///
  /// In es, this message translates to:
  /// **'Sigue la bolsa'**
  String get instrBagShuffle;

  /// No description provided for @instrEmojiMovie.
  ///
  /// In es, this message translates to:
  /// **'Adivina la película'**
  String get instrEmojiMovie;

  /// No description provided for @instrVirusTap.
  ///
  /// In es, this message translates to:
  /// **'¡Aplasta los virus!'**
  String get instrVirusTap;

  /// No description provided for @instrDroneDodge.
  ///
  /// In es, this message translates to:
  /// **'Esquiva obstáculos'**
  String get instrDroneDodge;

  /// No description provided for @instrHolographicPanels.
  ///
  /// In es, this message translates to:
  /// **'Elige el mayor valor'**
  String get instrHolographicPanels;

  /// No description provided for @instrMissingOperator.
  ///
  /// In es, this message translates to:
  /// **'Completa la ecuación'**
  String get instrMissingOperator;

  /// No description provided for @instrPrimeNetwork.
  ///
  /// In es, this message translates to:
  /// **'Solo números primos'**
  String get instrPrimeNetwork;

  /// No description provided for @instrPercentageCalculation.
  ///
  /// In es, this message translates to:
  /// **'Calcula el porcentaje'**
  String get instrPercentageCalculation;

  /// No description provided for @instrChronologicalOrder.
  ///
  /// In es, this message translates to:
  /// **'Ordena por fecha'**
  String get instrChronologicalOrder;

  /// No description provided for @instrCapitalCities.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la capital'**
  String get instrCapitalCities;

  /// No description provided for @instrTrueFalse.
  ///
  /// In es, this message translates to:
  /// **'Verdadero o Falso'**
  String get instrTrueFalse;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Borrar Cuenta Permanentemente'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In es, this message translates to:
  /// **'Esta acción ELIMINARÁ permanentemente:'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountItems.
  ///
  /// In es, this message translates to:
  /// **'• Todo tu progreso\n• Tus ítems y monedas\n• Tu historial de eventos\n• Todos tus datos'**
  String get deleteAccountItems;

  /// No description provided for @enterPasswordToDelete.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu contraseña:'**
  String get enterPasswordToDelete;

  /// No description provided for @passwordHintDelete.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get passwordHintDelete;

  /// No description provided for @accountDeletedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta ha sido eliminada permanentemente.'**
  String get accountDeletedSuccess;

  /// No description provided for @wrongPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña incorrecta'**
  String get wrongPassword;

  /// No description provided for @spectatorWarningTitle.
  ///
  /// In es, this message translates to:
  /// **'¡ADVERTENCIA!'**
  String get spectatorWarningTitle;

  /// No description provided for @spectatorWarningDesc.
  ///
  /// In es, this message translates to:
  /// **'En el modo espectador no puedes ganar premios ni completar pistas. Solo serás testigo de la carrera. ¿Deseas continuar?'**
  String get spectatorWarningDesc;

  /// No description provided for @howToParticipate.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo deseas participar en esta aventura?'**
  String get howToParticipate;

  /// No description provided for @recharge.
  ///
  /// In es, this message translates to:
  /// **'RECARGAR'**
  String get recharge;

  /// No description provided for @withdraw.
  ///
  /// In es, this message translates to:
  /// **'RETIRAR'**
  String get withdraw;

  /// No description provided for @recentHistory.
  ///
  /// In es, this message translates to:
  /// **'HISTORIAL RECIENTE'**
  String get recentHistory;

  /// No description provided for @viewAll.
  ///
  /// In es, this message translates to:
  /// **'Ver Todo'**
  String get viewAll;

  /// No description provided for @noRecentTransactions.
  ///
  /// In es, this message translates to:
  /// **'No hay transacciones recientes'**
  String get noRecentTransactions;

  /// No description provided for @cancelOrder.
  ///
  /// In es, this message translates to:
  /// **'Cancelar Orden'**
  String get cancelOrder;

  /// No description provided for @cancelOrderConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres cancelar esta orden pendiente?'**
  String get cancelOrderConfirm;

  /// No description provided for @yesCancel.
  ///
  /// In es, this message translates to:
  /// **'Sí, Cancelar'**
  String get yesCancel;

  /// No description provided for @orderCancelled.
  ///
  /// In es, this message translates to:
  /// **'Orden cancelada'**
  String get orderCancelled;

  /// No description provided for @withdrawalCancelled.
  ///
  /// In es, this message translates to:
  /// **'Retiro cancelado y tréboles devueltos'**
  String get withdrawalCancelled;

  /// No description provided for @cancelError.
  ///
  /// In es, this message translates to:
  /// **'Error al cancelar'**
  String get cancelError;

  /// No description provided for @rechargeMaintenance.
  ///
  /// In es, this message translates to:
  /// **'Mantenimiento de Recargas'**
  String get rechargeMaintenance;

  /// No description provided for @rechargeMaintenanceDesc.
  ///
  /// In es, this message translates to:
  /// **'El sistema de recargas está temporalmente en mantenimiento. Inténtalo de nuevo más tarde.'**
  String get rechargeMaintenanceDesc;

  /// No description provided for @trebolesTitle.
  ///
  /// In es, this message translates to:
  /// **'TRÉBOLES:'**
  String get trebolesTitle;

  /// No description provided for @underMaintenance.
  ///
  /// In es, this message translates to:
  /// **'En Mantenimiento'**
  String get underMaintenance;

  /// No description provided for @maintenanceMessage.
  ///
  /// In es, this message translates to:
  /// **'El sistema de recargas está temporalmente en mantenimiento.\n\nPronto estará disponible nuevamente. Disculpa las molestias.'**
  String get maintenanceMessage;

  /// No description provided for @buyClovers.
  ///
  /// In es, this message translates to:
  /// **'Comprar Tréboles'**
  String get buyClovers;

  /// No description provided for @selectPlan.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un plan de tréboles:'**
  String get selectPlan;

  /// No description provided for @pay.
  ///
  /// In es, this message translates to:
  /// **'Pagar'**
  String get pay;

  /// No description provided for @payWithCard.
  ///
  /// In es, this message translates to:
  /// **'Pagar con Tarjeta'**
  String get payWithCard;

  /// No description provided for @savedCardUsed.
  ///
  /// In es, this message translates to:
  /// **'Se usará tu tarjeta guardada'**
  String get savedCardUsed;

  /// No description provided for @useAnother.
  ///
  /// In es, this message translates to:
  /// **'Usar otra'**
  String get useAnother;

  /// No description provided for @useSaved.
  ///
  /// In es, this message translates to:
  /// **'Usar guardada'**
  String get useSaved;

  /// No description provided for @saveCard.
  ///
  /// In es, this message translates to:
  /// **'Guardar tarjeta para futuros pagos'**
  String get saveCard;

  /// No description provided for @saveCardSub.
  ///
  /// In es, this message translates to:
  /// **'Tu próxima recarga será más rápida'**
  String get saveCardSub;

  /// No description provided for @withdrawClovers.
  ///
  /// In es, this message translates to:
  /// **'Retirar Tréboles'**
  String get withdrawClovers;

  /// No description provided for @selectWithdrawAmount.
  ///
  /// In es, this message translates to:
  /// **'Selecciona cuántos tréboles quieres retirar:'**
  String get selectWithdrawAmount;

  /// No description provided for @cost.
  ///
  /// In es, this message translates to:
  /// **'Costo'**
  String get cost;

  /// No description provided for @no.
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @completeData.
  ///
  /// In es, this message translates to:
  /// **'COMPLETAR DATOS'**
  String get completeData;

  /// No description provided for @paymentProfileUpdateDesc.
  ///
  /// In es, this message translates to:
  /// **'Para realizar operaciones de pago móvil, necesitamos completar tu perfil con datos válidos.'**
  String get paymentProfileUpdateDesc;

  /// No description provided for @typeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get typeLabel;

  /// No description provided for @idRifNumbers.
  ///
  /// In es, this message translates to:
  /// **'Cédula / RIF (Números)'**
  String get idRifNumbers;

  /// No description provided for @required.
  ///
  /// In es, this message translates to:
  /// **'Requerido'**
  String get required;

  /// No description provided for @invalid.
  ///
  /// In es, this message translates to:
  /// **'Inválido'**
  String get invalid;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR'**
  String get save;

  /// No description provided for @paymentProfileUpdated.
  ///
  /// In es, this message translates to:
  /// **'Perfil de pago actualizado'**
  String get paymentProfileUpdated;

  /// No description provided for @addPagoMovil.
  ///
  /// In es, this message translates to:
  /// **'AÑADIR PAGO MÓVIL'**
  String get addPagoMovil;

  /// No description provided for @addPaypal.
  ///
  /// In es, this message translates to:
  /// **'AÑADIR PAYPAL'**
  String get addPaypal;

  /// No description provided for @pagoMovil.
  ///
  /// In es, this message translates to:
  /// **'PAGO MÓVIL'**
  String get pagoMovil;

  /// No description provided for @paypal.
  ///
  /// In es, this message translates to:
  /// **'PAYPAL'**
  String get paypal;

  /// No description provided for @linkedDataDesc.
  ///
  /// In es, this message translates to:
  /// **'Se vincularán estos datos para tus retiros:'**
  String get linkedDataDesc;

  /// No description provided for @selectBank.
  ///
  /// In es, this message translates to:
  /// **'Selecciona tu banco'**
  String get selectBank;

  /// No description provided for @issuingBank.
  ///
  /// In es, this message translates to:
  /// **'Banco Emisor'**
  String get issuingBank;

  /// No description provided for @enterPaypalEmail.
  ///
  /// In es, this message translates to:
  /// **'Ingresa el correo electrónico de tu cuenta PayPal:'**
  String get enterPaypalEmail;

  /// No description provided for @paypalEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo de PayPal'**
  String get paypalEmailLabel;

  /// No description provided for @paypalEmailRequired.
  ///
  /// In es, this message translates to:
  /// **'El correo es obligatorio'**
  String get paypalEmailRequired;

  /// No description provided for @paypalEmailInvalid.
  ///
  /// In es, this message translates to:
  /// **'Email inválido'**
  String get paypalEmailInvalid;

  /// No description provided for @paypalEmailWarning.
  ///
  /// In es, this message translates to:
  /// **'Asegúrate de que sea tu correo principal de PayPal para evitar retrasos.'**
  String get paypalEmailWarning;

  /// No description provided for @selectBankError.
  ///
  /// In es, this message translates to:
  /// **'Por favor selecciona un banco'**
  String get selectBankError;

  /// No description provided for @paymentMethodAdded.
  ///
  /// In es, this message translates to:
  /// **'Método de pago agregado correctamente'**
  String get paymentMethodAdded;

  /// No description provided for @editPagoMovil.
  ///
  /// In es, this message translates to:
  /// **'EDITAR PAGO MÓVIL'**
  String get editPagoMovil;

  /// No description provided for @changeBank.
  ///
  /// In es, this message translates to:
  /// **'Cambiar banco'**
  String get changeBank;

  /// No description provided for @selectBankLabel.
  ///
  /// In es, this message translates to:
  /// **'Selecciona Banco'**
  String get selectBankLabel;

  /// No description provided for @update.
  ///
  /// In es, this message translates to:
  /// **'ACTUALIZAR'**
  String get update;

  /// No description provided for @pagoMovilUpdated.
  ///
  /// In es, this message translates to:
  /// **'Pago Móvil actualizado'**
  String get pagoMovilUpdated;

  /// No description provided for @selectWithdrawalMethod.
  ///
  /// In es, this message translates to:
  /// **'Selecciona Método de Retiro'**
  String get selectWithdrawalMethod;

  /// No description provided for @noWithdrawalMethods.
  ///
  /// In es, this message translates to:
  /// **'No hay métodos de retiro disponibles'**
  String get noWithdrawalMethods;

  /// No description provided for @addMethod.
  ///
  /// In es, this message translates to:
  /// **'Agregar Método'**
  String get addMethod;

  /// No description provided for @addStripe.
  ///
  /// In es, this message translates to:
  /// **'Agregar Stripe'**
  String get addStripe;

  /// No description provided for @stripeConfigSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Configura tu email para retiros internacionales'**
  String get stripeConfigSubtitle;

  /// No description provided for @linkedStripeAccount.
  ///
  /// In es, this message translates to:
  /// **'Cuenta vinculada de Stripe'**
  String get linkedStripeAccount;

  /// No description provided for @linkedStripeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Transferencia automática directa'**
  String get linkedStripeSubtitle;

  /// No description provided for @stripe.
  ///
  /// In es, this message translates to:
  /// **'Stripe'**
  String get stripe;

  /// No description provided for @emailNotConfigured.
  ///
  /// In es, this message translates to:
  /// **'Email no configurado'**
  String get emailNotConfigured;

  /// No description provided for @phoneNotConfigured.
  ///
  /// In es, this message translates to:
  /// **'Teléfono no configurado'**
  String get phoneNotConfigured;

  /// No description provided for @pagoMovilBank.
  ///
  /// In es, this message translates to:
  /// **'Pago Móvil - Banco'**
  String get pagoMovilBank;

  /// No description provided for @addStripeTitle.
  ///
  /// In es, this message translates to:
  /// **'CONFIGURACIÓN STRIPE'**
  String get addStripeTitle;

  /// No description provided for @addPaypalTitle.
  ///
  /// In es, this message translates to:
  /// **'CONFIGURACIÓN PAYPAL'**
  String get addPaypalTitle;

  /// No description provided for @emailLabelWithPlatform.
  ///
  /// In es, this message translates to:
  /// **'Email de tu cuenta {platform}'**
  String emailLabelWithPlatform(String platform);

  /// No description provided for @securityWithdrawalWarning.
  ///
  /// In es, this message translates to:
  /// **'Por seguridad, solo puedes retirar a cuentas asociadas a tu identidad registrada.'**
  String get securityWithdrawalWarning;

  /// No description provided for @incompleteProfileError.
  ///
  /// In es, this message translates to:
  /// **'Perfil incompleto (DNI y Teléfono requeridos para Pago Móvil)'**
  String get incompleteProfileError;

  /// No description provided for @withdrawalMethodAdded.
  ///
  /// In es, this message translates to:
  /// **'Método de retiro agregado'**
  String get withdrawalMethodAdded;

  /// No description provided for @deleteMethodError.
  ///
  /// In es, this message translates to:
  /// **'Error eliminando método'**
  String get deleteMethodError;

  /// No description provided for @buyCoins.
  ///
  /// In es, this message translates to:
  /// **'Comprar Monedas'**
  String get buyCoins;

  /// No description provided for @buyCoinsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Usa tus tréboles para obtener monedas'**
  String get buyCoinsSubtitle;

  /// No description provided for @notEnoughClovers.
  ///
  /// In es, this message translates to:
  /// **'No tienes tréboles suficientes para este plan.'**
  String get notEnoughClovers;

  /// No description provided for @obtainedCoins.
  ///
  /// In es, this message translates to:
  /// **'¡Has obtenido {amount} monedas!'**
  String obtainedCoins(String amount);

  /// No description provided for @transactionError.
  ///
  /// In es, this message translates to:
  /// **'Error en la transacción: {error}'**
  String transactionError(String error);

  /// No description provided for @confirmPurchase.
  ///
  /// In es, this message translates to:
  /// **'Confirmar Compra'**
  String get confirmPurchase;

  /// No description provided for @exchangeConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Deseas canjear {clovers} tréboles por {coins} monedas?'**
  String exchangeConfirm(String clovers, String coins);

  /// No description provided for @exchange.
  ///
  /// In es, this message translates to:
  /// **'Canjear'**
  String get exchange;

  /// No description provided for @placeBets.
  ///
  /// In es, this message translates to:
  /// **'Realizar Apuestas'**
  String get placeBets;

  /// No description provided for @insufficientCloversForBet.
  ///
  /// In es, this message translates to:
  /// **'Saldo insuficiente de tréboles para esta apuesta.'**
  String get insufficientCloversForBet;

  /// No description provided for @betsPlacedSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Apuestas realizadas con éxito!'**
  String get betsPlacedSuccess;

  /// No description provided for @betFailed.
  ///
  /// In es, this message translates to:
  /// **'Falló la apuesta'**
  String get betFailed;

  /// No description provided for @insufficientClovers.
  ///
  /// In es, this message translates to:
  /// **'No tienes suficientes tréboles para esta cantidad'**
  String get insufficientClovers;

  /// No description provided for @invalidBetAmount.
  ///
  /// In es, this message translates to:
  /// **'Monto de apuesta inválido'**
  String get invalidBetAmount;

  /// No description provided for @noRacersAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay corredores disponibles'**
  String get noRacersAvailable;

  /// No description provided for @cluesLabel.
  ///
  /// In es, this message translates to:
  /// **'Pistas'**
  String get cluesLabel;

  /// No description provided for @betStatusBet.
  ///
  /// In es, this message translates to:
  /// **'APOSTADO'**
  String get betStatusBet;

  /// No description provided for @totalToPay.
  ///
  /// In es, this message translates to:
  /// **'Total a pagar:'**
  String get totalToPay;

  /// No description provided for @betButton.
  ///
  /// In es, this message translates to:
  /// **'APOSTAR ({count})'**
  String betButton(String count);

  /// No description provided for @updateRequiredTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Actualización Requerida!'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredDesc.
  ///
  /// In es, this message translates to:
  /// **'Tu versión actual ({current}) ya no es compatible. Descarga la versión {min} o superior para seguir jugando.'**
  String updateRequiredDesc(String current, String min);

  /// No description provided for @downloadNewVersion.
  ///
  /// In es, this message translates to:
  /// **'DESCARGAR NUEVA VERSIÓN'**
  String get downloadNewVersion;

  /// No description provided for @contactAdminForLink.
  ///
  /// In es, this message translates to:
  /// **'Contacta al administrador para obtener el enlace de descarga.'**
  String get contactAdminForLink;

  /// No description provided for @noLivesTitle.
  ///
  /// In es, this message translates to:
  /// **'¡SIN VIDAS!'**
  String get noLivesTitle;

  /// No description provided for @noLivesMessage.
  ///
  /// In es, this message translates to:
  /// **'¡Te han robado tu última vida!\nNecesitas comprar más vidas para continuar.'**
  String get noLivesMessage;

  /// No description provided for @lifeStealBanner.
  ///
  /// In es, this message translates to:
  /// **'¡{name} te ha quitado una vida!'**
  String lifeStealBanner(String name);

  /// No description provided for @giftReceivedBanner.
  ///
  /// In es, this message translates to:
  /// **'🎁 ¡Has recibido un regalo!'**
  String get giftReceivedBanner;

  /// No description provided for @blurAttemptBanner.
  ///
  /// In es, this message translates to:
  /// **'🌫️ ¡{name} intentó nublarte!'**
  String blurAttemptBanner(String name);

  /// No description provided for @blurSuccessBanner.
  ///
  /// In es, this message translates to:
  /// **'🌫️ ¡{name} te nubló la vista!'**
  String blurSuccessBanner(String name);

  /// No description provided for @spectatorName.
  ///
  /// In es, this message translates to:
  /// **'Un espectador'**
  String get spectatorName;

  /// No description provided for @accountSuspended.
  ///
  /// In es, this message translates to:
  /// **'Cuenta Suspendida'**
  String get accountSuspended;

  /// No description provided for @verificationEmailResent.
  ///
  /// In es, this message translates to:
  /// **'Correo de verificación reenviado'**
  String get verificationEmailResent;

  /// No description provided for @recoverAccess.
  ///
  /// In es, this message translates to:
  /// **'RECUPERAR ACCESO'**
  String get recoverAccess;

  /// No description provided for @recoverAccessDesc.
  ///
  /// In es, this message translates to:
  /// **'Si perdiste el acceso a tu cuenta, ingresa tu correo para recibir un enlace de recuperación.'**
  String get recoverAccessDesc;

  /// No description provided for @guildEmail.
  ///
  /// In es, this message translates to:
  /// **'CORREO DEL GREMIO'**
  String get guildEmail;

  /// No description provided for @locationRequired.
  ///
  /// In es, this message translates to:
  /// **'Se requieren permisos de ubicación para participar'**
  String get locationRequired;

  /// No description provided for @locationRequiredDesc.
  ///
  /// In es, this message translates to:
  /// **'Para identificar pistas y participar en eventos, necesitamos acceso a tu ubicación.'**
  String get locationRequiredDesc;

  /// No description provided for @activateLocation.
  ///
  /// In es, this message translates to:
  /// **'ACTIVAR UBICACIÓN'**
  String get activateLocation;

  /// No description provided for @skipForNow.
  ///
  /// In es, this message translates to:
  /// **'SALTAR POR AHORA'**
  String get skipForNow;

  /// No description provided for @close.
  ///
  /// In es, this message translates to:
  /// **'CERRAR'**
  String get close;

  /// No description provided for @loading.
  ///
  /// In es, this message translates to:
  /// **'CARGANDO...'**
  String get loading;

  /// No description provided for @reload.
  ///
  /// In es, this message translates to:
  /// **'RECARGAR'**
  String get reload;

  /// No description provided for @missionAvailable.
  ///
  /// In es, this message translates to:
  /// **'MISIÓN DISPONIBLE'**
  String get missionAvailable;

  /// No description provided for @sendLink.
  ///
  /// In es, this message translates to:
  /// **'ENVIAR ENLACE'**
  String get sendLink;

  /// No description provided for @userNotIdentifiedError.
  ///
  /// In es, this message translates to:
  /// **'Usuario no identificado. Inicia sesión de nuevo.'**
  String get userNotIdentifiedError;

  /// No description provided for @paidEventTitle.
  ///
  /// In es, this message translates to:
  /// **'💰 Evento de Pago'**
  String get paidEventTitle;

  /// No description provided for @eventCostLabel.
  ///
  /// In es, this message translates to:
  /// **'Este evento cuesta'**
  String get eventCostLabel;

  /// No description provided for @yourBalanceLabel.
  ///
  /// In es, this message translates to:
  /// **'.\n\nTu saldo:'**
  String get yourBalanceLabel;

  /// No description provided for @payAndEnter.
  ///
  /// In es, this message translates to:
  /// **'PAGAR Y ENTRAR'**
  String get payAndEnter;

  /// No description provided for @insufficientBalanceTitle.
  ///
  /// In es, this message translates to:
  /// **'Saldo Insuficiente'**
  String get insufficientBalanceTitle;

  /// No description provided for @onlyHaveLabel.
  ///
  /// In es, this message translates to:
  /// **'.\nSolo tienes'**
  String get onlyHaveLabel;

  /// No description provided for @availableLabel.
  ///
  /// In es, this message translates to:
  /// **'Disponible'**
  String get availableLabel;

  /// No description provided for @goToWallet.
  ///
  /// In es, this message translates to:
  /// **'IR A BILLETERA'**
  String get goToWallet;

  /// No description provided for @goToProfile.
  ///
  /// In es, this message translates to:
  /// **'IR A MI PERFIL'**
  String get goToProfile;

  /// No description provided for @alreadyVerified.
  ///
  /// In es, this message translates to:
  /// **'YA VERIFIQUÉ'**
  String get alreadyVerified;

  /// No description provided for @backToScenarios.
  ///
  /// In es, this message translates to:
  /// **'VOLVER A ESCENARIOS'**
  String get backToScenarios;

  /// No description provided for @confirmEnrollment.
  ///
  /// In es, this message translates to:
  /// **'Confirmar Inscripción'**
  String get confirmEnrollment;

  /// No description provided for @afterPaymentLabel.
  ///
  /// In es, this message translates to:
  /// **'Después del pago:'**
  String get afterPaymentLabel;

  /// No description provided for @minigameNotImplemented.
  ///
  /// In es, this message translates to:
  /// **'Misión no implementado'**
  String get minigameNotImplemented;

  /// No description provided for @redirectingToPlayerMode.
  ///
  /// In es, this message translates to:
  /// **'⚠️ Redirigiendo al modo Jugador...'**
  String get redirectingToPlayerMode;

  /// No description provided for @redirectingToGameApproved.
  ///
  /// In es, this message translates to:
  /// **'Redirigiendo a la competencia: solicitud aprobada...'**
  String get redirectingToGameApproved;

  /// No description provided for @eventNotFound.
  ///
  /// In es, this message translates to:
  /// **'Evento no encontrado'**
  String get eventNotFound;

  /// No description provided for @gameFinished.
  ///
  /// In es, this message translates to:
  /// **'¡JUEGO FINALIZADO!'**
  String get gameFinished;

  /// No description provided for @waitingRaceStart.
  ///
  /// In es, this message translates to:
  /// **'Esperando que comience la carrera...'**
  String get waitingRaceStart;

  /// No description provided for @spectatorTutorialTitle.
  ///
  /// In es, this message translates to:
  /// **'MODO ESPECTADOR'**
  String get spectatorTutorialTitle;

  /// No description provided for @spectatorTutorialWhatIs.
  ///
  /// In es, this message translates to:
  /// **'👁️ ¿Qué es el Modo Espectador?'**
  String get spectatorTutorialWhatIs;

  /// No description provided for @spectatorTutorialWhatIsDesc.
  ///
  /// In es, this message translates to:
  /// **'Observa la carrera en tiempo real sin participar. Podrás ver el progreso de cada jugador, las pistas resueltas y los eventos que ocurren durante el juego.'**
  String get spectatorTutorialWhatIsDesc;

  /// No description provided for @spectatorTutorialPowers.
  ///
  /// In es, this message translates to:
  /// **'⚡ Poderes y Sabotajes'**
  String get spectatorTutorialPowers;

  /// No description provided for @spectatorTutorialPowersDesc.
  ///
  /// In es, this message translates to:
  /// **'Compra poderes en la Tienda usando tréboles. Usa tus poderes para sabotear jugadores (congelar, difuminar, etc.) o enviar ayuda (escudos, invisibilidad). Toca un poder de tu inventario para usarlo.'**
  String get spectatorTutorialPowersDesc;

  /// No description provided for @spectatorTutorialCurrency.
  ///
  /// In es, this message translates to:
  /// **'💰 Moneda del Juego'**
  String get spectatorTutorialCurrency;

  /// No description provided for @spectatorTutorialCurrencyDesc.
  ///
  /// In es, this message translates to:
  /// **'Los tréboles son la moneda del juego. Puedes recargarlos desde la Wallet. Úsalos para comprar poderes y apostar.'**
  String get spectatorTutorialCurrencyDesc;

  /// No description provided for @activityTab.
  ///
  /// In es, this message translates to:
  /// **'Actividad'**
  String get activityTab;

  /// No description provided for @rankingTab.
  ///
  /// In es, this message translates to:
  /// **'Ranking'**
  String get rankingTab;

  /// No description provided for @storeTab.
  ///
  /// In es, this message translates to:
  /// **'Tienda'**
  String get storeTab;

  /// No description provided for @myPowersTitle.
  ///
  /// In es, this message translates to:
  /// **'MIS PODERES (Toca para usar)'**
  String get myPowersTitle;

  /// No description provided for @sendHelpTitle.
  ///
  /// In es, this message translates to:
  /// **'ENVIAR AYUDA'**
  String get sendHelpTitle;

  /// No description provided for @sabotagePlayerTitle.
  ///
  /// In es, this message translates to:
  /// **'SABOTEAR JUGADOR'**
  String get sabotagePlayerTitle;

  /// No description provided for @chooseAllyToHelp.
  ///
  /// In es, this message translates to:
  /// **'Elige un aliado para enviar {power}'**
  String chooseAllyToHelp(String power);

  /// No description provided for @chooseVictimToSabotage.
  ///
  /// In es, this message translates to:
  /// **'Elige una víctima para {power}'**
  String chooseVictimToSabotage(String power);

  /// No description provided for @noPlayersAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores disponibles'**
  String get noPlayersAvailable;

  /// No description provided for @giftSentTo.
  ///
  /// In es, this message translates to:
  /// **'🎁 ¡Regalo enviado a {name}!'**
  String giftSentTo(String name);

  /// No description provided for @attackBlockedByShield.
  ///
  /// In es, this message translates to:
  /// **'🛡️ ¡Ataque bloqueado por escudo!'**
  String get attackBlockedByShield;

  /// No description provided for @sabotagedPlayerWith.
  ///
  /// In es, this message translates to:
  /// **'¡Has saboteado a {name} con {power}!'**
  String sabotagedPlayerWith(String name, String power);

  /// No description provided for @attackReflected.
  ///
  /// In es, this message translates to:
  /// **'¡El ataque a {name} fue reflejado!'**
  String attackReflected(String name);

  /// No description provided for @waitingActivity.
  ///
  /// In es, this message translates to:
  /// **'Esperando actividad...'**
  String get waitingActivity;

  /// No description provided for @exitSpectatorTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Salir del modo espectador?'**
  String get exitSpectatorTitle;

  /// No description provided for @exitSpectatorDesc.
  ///
  /// In es, this message translates to:
  /// **'Perderás la vista en tiempo real de la carrera.'**
  String get exitSpectatorDesc;

  /// No description provided for @exitSpectatorDescBet.
  ///
  /// In es, this message translates to:
  /// **'Si tienes apuestas activas, seguirán vigentes. Podrás volver a entrar en cualquier momento.'**
  String get exitSpectatorDescBet;

  /// No description provided for @myActiveBets.
  ///
  /// In es, this message translates to:
  /// **'Mis Apuestas Activas'**
  String get myActiveBets;

  /// No description provided for @noBetsPlaced.
  ///
  /// In es, this message translates to:
  /// **'No has realizado apuestas en este evento.'**
  String get noBetsPlaced;

  /// No description provided for @unknownRacer.
  ///
  /// In es, this message translates to:
  /// **'Corredor Desconocido'**
  String get unknownRacer;

  /// No description provided for @betAmountLabel.
  ///
  /// In es, this message translates to:
  /// **'Apuesta:'**
  String get betAmountLabel;

  /// No description provided for @fakeGpsDetectedTitle.
  ///
  /// In es, this message translates to:
  /// **'Ubicación Falsa Detectada'**
  String get fakeGpsDetectedTitle;

  /// No description provided for @fakeGpsDetectedDesc.
  ///
  /// In es, this message translates to:
  /// **'Para jugar limpio, debes desactivar las aplicaciones de ubicación falsa (Fake GPS).\n\nEl juego se detendrá hasta que uses tu ubicación real.'**
  String get fakeGpsDetectedDesc;

  /// No description provided for @exitGame.
  ///
  /// In es, this message translates to:
  /// **'SALIR DEL JUEGO'**
  String get exitGame;

  /// No description provided for @scannedCodeNotMatch.
  ///
  /// In es, this message translates to:
  /// **'El código escaneado no coincide.'**
  String get scannedCodeNotMatch;

  /// No description provided for @codeNotMatch.
  ///
  /// In es, this message translates to:
  /// **'El código no coincide.'**
  String get codeNotMatch;

  /// No description provided for @tempFrozen.
  ///
  /// In es, this message translates to:
  /// **'CONGELADO'**
  String get tempFrozen;

  /// No description provided for @tempCold.
  ///
  /// In es, this message translates to:
  /// **'FRÍO'**
  String get tempCold;

  /// No description provided for @tempWarm.
  ///
  /// In es, this message translates to:
  /// **'TIBIO'**
  String get tempWarm;

  /// No description provided for @tempHot.
  ///
  /// In es, this message translates to:
  /// **'CALIENTE'**
  String get tempHot;

  /// No description provided for @tempFound.
  ///
  /// In es, this message translates to:
  /// **'¡AQUÍ ESTÁ!'**
  String get tempFound;

  /// No description provided for @enterSixDigits.
  ///
  /// In es, this message translates to:
  /// **'Ingresa los 6 dígitos'**
  String get enterSixDigits;

  /// No description provided for @codeFoundTitle.
  ///
  /// In es, this message translates to:
  /// **'¡CÓDIGO ENCONTRADO!'**
  String get codeFoundTitle;

  /// No description provided for @unlockedScenarioDesc.
  ///
  /// In es, this message translates to:
  /// **'Has desbloqueado el acceso al escenario.'**
  String get unlockedScenarioDesc;

  /// No description provided for @requestAccess.
  ///
  /// In es, this message translates to:
  /// **'SOLICITAR ACCESO'**
  String get requestAccess;

  /// No description provided for @confirmRequestTitle.
  ///
  /// In es, this message translates to:
  /// **'Confirmar Solicitud'**
  String get confirmRequestTitle;

  /// No description provided for @eventCostPrefix.
  ///
  /// In es, this message translates to:
  /// **'Este evento tiene un costo de '**
  String get eventCostPrefix;

  /// No description provided for @requestButton.
  ///
  /// In es, this message translates to:
  /// **'SOLICITAR'**
  String get requestButton;

  /// No description provided for @stopSearchTitle.
  ///
  /// In es, this message translates to:
  /// **'¿DETENER BÚSQUEDA?'**
  String get stopSearchTitle;

  /// No description provided for @stopSearchDesc.
  ///
  /// In es, this message translates to:
  /// **'Si sales ahora, podrías perder el progreso de tu búsqueda actual.'**
  String get stopSearchDesc;

  /// No description provided for @initialClueTitle.
  ///
  /// In es, this message translates to:
  /// **'PISTA INICIAL'**
  String get initialClueTitle;

  /// No description provided for @metersFromTarget.
  ///
  /// In es, this message translates to:
  /// **'{meters}m del objetivo'**
  String metersFromTarget(String meters);

  /// No description provided for @restoreRealGps.
  ///
  /// In es, this message translates to:
  /// **'RESTAURAR GPS REAL'**
  String get restoreRealGps;

  /// No description provided for @gpsIssuesPrompt.
  ///
  /// In es, this message translates to:
  /// **'¿PROBLEMAS CON EL GPS? ESTOY AQUÍ'**
  String get gpsIssuesPrompt;

  /// No description provided for @youAreInZone.
  ///
  /// In es, this message translates to:
  /// **'¡ESTÁS EN LA ZONA!'**
  String get youAreInZone;

  /// No description provided for @scanEventQr.
  ///
  /// In es, this message translates to:
  /// **'Escanea el QR del evento'**
  String get scanEventQr;

  /// No description provided for @waitingRoom.
  ///
  /// In es, this message translates to:
  /// **'SALA DE ESPERA'**
  String get waitingRoom;

  /// No description provided for @countdownFinished.
  ///
  /// In es, this message translates to:
  /// **'CUENTA REGRESIVA FINALIZADA'**
  String get countdownFinished;

  /// No description provided for @getReady.
  ///
  /// In es, this message translates to:
  /// **'PREPÁRATE'**
  String get getReady;

  /// No description provided for @waitingPlayers.
  ///
  /// In es, this message translates to:
  /// **'ESPERANDO JUGADORES...'**
  String get waitingPlayers;

  /// No description provided for @adventureStartsSoon.
  ///
  /// In es, this message translates to:
  /// **'LA AVENTURA COMIENZA PRONTO'**
  String get adventureStartsSoon;

  /// No description provided for @waitingPlayersDesc.
  ///
  /// In es, this message translates to:
  /// **'Iniciamos cuando lleguen {min} jugadores\no cuando la sala esté llena.'**
  String waitingPlayersDesc(String min);

  /// No description provided for @waitingAdminDesc.
  ///
  /// In es, this message translates to:
  /// **'El contador ha terminado.\nEsperando señal del administrador para iniciar el evento...'**
  String get waitingAdminDesc;

  /// No description provided for @treasureAwaitsDesc.
  ///
  /// In es, this message translates to:
  /// **'El tesoro aguarda por el más valiente.\nManténte alerta.'**
  String get treasureAwaitsDesc;

  /// No description provided for @waitingManualStart.
  ///
  /// In es, this message translates to:
  /// **'ESPERANDO INICIO MANUAL'**
  String get waitingManualStart;

  /// No description provided for @startingSoon.
  ///
  /// In es, this message translates to:
  /// **'Iniciando...'**
  String get startingSoon;

  /// No description provided for @minPlayersToStartLabel.
  ///
  /// In es, this message translates to:
  /// **'jugadores mínimos para comenzar'**
  String get minPlayersToStartLabel;

  /// No description provided for @adminMustPressPlay.
  ///
  /// In es, this message translates to:
  /// **'El administrador debe presionar '**
  String get adminMustPressPlay;

  /// No description provided for @participantsCount.
  ///
  /// In es, this message translates to:
  /// **'Participantes: {count} / {max}'**
  String participantsCount(String count, String max);

  /// No description provided for @eventCancelled.
  ///
  /// In es, this message translates to:
  /// **'Evento Cancelado'**
  String get eventCancelled;

  /// No description provided for @notEnoughPlayersDesc.
  ///
  /// In es, this message translates to:
  /// **'No se inscribieron suficientes jugadores antes de que finalizara el tiempo.\n\nSe necesitaban {min} jugadores y solo se inscribieron {count}.'**
  String notEnoughPlayersDesc(String min, String count);

  /// No description provided for @backToRooms.
  ///
  /// In es, this message translates to:
  /// **'VOLVER A SALAS'**
  String get backToRooms;

  /// No description provided for @daysLabel.
  ///
  /// In es, this message translates to:
  /// **'DÍAS'**
  String get daysLabel;

  /// No description provided for @hoursLabel.
  ///
  /// In es, this message translates to:
  /// **'HRS'**
  String get hoursLabel;

  /// No description provided for @minutesLabel.
  ///
  /// In es, this message translates to:
  /// **'MIN'**
  String get minutesLabel;

  /// No description provided for @secondsLabel.
  ///
  /// In es, this message translates to:
  /// **'SEG'**
  String get secondsLabel;

  /// No description provided for @timeRemaining.
  ///
  /// In es, this message translates to:
  /// **'TIEMPO RESTANTE'**
  String get timeRemaining;

  /// No description provided for @daysShort.
  ///
  /// In es, this message translates to:
  /// **'d'**
  String get daysShort;

  /// No description provided for @hoursShort.
  ///
  /// In es, this message translates to:
  /// **'h'**
  String get hoursShort;

  /// No description provided for @minutesShort.
  ///
  /// In es, this message translates to:
  /// **'m'**
  String get minutesShort;

  /// No description provided for @secondsShort.
  ///
  /// In es, this message translates to:
  /// **'s'**
  String get secondsShort;

  /// No description provided for @requestSentMsg.
  ///
  /// In es, this message translates to:
  /// **'¡Solicitud enviada! Espera la aprobación del administrador.'**
  String get requestSentMsg;

  /// No description provided for @alreadyRequestedMsg.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes una solicitud pendiente para este evento.'**
  String get alreadyRequestedMsg;

  /// No description provided for @alreadyParticipantMsg.
  ///
  /// In es, this message translates to:
  /// **'¡Ya eres participante de este evento! Puedes empezar a jugar.'**
  String get alreadyParticipantMsg;

  /// No description provided for @eventFullMsg.
  ///
  /// In es, this message translates to:
  /// **'¡Evento lleno! El límite es de {max} participantes. Puedes entrar como espectador.'**
  String eventFullMsg(String max);

  /// No description provided for @enterButton.
  ///
  /// In es, this message translates to:
  /// **'ENTRAR'**
  String get enterButton;

  /// No description provided for @suspendedMsg.
  ///
  /// In es, this message translates to:
  /// **'Has sido suspendido de esta competencia. No puedes participar.'**
  String get suspendedMsg;

  /// No description provided for @unexpectedError.
  ///
  /// In es, this message translates to:
  /// **'Error inesperado: {error}'**
  String unexpectedError(String error);

  /// No description provided for @requestStatusTitle.
  ///
  /// In es, this message translates to:
  /// **'Estado de la solicitud'**
  String get requestStatusTitle;

  /// No description provided for @enterGame.
  ///
  /// In es, this message translates to:
  /// **'ENTRAR AL JUEGO'**
  String get enterGame;

  /// No description provided for @newRadioMessage.
  ///
  /// In es, this message translates to:
  /// **'¡NUEVO MENSAJE DE RADIO!'**
  String get newRadioMessage;

  /// No description provided for @tuningFrequency.
  ///
  /// In es, this message translates to:
  /// **'Sintonizando frecuencia...'**
  String get tuningFrequency;

  /// No description provided for @requestedAccessTo.
  ///
  /// In es, this message translates to:
  /// **'Has solicitado acceso a:'**
  String get requestedAccessTo;

  /// No description provided for @statusLabel.
  ///
  /// In es, this message translates to:
  /// **'ESTADO:'**
  String get statusLabel;

  /// No description provided for @participantsLabel.
  ///
  /// In es, this message translates to:
  /// **'PARTICIPANTES:'**
  String get participantsLabel;

  /// No description provided for @pendingStatus.
  ///
  /// In es, this message translates to:
  /// **'PENDIENTE'**
  String get pendingStatus;

  /// No description provided for @rejectedStatus.
  ///
  /// In es, this message translates to:
  /// **'RECHAZADA'**
  String get rejectedStatus;

  /// No description provided for @requestToJoin.
  ///
  /// In es, this message translates to:
  /// **'SOLICITAR UNIRME'**
  String get requestToJoin;

  /// No description provided for @viewStatus.
  ///
  /// In es, this message translates to:
  /// **'VER ESTADO'**
  String get viewStatus;

  /// No description provided for @requestApproved.
  ///
  /// In es, this message translates to:
  /// **'¡SOLICITUD APROBADA!'**
  String get requestApproved;

  /// No description provided for @enteringEvent.
  ///
  /// In es, this message translates to:
  /// **'Entrando al evento...'**
  String get enteringEvent;

  /// No description provided for @welcomePlayer.
  ///
  /// In es, this message translates to:
  /// **'¡Bienvenido {name}!'**
  String welcomePlayer(String name);

  /// No description provided for @competitionStartsIn.
  ///
  /// In es, this message translates to:
  /// **'LA COMPETENCIA INICIA EN:'**
  String get competitionStartsIn;

  /// No description provided for @competitionInProgress.
  ///
  /// In es, this message translates to:
  /// **'¡COMPETENCIA EN CURSO!'**
  String get competitionInProgress;

  /// No description provided for @runForClues.
  ///
  /// In es, this message translates to:
  /// **'¡Corre a buscar las pistas!'**
  String get runForClues;

  /// No description provided for @wouldYouLikeToParticipate.
  ///
  /// In es, this message translates to:
  /// **'¿Te gustaría participar?'**
  String get wouldYouLikeToParticipate;

  /// No description provided for @sendRequestToAdmin.
  ///
  /// In es, this message translates to:
  /// **'Envía tu solicitud para que el administrador la revise.'**
  String get sendRequestToAdmin;

  /// No description provided for @sendRequestButton.
  ///
  /// In es, this message translates to:
  /// **'ENVIAR SOLICITUD'**
  String get sendRequestButton;

  /// No description provided for @viewRequestStatus.
  ///
  /// In es, this message translates to:
  /// **'VER ESTADO DE SOLICITUD'**
  String get viewRequestStatus;

  /// No description provided for @playerAlreadyFinished.
  ///
  /// In es, this message translates to:
  /// **'⛔ Este jugador ya terminó la carrera.'**
  String get playerAlreadyFinished;

  /// No description provided for @couldNotLaunchPower.
  ///
  /// In es, this message translates to:
  /// **'No se pudo lanzar el poder'**
  String get couldNotLaunchPower;

  /// No description provided for @raceFinishedNoPowers.
  ///
  /// In es, this message translates to:
  /// **'¡Carrera terminada! No puedes usar poderes.'**
  String get raceFinishedNoPowers;

  /// No description provided for @targetFinishedRace.
  ///
  /// In es, this message translates to:
  /// **'El objetivo ya terminó la carrera.'**
  String get targetFinishedRace;

  /// No description provided for @previousButton.
  ///
  /// In es, this message translates to:
  /// **'Anterior'**
  String get previousButton;

  /// No description provided for @cancelButton.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancelButton;

  /// No description provided for @notEnoughCloves.
  ///
  /// In es, this message translates to:
  /// **'No tienes tréboles suficientes. Recarga en la tienda.'**
  String get notEnoughCloves;

  /// No description provided for @invalidQrCode.
  ///
  /// In es, this message translates to:
  /// **'Código QR no válido'**
  String get invalidQrCode;

  /// No description provided for @gameInitError.
  ///
  /// In es, this message translates to:
  /// **'Error al inicializar el juego.'**
  String get gameInitError;

  /// No description provided for @emailVerifiedMsg.
  ///
  /// In es, this message translates to:
  /// **'Email verificado correctamente. ¡Bienvenido!'**
  String get emailVerifiedMsg;

  /// No description provided for @emailNotVerifiedMsg.
  ///
  /// In es, this message translates to:
  /// **'Aún no has verificado tu email.'**
  String get emailNotVerifiedMsg;

  /// No description provided for @continueButton.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueButton;

  /// No description provided for @locationSearch.
  ///
  /// In es, this message translates to:
  /// **'Búsqueda por Ubicación'**
  String get locationSearch;

  /// No description provided for @physicalPresenceRequired.
  ///
  /// In es, this message translates to:
  /// **'Esta pista requiere presencia física.'**
  String get physicalPresenceRequired;

  /// No description provided for @clueCompletedMsg.
  ///
  /// In es, this message translates to:
  /// **'¡Pista completada correctamente!'**
  String get clueCompletedMsg;

  /// No description provided for @turboModeActivated.
  ///
  /// In es, this message translates to:
  /// **'¡MODO TURBO ACTIVADO! 🍊💨'**
  String get turboModeActivated;

  /// No description provided for @notPrimeAlarm.
  ///
  /// In es, this message translates to:
  /// **'¡ALARMA! No es Primo. -1 Vida'**
  String get notPrimeAlarm;

  /// No description provided for @calculationError.
  ///
  /// In es, this message translates to:
  /// **'¡ERROR DE CÁLCULO! -1 Vida'**
  String get calculationError;

  /// No description provided for @incorrectAlarm.
  ///
  /// In es, this message translates to:
  /// **'¡INCORRECTO! -1 Vida'**
  String get incorrectAlarm;

  /// No description provided for @noFlagsLeft.
  ///
  /// In es, this message translates to:
  /// **'No quedan banderas 🚩'**
  String get noFlagsLeft;

  /// No description provided for @errorMinusLife.
  ///
  /// In es, this message translates to:
  /// **'¡ERROR! -1 Vida'**
  String get errorMinusLife;

  /// No description provided for @failedKeepSearching.
  ///
  /// In es, this message translates to:
  /// **'¡Fallaste! Sigue buscando.'**
  String get failedKeepSearching;

  /// No description provided for @speedIncreased.
  ///
  /// In es, this message translates to:
  /// **'¡VELOCIDAD AUMENTADA!'**
  String get speedIncreased;

  /// No description provided for @crashMinusLife.
  ///
  /// In es, this message translates to:
  /// **'¡CRASH! -1 Vida. Tiempo reiniciado.'**
  String get crashMinusLife;

  /// No description provided for @modesTitle.
  ///
  /// In es, this message translates to:
  /// **'MODOS'**
  String get modesTitle;

  /// No description provided for @howToPlayToday.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo deseas jugar hoy?'**
  String get howToPlayToday;

  /// No description provided for @presencialMode.
  ///
  /// In es, this message translates to:
  /// **'MODO PRESENCIAL'**
  String get presencialMode;

  /// No description provided for @presencialDesc.
  ///
  /// In es, this message translates to:
  /// **'Aventura real con GPS y códigos QR.'**
  String get presencialDesc;

  /// No description provided for @onlineDesc.
  ///
  /// In es, this message translates to:
  /// **'Juega desde cualquier lugar.'**
  String get onlineDesc;

  /// No description provided for @verificationRequiredTitle.
  ///
  /// In es, this message translates to:
  /// **'VERIFICACIÓN REQUERIDA'**
  String get verificationRequiredTitle;

  /// No description provided for @verificationRequiredDesc.
  ///
  /// In es, this message translates to:
  /// **'Debes verificar tu correo electrónico antes de acceder a las diferentes secciones.\n\nRevisa tu bandeja de entrada o dirígete a tu perfil para actualizar o reenviar el enlace de verificación.'**
  String get verificationRequiredDesc;

  /// No description provided for @trainingDesc.
  ///
  /// In es, this message translates to:
  /// **'Practica y sube de nivel.'**
  String get trainingDesc;

  /// No description provided for @noCoordsError.
  ///
  /// In es, this message translates to:
  /// **'Error: La pista no tiene coordenadas definidas.'**
  String get noCoordsError;

  /// No description provided for @clueNotFoundError.
  ///
  /// In es, this message translates to:
  /// **'Error: Pista no encontrada.'**
  String get clueNotFoundError;

  /// No description provided for @locationDisabled.
  ///
  /// In es, this message translates to:
  /// **'Los servicios de ubicación están desactivados.'**
  String get locationDisabled;

  /// No description provided for @locationDenied.
  ///
  /// In es, this message translates to:
  /// **'Permiso de ubicación denegado.'**
  String get locationDenied;

  /// No description provided for @locationPermanentlyDenied.
  ///
  /// In es, this message translates to:
  /// **'Los permisos de ubicación están denegados permanentemente.'**
  String get locationPermanentlyDenied;

  /// No description provided for @locationFound.
  ///
  /// In es, this message translates to:
  /// **'¡Ubicación Encontrada!'**
  String get locationFound;

  /// No description provided for @coldLabel.
  ///
  /// In es, this message translates to:
  /// **'❄️ FRÍO'**
  String get coldLabel;

  /// No description provided for @lukewarmLabel.
  ///
  /// In es, this message translates to:
  /// **'🌡️ TIBIO'**
  String get lukewarmLabel;

  /// No description provided for @hotLabel.
  ///
  /// In es, this message translates to:
  /// **'🔥 CALIENTE'**
  String get hotLabel;

  /// No description provided for @veryNearLabel.
  ///
  /// In es, this message translates to:
  /// **'🎯 ¡MUY CERCA!'**
  String get veryNearLabel;

  /// No description provided for @metersLabel.
  ///
  /// In es, this message translates to:
  /// **'metros'**
  String get metersLabel;

  /// No description provided for @approachLocationHint.
  ///
  /// In es, this message translates to:
  /// **'Acércate a la ubicación indicada para desbloquear.'**
  String get approachLocationHint;

  /// No description provided for @scanQrTitle.
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR QR'**
  String get scanQrTitle;

  /// No description provided for @findClueQrHint.
  ///
  /// In es, this message translates to:
  /// **'Busca el código QR de la pista'**
  String get findClueQrHint;

  /// No description provided for @pointCameraQrHint.
  ///
  /// In es, this message translates to:
  /// **'Apunta la cámara al código QR'**
  String get pointCameraQrHint;

  /// No description provided for @automaticScanHint.
  ///
  /// In es, this message translates to:
  /// **'El escaneo es automático'**
  String get automaticScanHint;

  /// No description provided for @processingLabel.
  ///
  /// In es, this message translates to:
  /// **'Procesando...'**
  String get processingLabel;

  /// No description provided for @minigameLoadError.
  ///
  /// In es, this message translates to:
  /// **'Error: No se pudo cargar el misión. {error}'**
  String minigameLoadError(String error);

  /// No description provided for @cooldownActiveTitle.
  ///
  /// In es, this message translates to:
  /// **'Cooldown activo'**
  String get cooldownActiveTitle;

  /// No description provided for @waitCooldownDesc.
  ///
  /// In es, this message translates to:
  /// **'Espera {seconds} s para volver a entrar al misión.'**
  String waitCooldownDesc(String seconds);

  /// No description provided for @nextButton.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get nextButton;

  /// No description provided for @storyTitle.
  ///
  /// In es, this message translates to:
  /// **'Protocolo Asthoria'**
  String get storyTitle;

  /// No description provided for @storySubtitle.
  ///
  /// In es, this message translates to:
  /// **'El Salto del Tiempo'**
  String get storySubtitle;

  /// No description provided for @storyDescription.
  ///
  /// In es, this message translates to:
  /// **'Año 2412. Te despiertas en una ciudad de neón y metal frío. No recuerdas cómo llegaste aquí, pero tu armadura de caballero desentona con las pantallas holográficas que te rodean.\n\nUn anciano que se hace llamar \"El Arquitecto\" te contacta por un visor: un experimento de alquimia prohibida te lanzó al futuro.\n\nPara volver a tu hogar en el Reino de Asthoria, debes localizar 9 Fallas Temporales (códigos QR) y extraer su energía a través de simulaciones de datos.'**
  String get storyDescription;

  /// No description provided for @skipButton.
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get skipButton;

  /// No description provided for @startButton.
  ///
  /// In es, this message translates to:
  /// **'COMENZAR'**
  String get startButton;

  /// No description provided for @noBalance.
  ///
  /// In es, this message translates to:
  /// **'Sin Saldo'**
  String get noBalance;

  /// No description provided for @limitReachedMsg.
  ///
  /// In es, this message translates to:
  /// **'Límite alcanzado: máximo {count} {name} por evento.'**
  String limitReachedMsg(String count, String name);

  /// No description provided for @purchaseSuccessMsg.
  ///
  /// In es, this message translates to:
  /// **'¡{name} comprado con {price} tréboles!'**
  String purchaseSuccessMsg(String name, String price);

  /// No description provided for @historyTitle.
  ///
  /// In es, this message translates to:
  /// **'HISTORIAL'**
  String get historyTitle;

  /// No description provided for @filterSuccessful.
  ///
  /// In es, this message translates to:
  /// **'Exitoso'**
  String get filterSuccessful;

  /// No description provided for @filterPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get filterPending;

  /// No description provided for @filterCancelled.
  ///
  /// In es, this message translates to:
  /// **'Cancelado'**
  String get filterCancelled;

  /// No description provided for @filterExpired.
  ///
  /// In es, this message translates to:
  /// **'Expirado'**
  String get filterExpired;

  /// No description provided for @paymentCompleted.
  ///
  /// In es, this message translates to:
  /// **'Pago completado. Actualizando...'**
  String get paymentCompleted;

  /// No description provided for @stripeNotAvailable.
  ///
  /// In es, this message translates to:
  /// **'Los pagos no están disponibles en esta plataforma.'**
  String get stripeNotAvailable;

  /// No description provided for @resumingPayment.
  ///
  /// In es, this message translates to:
  /// **'Retomando pago...'**
  String get resumingPayment;

  /// No description provided for @unknownError.
  ///
  /// In es, this message translates to:
  /// **'Error desconocido'**
  String get unknownError;

  /// No description provided for @invalidServerResponse.
  ///
  /// In es, this message translates to:
  /// **'Respuesta inválida del servidor'**
  String get invalidServerResponse;

  /// No description provided for @couldNotOpenPaymentUrl.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la URL de pago'**
  String get couldNotOpenPaymentUrl;

  /// No description provided for @couldNotRecoverPaymentData.
  ///
  /// In es, this message translates to:
  /// **'No se pudo recuperar los datos de pago. Intenta crear una nueva compra.'**
  String get couldNotRecoverPaymentData;

  /// No description provided for @completePaymentWebWarning.
  ///
  /// In es, this message translates to:
  /// **'Para completar este pago en web, por favor crea una nueva compra.'**
  String get completePaymentWebWarning;

  /// No description provided for @paymentCompletedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Pago completado exitosamente. Actualizando...'**
  String get paymentCompletedSuccess;

  /// No description provided for @paymentVerified.
  ///
  /// In es, this message translates to:
  /// **'¡Pago verificado! Actualizando saldo...'**
  String get paymentVerified;

  /// No description provided for @expiresShort.
  ///
  /// In es, this message translates to:
  /// **'Expira'**
  String get expiresShort;

  /// No description provided for @noMovementsYet.
  ///
  /// In es, this message translates to:
  /// **'No tienes movimientos aún.'**
  String get noMovementsYet;

  /// No description provided for @noTransactionsFilter.
  ///
  /// In es, this message translates to:
  /// **'No hay transacciones'**
  String get noTransactionsFilter;

  /// No description provided for @cancellingWithdrawal.
  ///
  /// In es, this message translates to:
  /// **'Cancelando retiro y devolviendo saldo...'**
  String get cancellingWithdrawal;

  /// No description provided for @cancellingOrder.
  ///
  /// In es, this message translates to:
  /// **'Cancelando orden...'**
  String get cancellingOrder;

  /// No description provided for @errorLoadingHistory.
  ///
  /// In es, this message translates to:
  /// **'Error cargando historial: {error}'**
  String errorLoadingHistory(String error);

  /// No description provided for @completePayment.
  ///
  /// In es, this message translates to:
  /// **'Completar Pago'**
  String get completePayment;

  /// No description provided for @viewInvoice.
  ///
  /// In es, this message translates to:
  /// **'Ver Factura'**
  String get viewInvoice;

  /// No description provided for @openPaymentGateway.
  ///
  /// In es, this message translates to:
  /// **'Abrir pasarela de pago'**
  String get openPaymentGateway;

  /// No description provided for @iAlreadyCompletedPayment.
  ///
  /// In es, this message translates to:
  /// **'Ya completé mi pago'**
  String get iAlreadyCompletedPayment;

  /// No description provided for @initializingPaymentEngine.
  ///
  /// In es, this message translates to:
  /// **'Inicializando motor de pagos...'**
  String get initializingPaymentEngine;

  /// No description provided for @welcomeTitle.
  ///
  /// In es, this message translates to:
  /// **'¡Bienvenido!'**
  String get welcomeTitle;

  /// No description provided for @shopWelcomeDesc.
  ///
  /// In es, this message translates to:
  /// **'Compra poderes para tu aventura'**
  String get shopWelcomeDesc;

  /// No description provided for @insufficientCoins.
  ///
  /// In es, this message translates to:
  /// **'No tienes suficientes monedas para esta cantidad'**
  String get insufficientCoins;

  /// No description provided for @purchaseSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Compra Exitosa!'**
  String get purchaseSuccess;

  /// No description provided for @purchasesSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Compras Exitosas!'**
  String get purchasesSuccess;

  /// No description provided for @obtainedItem.
  ///
  /// In es, this message translates to:
  /// **'Has obtenido {count} x {name}'**
  String obtainedItem(String count, String name);

  /// No description provided for @shopErrorEvent.
  ///
  /// In es, this message translates to:
  /// **'Error: Debes estar en un evento para comprar.'**
  String get shopErrorEvent;

  /// No description provided for @somePurchasesFailed.
  ///
  /// In es, this message translates to:
  /// **'Algunas compras fallaron o alcanzaste un límite.'**
  String get somePurchasesFailed;

  /// No description provided for @betVictoryCommission.
  ///
  /// In es, this message translates to:
  /// **'COMISION POR APUESTAS A TU VICTORIA'**
  String get betVictoryCommission;

  /// No description provided for @attackCommission.
  ///
  /// In es, this message translates to:
  /// **'COMISIÓN POR ATAQUE'**
  String get attackCommission;

  /// No description provided for @prizeObtained.
  ///
  /// In es, this message translates to:
  /// **'PREMIO OBTENIDO'**
  String get prizeObtained;

  /// No description provided for @betWinnings.
  ///
  /// In es, this message translates to:
  /// **'GANANCIA DE APUESTA'**
  String get betWinnings;

  /// No description provided for @powerPurchase.
  ///
  /// In es, this message translates to:
  /// **'COMPRA DE PODER'**
  String get powerPurchase;

  /// No description provided for @eventEntry.
  ///
  /// In es, this message translates to:
  /// **'ENTRADA A EVENTO'**
  String get eventEntry;

  /// No description provided for @cloverPayment.
  ///
  /// In es, this message translates to:
  /// **'PAGO CON TRÉBOLES'**
  String get cloverPayment;

  /// No description provided for @cloverPurchase.
  ///
  /// In es, this message translates to:
  /// **'COMPRA DE TRÉBOLES'**
  String get cloverPurchase;

  /// No description provided for @balanceWithdrawal.
  ///
  /// In es, this message translates to:
  /// **'RETIRO DE SALDO'**
  String get balanceWithdrawal;

  /// No description provided for @balanceRecharge.
  ///
  /// In es, this message translates to:
  /// **'RECARGA DE SALDO'**
  String get balanceRecharge;

  /// No description provided for @genericTransaction.
  ///
  /// In es, this message translates to:
  /// **'TRANSACCIÓN'**
  String get genericTransaction;

  /// No description provided for @securePayment.
  ///
  /// In es, this message translates to:
  /// **'Pago Seguro'**
  String get securePayment;

  /// No description provided for @webviewWebNotice.
  ///
  /// In es, this message translates to:
  /// **'La pasarela de pagos se abre en una pestaña nueva por seguridad del navegador.'**
  String get webviewWebNotice;

  /// No description provided for @webviewLaunchErrorManual.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir automáticamente la pasarela. Usa el botón para reintentar.'**
  String get webviewLaunchErrorManual;

  /// No description provided for @webviewLaunchErrorTabs.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la pasarela en una nueva pestaña. Usa el botón para reintentar.'**
  String get webviewLaunchErrorTabs;

  /// No description provided for @availableProducts.
  ///
  /// In es, this message translates to:
  /// **'Productos Disponibles'**
  String get availableProducts;

  /// No description provided for @noProductsAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay productos disponibles por el momento.'**
  String get noProductsAvailable;

  /// No description provided for @insufficientBalanceToProcess.
  ///
  /// In es, this message translates to:
  /// **'Saldo insuficiente al procesar el pago.'**
  String get insufficientBalanceToProcess;

  /// No description provided for @errorProcessingPayment.
  ///
  /// In es, this message translates to:
  /// **'Error procesando el pago.'**
  String get errorProcessingPayment;

  /// No description provided for @bet.
  ///
  /// In es, this message translates to:
  /// **'Apostar'**
  String get bet;

  /// No description provided for @myBets.
  ///
  /// In es, this message translates to:
  /// **'Mis Apuestas'**
  String get myBets;

  /// No description provided for @devBypassTitle.
  ///
  /// In es, this message translates to:
  /// **'Bypass de Desarrollo'**
  String get devBypassTitle;

  /// No description provided for @devBypassDesc.
  ///
  /// In es, this message translates to:
  /// **'¿Saltar la validación QR? Este bypass solo está disponible para administradores.'**
  String get devBypassDesc;

  /// No description provided for @devSkipQR.
  ///
  /// In es, this message translates to:
  /// **'DEV: Saltar QR'**
  String get devSkipQR;

  /// No description provided for @confirm.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get confirm;

  /// No description provided for @cancelOrderTitle.
  ///
  /// In es, this message translates to:
  /// **'Cancelar Orden'**
  String get cancelOrderTitle;

  /// No description provided for @yesCancelLabel.
  ///
  /// In es, this message translates to:
  /// **'SÍ, CANCELAR'**
  String get yesCancelLabel;

  /// No description provided for @upsSomethingFailed.
  ///
  /// In es, this message translates to:
  /// **'¡UPS! ALGO FALLÓ'**
  String get upsSomethingFailed;

  /// No description provided for @anomalyDetected.
  ///
  /// In es, this message translates to:
  /// **'ANOMALÍA DETECTADA'**
  String get anomalyDetected;

  /// No description provided for @userNotIdentified.
  ///
  /// In es, this message translates to:
  /// **'Usuario no identificado'**
  String get userNotIdentified;

  /// No description provided for @errorUpdating.
  ///
  /// In es, this message translates to:
  /// **'Error actualizando'**
  String get errorUpdating;

  /// No description provided for @defenseInUse.
  ///
  /// In es, this message translates to:
  /// **'Defensa en uso'**
  String get defenseInUse;

  /// No description provided for @globalStoreName.
  ///
  /// In es, this message translates to:
  /// **'Tienda Global'**
  String get globalStoreName;

  /// No description provided for @globalStoreDesc.
  ///
  /// In es, this message translates to:
  /// **'Catálogo de poderes disponibles para el evento online.'**
  String get globalStoreDesc;

  /// No description provided for @mall.
  ///
  /// In es, this message translates to:
  /// **'Mall'**
  String get mall;

  /// No description provided for @goToMall.
  ///
  /// In es, this message translates to:
  /// **'Ir al Mall'**
  String get goToMall;

  /// No description provided for @noGamePlayerIdTitle.
  ///
  /// In es, this message translates to:
  /// **'Sin gamePlayerId'**
  String get noGamePlayerIdTitle;

  /// No description provided for @noGamePlayerIdMessage.
  ///
  /// In es, this message translates to:
  /// **'Aún no entras al evento activo'**
  String get noGamePlayerIdMessage;

  /// No description provided for @errorSendingBlur.
  ///
  /// In es, this message translates to:
  /// **'Error enviando Pantalla Borrosa: {error}'**
  String errorSendingBlur(String error);

  /// No description provided for @noVictimsTitle.
  ///
  /// In es, this message translates to:
  /// **'Sin Víctimas'**
  String get noVictimsTitle;

  /// No description provided for @noVictimsMessage.
  ///
  /// In es, this message translates to:
  /// **'No hay otros jugadores disponibles para sabotear.'**
  String get noVictimsMessage;

  /// No description provided for @selectYourVictim.
  ///
  /// In es, this message translates to:
  /// **'SELECCIONA TU VÍCTIMA'**
  String get selectYourVictim;

  /// No description provided for @rivalNoGamePlayerId.
  ///
  /// In es, this message translates to:
  /// **'El rival no tiene gamePlayerId'**
  String get rivalNoGamePlayerId;

  /// No description provided for @attackSentTo.
  ///
  /// In es, this message translates to:
  /// **'¡Ataque enviado correctamente a {name}!'**
  String attackSentTo(String name);

  /// No description provided for @powerActivated.
  ///
  /// In es, this message translates to:
  /// **'¡{name} activado correctamente!'**
  String powerActivated(String name);

  /// No description provided for @cannotUsePowerFinished.
  ///
  /// In es, this message translates to:
  /// **'⚠️ No puedes usar poderes porque ya terminaste la carrera.'**
  String get cannotUsePowerFinished;

  /// No description provided for @targetFinished.
  ///
  /// In es, this message translates to:
  /// **'⚠️ El objetivo ya terminó la carrera.'**
  String get targetFinished;

  /// No description provided for @errorUsingItem.
  ///
  /// In es, this message translates to:
  /// **'Error: No se pudo usar el objeto (¿Sin munición o error de conexión?)'**
  String get errorUsingItem;

  /// No description provided for @visitStoreToBuy.
  ///
  /// In es, this message translates to:
  /// **'Visita La Tiendita para comprar poderes'**
  String get visitStoreToBuy;

  /// No description provided for @attackSent.
  ///
  /// In es, this message translates to:
  /// **'¡ATAQUE ENVIADO!'**
  String get attackSent;

  /// No description provided for @usedLabel.
  ///
  /// In es, this message translates to:
  /// **'¡USADO!'**
  String get usedLabel;

  /// No description provided for @launchedLabel.
  ///
  /// In es, this message translates to:
  /// **'¡LANZADO!'**
  String get launchedLabel;

  /// No description provided for @targetLabel.
  ///
  /// In es, this message translates to:
  /// **'Objetivo: {name}'**
  String targetLabel(String name);

  /// No description provided for @operationCancelled.
  ///
  /// In es, this message translates to:
  /// **'Operación cancelada o pendiente.'**
  String get operationCancelled;

  /// No description provided for @notAuthenticated.
  ///
  /// In es, this message translates to:
  /// **'Error: No hay usuario autenticado.'**
  String get notAuthenticated;

  /// No description provided for @scanQR.
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR QR'**
  String get scanQR;

  /// No description provided for @errorCreatingStripeAccount.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear la cuenta de Stripe'**
  String get errorCreatingStripeAccount;

  /// No description provided for @errorGeneratingOnboardingLink.
  ///
  /// In es, this message translates to:
  /// **'No se pudo generar el enlace de registro'**
  String get errorGeneratingOnboardingLink;

  /// No description provided for @errorOpeningBrowser.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el navegador'**
  String get errorOpeningBrowser;

  /// No description provided for @errorCancelling.
  ///
  /// In es, this message translates to:
  /// **'Error al cancelar'**
  String get errorCancelling;

  /// No description provided for @paymentMethodNotAvailable.
  ///
  /// In es, this message translates to:
  /// **'Método no disponible por el momento'**
  String get paymentMethodNotAvailable;

  /// No description provided for @noWithdrawalPlans.
  ///
  /// In es, this message translates to:
  /// **'No hay planes de retiro disponibles'**
  String get noWithdrawalPlans;

  /// No description provided for @exchangeMaintenanceTitle.
  ///
  /// In es, this message translates to:
  /// **'El sistema de cambio está en mantenimiento temporal.'**
  String get exchangeMaintenanceTitle;

  /// No description provided for @exchangeMaintenanceDesc.
  ///
  /// In es, this message translates to:
  /// **'Los retiros no están disponibles en este momento.'**
  String get exchangeMaintenanceDesc;

  /// No description provided for @confirmWithdrawal.
  ///
  /// In es, this message translates to:
  /// **'Confirmar Retiro'**
  String get confirmWithdrawal;

  /// No description provided for @inMaintenance.
  ///
  /// In es, this message translates to:
  /// **'En Mantenimiento'**
  String get inMaintenance;

  /// No description provided for @withdrawalInProcess.
  ///
  /// In es, this message translates to:
  /// **'Retiro en proceso. Se confirmara pronto.'**
  String get withdrawalInProcess;

  /// No description provided for @withdrawalSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Retiro procesado exitosamente!'**
  String get withdrawalSuccess;

  /// No description provided for @stripeVerified.
  ///
  /// In es, this message translates to:
  /// **'Cuenta de Stripe Verificada'**
  String get stripeVerified;

  /// No description provided for @completeStripeRegistration.
  ///
  /// In es, this message translates to:
  /// **'COMPLETAR REGISTRO STRIPE'**
  String get completeStripeRegistration;

  /// No description provided for @receiveStripePayments.
  ///
  /// In es, this message translates to:
  /// **'RECIBIR PAGOS POR STRIPE'**
  String get receiveStripePayments;

  /// No description provided for @missingStripeData.
  ///
  /// In es, this message translates to:
  /// **'Faltan datos para habilitar tus cobros automáticamente.'**
  String get missingStripeData;

  /// No description provided for @linkStripeAccount.
  ///
  /// In es, this message translates to:
  /// **'Vincula tu cuenta para retirar tus premios de forma instantánea.'**
  String get linkStripeAccount;

  /// No description provided for @continueLabel.
  ///
  /// In es, this message translates to:
  /// **'CONTINUAR'**
  String get continueLabel;

  /// No description provided for @linkNow.
  ///
  /// In es, this message translates to:
  /// **'VINCULAR AHORA'**
  String get linkNow;

  /// No description provided for @automatedStripeNote.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta está vinculada. El dinero se enviará automáticamente a tu balance de Stripe.'**
  String get automatedStripeNote;

  /// No description provided for @fakeGpsTitle.
  ///
  /// In es, this message translates to:
  /// **'⛔ Ubicación Falsa'**
  String get fakeGpsTitle;

  /// No description provided for @errorJoiningEvent.
  ///
  /// In es, this message translates to:
  /// **'Error al inscribirse. Intenta de nuevo.'**
  String get errorJoiningEvent;

  /// No description provided for @eventFullTitle.
  ///
  /// In es, this message translates to:
  /// **'¡EVENTO LLENO!'**
  String get eventFullTitle;

  /// No description provided for @eventFullDesc.
  ///
  /// In es, this message translates to:
  /// **'El cupo de jugadores activos ({max}) ha sido alcanzado.'**
  String eventFullDesc(int max);

  /// No description provided for @spectatorAlternative.
  ///
  /// In es, this message translates to:
  /// **'No te preocupes, aún puedes vivir la experiencia desde el modo espectador.'**
  String get spectatorAlternative;

  /// No description provided for @spectatorModeCaps.
  ///
  /// In es, this message translates to:
  /// **'MODO ESPECTADOR'**
  String get spectatorModeCaps;

  /// No description provided for @backToHomeCaps.
  ///
  /// In es, this message translates to:
  /// **'VOLVER AL INICIO'**
  String get backToHomeCaps;

  /// No description provided for @suspendedObserve.
  ///
  /// In es, this message translates to:
  /// **'🚫 SUSPENDIDO - OBSERVAR'**
  String get suspendedObserve;

  /// No description provided for @allModality.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get allModality;

  /// No description provided for @presencialModality.
  ///
  /// In es, this message translates to:
  /// **'Presencial'**
  String get presencialModality;

  /// No description provided for @onlineModality.
  ///
  /// In es, this message translates to:
  /// **'Online'**
  String get onlineModality;

  /// No description provided for @modes.
  ///
  /// In es, this message translates to:
  /// **'Modalidades'**
  String get modes;

  /// No description provided for @store.
  ///
  /// In es, this message translates to:
  /// **'Tienda'**
  String get store;

  /// No description provided for @exitApp.
  ///
  /// In es, this message translates to:
  /// **'Salir de la App'**
  String get exitApp;

  /// No description provided for @comingSoonCaps.
  ///
  /// In es, this message translates to:
  /// **'PRÓXIMAMENTE'**
  String get comingSoonCaps;

  /// No description provided for @errorUsingPower.
  ///
  /// In es, this message translates to:
  /// **'Error al usar el poder'**
  String get errorUsingPower;

  /// No description provided for @noActivePlayers.
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores activos'**
  String get noActivePlayers;

  /// No description provided for @congratulations.
  ///
  /// In es, this message translates to:
  /// **'¡FELICIDADES!'**
  String get congratulations;

  /// No description provided for @results.
  ///
  /// In es, this message translates to:
  /// **'Resultados'**
  String get results;

  /// No description provided for @youHaveWon.
  ///
  /// In es, this message translates to:
  /// **'Has ganado {amount}'**
  String youHaveWon(String amount);

  /// No description provided for @noPrizesWon.
  ///
  /// In es, this message translates to:
  /// **'No obtuviste premios en este evento.'**
  String get noPrizesWon;

  /// No description provided for @powerShop.
  ///
  /// In es, this message translates to:
  /// **'TIENDA DE PODERES'**
  String get powerShop;

  /// No description provided for @noPowersAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay poderes disponibles'**
  String get noPowersAvailable;

  /// No description provided for @maxed.
  ///
  /// In es, this message translates to:
  /// **'MÁXIMO'**
  String get maxed;

  /// No description provided for @buyPowerQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Comprar {name}?'**
  String buyPowerQuestion(String name);

  /// No description provided for @priceWithClovers.
  ///
  /// In es, this message translates to:
  /// **'{amount} tréboles'**
  String priceWithClovers(String amount);

  /// No description provided for @yourBalance.
  ///
  /// In es, this message translates to:
  /// **'Tu saldo: {amount}'**
  String yourBalance(String amount);

  /// No description provided for @cloversPremiumWarning.
  ///
  /// In es, this message translates to:
  /// **'Los tréboles son moneda premium'**
  String get cloversPremiumWarning;

  /// No description provided for @insufficientCloversStore.
  ///
  /// In es, this message translates to:
  /// **'Tréboles insuficientes. Recarga en la tienda.'**
  String get insufficientCloversStore;

  /// No description provided for @transactionFailed.
  ///
  /// In es, this message translates to:
  /// **'La transacción no pudo completarse'**
  String get transactionFailed;

  /// No description provided for @powerFreeze.
  ///
  /// In es, this message translates to:
  /// **'Congelar'**
  String get powerFreeze;

  /// No description provided for @powerShield.
  ///
  /// In es, this message translates to:
  /// **'Escudo'**
  String get powerShield;

  /// No description provided for @powerInvisibility.
  ///
  /// In es, this message translates to:
  /// **'Invisible'**
  String get powerInvisibility;

  /// No description provided for @powerLifeSteal.
  ///
  /// In es, this message translates to:
  /// **'Robar Vida'**
  String get powerLifeSteal;

  /// No description provided for @powerBlurScreen.
  ///
  /// In es, this message translates to:
  /// **'Difuminar'**
  String get powerBlurScreen;

  /// No description provided for @powerReturn.
  ///
  /// In es, this message translates to:
  /// **'Retornar'**
  String get powerReturn;

  /// No description provided for @powerBlackScreen.
  ///
  /// In es, this message translates to:
  /// **'Pantalla Negra'**
  String get powerBlackScreen;

  /// No description provided for @powerExtraLife.
  ///
  /// In es, this message translates to:
  /// **'Vida Extra'**
  String get powerExtraLife;

  /// No description provided for @trainingCompleted.
  ///
  /// In es, this message translates to:
  /// **'¡ENTRENAMIENTO COMPLETADO!'**
  String get trainingCompleted;

  /// No description provided for @cloverCollectedMsg.
  ///
  /// In es, this message translates to:
  /// **'¡Trébol Dorado {current} de {total} recolectado!'**
  String cloverCollectedMsg(String current, String total);

  /// No description provided for @nextLocation.
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE UBICACIÓN'**
  String get nextLocation;

  /// No description provided for @masteredMinigameTraining.
  ///
  /// In es, this message translates to:
  /// **'Has dominado este misión en modo entrenamiento.'**
  String get masteredMinigameTraining;

  /// No description provided for @nextMissionUnlocked.
  ///
  /// In es, this message translates to:
  /// **'¡Siguiente misión desbloqueada en el mapa!'**
  String get nextMissionUnlocked;

  /// No description provided for @backToMap.
  ///
  /// In es, this message translates to:
  /// **'VOLVER AL MAPA'**
  String get backToMap;

  /// No description provided for @errorLabel.
  ///
  /// In es, this message translates to:
  /// **'Error'**
  String get errorLabel;

  /// No description provided for @quickShop.
  ///
  /// In es, this message translates to:
  /// **'TIENDA RÁPIDA'**
  String get quickShop;

  /// No description provided for @player.
  ///
  /// In es, this message translates to:
  /// **'Jugador'**
  String get player;

  /// No description provided for @itemPurchasedMsg.
  ///
  /// In es, this message translates to:
  /// **'{icon} {name} comprado'**
  String itemPurchasedMsg(String icon, String name);

  /// No description provided for @max.
  ///
  /// In es, this message translates to:
  /// **'MÁX'**
  String get max;

  /// No description provided for @allMissionsCompleted.
  ///
  /// In es, this message translates to:
  /// **'¡Has completado todas las misiones!'**
  String get allMissionsCompleted;

  /// No description provided for @go.
  ///
  /// In es, this message translates to:
  /// **'¡YA!'**
  String get go;

  /// No description provided for @letsPlay.
  ///
  /// In es, this message translates to:
  /// **'¡A JUGAR!'**
  String get letsPlay;

  /// No description provided for @errorNetwork.
  ///
  /// In es, this message translates to:
  /// **'Revisa tu conexión a internet, la aventura no puede comenzar sin conexión.'**
  String get errorNetwork;

  /// No description provided for @errorEmailRegistered.
  ///
  /// In es, this message translates to:
  /// **'Este correo ya está registrado. Intenta iniciar sesión.'**
  String get errorEmailRegistered;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In es, this message translates to:
  /// **'Credenciales incorrectas. Verifica tu email y contraseña.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorUserNotFound.
  ///
  /// In es, this message translates to:
  /// **'No existe una cuenta con este correo electrónico.'**
  String get errorUserNotFound;

  /// No description provided for @errorPasswordTooShort.
  ///
  /// In es, this message translates to:
  /// **'La contraseña es muy corta.'**
  String get errorPasswordTooShort;

  /// No description provided for @errorPasswordSameAsOld.
  ///
  /// In es, this message translates to:
  /// **'La nueva contraseña debe ser diferente a la anterior.'**
  String get errorPasswordSameAsOld;

  /// No description provided for @errorAccountSuspended.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta ha sido suspendida permanentemente.'**
  String get errorAccountSuspended;

  /// No description provided for @errorUnexpected.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error inesperado ({message})'**
  String errorUnexpected(String message);

  /// No description provided for @stripePaymentFailed.
  ///
  /// In es, this message translates to:
  /// **'El pago falló: {message}'**
  String stripePaymentFailed(String message);

  /// No description provided for @stripeViewMore.
  ///
  /// In es, this message translates to:
  /// **'VER MÁS'**
  String get stripeViewMore;

  /// No description provided for @stripeRejectionDetail.
  ///
  /// In es, this message translates to:
  /// **'Detalle del Rechazo'**
  String get stripeRejectionDetail;

  /// No description provided for @stripeErrorCode.
  ///
  /// In es, this message translates to:
  /// **'Código de Error: {code}'**
  String stripeErrorCode(String code);

  /// No description provided for @stripeDeclineReason.
  ///
  /// In es, this message translates to:
  /// **'Razón del Rechazo: {reason}'**
  String stripeDeclineReason(String reason);

  /// No description provided for @stripeStripeMessage.
  ///
  /// In es, this message translates to:
  /// **'Mensaje de la Pasarela: {message}'**
  String stripeStripeMessage(String message);

  /// No description provided for @stripeSuggestion.
  ///
  /// In es, this message translates to:
  /// **'Verifica tu saldo o contacta a tu banco.'**
  String get stripeSuggestion;

  /// No description provided for @stripeUnderstood.
  ///
  /// In es, this message translates to:
  /// **'ENTENDIDO'**
  String get stripeUnderstood;

  /// No description provided for @stripeProcessError.
  ///
  /// In es, this message translates to:
  /// **'Error de Procesamiento'**
  String get stripeProcessError;

  /// No description provided for @stripeUnexpectedError.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error inesperado durante el pago.'**
  String get stripeUnexpectedError;

  /// No description provided for @missionUnlocked.
  ///
  /// In es, this message translates to:
  /// **'¡Siguiente misión desbloqueada en el mapa!'**
  String get missionUnlocked;

  /// No description provided for @mineDetonated.
  ///
  /// In es, this message translates to:
  /// **'¡Mina detonada! Escudos restantes: {count}'**
  String mineDetonated(String count);

  /// No description provided for @genericErrorMinusLife.
  ///
  /// In es, this message translates to:
  /// **'¡ERROR! -1 Vida'**
  String get genericErrorMinusLife;

  /// No description provided for @incorrectMinusLife.
  ///
  /// In es, this message translates to:
  /// **'¡INCORRECTO! -1 Vida'**
  String get incorrectMinusLife;

  /// No description provided for @targetAlreadyFinished.
  ///
  /// In es, this message translates to:
  /// **'El objetivo ya terminó la carrera.'**
  String get targetAlreadyFinished;

  /// No description provided for @noMoreFlags.
  ///
  /// In es, this message translates to:
  /// **'No quedan banderas 🚩'**
  String get noMoreFlags;

  /// No description provided for @timeUp.
  ///
  /// In es, this message translates to:
  /// **'¡Tiempo agotado!'**
  String get timeUp;

  /// No description provided for @boomNoShields.
  ///
  /// In es, this message translates to:
  /// **'¡BOOM! Te quedaste sin escudos.'**
  String get boomNoShields;

  /// No description provided for @outOfGlobalLives.
  ///
  /// In es, this message translates to:
  /// **'Te has quedado sin vidas globales.'**
  String get outOfGlobalLives;

  /// No description provided for @explosionTitle.
  ///
  /// In es, this message translates to:
  /// **'¡EXPLOSIÓN!'**
  String get explosionTitle;

  /// No description provided for @lostALifeMsg.
  ///
  /// In es, this message translates to:
  /// **'{reason}\nHas perdido 1 vida.'**
  String lostALifeMsg(String reason);

  /// No description provided for @livesObtained.
  ///
  /// In es, this message translates to:
  /// **'¡VIDAS OBTENIDAS!'**
  String get livesObtained;

  /// No description provided for @canContinuePlaying.
  ///
  /// In es, this message translates to:
  /// **'Puedes continuar jugando.'**
  String get canContinuePlaying;

  /// No description provided for @tapToOpenLongPressToFlag.
  ///
  /// In es, this message translates to:
  /// **'Toca para abrir. Mantén para marcar 🚩'**
  String get tapToOpenLongPressToFlag;

  /// No description provided for @tapOnlyPrimeNumbers.
  ///
  /// In es, this message translates to:
  /// **'TOCA SOLO LOS NÚMEROS PRIMOS'**
  String get tapOnlyPrimeNumbers;

  /// No description provided for @figuresLabel.
  ///
  /// In es, this message translates to:
  /// **'Cifras: {count} / {total}'**
  String figuresLabel(String count, String total);

  /// No description provided for @outOfTime.
  ///
  /// In es, this message translates to:
  /// **'Se acabó el tiempo.'**
  String get outOfTime;

  /// No description provided for @alarmNotPrime.
  ///
  /// In es, this message translates to:
  /// **'Activaste una alarma (No primo).'**
  String get alarmNotPrime;

  /// No description provided for @lostLifeReason.
  ///
  /// In es, this message translates to:
  /// **'Has perdido 1 vida.'**
  String get lostLifeReason;

  /// No description provided for @liveRace.
  ///
  /// In es, this message translates to:
  /// **'🏁 CARRERA EN VIVO'**
  String get liveRace;

  /// No description provided for @surrender.
  ///
  /// In es, this message translates to:
  /// **'RENDIRSE'**
  String get surrender;

  /// No description provided for @tapAvatarHint.
  ///
  /// In es, this message translates to:
  /// **'👆 Toca un avatar para usar poderes'**
  String get tapAvatarHint;

  /// No description provided for @finishLine.
  ///
  /// In es, this message translates to:
  /// **'META'**
  String get finishLine;

  /// No description provided for @startLine.
  ///
  /// In es, this message translates to:
  /// **'START'**
  String get startLine;

  /// No description provided for @executingPower.
  ///
  /// In es, this message translates to:
  /// **'Ejecutando poder...'**
  String get executingPower;

  /// No description provided for @powerLaunchError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo lanzar el poder'**
  String get powerLaunchError;

  /// No description provided for @youLabel.
  ///
  /// In es, this message translates to:
  /// **'TÚ'**
  String get youLabel;

  /// No description provided for @yourself.
  ///
  /// In es, this message translates to:
  /// **'Ti mismo'**
  String get yourself;

  /// No description provided for @rival.
  ///
  /// In es, this message translates to:
  /// **'Rival'**
  String get rival;

  /// No description provided for @waitingRoomNoPowers.
  ///
  /// In es, this message translates to:
  /// **'⛔ Ya terminaste la carrera. No puedes usar poderes en la sala de espera.'**
  String get waitingRoomNoPowers;

  /// No description provided for @hitWall.
  ///
  /// In es, this message translates to:
  /// **'¡Chocaste con la pared!'**
  String get hitWall;

  /// No description provided for @hitSelf.
  ///
  /// In es, this message translates to:
  /// **'¡Te mordiste la cola!'**
  String get hitSelf;

  /// No description provided for @hitRock.
  ///
  /// In es, this message translates to:
  /// **'¡Chocaste con una roca!'**
  String get hitRock;

  /// No description provided for @crashAttemptsLeft.
  ///
  /// In es, this message translates to:
  /// **'¡Choque! Intentos restantes: {count}. Reiniciando...'**
  String crashAttemptsLeft(String count);

  /// No description provided for @outOfAttempts.
  ///
  /// In es, this message translates to:
  /// **'¡Agotaste tus intentos!'**
  String get outOfAttempts;

  /// No description provided for @failedTitle.
  ///
  /// In es, this message translates to:
  /// **'¡FALLASTE!'**
  String get failedTitle;

  /// No description provided for @howMuchIs.
  ///
  /// In es, this message translates to:
  /// **'¿CUÁNTO ES EL?'**
  String get howMuchIs;

  /// No description provided for @ofLabel.
  ///
  /// In es, this message translates to:
  /// **'DE'**
  String get ofLabel;

  /// No description provided for @chooseResult.
  ///
  /// In es, this message translates to:
  /// **'ELIGE EL RESULTADO'**
  String get chooseResult;

  /// No description provided for @progressHeader.
  ///
  /// In es, this message translates to:
  /// **'PROGRESO'**
  String get progressHeader;

  /// No description provided for @timeHeader.
  ///
  /// In es, this message translates to:
  /// **'TIEMPO'**
  String get timeHeader;

  /// No description provided for @wrongCalculationNoLives.
  ///
  /// In es, this message translates to:
  /// **'Cálculo erróneo. Sin vidas.'**
  String get wrongCalculationNoLives;

  /// No description provided for @versionLabel.
  ///
  /// In es, this message translates to:
  /// **'Versión {number}'**
  String versionLabel(String number);

  /// No description provided for @updatesTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Qué hay de nuevo?'**
  String get updatesTitle;

  /// No description provided for @anomaliesDetected.
  ///
  /// In es, this message translates to:
  /// **'Detección de nuevas anomalías corregidas y optimizaciones de red completadas:'**
  String get anomaliesDetected;

  /// No description provided for @performanceImprovements.
  ///
  /// In es, this message translates to:
  /// **'Mejoras de rendimiento y corrección de errores generales.'**
  String get performanceImprovements;

  /// No description provided for @cloverObtained.
  ///
  /// In es, this message translates to:
  /// **'TRÉBOL OBTENIDO'**
  String get cloverObtained;

  /// No description provided for @goldenClover.
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado {number}'**
  String goldenClover(String number);

  /// No description provided for @skipLabel.
  ///
  /// In es, this message translates to:
  /// **'SALTAR'**
  String get skipLabel;

  /// No description provided for @systemUpdated.
  ///
  /// In es, this message translates to:
  /// **'SISTEMA ACTUALIZADO'**
  String get systemUpdated;

  /// No description provided for @receivedAndUnderstood.
  ///
  /// In es, this message translates to:
  /// **'RECIBIDO Y ENTENDIDO'**
  String get receivedAndUnderstood;

  /// No description provided for @incorrectAnswer.
  ///
  /// In es, this message translates to:
  /// **'RESPUESTA INCORRECTA'**
  String get incorrectAnswer;

  /// No description provided for @guessTheMovie.
  ///
  /// In es, this message translates to:
  /// **'ADIVINA LA PELÍCULA'**
  String get guessTheMovie;

  /// No description provided for @failTryAgain.
  ///
  /// In es, this message translates to:
  /// **'¡Fallaste! Sigue buscando.'**
  String get failTryAgain;

  /// No description provided for @avoidBombs.
  ///
  /// In es, this message translates to:
  /// **'¡Evita las bombas!'**
  String get avoidBombs;

  /// No description provided for @drawTitle.
  ///
  /// In es, this message translates to:
  /// **'¡EMPATE!'**
  String get drawTitle;

  /// No description provided for @drawMessage.
  ///
  /// In es, this message translates to:
  /// **'Nadie gana esta ronda.\n¡Inténtalo de nuevo!'**
  String get drawMessage;

  /// No description provided for @fakeGpsDetected.
  ///
  /// In es, this message translates to:
  /// **'Ubicación Falsa Detectada'**
  String get fakeGpsDetected;

  /// No description provided for @verifyCode.
  ///
  /// In es, this message translates to:
  /// **'VERIFICAR CÓDIGO'**
  String get verifyCode;

  /// No description provided for @giftReceived.
  ///
  /// In es, this message translates to:
  /// **'¡{name} te ha regalado un {power}!'**
  String giftReceived(String name, String power);

  /// No description provided for @invalidSession.
  ///
  /// In es, this message translates to:
  /// **'Sesión no válida.'**
  String get invalidSession;

  /// No description provided for @suspendedMessage.
  ///
  /// In es, this message translates to:
  /// **'Estás suspendido de esta competencia. Solo puedes observar.'**
  String get suspendedMessage;

  /// No description provided for @entryFeeMessage.
  ///
  /// In es, this message translates to:
  /// **'Este evento requiere una inscripción de {fee} tréboles'**
  String entryFeeMessage(String fee);

  /// No description provided for @serveCocktail.
  ///
  /// In es, this message translates to:
  /// **'SERVIR CÓCTEL'**
  String get serveCocktail;

  /// No description provided for @criticalError.
  ///
  /// In es, this message translates to:
  /// **'ERROR CRÍTICO'**
  String get criticalError;

  /// No description provided for @syncFailure.
  ///
  /// In es, this message translates to:
  /// **'FALLO DE SINCRONÍA'**
  String get syncFailure;

  /// No description provided for @captureTheNumber.
  ///
  /// In es, this message translates to:
  /// **'CAPTURA EL NÚMERO'**
  String get captureTheNumber;

  /// No description provided for @avoidTheBombs.
  ///
  /// In es, this message translates to:
  /// **'¡Evita las bombas!'**
  String get avoidTheBombs;

  /// No description provided for @loadingChallenge.
  ///
  /// In es, this message translates to:
  /// **'Cargando desafío...'**
  String get loadingChallenge;

  /// No description provided for @whatIsTheCapital.
  ///
  /// In es, this message translates to:
  /// **'¿CUÁL ES LA CAPITAL DE ESTA BANDERA?'**
  String get whatIsTheCapital;

  /// No description provided for @activeShieldMsg.
  ///
  /// In es, this message translates to:
  /// **'Escudo Activo: Bloqueará el próximo ataque'**
  String get activeShieldMsg;

  /// No description provided for @mustLoginToSpectate.
  ///
  /// In es, this message translates to:
  /// **'Debes iniciar sesión para observar.'**
  String get mustLoginToSpectate;

  /// No description provided for @droneCrash.
  ///
  /// In es, this message translates to:
  /// **'¡Dron estrellado!'**
  String get droneCrash;

  /// No description provided for @whichResultIsGreater.
  ///
  /// In es, this message translates to:
  /// **'¿Cuál resultado es MAYOR?'**
  String get whichResultIsGreater;

  /// No description provided for @wrongChoiceNoLives.
  ///
  /// In es, this message translates to:
  /// **'Elección incorrecta. Sin vidas.'**
  String get wrongChoiceNoLives;

  /// No description provided for @changeModeOrExit.
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiar de modo de juego o salir de la aplicación.'**
  String get changeModeOrExit;

  /// No description provided for @storyTitle1.
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 1'**
  String get storyTitle1;

  /// No description provided for @storySubtitle1.
  ///
  /// In es, this message translates to:
  /// **'El Despertar'**
  String get storySubtitle1;

  /// No description provided for @storyTitle2.
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 2'**
  String get storyTitle2;

  /// No description provided for @storySubtitle2.
  ///
  /// In es, this message translates to:
  /// **'El Código de Acceso'**
  String get storySubtitle2;

  /// No description provided for @storyTitle3.
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 3'**
  String get storyTitle3;

  /// No description provided for @storySubtitle3.
  ///
  /// In es, this message translates to:
  /// **'Archivos Históricos'**
  String get storySubtitle3;

  /// No description provided for @storyTitle4.
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 4'**
  String get storyTitle4;

  /// No description provided for @storySubtitle4.
  ///
  /// In es, this message translates to:
  /// **'La Señal Oculta'**
  String get storySubtitle4;

  /// No description provided for @storyTitle5.
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 5'**
  String get storyTitle5;

  /// No description provided for @storySubtitle5.
  ///
  /// In es, this message translates to:
  /// **'Laberinto Urbano'**
  String get storySubtitle5;

  /// No description provided for @storyTitle6.
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 6'**
  String get storyTitle6;

  /// No description provided for @storySubtitle6.
  ///
  /// In es, this message translates to:
  /// **'Realidad Codificada'**
  String get storySubtitle6;

  /// No description provided for @storyTitle7.
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 7'**
  String get storyTitle7;

  /// No description provided for @storySubtitle7.
  ///
  /// In es, this message translates to:
  /// **'El Nexo'**
  String get storySubtitle7;

  /// No description provided for @storyTitle8.
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 8'**
  String get storyTitle8;

  /// No description provided for @storySubtitle8.
  ///
  /// In es, this message translates to:
  /// **'Paradoja Final'**
  String get storySubtitle8;

  /// No description provided for @storyTitle9.
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 9'**
  String get storyTitle9;

  /// No description provided for @storySubtitle9.
  ///
  /// In es, this message translates to:
  /// **'Soberanía Global'**
  String get storySubtitle9;

  /// No description provided for @storyDesc1.
  ///
  /// In es, this message translates to:
  /// **'El mapa de tu reino está corrupto en la base de datos del futuro. Deberás reconstruirlo pieza por pieza para calibrar tu brújula temporal.'**
  String get storyDesc1;

  /// No description provided for @storyDesc2.
  ///
  /// In es, this message translates to:
  /// **'La terminal de seguridad no reconoce tu lenguaje antiguo. Deberás descifrar las palabras clave antes de que el sistema te bloquee permanentemente.'**
  String get storyDesc2;

  /// No description provided for @storyDesc3.
  ///
  /// In es, this message translates to:
  /// **'Para confirmar tu procedencia, el ordenador central te pondrá a prueba sobre los símbolos de los reinos que dejaron de existir hace siglos.'**
  String get storyDesc3;

  /// No description provided for @storyDesc4.
  ///
  /// In es, this message translates to:
  /// **'El camino hacia la zona de carga está plagado de peligros ocultos. Deberás avanzar con extrema precaución para no activar las defensas automáticas.'**
  String get storyDesc4;

  /// No description provided for @storyDesc5.
  ///
  /// In es, this message translates to:
  /// **'Los circuitos de la ciudad están al límite. Deberás navegar por el flujo de información sin tocar las paredes de datos o el sistema colapsará.'**
  String get storyDesc5;

  /// No description provided for @storyDesc6.
  ///
  /// In es, this message translates to:
  /// **'Una imagen de tu castillo está fragmentada por el tiempo. Deberás restaurarla completamente para anclar tu mente al pasado.'**
  String get storyDesc6;

  /// No description provided for @storyDesc7.
  ///
  /// In es, this message translates to:
  /// **'El futuro está intentando engañarte con una copia falsa de tu realidad. Deberás encontrar las anomalías en la matriz para romper el encantamiento.'**
  String get storyDesc7;

  /// No description provided for @storyDesc8.
  ///
  /// In es, this message translates to:
  /// **'Un último ajuste de sistemas antes de la gran apertura del portal. Cada segundo cuenta.'**
  String get storyDesc8;

  /// No description provided for @storyDesc9.
  ///
  /// In es, this message translates to:
  /// **'La realidad se está desmoronando mientras el portal se abre. Deberás estabilizar la brecha cuántica con precisión perfecta para permitir tu regreso a Asthoria.'**
  String get storyDesc9;

  /// No description provided for @establishConnection.
  ///
  /// In es, this message translates to:
  /// **'ESTABLECER CONEXIÓN'**
  String get establishConnection;

  /// No description provided for @calibratingSystems.
  ///
  /// In es, this message translates to:
  /// **'SISTEMAS CALIBRANDO...'**
  String get calibratingSystems;

  /// No description provided for @calculationErrorMinusLife.
  ///
  /// In es, this message translates to:
  /// **'¡ERROR DE CÁLCULO! -1 Vida'**
  String get calculationErrorMinusLife;

  /// No description provided for @incorrectAttemptsLeft.
  ///
  /// In es, this message translates to:
  /// **'Incorrecto. Te quedan {count} intentos.'**
  String incorrectAttemptsLeft(int count);

  /// No description provided for @merchandiseError.
  ///
  /// In es, this message translates to:
  /// **'Error de Mercancía: {message}'**
  String merchandiseError(String message);

  /// No description provided for @errorGeneral.
  ///
  /// In es, this message translates to:
  /// **'Error: {message}'**
  String errorGeneral(String message);

  /// No description provided for @moduleUnderDevelopment.
  ///
  /// In es, this message translates to:
  /// **'Módulo en desarrollo'**
  String get moduleUnderDevelopment;

  /// No description provided for @noProductsConfigured.
  ///
  /// In es, this message translates to:
  /// **'No hay productos configurados aún.'**
  String get noProductsConfigured;

  /// No description provided for @deleteProduct.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Producto'**
  String get deleteProduct;

  /// No description provided for @deleteProductConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas eliminar \'{name}\'?'**
  String deleteProductConfirm(String name);

  /// No description provided for @saveLabel.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR'**
  String get saveLabel;

  /// No description provided for @cancelLabel.
  ///
  /// In es, this message translates to:
  /// **'CANCELAR'**
  String get cancelLabel;

  /// No description provided for @approveLabel.
  ///
  /// In es, this message translates to:
  /// **'APROBAR'**
  String get approveLabel;

  /// No description provided for @rejectLabel.
  ///
  /// In es, this message translates to:
  /// **'RECHAZAR'**
  String get rejectLabel;

  /// No description provided for @markAsSent.
  ///
  /// In es, this message translates to:
  /// **'MARCAR ENVIADO'**
  String get markAsSent;

  /// No description provided for @markAsDelivered.
  ///
  /// In es, this message translates to:
  /// **'MARCAR ENTREGADO'**
  String get markAsDelivered;

  /// No description provided for @whatCountryIsThisFlag.
  ///
  /// In es, this message translates to:
  /// **'¿DE QUÉ PAÍS ES ESTA BANDERA?'**
  String get whatCountryIsThisFlag;

  /// No description provided for @eventLocationNotDefined.
  ///
  /// In es, this message translates to:
  /// **'El evento no tiene ubicación definida.'**
  String get eventLocationNotDefined;

  /// No description provided for @noRedemptionsInStatus.
  ///
  /// In es, this message translates to:
  /// **'No hay solicitudes en este estado.'**
  String get noRedemptionsInStatus;

  /// No description provided for @bronzeLevel.
  ///
  /// In es, this message translates to:
  /// **'BRONCE (Básico)'**
  String get bronzeLevel;

  /// No description provided for @silverLevel.
  ///
  /// In es, this message translates to:
  /// **'PLATA (Intermedio)'**
  String get silverLevel;

  /// No description provided for @goldLevel.
  ///
  /// In es, this message translates to:
  /// **'ORO (Premium)'**
  String get goldLevel;

  /// No description provided for @saveSponsor.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR PATROCINADOR'**
  String get saveSponsor;

  /// No description provided for @redemptionRequests.
  ///
  /// In es, this message translates to:
  /// **'Solicitudes de Canje'**
  String get redemptionRequests;

  /// No description provided for @processProductRequests.
  ///
  /// In es, this message translates to:
  /// **'Procesa las solicitudes de productos de los usuarios.'**
  String get processProductRequests;

  /// No description provided for @attackBlocked.
  ///
  /// In es, this message translates to:
  /// **'¡ATAQUE BLOQUEADO!'**
  String get attackBlocked;

  /// No description provided for @shieldBroken.
  ///
  /// In es, this message translates to:
  /// **'¡ESCUDO ROTO!'**
  String get shieldBroken;

  /// No description provided for @attackWasBlocked.
  ///
  /// In es, this message translates to:
  /// **'¡TU ATAQUE FUE BLOQUEADO!'**
  String get attackWasBlocked;

  /// No description provided for @exitEventTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Salir del Evento?'**
  String get exitEventTitle;

  /// No description provided for @connectionLostDuringMinigame.
  ///
  /// In es, this message translates to:
  /// **'¡Perdiste conexión durante el misión!\nHas perdido una vida.'**
  String get connectionLostDuringMinigame;

  /// No description provided for @shieldBrokenToast.
  ///
  /// In es, this message translates to:
  /// **'🛡️💔 ¡ESCUDO ROTO!'**
  String get shieldBrokenToast;

  /// No description provided for @attackBlockedToast.
  ///
  /// In es, this message translates to:
  /// **'🛡️ ¡ATAQUE BLOQUEADO!'**
  String get attackBlockedToast;

  /// No description provided for @attackBlockedByEnemyToast.
  ///
  /// In es, this message translates to:
  /// **'⛔ ¡TU ATAQUE FUE BLOQUEADO!'**
  String get attackBlockedByEnemyToast;

  /// No description provided for @targetHadShield.
  ///
  /// In es, this message translates to:
  /// **'El objetivo tenía un escudo activo'**
  String get targetHadShield;

  /// No description provided for @youHaveLivesNow.
  ///
  /// In es, this message translates to:
  /// **'Ahora tienes {count} vidas.\nPuedes continuar jugando.'**
  String youHaveLivesNow(int count);

  /// No description provided for @stillNoLives.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes vidas.\nNecesitas comprar más vidas para continuar.'**
  String get stillNoLives;

  /// No description provided for @noLivesTitleLabel.
  ///
  /// In es, this message translates to:
  /// **'¡SIN VIDAS!'**
  String get noLivesTitleLabel;

  /// No description provided for @exitEventMessage.
  ///
  /// In es, this message translates to:
  /// **'Si sales ahora, podrías perder tu progreso o tu posición en el ranking.'**
  String get exitEventMessage;

  /// No description provided for @connectionLostGeneral.
  ///
  /// In es, this message translates to:
  /// **'Perdiste conexión a internet.\nPor favor, reconéctate e inicia sesión.'**
  String get connectionLostGeneral;

  /// No description provided for @lowSignalLabel.
  ///
  /// In es, this message translates to:
  /// **'SEÑAL BAJA'**
  String get lowSignalLabel;

  /// No description provided for @reconnectingLabel.
  ///
  /// In es, this message translates to:
  /// **'RECONECTANDO...'**
  String get reconnectingLabel;

  /// No description provided for @reconnectionFailedLabel.
  ///
  /// In es, this message translates to:
  /// **'RECONEXIÓN FALLIDA'**
  String get reconnectionFailedLabel;

  /// No description provided for @exitLabel.
  ///
  /// In es, this message translates to:
  /// **'SALIR'**
  String get exitLabel;

  /// No description provided for @merchandiseManagementTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestión de Mercancía'**
  String get merchandiseManagementTitle;

  /// No description provided for @merchandiseManagementSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Configura los productos que los usuarios pueden canjear.'**
  String get merchandiseManagementSubtitle;

  /// No description provided for @newProduct.
  ///
  /// In es, this message translates to:
  /// **'Nuevo Producto'**
  String get newProduct;

  /// No description provided for @editProduct.
  ///
  /// In es, this message translates to:
  /// **'Editar Producto'**
  String get editProduct;

  /// No description provided for @deleteLabel.
  ///
  /// In es, this message translates to:
  /// **'ELIMINAR'**
  String get deleteLabel;

  /// No description provided for @nameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get nameLabel;

  /// No description provided for @subtitleLabel.
  ///
  /// In es, this message translates to:
  /// **'Subtítulo (Opcional)'**
  String get subtitleLabel;

  /// No description provided for @categoryLabel.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get categoryLabel;

  /// No description provided for @priceLabel.
  ///
  /// In es, this message translates to:
  /// **'Precio (PTS)'**
  String get priceLabel;

  /// No description provided for @imageUrlLabel.
  ///
  /// In es, this message translates to:
  /// **'URL Imagen'**
  String get imageUrlLabel;

  /// No description provided for @descriptionLabel.
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get descriptionLabel;

  /// No description provided for @stockLabel.
  ///
  /// In es, this message translates to:
  /// **'Stock Disponible'**
  String get stockLabel;

  /// No description provided for @sponsorSavedSuccessfully.
  ///
  /// In es, this message translates to:
  /// **'Patrocinador guardado correctamente'**
  String get sponsorSavedSuccessfully;

  /// No description provided for @recommendedFormats.
  ///
  /// In es, this message translates to:
  /// **'FORMATOS RECOMENDADOS'**
  String get recommendedFormats;

  /// No description provided for @bannerGuideline.
  ///
  /// In es, this message translates to:
  /// **'Banner: 1200x260 px (ratio 4.6:1), PNG o WebP sin compresión agresiva.'**
  String get bannerGuideline;

  /// No description provided for @logoGuideline.
  ///
  /// In es, this message translates to:
  /// **'Logo: 512x512 px, PNG con fondo transparente para mejor legibilidad.'**
  String get logoGuideline;

  /// No description provided for @minigameAssetGuideline.
  ///
  /// In es, this message translates to:
  /// **'Misión: PNG 64x64 px transparente (obligatorio).'**
  String get minigameAssetGuideline;

  /// No description provided for @basicInformation.
  ///
  /// In es, this message translates to:
  /// **'Información Básica'**
  String get basicInformation;

  /// No description provided for @imagesAndAssets.
  ///
  /// In es, this message translates to:
  /// **'Imágenes y Assets'**
  String get imagesAndAssets;

  /// No description provided for @brandNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la Marca/Patrocinador'**
  String get brandNameLabel;

  /// No description provided for @activeVisibleInGame.
  ///
  /// In es, this message translates to:
  /// **'Activo (Visible en el juego)'**
  String get activeVisibleInGame;

  /// No description provided for @inactiveLabel.
  ///
  /// In es, this message translates to:
  /// **'Inactivo'**
  String get inactiveLabel;

  /// No description provided for @deleteSponsor.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Patrocinador'**
  String get deleteSponsor;

  /// No description provided for @sponsorDeletedSuccessfully.
  ///
  /// In es, this message translates to:
  /// **'Patrocinador eliminado correctamente'**
  String get sponsorDeletedSuccessfully;

  /// No description provided for @newSponsor.
  ///
  /// In es, this message translates to:
  /// **'Nuevo Patrocinador'**
  String get newSponsor;

  /// No description provided for @manageSponsors.
  ///
  /// In es, this message translates to:
  /// **'Gestionar Patrocinadores'**
  String get manageSponsors;

  /// No description provided for @noSponsorsRegistered.
  ///
  /// In es, this message translates to:
  /// **'No hay patrocinadores registrados'**
  String get noSponsorsRegistered;

  /// No description provided for @activeLabel.
  ///
  /// In es, this message translates to:
  /// **'ACTIVO'**
  String get activeLabel;

  /// No description provided for @auditTitle.
  ///
  /// In es, this message translates to:
  /// **'Auditoría'**
  String get auditTitle;

  /// No description provided for @errorLoadingLogs.
  ///
  /// In es, this message translates to:
  /// **'Error cargando logs'**
  String get errorLoadingLogs;

  /// No description provided for @actionLabel.
  ///
  /// In es, this message translates to:
  /// **'Acción'**
  String get actionLabel;

  /// No description provided for @allLabel.
  ///
  /// In es, this message translates to:
  /// **'Todas/os'**
  String get allLabel;

  /// No description provided for @adminLabel.
  ///
  /// In es, this message translates to:
  /// **'Admin'**
  String get adminLabel;

  /// No description provided for @anyDateLabel.
  ///
  /// In es, this message translates to:
  /// **'Cualquier Fecha'**
  String get anyDateLabel;

  /// No description provided for @noLogsFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron registros'**
  String get noLogsFound;

  /// No description provided for @registrationApproved.
  ///
  /// In es, this message translates to:
  /// **'✅ Inscripción aprobada'**
  String get registrationApproved;

  /// No description provided for @registrationRejected.
  ///
  /// In es, this message translates to:
  /// **'🚫 Inscripción rechazada'**
  String get registrationRejected;

  /// No description provided for @droneCrashNoLives.
  ///
  /// In es, this message translates to:
  /// **'¡Te estrellaste! Sin vidas.'**
  String get droneCrashNoLives;

  /// No description provided for @youLost.
  ///
  /// In es, this message translates to:
  /// **'Perdiste'**
  String get youLost;

  /// No description provided for @surviveLabel.
  ///
  /// In es, this message translates to:
  /// **'SOBREVIVE'**
  String get surviveLabel;

  /// No description provided for @timerLabel.
  ///
  /// In es, this message translates to:
  /// **'TIEMPO'**
  String get timerLabel;

  /// No description provided for @goalLabel.
  ///
  /// In es, this message translates to:
  /// **'META'**
  String get goalLabel;

  /// No description provided for @trueFalseChallenge.
  ///
  /// In es, this message translates to:
  /// **'DESAFÍO VERDADERO O FALSO'**
  String get trueFalseChallenge;

  /// No description provided for @aboutLabel.
  ///
  /// In es, this message translates to:
  /// **'SOBRE:'**
  String get aboutLabel;

  /// No description provided for @realityLabel.
  ///
  /// In es, this message translates to:
  /// **'LA REALIDAD:'**
  String get realityLabel;

  /// No description provided for @timeOut.
  ///
  /// In es, this message translates to:
  /// **'Se acabó el tiempo.'**
  String get timeOut;

  /// No description provided for @statementTrue.
  ///
  /// In es, this message translates to:
  /// **'¡Correcto! Es verdad.'**
  String get statementTrue;

  /// No description provided for @statementFalse.
  ///
  /// In es, this message translates to:
  /// **'¡Correcto! Es falso.'**
  String get statementFalse;

  /// No description provided for @incorrectAnswerMsg.
  ///
  /// In es, this message translates to:
  /// **'Esa respuesta fue incorrecta.'**
  String get incorrectAnswerMsg;

  /// No description provided for @tryAgainTitle.
  ///
  /// In es, this message translates to:
  /// **'REINTENTAR'**
  String get tryAgainTitle;

  /// No description provided for @deleteClueTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Pista'**
  String get deleteClueTitle;

  /// No description provided for @deleteClueConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres eliminar esta pista? Esta acción no se puede deshacer.'**
  String get deleteClueConfirm;

  /// No description provided for @clueDeleted.
  ///
  /// In es, this message translates to:
  /// **'Pista eliminada'**
  String get clueDeleted;

  /// No description provided for @titleRequired.
  ///
  /// In es, this message translates to:
  /// **'El título es requerido'**
  String get titleRequired;

  /// No description provided for @clueUpdated.
  ///
  /// In es, this message translates to:
  /// **'Pista actualizada'**
  String get clueUpdated;

  /// No description provided for @clueAdded.
  ///
  /// In es, this message translates to:
  /// **'Pista agregada'**
  String get clueAdded;

  /// No description provided for @configTitle.
  ///
  /// In es, this message translates to:
  /// **'CONFIGURACIÓN'**
  String get configTitle;

  /// No description provided for @minigameType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de Misión'**
  String get minigameType;

  /// No description provided for @clueTitle.
  ///
  /// In es, this message translates to:
  /// **'Título de la Pista'**
  String get clueTitle;

  /// No description provided for @playerInstruction.
  ///
  /// In es, this message translates to:
  /// **'Instrucción para el Jugador'**
  String get playerInstruction;

  /// No description provided for @secretAnswer.
  ///
  /// In es, this message translates to:
  /// **'Respuesta Secreta'**
  String get secretAnswer;

  /// No description provided for @xpReward.
  ///
  /// In es, this message translates to:
  /// **'Recompensa XP'**
  String get xpReward;

  /// No description provided for @locationOptional.
  ///
  /// In es, this message translates to:
  /// **'UBICACIÓN (OPCIONAL)'**
  String get locationOptional;

  /// No description provided for @visualReference.
  ///
  /// In es, this message translates to:
  /// **'Referencia Visual (ej: Planta)'**
  String get visualReference;

  /// No description provided for @eventLocation.
  ///
  /// In es, this message translates to:
  /// **'EVENTO'**
  String get eventLocation;

  /// No description provided for @myGps.
  ///
  /// In es, this message translates to:
  /// **'MI GPS'**
  String get myGps;

  /// No description provided for @createClue.
  ///
  /// In es, this message translates to:
  /// **'CREAR PISTA'**
  String get createClue;

  /// No description provided for @editClue.
  ///
  /// In es, this message translates to:
  /// **'Editar Pista / Misión'**
  String get editClue;

  /// No description provided for @newClue.
  ///
  /// In es, this message translates to:
  /// **'Nueva Pista'**
  String get newClue;

  /// No description provided for @historicalEventUnknown.
  ///
  /// In es, this message translates to:
  /// **'Evento Desconocido'**
  String get historicalEventUnknown;

  /// No description provided for @ancientLabel.
  ///
  /// In es, this message translates to:
  /// **'{year} a.C.'**
  String ancientLabel(String year);

  /// No description provided for @currentEraLabel.
  ///
  /// In es, this message translates to:
  /// **'{year} d.C.'**
  String currentEraLabel(String year);

  /// No description provided for @orderEventsTitle.
  ///
  /// In es, this message translates to:
  /// **'ORDENA LOS EVENTOS'**
  String get orderEventsTitle;

  /// No description provided for @orderEventsInstructions.
  ///
  /// In es, this message translates to:
  /// **'Selecciona dos tarjetas para intercambiar su posición.\nEl más antiguo debe ir arriba.'**
  String get orderEventsInstructions;

  /// No description provided for @checkOrderButton.
  ///
  /// In es, this message translates to:
  /// **'VERIFICAR ORDEN'**
  String get checkOrderButton;

  /// No description provided for @correctOrderWas.
  ///
  /// In es, this message translates to:
  /// **'El orden correcto era:'**
  String get correctOrderWas;

  /// No description provided for @wrongOrder.
  ///
  /// In es, this message translates to:
  /// **'Orden Incorrecto'**
  String get wrongOrder;

  /// No description provided for @hangmanTitle.
  ///
  /// In es, this message translates to:
  /// **'AHORCADO'**
  String get hangmanTitle;

  /// No description provided for @hintLabel.
  ///
  /// In es, this message translates to:
  /// **'Pista: {hint}'**
  String hintLabel(String hint);

  /// No description provided for @youWereHanged.
  ///
  /// In es, this message translates to:
  /// **'¡Te han ahorcado!'**
  String get youWereHanged;

  /// No description provided for @systemBlockedTitle.
  ///
  /// In es, this message translates to:
  /// **'SISTEMA BLOQUEADO'**
  String get systemBlockedTitle;

  /// No description provided for @outOfLivesMessage.
  ///
  /// In es, this message translates to:
  /// **'Te has quedado sin vidas. No puedes continuar en este misión.'**
  String get outOfLivesMessage;

  /// No description provided for @failedWithLivesLost.
  ///
  /// In es, this message translates to:
  /// **'{reason}\nHas perdido 1 vida.'**
  String failedWithLivesLost(String reason);

  /// No description provided for @slidingPuzzleTitle.
  ///
  /// In es, this message translates to:
  /// **'ORDENA EL ROMPECABEZAS'**
  String get slidingPuzzleTitle;

  /// No description provided for @gaveUpReason.
  ///
  /// In es, this message translates to:
  /// **'Te has rendido.'**
  String get gaveUpReason;

  /// No description provided for @goalLabelShort.
  ///
  /// In es, this message translates to:
  /// **'META'**
  String get goalLabelShort;

  /// No description provided for @nextLabel.
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE'**
  String get nextLabel;

  /// No description provided for @tetrisControlsInstructions.
  ///
  /// In es, this message translates to:
  /// **'Desliza para mover • Toca para rotar'**
  String get tetrisControlsInstructions;

  /// No description provided for @stateLabel.
  ///
  /// In es, this message translates to:
  /// **'ESTADO:'**
  String get stateLabel;

  /// No description provided for @watchTheNumber.
  ///
  /// In es, this message translates to:
  /// **'¡ATENTO AL NÚMERO!'**
  String get watchTheNumber;

  /// No description provided for @enterTheNumber.
  ///
  /// In es, this message translates to:
  /// **'INGRESA EL NÚMERO'**
  String get enterTheNumber;

  /// No description provided for @preparingLabel.
  ///
  /// In es, this message translates to:
  /// **'PREPARANDO...'**
  String get preparingLabel;

  /// No description provided for @fastCaptureLabel.
  ///
  /// In es, this message translates to:
  /// **'CAPTURA VELOZ'**
  String get fastCaptureLabel;

  /// No description provided for @wrongCodeLabel.
  ///
  /// In es, this message translates to:
  /// **'CÓDIGO INCORRECTO'**
  String get wrongCodeLabel;

  /// No description provided for @attemptsExhaustedReason.
  ///
  /// In es, this message translates to:
  /// **'Se agotaron los intentos.'**
  String get attemptsExhaustedReason;

  /// No description provided for @surrenderReason.
  ///
  /// In es, this message translates to:
  /// **'Abandono.'**
  String get surrenderReason;

  /// No description provided for @bombExplodedReason.
  ///
  /// In es, this message translates to:
  /// **'¡Explotó una bomba! 💥'**
  String get bombExplodedReason;

  /// No description provided for @lostReason.
  ///
  /// In es, this message translates to:
  /// **'Perdiste'**
  String get lostReason;

  /// No description provided for @trueLabel.
  ///
  /// In es, this message translates to:
  /// **'VERDADERO'**
  String get trueLabel;

  /// No description provided for @falseLabel.
  ///
  /// In es, this message translates to:
  /// **'FALSO'**
  String get falseLabel;

  /// No description provided for @restartLevelTitle.
  ///
  /// In es, this message translates to:
  /// **'¿REINICIAR NIVEL?'**
  String get restartLevelTitle;

  /// No description provided for @restartLevelCostMessage.
  ///
  /// In es, this message translates to:
  /// **'Reiniciar el nivel te costará 1 VIDA.\n¿Deseas continuar?'**
  String get restartLevelCostMessage;

  /// No description provided for @restartLabel.
  ///
  /// In es, this message translates to:
  /// **'REINICIAR'**
  String get restartLabel;

  /// No description provided for @systemRestartedTitle.
  ///
  /// In es, this message translates to:
  /// **'SISTEMA REINICIADO'**
  String get systemRestartedTitle;

  /// No description provided for @lifeDeductedMessage.
  ///
  /// In es, this message translates to:
  /// **'Se ha descontado -1 ❤️ de tu cuenta'**
  String get lifeDeductedMessage;

  /// No description provided for @blockFillInstructions.
  ///
  /// In es, this message translates to:
  /// **'Desliza el dedo para rellenar todo el camino'**
  String get blockFillInstructions;

  /// No description provided for @waitingLabel.
  ///
  /// In es, this message translates to:
  /// **'ESPERANDO...'**
  String get waitingLabel;

  /// No description provided for @memorizeLabel.
  ///
  /// In es, this message translates to:
  /// **'MEMORIZA...'**
  String get memorizeLabel;

  /// No description provided for @observeLabel.
  ///
  /// In es, this message translates to:
  /// **'OBSERVA'**
  String get observeLabel;

  /// No description provided for @yourTurnLabel.
  ///
  /// In es, this message translates to:
  /// **'TU TURNO'**
  String get yourTurnLabel;

  /// No description provided for @goodJobLabel.
  ///
  /// In es, this message translates to:
  /// **'¡BIEN!'**
  String get goodJobLabel;

  /// No description provided for @wrongSequenceReason.
  ///
  /// In es, this message translates to:
  /// **'Secuencia Incorrecta.'**
  String get wrongSequenceReason;

  /// No description provided for @levelLabelShort.
  ///
  /// In es, this message translates to:
  /// **'NIVEL'**
  String get levelLabelShort;

  /// No description provided for @ticTacToeTitle.
  ///
  /// In es, this message translates to:
  /// **'GANA A LA VIEJA (Tic Tac Toe)'**
  String get ticTacToeTitle;

  /// No description provided for @aiWinReason.
  ///
  /// In es, this message translates to:
  /// **'¡La vieja te ha ganado!'**
  String get aiWinReason;

  /// No description provided for @capitalOfThisFlag.
  ///
  /// In es, this message translates to:
  /// **'La capital de esta bandera:'**
  String get capitalOfThisFlag;

  /// No description provided for @isLabel.
  ///
  /// In es, this message translates to:
  /// **'es:'**
  String get isLabel;

  /// No description provided for @matchCocktailTitle.
  ///
  /// In es, this message translates to:
  /// **'IGUALA EL CÓCTEL'**
  String get matchCocktailTitle;

  /// No description provided for @mixIngredientsHint.
  ///
  /// In es, this message translates to:
  /// **'Mezcla los ingredientes para igualar el color objetivo.'**
  String get mixIngredientsHint;

  /// No description provided for @targetLabelShort.
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO'**
  String get targetLabelShort;

  /// No description provided for @yourMixLabel.
  ///
  /// In es, this message translates to:
  /// **'TU MEZCLA'**
  String get yourMixLabel;

  /// No description provided for @colorErrorTitle.
  ///
  /// In es, this message translates to:
  /// **'ERROR DE COLOR'**
  String get colorErrorTitle;

  /// No description provided for @theMovieFor.
  ///
  /// In es, this message translates to:
  /// **'La película para'**
  String get theMovieFor;

  /// No description provided for @anomalyMode.
  ///
  /// In es, this message translates to:
  /// **'MODO ANOMALÍA'**
  String get anomalyMode;

  /// No description provided for @findDifferentIcon.
  ///
  /// In es, this message translates to:
  /// **'ENCUENTRA EL ICONO DIFERENTE'**
  String get findDifferentIcon;

  /// No description provided for @tooManyErrors.
  ///
  /// In es, this message translates to:
  /// **'Demasiados errores'**
  String get tooManyErrors;

  /// No description provided for @systemMissingOperator.
  ///
  /// In es, this message translates to:
  /// **'SISTEMA: OPERADOR FALTANTE'**
  String get systemMissingOperator;

  /// No description provided for @timeLabel.
  ///
  /// In es, this message translates to:
  /// **'TIEMPO'**
  String get timeLabel;

  /// No description provided for @timeLabelWithSeconds.
  ///
  /// In es, this message translates to:
  /// **'TIEMPO: {seconds}'**
  String timeLabelWithSeconds(String seconds);

  /// No description provided for @progressLabel.
  ///
  /// In es, this message translates to:
  /// **'PROGRESO'**
  String get progressLabel;

  /// No description provided for @objectiveLabel.
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO'**
  String get objectiveLabel;

  /// No description provided for @wrongOperatorNoLives.
  ///
  /// In es, this message translates to:
  /// **'Operador incorrecto. Sin vidas.'**
  String get wrongOperatorNoLives;

  /// No description provided for @calculationErrorNoLives.
  ///
  /// In es, this message translates to:
  /// **'Cálculo erróneo. Sin vidas.'**
  String get calculationErrorNoLives;

  /// No description provided for @gameOverReason.
  ///
  /// In es, this message translates to:
  /// **'El juego ha terminado.'**
  String get gameOverReason;

  /// No description provided for @bagShuffleTitle.
  ///
  /// In es, this message translates to:
  /// **'EL TRILE: SIGUE EL COLOR'**
  String get bagShuffleTitle;

  /// No description provided for @memorizePosition.
  ///
  /// In es, this message translates to:
  /// **'MEMORIZA LA POSICIÓN'**
  String get memorizePosition;

  /// No description provided for @hereTheyGo.
  ///
  /// In es, this message translates to:
  /// **'¡AQUÍ VAN!'**
  String get hereTheyGo;

  /// No description provided for @tapCorrectBag.
  ///
  /// In es, this message translates to:
  /// **'TOCA LA BOLSA CORRECTA'**
  String get tapCorrectBag;

  /// No description provided for @lookFor.
  ///
  /// In es, this message translates to:
  /// **'BUSCA: '**
  String get lookFor;

  /// No description provided for @shuffling.
  ///
  /// In es, this message translates to:
  /// **'MEZCLANDO...'**
  String get shuffling;

  /// No description provided for @incorrectSelection.
  ///
  /// In es, this message translates to:
  /// **'Selección incorrecta'**
  String get incorrectSelection;

  /// No description provided for @redColor.
  ///
  /// In es, this message translates to:
  /// **'ROJO'**
  String get redColor;

  /// No description provided for @greenColor.
  ///
  /// In es, this message translates to:
  /// **'VERDE'**
  String get greenColor;

  /// No description provided for @blueColor.
  ///
  /// In es, this message translates to:
  /// **'AZUL'**
  String get blueColor;

  /// No description provided for @systemLocked.
  ///
  /// In es, this message translates to:
  /// **'SISTEMA BLOQUEADO'**
  String get systemLocked;

  /// No description provided for @targetLost.
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO PERDIDO'**
  String get targetLost;

  /// No description provided for @abandonReason.
  ///
  /// In es, this message translates to:
  /// **'Abandono.'**
  String get abandonReason;

  /// No description provided for @powerActivatedLabel.
  ///
  /// In es, this message translates to:
  /// **'¡PODER ACTIVADO!'**
  String get powerActivatedLabel;

  /// No description provided for @appliedToLabel.
  ///
  /// In es, this message translates to:
  /// **'Aplicado a: {name}'**
  String appliedToLabel(String name);

  /// No description provided for @liveLabel.
  ///
  /// In es, this message translates to:
  /// **'EN VIVO'**
  String get liveLabel;

  /// No description provided for @gameOverTitle.
  ///
  /// In es, this message translates to:
  /// **'GAME OVER'**
  String get gameOverTitle;

  /// No description provided for @outOfGlobalLivesWithReason.
  ///
  /// In es, this message translates to:
  /// **'{reason}\nTe has quedado sin vidas globales.'**
  String outOfGlobalLivesWithReason(String reason);

  /// No description provided for @failedWithReason.
  ///
  /// In es, this message translates to:
  /// **'{reason}\nHas perdido 1 vida.'**
  String failedWithReason(String reason);

  /// No description provided for @correctAnswers.
  ///
  /// In es, this message translates to:
  /// **'Correctas: {count} / {total}'**
  String correctAnswers(int count, int total);

  /// No description provided for @enterStore.
  ///
  /// In es, this message translates to:
  /// **'Entrar a Tienda'**
  String get enterStore;

  /// No description provided for @scanToEnterHint.
  ///
  /// In es, this message translates to:
  /// **'Para entrar debes escanear el código QR ubicado en la tienda física.'**
  String get scanToEnterHint;

  /// No description provided for @devBypassQr.
  ///
  /// In es, this message translates to:
  /// **'DEV: Entrar sin QR'**
  String get devBypassQr;

  /// No description provided for @scanQrButton.
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR QR'**
  String get scanQrButton;

  /// No description provided for @incorrectQrCodeTitle.
  ///
  /// In es, this message translates to:
  /// **'CÓDIGO INCORRECTO'**
  String get incorrectQrCodeTitle;

  /// No description provided for @incorrectQrDetail.
  ///
  /// In es, this message translates to:
  /// **'El código QR escaneado no pertenece a esta tienda. Intenta de nuevo.'**
  String get incorrectQrDetail;

  /// No description provided for @understoodButton.
  ///
  /// In es, this message translates to:
  /// **'ENTENDIDO'**
  String get understoodButton;

  /// No description provided for @onlineStoreTitle.
  ///
  /// In es, this message translates to:
  /// **'Tienda Online'**
  String get onlineStoreTitle;

  /// No description provided for @alliedStoresTitle.
  ///
  /// In es, this message translates to:
  /// **'Tiendas Aliadas'**
  String get alliedStoresTitle;

  /// No description provided for @storeDirectoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Directorio de Tiendas'**
  String get storeDirectoryTitle;

  /// No description provided for @searchSabotagesHint.
  ///
  /// In es, this message translates to:
  /// **'Busca sabotajes y vidas en las tiendas aliadas.'**
  String get searchSabotagesHint;

  /// No description provided for @loadingStores.
  ///
  /// In es, this message translates to:
  /// **'Cargando...'**
  String get loadingStores;

  /// No description provided for @noStoresAvailableTitle.
  ///
  /// In es, this message translates to:
  /// **'No hay tiendas disponibles'**
  String get noStoresAvailableTitle;

  /// No description provided for @noStoresAvailableDetail.
  ///
  /// In es, this message translates to:
  /// **'Aún no se han registrado tiendas para este evento'**
  String get noStoresAvailableDetail;

  /// No description provided for @merchandiseStoreTitle.
  ///
  /// In es, this message translates to:
  /// **'TIENDA'**
  String get merchandiseStoreTitle;

  /// No description provided for @merchandiseCategories.
  ///
  /// In es, this message translates to:
  /// **'CATEGORÍAS'**
  String get merchandiseCategories;

  /// No description provided for @merchandiseAllCategory.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get merchandiseAllCategory;

  /// No description provided for @premiumStoreTitle.
  ///
  /// In es, this message translates to:
  /// **'PREMIUM STORE'**
  String get premiumStoreTitle;

  /// No description provided for @redeemCloversHint.
  ///
  /// In es, this message translates to:
  /// **'Canjea tus Tréboles'**
  String get redeemCloversHint;

  /// No description provided for @noProductsInCategory.
  ///
  /// In es, this message translates to:
  /// **'No hay productos en esta categoría.'**
  String get noProductsInCategory;

  /// No description provided for @outOfStock.
  ///
  /// In es, this message translates to:
  /// **'AGOTADO'**
  String get outOfStock;

  /// No description provided for @availableLabelStatus.
  ///
  /// In es, this message translates to:
  /// **'DISPONIBLE'**
  String get availableLabelStatus;

  /// No description provided for @missingCloversCount.
  ///
  /// In es, this message translates to:
  /// **'FALTAN {count}'**
  String missingCloversCount(int count);

  /// No description provided for @redeemButton.
  ///
  /// In es, this message translates to:
  /// **'CANJEAR'**
  String get redeemButton;

  /// No description provided for @lockedButton.
  ///
  /// In es, this message translates to:
  /// **'BLOQUEADO'**
  String get lockedButton;

  /// No description provided for @confirmRedemptionTitle.
  ///
  /// In es, this message translates to:
  /// **'Confirmar Canje'**
  String get confirmRedemptionTitle;

  /// No description provided for @confirmRedemptionDetail.
  ///
  /// In es, this message translates to:
  /// **'¿Deseas canjear \'{item}\'?'**
  String confirmRedemptionDetail(String item);

  /// No description provided for @costLabel.
  ///
  /// In es, this message translates to:
  /// **'Costo:'**
  String get costLabel;

  /// No description provided for @yesRedeemButton.
  ///
  /// In es, this message translates to:
  /// **'SÍ, CANJEAR'**
  String get yesRedeemButton;

  /// No description provided for @redemptionSentMessage.
  ///
  /// In es, this message translates to:
  /// **'⏳ Solicitud enviada. Un administrador revisará tu canje pronto.'**
  String get redemptionSentMessage;

  /// No description provided for @tf_q1.
  ///
  /// In es, this message translates to:
  /// **'El Sol es una estrella.'**
  String get tf_q1;

  /// No description provided for @tf_q2.
  ///
  /// In es, this message translates to:
  /// **'La Gran Muralla China es visible desde la Luna.'**
  String get tf_q2;

  /// No description provided for @tf_q2_c.
  ///
  /// In es, this message translates to:
  /// **'Es un mito; no se ve a simple vista.'**
  String get tf_q2_c;

  /// No description provided for @tf_q3.
  ///
  /// In es, this message translates to:
  /// **'El agua hierve a 90°C a nivel del mar.'**
  String get tf_q3;

  /// No description provided for @tf_q3_c.
  ///
  /// In es, this message translates to:
  /// **'Hierve a 100°C.'**
  String get tf_q3_c;

  /// No description provided for @tf_q4.
  ///
  /// In es, this message translates to:
  /// **'Los delfines son mamíferos.'**
  String get tf_q4;

  /// No description provided for @tf_q5.
  ///
  /// In es, this message translates to:
  /// **'El cuerpo humano adulto tiene 206 huesos.'**
  String get tf_q5;

  /// No description provided for @tf_q6.
  ///
  /// In es, this message translates to:
  /// **'El sonido viaja más rápido que la luz.'**
  String get tf_q6;

  /// No description provided for @tf_q6_c.
  ///
  /// In es, this message translates to:
  /// **'La luz es 1 millón de veces más rápida.'**
  String get tf_q6_c;

  /// No description provided for @tf_q7.
  ///
  /// In es, this message translates to:
  /// **'Los pingüinos pueden volar.'**
  String get tf_q7;

  /// No description provided for @tf_q7_c.
  ///
  /// In es, this message translates to:
  /// **'Son aves nadadoras, no voladoras.'**
  String get tf_q7_c;

  /// No description provided for @tf_q8.
  ///
  /// In es, this message translates to:
  /// **'El elemento químico del oro es Au.'**
  String get tf_q8;

  /// No description provided for @tf_q9.
  ///
  /// In es, this message translates to:
  /// **'Júpiter es el planeta más grande del Sistema Solar.'**
  String get tf_q9;

  /// No description provided for @tf_q10.
  ///
  /// In es, this message translates to:
  /// **'Las nubes están hechas de algodón.'**
  String get tf_q10;

  /// No description provided for @tf_q10_c.
  ///
  /// In es, this message translates to:
  /// **'Están hechas de vapor y gotas de agua.'**
  String get tf_q10_c;

  /// No description provided for @tf_q11.
  ///
  /// In es, this message translates to:
  /// **'El diamante es el material natural más duro.'**
  String get tf_q11;

  /// No description provided for @tf_q12.
  ///
  /// In es, this message translates to:
  /// **'La ballena azul es el animal más grande del mundo.'**
  String get tf_q12;

  /// No description provided for @tf_q13.
  ///
  /// In es, this message translates to:
  /// **'Los gatos siempre caen de pie.'**
  String get tf_q13;

  /// No description provided for @tf_q13_c.
  ///
  /// In es, this message translates to:
  /// **'Tienen gran equilibrio, pero no siempre.'**
  String get tf_q13_c;

  /// No description provided for @tf_q14.
  ///
  /// In es, this message translates to:
  /// **'La atmósfera tiene más oxígeno que nitrógeno.'**
  String get tf_q14;

  /// No description provided for @tf_q14_c.
  ///
  /// In es, this message translates to:
  /// **'Tiene un 78% de nitrógeno.'**
  String get tf_q14_c;

  /// No description provided for @tf_q15.
  ///
  /// In es, this message translates to:
  /// **'Venus es el planeta más caliente del Sistema Solar.'**
  String get tf_q15;

  /// No description provided for @selectPaymentMethod.
  ///
  /// In es, this message translates to:
  /// **'Selecciona el Método de Pago'**
  String get selectPaymentMethod;

  /// No description provided for @creditDebitCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta de Crédito / Débito'**
  String get creditDebitCard;

  /// No description provided for @cardDescription.
  ///
  /// In es, this message translates to:
  /// **'Visa, Mastercard, Amex — pago en USD'**
  String get cardDescription;

  /// No description provided for @noPaymentMethods.
  ///
  /// In es, this message translates to:
  /// **'No hay métodos de pago disponibles por ahora'**
  String get noPaymentMethods;

  /// No description provided for @soldOut.
  ///
  /// In es, this message translates to:
  /// **'AGOTADO'**
  String get soldOut;

  /// No description provided for @buyButton.
  ///
  /// In es, this message translates to:
  /// **'COMPRAR'**
  String get buyButton;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
