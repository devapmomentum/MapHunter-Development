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

  ///
  ///
  /// In es, this message translates to:
  /// **'Idioma cambiado a Español'**
  String get languageChanged;

  ///
  ///
  /// In es, this message translates to:
  /// **'INICIA TU AVENTURA'**
  String get loginTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'EMAIL'**
  String get emailLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONTRASEÑA'**
  String get passwordLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿¿Olvidaste tu contraseña?'**
  String get forgotPassword;

  ///
  ///
  /// In es, this message translates to:
  /// **'INICIAR SESIÓN'**
  String get loginButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'Nivel'**
  String get level;

  ///
  ///
  /// In es, this message translates to:
  /// **'Progreso'**
  String get progress;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡¡La carrera comienza! 🏃💨'**
  String get raceStart;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡¡META ALCANZADA! 🎉'**
  String get raceFinish;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Vas LÍDER! 🏆'**
  String get raceLeader;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Te estás acercando!'**
  String get raceClose;

  /// Progreso en la carrera actual
  ///
  /// In es, this message translates to:
  /// **'Pista {current} de {total}. ¡Sigue así! 🚀'**
  String raceProgress(String current, String total);

  ///
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO'**
  String get objective;

  ///
  ///
  /// In es, this message translates to:
  /// **'Encuentra la ubicación...'**
  String get findLocation;

  ///
  ///
  /// In es, this message translates to:
  /// **'Buscando señal GPS... Esto puede tardar unos segundos dependiendo de tu ubicación.'**
  String get searchingGps;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR AHORA'**
  String get scanNow;

  ///
  ///
  /// In es, this message translates to:
  /// **'Calibrando brújula...,Descifrando mapas antiguos...,Escondiendo tesoros...,Convocando a los espíritus...,Afilando espadas...'**
  String get loadingPhrases;

  ///
  ///
  /// In es, this message translates to:
  /// **'Búsqueda del tesoro ☘️'**
  String get treasureHunt;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu email'**
  String get emailHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Email inválido'**
  String get emailInvalid;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu contraseña'**
  String get passwordHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Mínimo 6 caracteres'**
  String get passwordTooShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡BIENVENIDO AGENTE!'**
  String get tutorialWelcomeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Estás dentro del Protocolo Asthoria. Tu objetivo: recolectar los Tréboles Dorados antes que tus rivales.'**
  String get tutorialWelcomeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTA ES TU BASE'**
  String get tutorialBaseTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Aquí verás tu progreso, vidas y el acceso a todas las secciones del sistema: Pistas, Inventario y Ranking.'**
  String get tutorialBaseDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'RUIDO EN EL MAPA'**
  String get tutorialCluesTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cada punto el mapa es una pista. Algunas son online (hackeo directo) y otras físicas (debes buscar el QR real).'**
  String get tutorialCluesDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'LA CARRERA'**
  String get tutorialRaceTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Observa la pista superior: muestra en tiempo real tu posición respecto a los demás jugadores. ¡No te dejes alcanzar!'**
  String get tutorialRaceDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'MERCADO DE PODERES'**
  String get tutorialShopTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Usa tus monedas para comprar ventajas tácticas. Los Escudos bloquean ataques y los Sabotajes frenan a otros.'**
  String get tutorialShopDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'TU ARSENAL'**
  String get tutorialArsenalTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Desde aquí puedes activar tus poderes. Toca un ítem para usarlo en el momento justo del juego.'**
  String get tutorialArsenalDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMA DE HACKEO'**
  String get tutorialHackTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cada pista es una misión diferente. Resuélvelo rápido para obtener el Trébol Dorado de esta zona.'**
  String get tutorialHackDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ZONA DE PELIGRO'**
  String get tutorialDangerTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si fallas o el tiempo se acaba, perderás una vida. Al llegar a 0 vidas, quedarás fuera de la pista temporalmente.'**
  String get tutorialDangerDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'TABLA DE LÍDERES'**
  String get tutorialRankingTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Aquí verás quién domina la ciudad. El XP acumulado determina tu nivel y prestigio como Agente.'**
  String get tutorialRankingDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'PANTALLA DE ESCENARIOS'**
  String get tutorialScenariosTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Aquí aparecen todos los eventos disponibles. Selecciona uno para entrar a la carrera.'**
  String get tutorialScenariosDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTADO DEL EVENTO'**
  String get tutorialEventStatusTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los eventos pueden estar ACTIVOS (puedes jugar ya), PENDIENTES (aún no comienzan) o COMPLETADOS (ya finalizaron).'**
  String get tutorialEventStatusDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'GEOLOCALIZACIÓN'**
  String get tutorialGeoTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Algunos eventos requieren que estés cerca del lugar físico para poder entrar. Si aparece \'Fuera de Rango\', acércate al punto de inicio.'**
  String get tutorialGeoDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONGELADO/DESCONGELADO'**
  String get tutorialFrozenTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si un evento aparece congelado (con icono de candado), significa que aún no cumples los requisitos para entrar (puede ser por distancia, cupo lleno, o que aún no inicia).'**
  String get tutorialFrozenDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SELECCIÓN DE MODO'**
  String get tutorialModeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'MapHunter tiene dos modos de juego: PRESENCIAL (debes estar en el lugar físico) y ONLINE (juega desde cualquier parte).'**
  String get tutorialModeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO PRESENCIAL'**
  String get tutorialPresentialTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Este modo requiere que estés físicamente en los lugares de las pistas. Usa tu GPS para navegar y encontrar los códigos QR reales.'**
  String get tutorialPresentialDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO ONLINE'**
  String get tutorialOnlineTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Juega desde tu casa. Todas las misiones son digitales y no requieren moverte. Perfecto para practicar o competir a distancia.'**
  String get tutorialOnlineDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMA FRÍO/CALIENTE'**
  String get tutorialHotColdTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'En modo presencial, tu pantalla te dirá qué tan cerca estás del código QR. Sigue las indicaciones de temperatura para encontrarlo.'**
  String get tutorialHotColdDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'NAVEGANDO AL OBJETIVO'**
  String get tutorialNavigationTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONGELADO significa muy lejos (500m+), FRÍO (200m+), TIBIO (50m+), CALIENTE (10m+). Cuando veas \'¡AQUÍ ESTÁ!\' significa que llegaste.'**
  String get tutorialNavigationDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'EN LA ZONA'**
  String get tutorialInZoneTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cuando estés a menos de 20 metros, aparecerá el botón \'ESCANEAR AHORA\'. Busca el código QR físico y escanéalo para desbloquear el evento.'**
  String get tutorialInZoneDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEANDO PISTAS'**
  String get tutorialClueScannerTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ya estás en el juego. Cada punto del mapa es una pista que debes completar. Navega hacia ella usando el sistema frío/caliente.'**
  String get tutorialClueScannerDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'LLEGASTE A LA ZONA'**
  String get tutorialLlegasteTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cuando estés cerca (menos de 35m), aparecerá el botón \'ESCANEAR CÓDIGO\'. Busca el QR físico y escanéalo para desbloquear el misión.'**
  String get tutorialLlegasteDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMPLETA EL DESAFÍO'**
  String get tutorialChallengeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Después de escanear, resolverás una misión. ¡Si la completas, ganas el Trébol Dorado de esa pista! ¡Cuidado con tus vidasí!'**
  String get tutorialChallengeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTÁS OBSERVANDO'**
  String get tutorialSpectatorTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'En el modo espectador puedes seguir la carrera de otros jugadores en tiempo real. ¡Elige a tu favorito!'**
  String get tutorialSpectatorDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'POTE DE APUESTAS'**
  String get tutorialBettingTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Puedes apostar tréboles a tu jugador favorito. Si él gana, tú también ganas. ¡Mira cómo sube el premio total!'**
  String get tutorialBettingDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SABOTAJE TÁCTICO'**
  String get tutorialSabotageTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Desde la tienda de espectador puedes comprar poderes para frenar a los jugadores que no quieres que ganen. ¡Tú controlas el caos!'**
  String get tutorialSabotageDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'EL PODIO'**
  String get tutorialPodioTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sigue el ranking en tiempo real. Los tres primeros lugares recibirán los mayores premios del evento.'**
  String get tutorialPodioDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Misión completada!'**
  String get minigameSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'MISIÓN'**
  String get minijuego;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡FALLASTE!'**
  String get minigameFailure;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Se acabó el tiempo!'**
  String get minigameTimeUp;

  ///
  ///
  /// In es, this message translates to:
  /// **'Te has quedado sin vidas. No puedes continuar.'**
  String get minigameNoLives;

  ///
  ///
  /// In es, this message translates to:
  /// **'REINTENTAR'**
  String get retry;

  ///
  ///
  /// In es, this message translates to:
  /// **'SALIR'**
  String get exit;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIENDA'**
  String get shop;

  ///
  ///
  /// In es, this message translates to:
  /// **'ATRÁS'**
  String get back;

  ///
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE'**
  String get next;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡LISTO PARA JUGAR!'**
  String get readyToPlay;

  ///
  ///
  /// In es, this message translates to:
  /// **'OMITIR TUTORIAL'**
  String get skipTutorial;

  ///
  ///
  /// In es, this message translates to:
  /// **'IDENTIDAD CONFIRMADA'**
  String get identityConfirmed;

  ///
  ///
  /// In es, this message translates to:
  /// **'PISTAS'**
  String get pistas;

  ///
  ///
  /// In es, this message translates to:
  /// **'ITEMS'**
  String get items;

  ///
  ///
  /// In es, this message translates to:
  /// **'RANK'**
  String get rank;

  ///
  ///
  /// In es, this message translates to:
  /// **'POSICIÓN EN CARRERA'**
  String get racePosition;

  ///
  ///
  /// In es, this message translates to:
  /// **'ACTIVO'**
  String get active;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get pending;

  ///
  ///
  /// In es, this message translates to:
  /// **'Completada'**
  String get completed;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONGELADO'**
  String get congelado;

  /// No description provided for @frozenEffectTitle.
  ///
  /// In es, this message translates to:
  /// **'¡CONGELADO!'**
  String get frozenEffectTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'FRÍO'**
  String get frio;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIBIO'**
  String get tibio;

  ///
  ///
  /// In es, this message translates to:
  /// **'CALIENTE'**
  String get caliente;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡AQUÍ ESTÁ!'**
  String get aquiEsta;

  ///
  ///
  /// In es, this message translates to:
  /// **'PRESENCIAL'**
  String get presencial;

  ///
  ///
  /// In es, this message translates to:
  /// **'ONLINE'**
  String get online;

  ///
  ///
  /// In es, this message translates to:
  /// **'ACTUAL'**
  String get actual;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR AHORA'**
  String get escanearAhora;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR CÓDIGO'**
  String get escanearCodigo;

  ///
  ///
  /// In es, this message translates to:
  /// **'VIGILANCIA ACTIVA'**
  String get vigilanciaActiva;

  ///
  ///
  /// In es, this message translates to:
  /// **'POTE TOTAL'**
  String get poteTotal;

  ///
  ///
  /// In es, this message translates to:
  /// **'APOSTAR AHORA'**
  String get apostarAhora;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONGELAR'**
  String get congelar;

  ///
  ///
  /// In es, this message translates to:
  /// **'DIFUMINAR'**
  String get difuminar;

  ///
  ///
  /// In es, this message translates to:
  /// **'SABOTEA A LOS RIVALES'**
  String get saboteaRivales;

  ///
  ///
  /// In es, this message translates to:
  /// **'1 VIDA RESTANTE'**
  String get oneLifeRemaining;

  ///
  ///
  /// In es, this message translates to:
  /// **'ID DE JUGADOR'**
  String get playerID;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Qué deseas hacer?'**
  String get whatDoYouWantToDo;

  ///
  ///
  /// In es, this message translates to:
  /// **'CAMBIAR MODO'**
  String get changeMode;

  /// No description provided for @logout.
  ///
  /// In es, this message translates to:
  /// **'CERRAR SESIÓN'**
  String get logout;

  /// No description provided for @continueAsAdmin.
  ///
  /// In es, this message translates to:
  /// **'CONTINUAR COMO ADMIN'**
  String get continueAsAdmin;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  ///
  ///
  /// In es, this message translates to:
  /// **'EXPERIENCIA (XP)'**
  String get experienceXP;

  ///
  ///
  /// In es, this message translates to:
  /// **'XP Total'**
  String get totalXP;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tréboles'**
  String get clovers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ganados'**
  String get won;

  ///
  ///
  /// In es, this message translates to:
  /// **'VISUALIZACIÓN'**
  String get visualization;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tema Automático'**
  String get autoTheme;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cambia según la hora del día'**
  String get autoThemeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Modo Oscuro'**
  String get darkMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Activado'**
  String get activated;

  ///
  ///
  /// In es, this message translates to:
  /// **'Desactivado'**
  String get disabled;

  ///
  ///
  /// In es, this message translates to:
  /// **'GESTIÓN DE PERFIL'**
  String get profileManagement;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cambiar Personaje / Avatar'**
  String get changeAvatar;

  ///
  ///
  /// In es, this message translates to:
  /// **'Editar Información'**
  String get editInfo;

  ///
  ///
  /// In es, this message translates to:
  /// **'Panel de Administración'**
  String get adminPanel;

  ///
  ///
  /// In es, this message translates to:
  /// **'SOPORTE Y CUENTA'**
  String get supportAndAccount;

  ///
  ///
  /// In es, this message translates to:
  /// **'Centro de Soporte'**
  String get supportCenter;

  ///
  ///
  /// In es, this message translates to:
  /// **'Para dudas técnicas o problemas con tu cuenta, contacta a nuestro equipo de soporte.'**
  String get supportCenterDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Eliminar Cuenta Permanentemente'**
  String get deleteAccount;

  ///
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta? '**
  String get dontHaveAccount;

  ///
  ///
  /// In es, this message translates to:
  /// **'Regístrate'**
  String get register;

  ///
  ///
  /// In es, this message translates to:
  /// **'SELECCIONA TU MODO'**
  String get selectYourMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Cómo deseas participar hoy?'**
  String get howDoYouWantToParticipate;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO PRESENCIAL'**
  String get presentialMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Vive la aventura en el mundo real. Requiere GPS y escanear códigos QR en ubicaciones físicas.'**
  String get presentialModeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO ONLINE'**
  String get onlineMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Participa desde cualquier lugar. Acceso mediante código PIN y multijuegos digitales.'**
  String get onlineModeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO LOCAL'**
  String get localMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Únete a una competencia privada con tu PIN o escaneando el QR del organizador.'**
  String get localModeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Próximamente'**
  String get comingSoon;

  /// No description provided for @featureComingSoon.
  ///
  /// In es, this message translates to:
  /// **'La sección \"{name}\" estará disponible muy pronto. ¡Mantente atento a las actualizaciones!'**
  String featureComingSoon(String name);

  ///
  ///
  /// In es, this message translates to:
  /// **'¿CERRAR SESIÓN?'**
  String get logoutConfirmTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas salir? Tendrás que iniciar sesión de nuevo para jugar.'**
  String get logoutConfirmDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiar de modo de juego o cerrar tu sesión.'**
  String get logoutOptionsDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SALIR'**
  String get confirmExit;

  ///
  ///
  /// In es, this message translates to:
  /// **'ELIGE TU AVENTURA'**
  String get chooseYourAdventure;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Embárcate en una emocionante búsqueda del tesoro resolviendo pistas intrigantes para descubrir el gran premio oculto!'**
  String get treasureHuntDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get all;

  ///
  ///
  /// In es, this message translates to:
  /// **'En Curso'**
  String get inProgress;

  ///
  ///
  /// In es, this message translates to:
  /// **'Próximos'**
  String get upcoming;

  ///
  ///
  /// In es, this message translates to:
  /// **'Finalizado'**
  String get finished;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay competencias disponibles'**
  String get noCompetitionsAvailable;

  ///
  ///
  /// In es, this message translates to:
  /// **'Modos'**
  String get gameModes;

  ///
  ///
  /// In es, this message translates to:
  /// **'Escenarios'**
  String get scenarios;

  ///
  ///
  /// In es, this message translates to:
  /// **'Wallet'**
  String get wallet;

  ///
  ///
  /// In es, this message translates to:
  /// **'Conócenos'**
  String get aboutUs;

  ///
  ///
  /// In es, this message translates to:
  /// **'Términos'**
  String get terms;

  ///
  ///
  /// In es, this message translates to:
  /// **'Soporte'**
  String get support;

  ///
  ///
  /// In es, this message translates to:
  /// **'Conócenos'**
  String get knowUsTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'MapHunter es una experiencia de búsqueda del tesoro con realidad aumentada. ¡Explora, resuelve pistas y compite por premios increíbles!'**
  String get knowUsDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'XP Total'**
  String get totalXPLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tréboles'**
  String get cloversLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ganados'**
  String get wonEventsLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Novato'**
  String get rankNovice;

  ///
  ///
  /// In es, this message translates to:
  /// **'Velocista'**
  String get rankSpeedrunner;

  ///
  ///
  /// In es, this message translates to:
  /// **'Guerrero'**
  String get rankWarrior;

  ///
  ///
  /// In es, this message translates to:
  /// **'Estratega'**
  String get rankStrategist;

  ///
  ///
  /// In es, this message translates to:
  /// **'Equilibrado'**
  String get rankBalanced;

  ///
  ///
  /// In es, this message translates to:
  /// **'Inventario'**
  String get inventory;

  ///
  ///
  /// In es, this message translates to:
  /// **'En Vivo'**
  String get liveFeed;

  ///
  ///
  /// In es, this message translates to:
  /// **'SABOTEA'**
  String get sabotage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get profile;

  ///
  ///
  /// In es, this message translates to:
  /// **'Local'**
  String get local;

  ///
  ///
  /// In es, this message translates to:
  /// **'Salir del Evento'**
  String get exitEvent;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas salir del evento actual? Tu progreso se guardará, pero dejarás la carrera momentáneamente.'**
  String get exitEventDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENTENDIDO'**
  String get understood;

  ///
  ///
  /// In es, this message translates to:
  /// **'Centro de Ayuda'**
  String get helpCenter;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Necesitas ayuda con el protocolo Asthoria?'**
  String get needHelp;

  ///
  ///
  /// In es, this message translates to:
  /// **'Contactar Soporte Técnico'**
  String get contactSupport;

  ///
  ///
  /// In es, this message translates to:
  /// **'términos y condiciones de uso.'**
  String get termsAndConditions;

  ///
  ///
  /// In es, this message translates to:
  /// **'Contactando con el sistema central...'**
  String get contactingSystem;

  ///
  ///
  /// In es, this message translates to:
  /// **'GUARDAR CAMBIOS'**
  String get saveChanges;

  ///
  ///
  /// In es, this message translates to:
  /// **'Perfil actualizado correctamente'**
  String get profileUpdated;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cambio de Email'**
  String get emailChangeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Al cambiar tu correo, se enviará un email de verificación. No podrás participar en eventos hasta que lo verifiques.\\n\\n¿Deseas continuar?'**
  String get emailChangeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SÍ, CAMBIAR'**
  String get yesChange;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se envió un email de verificación a tu nuevo correo. Verifícalo para continuar jugando.'**
  String get emailVerificationSent;

  ///
  ///
  /// In es, this message translates to:
  /// **'Debes ingresar tu contraseña'**
  String get enterPassword;

  ///
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get delete;

  ///
  ///
  /// In es, this message translates to:
  /// **'SELLOS TEMPORALES'**
  String get temporaryStamps;

  ///
  ///
  /// In es, this message translates to:
  /// **'Inicia una visión para recolectar sellos'**
  String get collectStampsHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'EDITAR PERFIL'**
  String get editProfile;

  ///
  ///
  /// In es, this message translates to:
  /// **'NOMBRE COMPLETO'**
  String get fullName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu nombre'**
  String get enterName;

  ///
  ///
  /// In es, this message translates to:
  /// **'El nombre contiene palabras no permitidas'**
  String get bannedWordsError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Formato de email inválido'**
  String get invalidEmailFormat;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu email'**
  String get enterEmail;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error'**
  String get errorTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Hemos detectado una anomalía en el sistema. Estamos trabajando para restaurar la conexión.'**
  String get errorDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pista Completada'**
  String get completedClue;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Ya completaste este desafío!'**
  String get clueAlreadyCompleted;

  ///
  ///
  /// In es, this message translates to:
  /// **'MISIÓN CUMPLIDA'**
  String get missionCompleted;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error al cargar pistas'**
  String get clueLoadError;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay pistas disponibles'**
  String get noCluesAvailable;

  ///
  ///
  /// In es, this message translates to:
  /// **'Debes completar la pista anterior primero.'**
  String get completePreviousClueFirst;

  ///
  ///
  /// In es, this message translates to:
  /// **'DESBLOQUEAR'**
  String get unlock;

  ///
  ///
  /// In es, this message translates to:
  /// **'Para acceder a esta misión, debes encontrar el código QR en la ubicación real.'**
  String get scanQrToUnlockDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR QR'**
  String get scanQr;

  ///
  ///
  /// In es, this message translates to:
  /// **'Código QR incorrecto para esta misión.'**
  String get incorrectQrCode;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡COMPETENCIA FINALIZADA!'**
  String get competitionFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'La sincronización del podio puede tardar unos momentos. Sal y vuelve a entrar al evento para ver los resultados actualizados.'**
  String get podiumSyncWait;

  ///
  ///
  /// In es, this message translates to:
  /// **'TU POSICIÓN'**
  String get yourPosition;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cargando tu posición...'**
  String get loadingYourPosition;

  ///
  ///
  /// In es, this message translates to:
  /// **'No participaste en este evento'**
  String get didNotParticipate;

  ///
  ///
  /// In es, this message translates to:
  /// **'PODIO DE LA CARRERA'**
  String get racePodium;

  ///
  ///
  /// In es, this message translates to:
  /// **'Fallo en la sincronización del podio. Sal y vuelve a entrar a la competencia para ver las posiciones respectivas.'**
  String get podiumSyncError;

  /// No description provided for @cluesCompleted.
  ///
  /// In es, this message translates to:
  /// **'{count} pistas completadas'**
  String cluesCompleted(Object count);

  ///
  ///
  /// In es, this message translates to:
  /// **'VOLVER AL INICIO'**
  String get backToStart;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sincronizando resultados del podio...'**
  String get syncingPodium;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error al cargar resultado de apuesta'**
  String get betOutcomeLoadError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Calculando resultado de apuesta...'**
  String get calculatingBetOutcome;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡GANASTE LA APUESTA! 🎉'**
  String get wonTheBet;

  ///
  ///
  /// In es, this message translates to:
  /// **'APUESTA PERDIDA 🍀'**
  String get lostTheBet;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pozo'**
  String get pool;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ganadores'**
  String get winnersLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pago/Ticket'**
  String get payoutPerTicket;

  ///
  ///
  /// In es, this message translates to:
  /// **'Com. Runner'**
  String get runnerCommission;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tus Ganancias'**
  String get yourWinnings;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Eres el Campeón!'**
  String get champion;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Podio Merecido!'**
  String get podiumDeserved;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Carrera Completada!'**
  String get raceCompleted;

  ///
  ///
  /// In es, this message translates to:
  /// **'Abandonar Competencia'**
  String get exitCompetitionTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas abandonar? Tu progreso se guardará pero no podrás ganar premios si la carrera termina mientras estás fuera.'**
  String get exitCompetitionDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Reto Superado!'**
  String get challengeCompleted;

  ///
  ///
  /// In es, this message translates to:
  /// **'Esperando resultados finales...'**
  String get waitingForFinalResults;

  ///
  ///
  /// In es, this message translates to:
  /// **'PUESTO'**
  String get rankLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'TABLA EN VIVO'**
  String get liveLeaderboard;

  ///
  ///
  /// In es, this message translates to:
  /// **'EN VIVO'**
  String get live;

  ///
  ///
  /// In es, this message translates to:
  /// **'ACTIVIDAD EN VIVO'**
  String get liveActivity;

  ///
  ///
  /// In es, this message translates to:
  /// **'Actualizando...'**
  String get updating;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sin actividad reciente'**
  String get noRecentActivity;

  ///
  ///
  /// In es, this message translates to:
  /// **'Bloqueada'**
  String get locked;

  ///
  ///
  /// In es, this message translates to:
  /// **'Transmisión enviada. Revisa tu correo.'**
  String get resetEmailSent;

  ///
  ///
  /// In es, this message translates to:
  /// **'TU IDENTIDAD'**
  String get yourIdentity;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu cédula y teléfono correctamente. Estos datos son vitales para validar tu identidad en el gremio.'**
  String get identityTutorialDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'DATOS DE ACCESO'**
  String get accessData;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu correo y contraseña serán tus credenciales únicas para entrar al mundo de MapHunter. ¡No las compartasí!'**
  String get accessDataTutorialDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'TÉRMINOS DEL GREMIO'**
  String get guildTerms;

  ///
  ///
  /// In es, this message translates to:
  /// **'Lee con atención y acepta las reglas del juego para poder registrarte y comenzar tu aventura.'**
  String get guildTermsTutorialDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Debes aceptar los términos y condiciones para continuar.'**
  String get acceptTermsWarning;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Registro exitoso!'**
  String get registrationSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Por favor, revisa tu correo para activar tu cuenta antes de iniciar sesión.'**
  String get checkEmailToActivate;

  ///
  ///
  /// In es, this message translates to:
  /// **'Datos Existentes'**
  String get existingData;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ya existe una cuenta registrada con este correo o teléfono. Por favor, intenta iniciar sesión o recupera tu contraseña.'**
  String get existingDataDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'CREAR CUENTA'**
  String get createAccount;

  ///
  ///
  /// In es, this message translates to:
  /// **'Únete a la aventura ☘️'**
  String get joinAdventure;

  ///
  ///
  /// In es, this message translates to:
  /// **'CÉDULA / PASAPORTE'**
  String get idPassportLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu identificación'**
  String get idHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Mínimo 5 caracteres'**
  String get idTooShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'NOMBRE COMPLETO'**
  String get fullNameLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu nombre'**
  String get fullNameHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa Nombre y Apellido'**
  String get fullNameInvalid;

  ///
  ///
  /// In es, this message translates to:
  /// **'El nombre contiene palabras no permitidas'**
  String get nameBannedWords;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONFIRMAR CONTRASEÑA'**
  String get confirmPasswordLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Confirma tu contraseña'**
  String get confirmPasswordHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas no coinciden'**
  String get passwordsDoNotMatch;

  ///
  ///
  /// In es, this message translates to:
  /// **'Acepto los '**
  String get iAcceptThe;

  ///
  ///
  /// In es, this message translates to:
  /// **'EXPLORADOR'**
  String get explorerName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Experto en mapas y brújulas legendarias.'**
  String get explorerDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'HACKER'**
  String get hackerName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Capaz de descifrar cualquier código de red.'**
  String get hackerDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'CYBER GUERRERO'**
  String get warriorName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Fuerza bruta y reflejos aumentados.'**
  String get warriorDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESPECIALISTA'**
  String get specialistName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Usa visión VR para ver lo invisible.'**
  String get specialistDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'EXPLORADORA'**
  String get explorerFemaleName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Busca reliquias en lo desconocido.'**
  String get explorerFemaleDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'CIBER-HACKER'**
  String get hackerFemaleName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Domina la red con elegancia letal.'**
  String get hackerFemaleDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ASESINA NEON'**
  String get warriorFemaleName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Silenciosa como una sombra eléctrica.'**
  String get warriorFemaleDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESPECIALISTA'**
  String get specialistFemaleName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tecnología de punta a su servicio.'**
  String get specialistFemaleDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ELIGE TU IDENTIDAD'**
  String get chooseYourIdentity;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONFIRMAR IDENTIDAD'**
  String get confirmIdentity;

  ///
  ///
  /// In es, this message translates to:
  /// **'Año 2084. El mundo digital y el físico se han fusionado.'**
  String get storyLine1;

  ///
  ///
  /// In es, this message translates to:
  /// **'Bajo las calles neón de la ciudad, se ocultan secretos de una era olvidada.'**
  String get storyLine2;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tú, un Cazador de élite, has sido convocado para recuperar las Reliquias de Red.'**
  String get storyLine3;

  ///
  ///
  /// In es, this message translates to:
  /// **'El administrador ha aprobado tu incursión. Estás dentro.'**
  String get storyLine4;

  ///
  ///
  /// In es, this message translates to:
  /// **'Recuerda: El tiempo es dinero, y los rivales no perdonan.'**
  String get storyLine5;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Tu búsqueda comienza ahora!'**
  String get storyLine6;

  ///
  ///
  /// In es, this message translates to:
  /// **'CORREO ENTRANTE... [CONTINUAR]'**
  String get incomingMailContinue;

  ///
  ///
  /// In es, this message translates to:
  /// **'INICIAR MISIÓN'**
  String get startMission;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Contraseña actualizada con éxito!'**
  String get passwordUpdatedSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'RESTABLECER ACCESO'**
  String get resetAccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu nueva clave de seguridad'**
  String get enterNewSecurityKey;

  ///
  ///
  /// In es, this message translates to:
  /// **'NUEVA CONTRASEÑA'**
  String get newPasswordLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'ACTUALIZAR CONTRASEÑA'**
  String get updatePasswordButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'CANCELAR Y VOLVER AL LOGIN'**
  String get cancelAndBackToLogin;

  ///
  ///
  /// In es, this message translates to:
  /// **'Campo requerido'**
  String get requiredField;

  ///
  ///
  /// In es, this message translates to:
  /// **'VERIFICACIÓN REQUERIDA'**
  String get verificationRequired;

  ///
  ///
  /// In es, this message translates to:
  /// **'Debes verificar tu correo electrónico antes de participar en eventos. Revisa tu bandeja de entrada.'**
  String get verificationEmailDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'EDITAR CORREO'**
  String get editEmail;

  ///
  ///
  /// In es, this message translates to:
  /// **'YA VERIFIQUÉ'**
  String get iVerified;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Email verificado! Ya puedes participar.'**
  String get emailVerifiedSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu email aún no está verificado. Revisa tu bandeja.'**
  String get emailNotVerified;

  ///
  ///
  /// In es, this message translates to:
  /// **'INSCRIBIRSE JUGADOR'**
  String get joinAsPlayer;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO JUGADOR'**
  String get playerMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO ESPECTADOR'**
  String get spectatorMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡ADVERTENCIA!'**
  String get warning;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENTRAR COMO ESPECTADOR'**
  String get enterAsSpectator;

  ///
  ///
  /// In es, this message translates to:
  /// **'VER PODIO'**
  String get viewPodium;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENTRAR AL EVENTO'**
  String get enterEvent;

  ///
  ///
  /// In es, this message translates to:
  /// **'INSCRIBETE (GRATIS)'**
  String get registerFree;

  ///
  ///
  /// In es, this message translates to:
  /// **'INSCRIBETE'**
  String get registerWithFee;

  ///
  ///
  /// In es, this message translates to:
  /// **'BOTÍN'**
  String get loot;

  ///
  ///
  /// In es, this message translates to:
  /// **'APUESTAS'**
  String get bets;

  ///
  ///
  /// In es, this message translates to:
  /// **'EN CURSO'**
  String get inProgressCaps;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESPERANDO AL ADMINISTRADOR'**
  String get waitingAdmin;

  ///
  ///
  /// In es, this message translates to:
  /// **'Max. Jugadores'**
  String get maxPlayersLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'FINALIZADA'**
  String get finishedCaps;

  ///
  ///
  /// In es, this message translates to:
  /// **'NÚMERO DE TELÉFONO'**
  String get phoneNumberLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'SELECCIONA TU PAÍS'**
  String get selectCountry;

  ///
  ///
  /// In es, this message translates to:
  /// **'Buscar país o código...'**
  String get searchCountry;

  ///
  ///
  /// In es, this message translates to:
  /// **'ASTHORIA PROTOCOL v1.0.5'**
  String get protocolVersion;

  ///
  ///
  /// In es, this message translates to:
  /// **'POR'**
  String get by;

  ///
  ///
  /// In es, this message translates to:
  /// **'CREAR CUENTA'**
  String get createAccountCaps;

  ///
  ///
  /// In es, this message translates to:
  /// **'Búsqueda del tesoro ☘️'**
  String get treasureHuntEmoji;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO ENTRENAMIENTO'**
  String get trainingMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'JUGAR PRÁCTICA'**
  String get playPractice;

  ///
  ///
  /// In es, this message translates to:
  /// **'MISIÓN: ENTRENAMIENTO'**
  String get missionTraining;

  ///
  ///
  /// In es, this message translates to:
  /// **'Arena de Práctica'**
  String get practiceArena;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTACIÓN ACTUAL'**
  String get currentStation;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEANDO ESTACIÓN...'**
  String get scanningStation;

  ///
  ///
  /// In es, this message translates to:
  /// **'TU EQUIPO'**
  String get yourEquipment;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona un módulo táctico para activarlo.'**
  String get selectTacticalModule;

  ///
  ///
  /// In es, this message translates to:
  /// **'Escudo Digital'**
  String get digitalShield;

  ///
  ///
  /// In es, this message translates to:
  /// **'Bloquea el próximo sabotaje de un oponente.'**
  String get blockNextSabotage;

  ///
  ///
  /// In es, this message translates to:
  /// **'USAR'**
  String get use;

  ///
  ///
  /// In es, this message translates to:
  /// **'Inventario vacío'**
  String get emptyInventory;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Módulo de Defensa Activado!'**
  String get defenseModuleActivated;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMA'**
  String get system;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONTINUAR'**
  String get continue_;

  ///
  ///
  /// In es, this message translates to:
  /// **'JUGAR MISIÓN'**
  String get playMinigame;

  ///
  ///
  /// In es, this message translates to:
  /// **'VER RANKING'**
  String get viewRanking;

  ///
  ///
  /// In es, this message translates to:
  /// **'OK, VAMOS'**
  String get okLetsGo;

  ///
  ///
  /// In es, this message translates to:
  /// **'FINALIZAR Y JUGAR'**
  String get finishAndPlay;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Bienvenido, Recluta! Esta es una simulación de un evento real. Tu objetivo es encontrar estaciones y ganar XP.'**
  String get welcomeRecruit;

  ///
  ///
  /// In es, this message translates to:
  /// **'Primero, lee el acertijo en la pestaña de \'Pistas\'. Te dirá dónde está el nodo de red oculto.'**
  String get readRiddle;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Has llegado a la estación! Simula el escaneo del código QR para desbloquear el misión.'**
  String get reachedStation;

  ///
  ///
  /// In es, this message translates to:
  /// **'Supera este desafío para avanzar. Los bots están jugando al mismo tiempo, ¡no te demores!'**
  String get overcomeChallenge;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Excelente! Has ganado XP. Mira cómo has subido en el Ranking contra los otros bots.'**
  String get excellentXP;

  ///
  ///
  /// In es, this message translates to:
  /// **'En el juego real, otros pueden atacarte. Te he dado un \'Escudo\' en tu inventario. Protégete.'**
  String get realGamePowers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Estás listo para la arena real. Completa tu entrenamiento y domina la red.'**
  String get readyForRealArena;

  ///
  ///
  /// In es, this message translates to:
  /// **'🛡️ ¡SABOTAJE BLOQUEADO! Tu escudo te protegió del ataque.'**
  String get sabotageBlocked;

  ///
  ///
  /// In es, this message translates to:
  /// **'⚠️ ¡CONGELADO! No te protegiste a tiempo del ataque del bot.'**
  String get frozenBotAttack;

  ///
  ///
  /// In es, this message translates to:
  /// **'CUENTA BLOQUEADA'**
  String get accountBlocked;

  ///
  ///
  /// In es, this message translates to:
  /// **'Su cuenta ha sido bloqueada por 5 minutos debido a actividad sospechosa. No podrás participar en misións durante este tiempo.'**
  String get accountBlockedDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Quitar Ban (Admin)'**
  String get removeBanAdmin;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error de servidor, reintente'**
  String get serverError;

  /// No description provided for @couldNotStartMinigame.
  ///
  /// In es, this message translates to:
  /// **'No se pudo iniciar el minijuego: {error}'**
  String couldNotStartMinigame(Object error);

  ///
  ///
  /// In es, this message translates to:
  /// **'⛔ Acceso Denegado'**
  String get accessDenied;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has sido baneado de esta competencia por un administrador.'**
  String get bannedFromCompetition;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cambiar Pista'**
  String get changeClue;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿RENDIRSE?'**
  String get surrenderTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Lástima! Si te rindes, NO podrás desbloquear la siguiente pista porque no resolviste este desafío.'**
  String get surrenderDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'MISIÓN CANCELADA'**
  String get missionCanceled;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has perdido una vida (-1 ❤️). Reinténtalo cuando estés listo.'**
  String get lostLifeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Validando resultado...'**
  String get validatingResult;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error de conexion'**
  String get connectionError;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo validar el resultado. Debes reintentar el misión.'**
  String get couldNotValidateResult;

  ///
  ///
  /// In es, this message translates to:
  /// **'Actividad Sospechosa'**
  String get suspiciousActivity;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se ha detectado algo sospechoso, que no lo vuelva a intentar o será baneado permanentemente.'**
  String get suspiciousActivityDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'REMOVER BANS / FLAGS (ADMIN)'**
  String get removeBansFlagsAdmin;

  ///
  ///
  /// In es, this message translates to:
  /// **'Baneado Permanentemente'**
  String get permanentlyBanned;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has sido baneado permanentemente del sistema por actividad sospechosa reiterada. Esta es una medida definitiva.'**
  String get permanentlyBannedDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sesion expirada'**
  String get sessionExpired;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu sesion expiro. Debes reintentar el misión.'**
  String get sessionExpiredDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Conexion inestable'**
  String get unstableConnection;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu conexion cambio durante el misión. Asegurate de tener una conexion estable e intentalo de nuevo.'**
  String get unstableConnectionDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Validacion fallida'**
  String get validationFailed;

  ///
  ///
  /// In es, this message translates to:
  /// **'Descifra el código'**
  String get decipherCode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Adivina la imagen'**
  String get guessImage;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Resuelve el desafío!'**
  String get solveChallenge;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ordena los números (1 al 8)'**
  String get instrSlidingPuzzle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tic Tac Toe'**
  String get instrTicTacToe;

  ///
  ///
  /// In es, this message translates to:
  /// **'Adivina la palabra'**
  String get instrHangman;

  ///
  ///
  /// In es, this message translates to:
  /// **'Completa las líneas'**
  String get instrTetris;

  ///
  ///
  /// In es, this message translates to:
  /// **'Encuentra el icono extra y toca ese cuadro'**
  String get instrFindDifference;

  ///
  ///
  /// In es, this message translates to:
  /// **'Adivina las banderas'**
  String get instrFlags;

  ///
  ///
  /// In es, this message translates to:
  /// **'Limpia las minas'**
  String get instrMinesweeper;

  ///
  ///
  /// In es, this message translates to:
  /// **'Maneja la culebrita'**
  String get instrSnake;

  ///
  ///
  /// In es, this message translates to:
  /// **'Rellena los bloques'**
  String get instrBlockFill;

  ///
  ///
  /// In es, this message translates to:
  /// **'Recuerda la secuencia'**
  String get instrMemorySequence;

  ///
  ///
  /// In es, this message translates to:
  /// **'Iguala el cóctel'**
  String get instrDrinkMixer;

  ///
  ///
  /// In es, this message translates to:
  /// **'Captura el número'**
  String get instrFastNumber;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sigue la bolsa'**
  String get instrBagShuffle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Adivina la película'**
  String get instrEmojiMovie;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Aplasta los virus!'**
  String get instrVirusTap;

  ///
  ///
  /// In es, this message translates to:
  /// **'Esquiva obstáculos'**
  String get instrDroneDodge;

  ///
  ///
  /// In es, this message translates to:
  /// **'Elige el mayor valor'**
  String get instrHolographicPanels;

  ///
  ///
  /// In es, this message translates to:
  /// **'Completa la ecuación'**
  String get instrMissingOperator;

  ///
  ///
  /// In es, this message translates to:
  /// **'Solo números primos'**
  String get instrPrimeNetwork;

  ///
  ///
  /// In es, this message translates to:
  /// **'Calcula el porcentaje'**
  String get instrPercentageCalculation;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ordena por fecha'**
  String get instrChronologicalOrder;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona la capital'**
  String get instrCapitalCities;

  ///
  ///
  /// In es, this message translates to:
  /// **'Verdadero o Falso'**
  String get instrTrueFalse;

  ///
  ///
  /// In es, this message translates to:
  /// **'Borrar Cuenta Permanentemente'**
  String get deleteAccountConfirmTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Esta acción ELIMINARÁ permanentemente:'**
  String get deleteAccountWarning;

  ///
  ///
  /// In es, this message translates to:
  /// **'• Todo tu progreso\n• Tus ítems y monedas\n• Tu historial de eventos\n• Todos tus datos'**
  String get deleteAccountItems;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu contraseña:'**
  String get enterPasswordToDelete;

  ///
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get passwordHintDelete;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta ha sido eliminada permanentemente.'**
  String get accountDeletedSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Contraseña incorrecta'**
  String get wrongPassword;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡ADVERTENCIA!'**
  String get spectatorWarningTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'En el modo espectador no puedes ganar premios ni completar pistas. Solo serás testigo de la carrera. ¿Deseas continuar?'**
  String get spectatorWarningDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Cómo deseas participar en esta aventura?'**
  String get howToParticipate;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECARGAR'**
  String get recharge;

  ///
  ///
  /// In es, this message translates to:
  /// **'RETIRAR'**
  String get withdraw;

  ///
  ///
  /// In es, this message translates to:
  /// **'HISTORIAL RECIENTE'**
  String get recentHistory;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ver Todo'**
  String get viewAll;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay transacciones recientes'**
  String get noRecentTransactions;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cancelar Orden'**
  String get cancelOrder;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres cancelar esta orden pendiente?'**
  String get cancelOrderConfirm;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sí, Cancelar'**
  String get yesCancel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Orden cancelada'**
  String get orderCancelled;

  ///
  ///
  /// In es, this message translates to:
  /// **'Retiro cancelado y tréboles devueltos'**
  String get withdrawalCancelled;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error al cancelar'**
  String get cancelError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Mantenimiento de Recargas'**
  String get rechargeMaintenance;

  ///
  ///
  /// In es, this message translates to:
  /// **'El sistema de recargas está temporalmente en mantenimiento. Inténtalo de nuevo más tarde.'**
  String get rechargeMaintenanceDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'TRÉBOLES:'**
  String get trebolesTitle;

  /// No description provided for @underMaintenance.
  ///
  /// In es, this message translates to:
  /// **'En Mantenimiento'**
  String get underMaintenance;

  /// No description provided for @appMaintenanceDesc.
  ///
  /// In es, this message translates to:
  /// **'La aplicación está en mantenimiento temporalmente.\nIntenta nuevamente en unos minutos.'**
  String get appMaintenanceDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'El sistema de recargas está temporalmente en mantenimiento.\n\nPronto estará disponible nuevamente. Disculpa las molestias.'**
  String get maintenanceMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Comprar Tréboles'**
  String get buyClovers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona un plan de tréboles:'**
  String get selectPlan;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pagar'**
  String get pay;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pagar con Tarjeta'**
  String get payWithCard;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se usará tu tarjeta guardada'**
  String get savedCardUsed;

  ///
  ///
  /// In es, this message translates to:
  /// **'Usar otra'**
  String get useAnother;

  ///
  ///
  /// In es, this message translates to:
  /// **'Usar guardada'**
  String get useSaved;

  ///
  ///
  /// In es, this message translates to:
  /// **'Guardar tarjeta para futuros pagos'**
  String get saveCard;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu próxima recarga será más rápida'**
  String get saveCardSub;

  ///
  ///
  /// In es, this message translates to:
  /// **'Retirar Tréboles'**
  String get withdrawClovers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona cuántos tréboles quieres retirar:'**
  String get selectWithdrawAmount;

  ///
  ///
  /// In es, this message translates to:
  /// **'Costo'**
  String get cost;

  ///
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get no;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMPLETAR DATOS'**
  String get completeData;

  ///
  ///
  /// In es, this message translates to:
  /// **'Para realizar operaciones de pago móvil, necesitamos completar tu perfil con datos válidos.'**
  String get paymentProfileUpdateDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get typeLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cédula / RIF (Números)'**
  String get idRifNumbers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Requerido'**
  String get required;

  ///
  ///
  /// In es, this message translates to:
  /// **'Inválido'**
  String get invalid;

  ///
  ///
  /// In es, this message translates to:
  /// **'GUARDAR'**
  String get save;

  ///
  ///
  /// In es, this message translates to:
  /// **'Perfil de pago actualizado'**
  String get paymentProfileUpdated;

  ///
  ///
  /// In es, this message translates to:
  /// **'AÑADIR PAGO MÓVIL'**
  String get addPagoMovil;

  ///
  ///
  /// In es, this message translates to:
  /// **'AÑADIR PAYPAL'**
  String get addPaypal;

  ///
  ///
  /// In es, this message translates to:
  /// **'PAGO MÓVIL'**
  String get pagoMovil;

  ///
  ///
  /// In es, this message translates to:
  /// **'PAYPAL'**
  String get paypal;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se vincularán estos datos para tus retiros:'**
  String get linkedDataDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona tu banco'**
  String get selectBank;

  ///
  ///
  /// In es, this message translates to:
  /// **'Banco Emisor'**
  String get issuingBank;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa el correo electrónico de tu cuenta PayPal:'**
  String get enterPaypalEmail;

  ///
  ///
  /// In es, this message translates to:
  /// **'Correo de PayPal'**
  String get paypalEmailLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'El correo es obligatorio'**
  String get paypalEmailRequired;

  ///
  ///
  /// In es, this message translates to:
  /// **'Email inválido'**
  String get paypalEmailInvalid;

  ///
  ///
  /// In es, this message translates to:
  /// **'Asegúrate de que sea tu correo principal de PayPal para evitar retrasos.'**
  String get paypalEmailWarning;

  ///
  ///
  /// In es, this message translates to:
  /// **'Por favor selecciona un banco'**
  String get selectBankError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Método de pago agregado correctamente'**
  String get paymentMethodAdded;

  ///
  ///
  /// In es, this message translates to:
  /// **'EDITAR PAGO MÓVIL'**
  String get editPagoMovil;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cambiar banco'**
  String get changeBank;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona Banco'**
  String get selectBankLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'ACTUALIZAR'**
  String get update;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pago Móvil actualizado'**
  String get pagoMovilUpdated;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona Método de Retiro'**
  String get selectWithdrawalMethod;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay métodos de retiro disponibles'**
  String get noWithdrawalMethods;

  ///
  ///
  /// In es, this message translates to:
  /// **'Agregar Método'**
  String get addMethod;

  ///
  ///
  /// In es, this message translates to:
  /// **'Agregar Stripe'**
  String get addStripe;

  ///
  ///
  /// In es, this message translates to:
  /// **'Configura tu email para retiros internacionales'**
  String get stripeConfigSubtitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cuenta vinculada de Stripe'**
  String get linkedStripeAccount;

  ///
  ///
  /// In es, this message translates to:
  /// **'Transferencia automática directa'**
  String get linkedStripeSubtitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Stripe'**
  String get stripe;

  ///
  ///
  /// In es, this message translates to:
  /// **'Email no configurado'**
  String get emailNotConfigured;

  ///
  ///
  /// In es, this message translates to:
  /// **'Teléfono no configurado'**
  String get phoneNotConfigured;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pago Móvil - Banco'**
  String get pagoMovilBank;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONFIGURACIÓN STRIPE'**
  String get addStripeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONFIGURACIÓN PAYPAL'**
  String get addPaypalTitle;

  /// No description provided for @emailLabelWithPlatform.
  ///
  /// In es, this message translates to:
  /// **'Email de tu cuenta {platform}'**
  String emailLabelWithPlatform(String platform);

  ///
  ///
  /// In es, this message translates to:
  /// **'Por seguridad, solo puedes retirar a cuentas asociadas a tu identidad registrada.'**
  String get securityWithdrawalWarning;

  ///
  ///
  /// In es, this message translates to:
  /// **'Perfil incompleto (DNI y Teléfono requeridos para Pago Móvil)'**
  String get incompleteProfileError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Método de retiro agregado'**
  String get withdrawalMethodAdded;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error eliminando método'**
  String get deleteMethodError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Comprar Monedas'**
  String get buyCoins;

  ///
  ///
  /// In es, this message translates to:
  /// **'Usa tus tréboles para obtener monedas'**
  String get buyCoinsSubtitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'No tienes tréboles suficientes para este plan.'**
  String get notEnoughClovers;

  /// No description provided for @obtainedCoins.
  ///
  /// In es, this message translates to:
  /// **'¡Has obtenido {amount} monedasí!'**
  String obtainedCoins(String amount);

  /// No description provided for @transactionError.
  ///
  /// In es, this message translates to:
  /// **'Error en la transacción: {error}'**
  String transactionError(String error);

  ///
  ///
  /// In es, this message translates to:
  /// **'Confirmar Compra'**
  String get confirmPurchase;

  /// No description provided for @exchangeConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Deseas canjear {clovers} tréboles por {coins} monedas?'**
  String exchangeConfirm(String clovers, String coins);

  ///
  ///
  /// In es, this message translates to:
  /// **'Canjear'**
  String get exchange;

  ///
  ///
  /// In es, this message translates to:
  /// **'Realizar Apuestas'**
  String get placeBets;

  ///
  ///
  /// In es, this message translates to:
  /// **'Saldo insuficiente de tréboles para esta apuesta.'**
  String get insufficientCloversForBet;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Apuestas realizadas con éxito!'**
  String get betsPlacedSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Falló la apuesta'**
  String get betFailed;

  ///
  ///
  /// In es, this message translates to:
  /// **'No tienes suficientes tréboles para esta cantidad'**
  String get insufficientClovers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Monto de apuesta inválido'**
  String get invalidBetAmount;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay corredores disponibles'**
  String get noRacersAvailable;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pistas'**
  String get cluesLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'APOSTADO'**
  String get betStatusBet;

  ///
  ///
  /// In es, this message translates to:
  /// **'Total a pagar:'**
  String get totalToPay;

  /// No description provided for @betButton.
  ///
  /// In es, this message translates to:
  /// **'APOSTAR ({count})'**
  String betButton(String count);

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Actualización Requerida!'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredDesc.
  ///
  /// In es, this message translates to:
  /// **'Tu versión actual ({current}) ya no es compatible. Descarga la versión {min} o superior para seguir jugando.'**
  String updateRequiredDesc(String current, String min);

  ///
  ///
  /// In es, this message translates to:
  /// **'DESCARGAR NUEVA VERSIÓN'**
  String get downloadNewVersion;

  ///
  ///
  /// In es, this message translates to:
  /// **'Contacta al administrador para obtener el enlace de descarga.'**
  String get contactAdminForLink;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡SIN VIDAS!'**
  String get noLivesTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Te han robado tu última vida!\nNecesitas comprar más vidas para continuar.'**
  String get noLivesMessage;

  /// No description provided for @lifeStealBanner.
  ///
  /// In es, this message translates to:
  /// **'¡{name} te ha quitado una vida!'**
  String lifeStealBanner(String name);

  ///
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

  ///
  ///
  /// In es, this message translates to:
  /// **'Un espectador'**
  String get spectatorName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cuenta Suspendida'**
  String get accountSuspended;

  ///
  ///
  /// In es, this message translates to:
  /// **'Correo de verificación reenviado'**
  String get verificationEmailResent;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECUPERAR ACCESO'**
  String get recoverAccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si perdiste el acceso a tu cuenta, ingresa tu correo para recibir un enlace de recuperación.'**
  String get recoverAccessDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'CORREO DEL GREMIO'**
  String get guildEmail;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se requieren permisos de ubicación para participar'**
  String get locationRequired;

  ///
  ///
  /// In es, this message translates to:
  /// **'Para identificar pistas y participar en eventos, necesitamos acceso a tu ubicación.'**
  String get locationRequiredDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ACTIVAR UBICACIÓN'**
  String get activateLocation;

  ///
  ///
  /// In es, this message translates to:
  /// **'SALTAR POR AHORA'**
  String get skipForNow;

  ///
  ///
  /// In es, this message translates to:
  /// **'CERRAR'**
  String get close;

  ///
  ///
  /// In es, this message translates to:
  /// **'CARGANDO...'**
  String get loading;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECARGAR'**
  String get reload;

  ///
  ///
  /// In es, this message translates to:
  /// **'MISIÓN DISPONIBLE'**
  String get missionAvailable;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENVIAR ENLACE'**
  String get sendLink;

  ///
  ///
  /// In es, this message translates to:
  /// **'Usuario no identificado. Inicia sesión de nuevo.'**
  String get userNotIdentifiedError;

  ///
  ///
  /// In es, this message translates to:
  /// **'💰 Evento de Pago'**
  String get paidEventTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Este evento cuesta'**
  String get eventCostLabel;

  /// No description provided for @yourBalanceLabel.
  ///
  /// In es, this message translates to:
  /// **'Tu saldo: {amount}'**
  String yourBalanceLabel(int amount);

  ///
  ///
  /// In es, this message translates to:
  /// **'PAGAR Y ENTRAR'**
  String get payAndEnter;

  ///
  ///
  /// In es, this message translates to:
  /// **'Saldo Insuficiente'**
  String get insufficientBalanceTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'.\nSolo tienes'**
  String get onlyHaveLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Disponible'**
  String get availableLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'IR A BILLETERA'**
  String get goToWallet;

  ///
  ///
  /// In es, this message translates to:
  /// **'IR A MI PERFIL'**
  String get goToProfile;

  ///
  ///
  /// In es, this message translates to:
  /// **'YA VERIFIQUÉ'**
  String get alreadyVerified;

  ///
  ///
  /// In es, this message translates to:
  /// **'VOLVER A ESCENARIOS'**
  String get backToScenarios;

  ///
  ///
  /// In es, this message translates to:
  /// **'Confirmar Inscripción'**
  String get confirmEnrollment;

  ///
  ///
  /// In es, this message translates to:
  /// **'Después del pago:'**
  String get afterPaymentLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Minijuego no implementado aún'**
  String get minigameNotImplemented;

  ///
  ///
  /// In es, this message translates to:
  /// **'⚠️ Redirigiendo al modo Jugador...'**
  String get redirectingToPlayerMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Redirigiendo a la competencia: solicitud aprobada...'**
  String get redirectingToGameApproved;

  ///
  ///
  /// In es, this message translates to:
  /// **'Evento no encontrado'**
  String get eventNotFound;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡JUEGO FINALIZADO!'**
  String get gameFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'Esperando que comience la carrera...'**
  String get waitingRaceStart;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO ESPECTADOR'**
  String get spectatorTutorialTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'👁️ ¿Qué es el Modo Espectador?'**
  String get spectatorTutorialWhatIs;

  ///
  ///
  /// In es, this message translates to:
  /// **'Puedes ver la carrera en tiempo real, ver quién va ganando y qué está pasando en el feed de actividad en vivo.'**
  String get spectatorTutorialWhatIsDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'⚡ Poderes y Sabotaje'**
  String get spectatorTutorialPowers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ayuda a tu jugador favorito con escudos o sabotea a sus rivales con hielo, apagones o desenfoque. ¡Compra poderes en la tienda!'**
  String get spectatorTutorialPowersDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'🍀 Tréboles'**
  String get spectatorTutorialCurrency;

  ///
  ///
  /// In es, this message translates to:
  /// **'La moneda oficial de la red. Úsala para comprar poderes y sabotear jugadores. Consíguelos ganando apuestas o comprando en el mall.'**
  String get spectatorTutorialCurrencyDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Actividad'**
  String get activityTab;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ranking'**
  String get rankingTab;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tienda'**
  String get storeTab;

  ///
  ///
  /// In es, this message translates to:
  /// **'MIS PODERES (Toca para usar)'**
  String get myPowersTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENVIAR AYUDA'**
  String get sendHelpTitle;

  ///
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

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores disponibles'**
  String get noPlayersAvailable;

  /// No description provided for @giftSentTo.
  ///
  /// In es, this message translates to:
  /// **'🎁 ¡Regalo enviado a {name}!'**
  String giftSentTo(String name);

  ///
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

  ///
  ///
  /// In es, this message translates to:
  /// **'ACTIVIDAD EN VIVO'**
  String get liveActivityTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Esperando actividad...'**
  String get waitingActivity;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores activos'**
  String get noActivePlayers;

  ///
  ///
  /// In es, this message translates to:
  /// **'En Curso'**
  String get eventStatusActive;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get eventStatusPending;

  ///
  ///
  /// In es, this message translates to:
  /// **'Finalizado'**
  String get eventStatusFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIENDA DE PODERES'**
  String get powerStore;

  ///
  ///
  /// In es, this message translates to:
  /// **'MÁXIMO'**
  String get maxLimitReached;

  /// No description provided for @buyPowerConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Comprar {name}?'**
  String buyPowerConfirm(String name);

  /// No description provided for @cloversPrice.
  ///
  /// In es, this message translates to:
  /// **'{amount} tréboles'**
  String cloversPrice(int amount);

  ///
  ///
  /// In es, this message translates to:
  /// **'Los tréboles son moneda premium'**
  String get premiumCurrencyDisclaimer;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tréboles insuficientes. Recarga en la tienda.'**
  String get insufficientCloversStoreMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONFIRMAR COMPRA'**
  String get confirmPurchaseButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'SIN SALDO'**
  String get noBalanceButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'La transacción no pudo completarse'**
  String get transactionFailedError;

  ///
  ///
  /// In es, this message translates to:
  /// **'RANKING'**
  String get rankingHeader;

  ///
  ///
  /// In es, this message translates to:
  /// **'Resultados'**
  String get betResultsHeader;

  /// No description provided for @youWonAmount.
  ///
  /// In es, this message translates to:
  /// **'Has ganado {amount}'**
  String youWonAmount(String amount);

  ///
  ///
  /// In es, this message translates to:
  /// **'No obtuviste premios en este evento.'**
  String get noWinningsMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Salir del modo espectador?'**
  String get exitSpectatorTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has sido baneado de la competencia.'**
  String get bannedFromCompetitionMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu sesión en el evento ha sido reiniciada por un administrador.'**
  String get sessionResetByAdminMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Perderás la vista en tiempo real de la carrera.'**
  String get exitSpectatorDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si tienes apuestas activas, seguirán vigentes. Podrás volver a entrar en cualquier momento.'**
  String get exitSpectatorDescBet;

  ///
  ///
  /// In es, this message translates to:
  /// **'Mis Apuestas Activas'**
  String get myActiveBets;

  ///
  ///
  /// In es, this message translates to:
  /// **'No has realizado apuestas en este evento.'**
  String get noBetsPlaced;

  ///
  ///
  /// In es, this message translates to:
  /// **'Corredor Desconocido'**
  String get unknownRacer;

  ///
  ///
  /// In es, this message translates to:
  /// **'Apuesta:'**
  String get betAmountLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ubicación Falsa Detectada'**
  String get fakeGpsDetectedTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Para jugar limpio, debes desactivar las aplicaciones de ubicación falsa (Fake GPS).\n\nEl juego se detendrá hasta que uses tu ubicación real.'**
  String get fakeGpsDetectedDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SALIR DEL JUEGO'**
  String get exitGame;

  ///
  ///
  /// In es, this message translates to:
  /// **'El código escaneado no coincide.'**
  String get scannedCodeNotMatch;

  ///
  ///
  /// In es, this message translates to:
  /// **'El código no coincide.'**
  String get codeNotMatch;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONGELADO'**
  String get tempFrozen;

  ///
  ///
  /// In es, this message translates to:
  /// **'FRÍO'**
  String get tempCold;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIBIO'**
  String get tempWarm;

  ///
  ///
  /// In es, this message translates to:
  /// **'CALIENTE'**
  String get tempHot;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡AQUÍ ESTÁ!'**
  String get tempFound;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa los 6 dígitos'**
  String get enterSixDigits;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡CÓDIGO ENCONTRADO!'**
  String get codeFoundTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has descifrado el código de seguridad. ¡Misión cumplida!'**
  String get codeFoundDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has desbloqueado el acceso al escenario.'**
  String get unlockedScenarioDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SOLICITAR ACCESO'**
  String get requestAccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Confirmar Solicitud'**
  String get confirmRequestTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Este evento tiene un costo de '**
  String get eventCostPrefix;

  ///
  ///
  /// In es, this message translates to:
  /// **'SOLICITAR'**
  String get requestButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿DETENER BÚSQUEDA?'**
  String get stopSearchTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si sales ahora, podrías perder el progreso de tu búsqueda actual.'**
  String get stopSearchDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'PISTA INICIAL'**
  String get initialClueTitle;

  /// No description provided for @metersFromTarget.
  ///
  /// In es, this message translates to:
  /// **'{meters}m del objetivo'**
  String metersFromTarget(String meters);

  ///
  ///
  /// In es, this message translates to:
  /// **'RESTAURAR GPS REAL'**
  String get restoreRealGps;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿PROBLEMAS CON EL GPS? ESTOY AQUÍ'**
  String get gpsIssuesPrompt;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡ESTÁS EN LA ZONA!'**
  String get youAreInZone;

  ///
  ///
  /// In es, this message translates to:
  /// **'Escanea el QR del evento'**
  String get scanEventQr;

  ///
  ///
  /// In es, this message translates to:
  /// **'SALA DE ESPERA'**
  String get waitingRoom;

  ///
  ///
  /// In es, this message translates to:
  /// **'CUENTA REGRESIVA FINALIZADA'**
  String get countdownFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'PREPÁRATE'**
  String get getReady;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESPERANDO JUGADORES...'**
  String get waitingPlayers;

  ///
  ///
  /// In es, this message translates to:
  /// **'LA AVENTURA COMIENZA PRONTO'**
  String get adventureStartsSoon;

  /// No description provided for @waitingPlayersDesc.
  ///
  /// In es, this message translates to:
  /// **'Iniciamos cuando lleguen {min} jugadores\no cuando la sala esté llena.'**
  String waitingPlayersDesc(String min);

  ///
  ///
  /// In es, this message translates to:
  /// **'El contador ha terminado.\nEsperando señal del administrador para iniciar el evento...'**
  String get waitingAdminDesc;

  /// No description provided for @waitingCreator.
  ///
  /// In es, this message translates to:
  /// **'ESPERANDO AL CREADOR'**
  String get waitingCreator;

  /// No description provided for @privateAllReady.
  ///
  /// In es, this message translates to:
  /// **'¡TODO LISTO!'**
  String get privateAllReady;

  /// No description provided for @privateOwnerStartHint.
  ///
  /// In es, this message translates to:
  /// **'Pulsa INICIAR cuando quieras.'**
  String get privateOwnerStartHint;

  /// No description provided for @privateWaitingCreatorDesc.
  ///
  /// In es, this message translates to:
  /// **'El creador iniciará la competencia\nen cualquier momento.'**
  String get privateWaitingCreatorDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'El tesoro aguarda por el más valiente.\nManténte alerta.'**
  String get treasureAwaitsDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESPERANDO INICIO MANUAL'**
  String get waitingManualStart;

  ///
  ///
  /// In es, this message translates to:
  /// **'Iniciando...'**
  String get startingSoon;

  ///
  ///
  /// In es, this message translates to:
  /// **'jugadores mínimos para comenzar'**
  String get minPlayersToStartLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'El administrador debe presionar '**
  String get adminMustPressPlay;

  /// No description provided for @participantsCount.
  ///
  /// In es, this message translates to:
  /// **'Participantes: {count} / {max}'**
  String participantsCount(String count, String max);

  ///
  ///
  /// In es, this message translates to:
  /// **'Evento Cancelado'**
  String get eventCancelled;

  ///
  ///
  /// In es, this message translates to:
  /// **'La partida ha sido cancelada por un administrador.'**
  String get eventCanceledByAdminDesc;

  /// No description provided for @notEnoughPlayersDesc.
  ///
  /// In es, this message translates to:
  /// **'No se inscribieron suficientes jugadores antes de que finalizara el tiempo.\n\nSe necesitaban {min} jugadores y solo se inscribieron {count}.'**
  String notEnoughPlayersDesc(String min, String count);

  ///
  ///
  /// In es, this message translates to:
  /// **'VOLVER A SALAS'**
  String get backToRooms;

  ///
  ///
  /// In es, this message translates to:
  /// **'DÍAS'**
  String get daysLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'HRS'**
  String get hoursLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'MIN'**
  String get minutesLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'SEG'**
  String get secondsLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIEMPO RESTANTE'**
  String get timeRemaining;

  ///
  ///
  /// In es, this message translates to:
  /// **'d'**
  String get daysShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'h'**
  String get hoursShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'m'**
  String get minutesShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'s'**
  String get secondsShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Solicitud enviada! Espera la aprobación del administrador.'**
  String get requestSentMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ya tienes una solicitud pendiente para este evento.'**
  String get alreadyRequestedMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Ya eres participante de este evento! Puedes empezar a jugar.'**
  String get alreadyParticipantMsg;

  /// No description provided for @eventFullMsg.
  ///
  /// In es, this message translates to:
  /// **'¡Evento lleno! El límite es de {max} participantes. Puedes entrar como espectador.'**
  String eventFullMsg(String max);

  ///
  ///
  /// In es, this message translates to:
  /// **'ENTRAR'**
  String get enterButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has sido suspendido de esta competencia. No puedes participar.'**
  String get suspendedMsg;

  /// No description provided for @unexpectedError.
  ///
  /// In es, this message translates to:
  /// **'Error inesperado: {error}'**
  String unexpectedError(String error);

  ///
  ///
  /// In es, this message translates to:
  /// **'Estado de la solicitud'**
  String get requestStatusTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENTRAR AL JUEGO'**
  String get enterGame;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡NUEVO MENSAJE DE RADIO!'**
  String get newRadioMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sintonizando frecuencia...'**
  String get tuningFrequency;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has solicitado acceso a:'**
  String get requestedAccessTo;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTADO:'**
  String get statusLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'PARTICIPANTES:'**
  String get participantsLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'PENDIENTE'**
  String get pendingStatus;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECHAZADA'**
  String get rejectedStatus;

  ///
  ///
  /// In es, this message translates to:
  /// **'SOLICITAR UNIRME'**
  String get requestToJoin;

  ///
  ///
  /// In es, this message translates to:
  /// **'VER ESTADO'**
  String get viewStatus;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡SOLICITUD APROBADA!'**
  String get requestApproved;

  ///
  ///
  /// In es, this message translates to:
  /// **'Entrando al evento...'**
  String get enteringEvent;

  /// No description provided for @welcomePlayer.
  ///
  /// In es, this message translates to:
  /// **'¡Bienvenido {name}!'**
  String welcomePlayer(String name);

  ///
  ///
  /// In es, this message translates to:
  /// **'LA COMPETENCIA INICIA EN:'**
  String get competitionStartsIn;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡COMPETENCIA EN CURSO!'**
  String get competitionInProgress;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Corre a buscar las pistasí!'**
  String get runForClues;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Te gustaría participar?'**
  String get wouldYouLikeToParticipate;

  ///
  ///
  /// In es, this message translates to:
  /// **'Envía tu solicitud para que el administrador la revise.'**
  String get sendRequestToAdmin;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENVIAR SOLICITUD'**
  String get sendRequestButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'VER ESTADO DE SOLICITUD'**
  String get viewRequestStatus;

  ///
  ///
  /// In es, this message translates to:
  /// **'⛔ Este jugador ya terminó la carrera.'**
  String get playerAlreadyFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo lanzar el poder'**
  String get couldNotLaunchPower;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Carrera terminada! No puedes usar poderes.'**
  String get raceFinishedNoPowers;

  ///
  ///
  /// In es, this message translates to:
  /// **'El objetivo ya terminó la carrera.'**
  String get targetFinishedRace;

  ///
  ///
  /// In es, this message translates to:
  /// **'Anterior'**
  String get previousButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'CANCELAR'**
  String get cancelButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'No tienes tréboles suficientes. Recarga en la tienda.'**
  String get notEnoughCloves;

  ///
  ///
  /// In es, this message translates to:
  /// **'Código QR no válido'**
  String get invalidQrCode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error al inicializar el juego.'**
  String get gameInitError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Email verificado correctamente. ¡Bienvenido!'**
  String get emailVerifiedMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'Aún no has verificado tu email.'**
  String get emailNotVerifiedMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'Búsqueda por Ubicación'**
  String get locationSearch;

  ///
  ///
  /// In es, this message translates to:
  /// **'Esta pista requiere presencia física.'**
  String get physicalPresenceRequired;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Pista completada correctamente!'**
  String get clueCompletedMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡MODO TURBO ACTIVADO! 🍊💨'**
  String get turboModeActivated;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡ALARMA! No es Primo. -1 Vida'**
  String get notPrimeAlarm;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡ERROR DE CÁLCULO! -1 Vida'**
  String get calculationError;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡INCORRECTO! -1 Vida'**
  String get incorrectAlarm;

  ///
  ///
  /// In es, this message translates to:
  /// **'No quedan banderas 🚩'**
  String get noFlagsLeft;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡ERROR! -1 Vida'**
  String get errorMinusLife;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Fallaste! Sigue buscando.'**
  String get failedKeepSearching;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡VELOCIDAD AUMENTADA!'**
  String get speedIncreased;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡CRASH! -1 Vida. Tiempo reiniciado.'**
  String get crashMinusLife;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODOS'**
  String get modesTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Cómo deseas jugar hoy?'**
  String get howToPlayToday;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO PRESENCIAL'**
  String get presencialMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Aventura real con GPS y códigos QR.'**
  String get presencialDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Juega desde cualquier lugar.'**
  String get onlineDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'VERIFICACIÓN REQUERIDA'**
  String get verificationRequiredTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Debes verificar tu correo electrónico antes de acceder a las diferentes secciones.\n\nRevisa tu bandeja de entrada o dirígete a tu perfil para actualizar o reenviar el enlace de verificación.'**
  String get verificationRequiredDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Practica y sube de nivel.'**
  String get trainingDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error: La pista no tiene coordenadas definidas.'**
  String get noCoordsError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error: Pista no encontrada.'**
  String get clueNotFoundError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los servicios de ubicación están desactivados.'**
  String get locationDisabled;

  ///
  ///
  /// In es, this message translates to:
  /// **'Permiso de ubicación denegado.'**
  String get locationDenied;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los permisos de ubicación están denegados permanentemente.'**
  String get locationPermanentlyDenied;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Ubicación Encontrada!'**
  String get locationFound;

  ///
  ///
  /// In es, this message translates to:
  /// **'❄️ FRÍO'**
  String get coldLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'🌡️ TIBIO'**
  String get lukewarmLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'🔥 CALIENTE'**
  String get hotLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'🎯 ¡MUY CERCA!'**
  String get veryNearLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'metros'**
  String get metersLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Acércate a la ubicación indicada para desbloquear.'**
  String get approachLocationHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR QR'**
  String get scanQrTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Busca el código QR de la pista'**
  String get findClueQrHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Apunta la cámara al código QR'**
  String get pointCameraQrHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'El escaneo es automático'**
  String get automaticScanHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Procesando...'**
  String get processingLabel;

  /// No description provided for @minigameLoadError.
  ///
  /// In es, this message translates to:
  /// **'Error: No se pudo cargar el misión. {error}'**
  String minigameLoadError(String error);

  ///
  ///
  /// In es, this message translates to:
  /// **'Cooldown activo'**
  String get cooldownActiveTitle;

  /// No description provided for @waitCooldownDesc.
  ///
  /// In es, this message translates to:
  /// **'Espera {seconds} s para volver a entrar al misión.'**
  String waitCooldownDesc(String seconds);

  ///
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get nextButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'Protocolo Asthoria'**
  String get storyTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'El Salto del Tiempo'**
  String get storySubtitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Año 2412. Te despiertas en una ciudad de neón y metal frío. No recuerdas cómo llegaste aquí, pero tu armadura de caballero desentona con las pantallas holográficas que te rodean.\n\nUn anciano que se hace llamar \"El Arquitecto\" te contacta por un visor: un experimento de alquimia prohibida te lanzó al futuro.\n\nPara volver a tu hogar en el Reino de Asthoria, debes localizar 9 Fallas Temporales (códigos QR) y extraer su energía a través de simulaciones de datos.'**
  String get storyDescription;

  ///
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get skipButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMENZAR'**
  String get startButton;

  ///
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

  ///
  ///
  /// In es, this message translates to:
  /// **'HISTORIAL'**
  String get historyTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Exitoso'**
  String get filterSuccessful;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get filterPending;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cancelado'**
  String get filterCancelled;

  ///
  ///
  /// In es, this message translates to:
  /// **'Expirado'**
  String get filterExpired;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pago completado. Actualizando...'**
  String get paymentCompleted;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los pagos no están disponibles en esta plataforma.'**
  String get stripeNotAvailable;

  ///
  ///
  /// In es, this message translates to:
  /// **'Retomando pago...'**
  String get resumingPayment;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error desconocido'**
  String get unknownError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Respuesta inválida del servidor'**
  String get invalidServerResponse;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la URL de pago'**
  String get couldNotOpenPaymentUrl;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo recuperar los datos de pago. Intenta crear una nueva compra.'**
  String get couldNotRecoverPaymentData;

  ///
  ///
  /// In es, this message translates to:
  /// **'Para completar este pago en web, por favor crea una nueva compra.'**
  String get completePaymentWebWarning;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pago completado exitosamente. Actualizando...'**
  String get paymentCompletedSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Pago verificado! Actualizando saldo...'**
  String get paymentVerified;

  ///
  ///
  /// In es, this message translates to:
  /// **'Expira'**
  String get expiresShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'No tienes movimientos aún.'**
  String get noMovementsYet;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay transacciones'**
  String get noTransactionsFilter;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cancelando retiro y devolviendo saldo...'**
  String get cancellingWithdrawal;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cancelando orden...'**
  String get cancellingOrder;

  /// No description provided for @errorLoadingHistory.
  ///
  /// In es, this message translates to:
  /// **'Error cargando historial: {error}'**
  String errorLoadingHistory(String error);

  ///
  ///
  /// In es, this message translates to:
  /// **'Completar Pago'**
  String get completePayment;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ver Factura'**
  String get viewInvoice;

  ///
  ///
  /// In es, this message translates to:
  /// **'Abrir pasarela de pago'**
  String get openPaymentGateway;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ya completé mi pago'**
  String get iAlreadyCompletedPayment;

  ///
  ///
  /// In es, this message translates to:
  /// **'Inicializando motor de pagos...'**
  String get initializingPaymentEngine;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Bienvenido!'**
  String get welcomeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Compra poderes para tu aventura'**
  String get shopWelcomeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'No tienes suficientes monedas para esta cantidad'**
  String get insufficientCoins;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Compra Exitosa!'**
  String get purchaseSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Compras Exitosasí!'**
  String get purchasesSuccess;

  /// No description provided for @obtainedItem.
  ///
  /// In es, this message translates to:
  /// **'Has obtenido {count} x {name}'**
  String obtainedItem(String count, String name);

  ///
  ///
  /// In es, this message translates to:
  /// **'Error: Debes estar en un evento para comprar.'**
  String get shopErrorEvent;

  ///
  ///
  /// In es, this message translates to:
  /// **'Algunas compras fallaron o alcanzaste un límite.'**
  String get somePurchasesFailed;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMISION POR APUESTAS A TU VICTORIA'**
  String get betVictoryCommission;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMISIÓN POR ATAQUE'**
  String get attackCommission;

  ///
  ///
  /// In es, this message translates to:
  /// **'PREMIO OBTENIDO'**
  String get prizeObtained;

  ///
  ///
  /// In es, this message translates to:
  /// **'GANANCIA DE APUESTA'**
  String get betWinnings;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMPRA DE PODER'**
  String get powerPurchase;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENTRADA A EVENTO'**
  String get eventEntry;

  ///
  ///
  /// In es, this message translates to:
  /// **'PAGO CON TRÉBOLES'**
  String get cloverPayment;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMPRA DE TRÉBOLES'**
  String get cloverPurchase;

  ///
  ///
  /// In es, this message translates to:
  /// **'RETIRO DE SALDO'**
  String get balanceWithdrawal;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECARGA DE SALDO'**
  String get balanceRecharge;

  ///
  ///
  /// In es, this message translates to:
  /// **'TRANSACCIÓN'**
  String get genericTransaction;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pago Seguro'**
  String get securePayment;

  ///
  ///
  /// In es, this message translates to:
  /// **'La pasarela de pagos se abre en una pestaña nueva por seguridad del navegador.'**
  String get webviewWebNotice;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir automáticamente la pasarela. Usa el botón para reintentar.'**
  String get webviewLaunchErrorManual;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la pasarela en una nueva pestaña. Usa el botón para reintentar.'**
  String get webviewLaunchErrorTabs;

  ///
  ///
  /// In es, this message translates to:
  /// **'Productos Disponibles'**
  String get availableProducts;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay productos disponibles por el momento.'**
  String get noProductsAvailable;

  ///
  ///
  /// In es, this message translates to:
  /// **'Saldo insuficiente al procesar el pago.'**
  String get insufficientBalanceToProcess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error procesando el pago.'**
  String get errorProcessingPayment;

  ///
  ///
  /// In es, this message translates to:
  /// **'Apostar'**
  String get bet;

  ///
  ///
  /// In es, this message translates to:
  /// **'Mis Apuestas'**
  String get myBets;

  ///
  ///
  /// In es, this message translates to:
  /// **'Bypass de Desarrollo'**
  String get devBypassTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Saltar la validación QR? Este bypass solo está disponible para administradores.'**
  String get devBypassDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'DEV: Saltar QR'**
  String get devSkipQR;

  ///
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get confirm;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cancelar Orden'**
  String get cancelOrderTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'SÍ, CANCELAR'**
  String get yesCancelLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡UPS! ALGO FALLÓ'**
  String get upsSomethingFailed;

  ///
  ///
  /// In es, this message translates to:
  /// **'ANOMALÍA DETECTADA'**
  String get anomalyDetected;

  ///
  ///
  /// In es, this message translates to:
  /// **'Usuario no identificado'**
  String get userNotIdentified;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error actualizando'**
  String get errorUpdating;

  ///
  ///
  /// In es, this message translates to:
  /// **'OTRA DEFENSA EN USO'**
  String get defenseInUse;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tienda Global'**
  String get globalStoreName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Catálogo de poderes disponibles para el evento online.'**
  String get globalStoreDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Mall'**
  String get mall;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ir al Mall'**
  String get goToMall;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sin gamePlayerId'**
  String get noGamePlayerIdTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Aún no entras al evento activo'**
  String get noGamePlayerIdMessage;

  /// No description provided for @errorSendingBlur.
  ///
  /// In es, this message translates to:
  /// **'Error enviando Pantalla Borrosa: {error}'**
  String errorSendingBlur(String error);

  ///
  ///
  /// In es, this message translates to:
  /// **'Sin Víctimas'**
  String get noVictimsTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay otros jugadores disponibles para sabotear.'**
  String get noVictimsMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'SELECCIONA TU VÍCTIMA'**
  String get selectYourVictim;

  ///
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

  ///
  ///
  /// In es, this message translates to:
  /// **'⚠️ No puedes usar poderes porque ya terminaste la carrera.'**
  String get cannotUsePowerFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'⚠️ El objetivo ya terminó la carrera.'**
  String get targetFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error: No se pudo usar el objeto (¿Sin munición o error de conexión?)'**
  String get errorUsingItem;

  ///
  ///
  /// In es, this message translates to:
  /// **'Visita La Tiendita para comprar poderes'**
  String get visitStoreToBuy;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡ATAQUE ENVIADO!'**
  String get attackSent;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡USADO!'**
  String get usedLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡LANZADO!'**
  String get launchedLabel;

  /// No description provided for @targetLabel.
  ///
  /// In es, this message translates to:
  /// **'Objetivo: {name}'**
  String targetLabel(Object name);

  ///
  ///
  /// In es, this message translates to:
  /// **'Operación cancelada o pendiente.'**
  String get operationCancelled;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error: No hay usuario autenticado.'**
  String get notAuthenticated;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR QR'**
  String get scanQR;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear la cuenta de Stripe'**
  String get errorCreatingStripeAccount;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo generar el enlace de registro'**
  String get errorGeneratingOnboardingLink;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el navegador'**
  String get errorOpeningBrowser;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error al cancelar'**
  String get errorCancelling;

  ///
  ///
  /// In es, this message translates to:
  /// **'Método no disponible por el momento'**
  String get paymentMethodNotAvailable;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay planes de retiro disponibles'**
  String get noWithdrawalPlans;

  ///
  ///
  /// In es, this message translates to:
  /// **'El sistema de cambio está en mantenimiento temporal.'**
  String get exchangeMaintenanceTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los retiros no están disponibles en este momento.'**
  String get exchangeMaintenanceDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Confirmar Retiro'**
  String get confirmWithdrawal;

  ///
  ///
  /// In es, this message translates to:
  /// **'En Mantenimiento'**
  String get inMaintenance;

  ///
  ///
  /// In es, this message translates to:
  /// **'Retiro en proceso. Se confirmara pronto.'**
  String get withdrawalInProcess;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Retiro procesado exitosamente!'**
  String get withdrawalSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cuenta de Stripe Verificada'**
  String get stripeVerified;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMPLETAR REGISTRO STRIPE'**
  String get completeStripeRegistration;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECIBIR PAGOS POR STRIPE'**
  String get receiveStripePayments;

  ///
  ///
  /// In es, this message translates to:
  /// **'Faltan datos para habilitar tus cobros automáticamente.'**
  String get missingStripeData;

  ///
  ///
  /// In es, this message translates to:
  /// **'Vincula tu cuenta para retirar tus premios de forma instantánea.'**
  String get linkStripeAccount;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONTINUAR'**
  String get continueLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'VINCULAR AHORA'**
  String get linkNow;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta está vinculada. El dinero se enviará automáticamente a tu balance de Stripe.'**
  String get automatedStripeNote;

  ///
  ///
  /// In es, this message translates to:
  /// **'⛔ Ubicación Falsa'**
  String get fakeGpsTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error al inscribirse. Intenta de nuevo.'**
  String get errorJoiningEvent;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡EVENTO LLENO!'**
  String get eventFullTitle;

  /// No description provided for @eventFullDesc.
  ///
  /// In es, this message translates to:
  /// **'El cupo de jugadores activos ({val}) ha sido alcanzado.'**
  String eventFullDesc(Object val);

  ///
  ///
  /// In es, this message translates to:
  /// **'No te preocupes, aún puedes vivir la experiencia desde el modo espectador.'**
  String get spectatorAlternative;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO ESPECTADOR'**
  String get spectatorModeCaps;

  ///
  ///
  /// In es, this message translates to:
  /// **'VOLVER AL INICIO'**
  String get backToHomeCaps;

  ///
  ///
  /// In es, this message translates to:
  /// **'🚫 SUSPENDIDO - OBSERVAR'**
  String get suspendedObserve;

  ///
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get allModality;

  ///
  ///
  /// In es, this message translates to:
  /// **'Presencial'**
  String get presencialModality;

  ///
  ///
  /// In es, this message translates to:
  /// **'Online'**
  String get onlineModality;

  ///
  ///
  /// In es, this message translates to:
  /// **'Modalidades'**
  String get modes;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tienda'**
  String get store;

  ///
  ///
  /// In es, this message translates to:
  /// **'Salir de la App'**
  String get exitApp;

  ///
  ///
  /// In es, this message translates to:
  /// **'PRÓXIMAMENTE'**
  String get comingSoonCaps;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error al usar el poder'**
  String get errorUsingPower;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡FELICIDADES!'**
  String get congratulations;

  ///
  ///
  /// In es, this message translates to:
  /// **'Resultados'**
  String get results;

  /// No description provided for @youHaveWon.
  ///
  /// In es, this message translates to:
  /// **'Has ganado {amount}'**
  String youHaveWon(String amount);

  ///
  ///
  /// In es, this message translates to:
  /// **'No obtuviste premios en este evento.'**
  String get noPrizesWon;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIENDA DE PODERES'**
  String get powerShop;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay poderes disponibles'**
  String get noPowersAvailable;

  ///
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

  ///
  ///
  /// In es, this message translates to:
  /// **'Los tréboles son moneda premium'**
  String get cloversPremiumWarning;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tréboles insuficientes. Recarga en la tienda.'**
  String get insufficientCloversStore;

  ///
  ///
  /// In es, this message translates to:
  /// **'La transacción no pudo completarse'**
  String get transactionFailed;

  ///
  ///
  /// In es, this message translates to:
  /// **'Congelar'**
  String get powerFreeze;

  ///
  ///
  /// In es, this message translates to:
  /// **'Escudo'**
  String get powerShield;

  ///
  ///
  /// In es, this message translates to:
  /// **'Invisible'**
  String get powerInvisibility;

  ///
  ///
  /// In es, this message translates to:
  /// **'Robar Vida'**
  String get powerLifeSteal;

  ///
  ///
  /// In es, this message translates to:
  /// **'Difuminar'**
  String get powerBlurScreen;

  ///
  ///
  /// In es, this message translates to:
  /// **'Retornar'**
  String get powerReturn;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pantalla Negra'**
  String get powerBlackScreen;

  ///
  ///
  /// In es, this message translates to:
  /// **'Vida Extra'**
  String get powerExtraLife;

  /// No description provided for @powerBlackScreenDesc.
  ///
  /// In es, this message translates to:
  /// **'Ciega al rival por 25s'**
  String get powerBlackScreenDesc;

  /// No description provided for @powerBlurScreenDesc.
  ///
  /// In es, this message translates to:
  /// **'Aplica un efecto borroso sobre la pantalla de todos los rivales.'**
  String get powerBlurScreenDesc;

  /// No description provided for @powerExtraLifeDesc.
  ///
  /// In es, this message translates to:
  /// **'Recupera una vida perdida'**
  String get powerExtraLifeDesc;

  /// No description provided for @powerReturnDesc.
  ///
  /// In es, this message translates to:
  /// **'Devuelve el ataque al origen'**
  String get powerReturnDesc;

  /// No description provided for @powerFreezeDesc.
  ///
  /// In es, this message translates to:
  /// **'Congela al rival por 30s'**
  String get powerFreezeDesc;

  /// No description provided for @powerShieldDesc.
  ///
  /// In es, this message translates to:
  /// **'Bloquea sabotajes por 120s'**
  String get powerShieldDesc;

  /// No description provided for @powerLifeStealDesc.
  ///
  /// In es, this message translates to:
  /// **'Roba una vida a un rival'**
  String get powerLifeStealDesc;

  /// No description provided for @powerInvisibilityDesc.
  ///
  /// In es, this message translates to:
  /// **'Te vuelve invisible por 45s'**
  String get powerInvisibilityDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Entrenamiento Completado'**
  String get trainingCompleted;

  /// No description provided for @quickShopTitle.
  ///
  /// In es, this message translates to:
  /// **'TIENDA RÁPIDA'**
  String get quickShopTitle;

  /// No description provided for @cloverCollectedMsg.
  ///
  /// In es, this message translates to:
  /// **'Has recolectado el trébol {current} de {total}.'**
  String cloverCollectedMsg(Object current, Object total);

  ///
  ///
  /// In es, this message translates to:
  /// **'PRÓXIMA UBICACIÓN'**
  String get nextLocation;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has dominado el entrenamiento de este minijuego.'**
  String get masteredMinigameTraining;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Siguiente misión desbloqueada en el mapa!'**
  String get nextMissionUnlocked;

  ///
  ///
  /// In es, this message translates to:
  /// **'VOLVER AL MAPA'**
  String get backToMap;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error'**
  String get errorLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIENDA RÁPIDA'**
  String get quickShop;

  ///
  ///
  /// In es, this message translates to:
  /// **'Jugador'**
  String get player;

  /// No description provided for @itemPurchasedMsg.
  ///
  /// In es, this message translates to:
  /// **'{icon} {name} comprado'**
  String itemPurchasedMsg(String icon, String name);

  ///
  ///
  /// In es, this message translates to:
  /// **'MÁX'**
  String get max;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has completado todas las misiones.'**
  String get allMissionsCompleted;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡YA!'**
  String get go;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡A JUGAR!'**
  String get letsPlay;

  ///
  ///
  /// In es, this message translates to:
  /// **'Revisa tu conexión a internet, la aventura no puede comenzar sin conexión.'**
  String get errorNetwork;

  ///
  ///
  /// In es, this message translates to:
  /// **'Este correo ya está registrado. Intenta iniciar sesión.'**
  String get errorEmailRegistered;

  ///
  ///
  /// In es, this message translates to:
  /// **'Credenciales incorrectas. Verifica tu email y contraseña.'**
  String get errorInvalidCredentials;

  ///
  ///
  /// In es, this message translates to:
  /// **'No existe una cuenta con este correo electrónico.'**
  String get errorUserNotFound;

  ///
  ///
  /// In es, this message translates to:
  /// **'La contraseña es muy corta.'**
  String get errorPasswordTooShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'La nueva contraseña debe ser diferente a la anterior.'**
  String get errorPasswordSameAsOld;

  ///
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

  ///
  ///
  /// In es, this message translates to:
  /// **'VER MÁS'**
  String get stripeViewMore;

  ///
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

  ///
  ///
  /// In es, this message translates to:
  /// **'Verifica tu saldo o contacta a tu banco.'**
  String get stripeSuggestion;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENTENDIDO'**
  String get stripeUnderstood;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error de Procesamiento'**
  String get stripeProcessError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error inesperado durante el pago.'**
  String get stripeUnexpectedError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Misión desbloqueada'**
  String get missionUnlocked;

  /// No description provided for @mineDetonated.
  ///
  /// In es, this message translates to:
  /// **'¡Mina detonada! Escudos restantes: {count}'**
  String mineDetonated(String count);

  ///
  ///
  /// In es, this message translates to:
  /// **'¡ERROR! -1 Vida'**
  String get genericErrorMinusLife;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡INCORRECTO! -1 Vida'**
  String get incorrectMinusLife;

  ///
  ///
  /// In es, this message translates to:
  /// **'El objetivo ya terminó la carrera.'**
  String get targetAlreadyFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'No quedan banderas 🚩'**
  String get noMoreFlags;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Tiempo agotado!'**
  String get timeUp;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡BOOM! Te quedaste sin escudos.'**
  String get boomNoShields;

  ///
  ///
  /// In es, this message translates to:
  /// **'Te has quedado sin vidas globales.'**
  String get outOfGlobalLives;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡EXPLOSIÓN!'**
  String get explosionTitle;

  /// No description provided for @lostALifeMsg.
  ///
  /// In es, this message translates to:
  /// **'{reason}\nHas perdido 1 vida.'**
  String lostALifeMsg(String reason);

  ///
  ///
  /// In es, this message translates to:
  /// **'¡VIDAS OBTENIDAS!'**
  String get livesObtained;

  ///
  ///
  /// In es, this message translates to:
  /// **'Puedes continuar jugando.'**
  String get canContinuePlaying;

  ///
  ///
  /// In es, this message translates to:
  /// **'Toca para abrir. Mantén para marcar 🚩'**
  String get tapToOpenLongPressToFlag;

  ///
  ///
  /// In es, this message translates to:
  /// **'TOCA SOLO LOS NÚMEROS PRIMOS'**
  String get tapOnlyPrimeNumbers;

  /// No description provided for @figuresLabel.
  ///
  /// In es, this message translates to:
  /// **'Cifras: {count} / {total}'**
  String figuresLabel(String count, String total);

  ///
  ///
  /// In es, this message translates to:
  /// **'Se acabó el tiempo.'**
  String get outOfTime;

  ///
  ///
  /// In es, this message translates to:
  /// **'Activaste una alarma (No primo).'**
  String get alarmNotPrime;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has perdido 1 vida.'**
  String get lostLifeReason;

  ///
  ///
  /// In es, this message translates to:
  /// **'🏁 CARRERA EN VIVO'**
  String get liveRace;

  ///
  ///
  /// In es, this message translates to:
  /// **'RENDIRSE'**
  String get surrender;

  ///
  ///
  /// In es, this message translates to:
  /// **'👆 Toca un avatar para usar poderes'**
  String get tapAvatarHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'META'**
  String get finishLine;

  ///
  ///
  /// In es, this message translates to:
  /// **'START'**
  String get startLine;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ejecutando poder...'**
  String get executingPower;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo lanzar el poder'**
  String get powerLaunchError;

  ///
  ///
  /// In es, this message translates to:
  /// **'TÚ'**
  String get youLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ti mismo'**
  String get yourself;

  ///
  ///
  /// In es, this message translates to:
  /// **'Rival'**
  String get rival;

  ///
  ///
  /// In es, this message translates to:
  /// **'⛔ Ya terminaste la carrera. No puedes usar poderes en la sala de espera.'**
  String get waitingRoomNoPowers;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Chocaste con la pared!'**
  String get hitWall;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Te mordiste la cola!'**
  String get hitSelf;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Chocaste con una roca!'**
  String get hitRock;

  /// No description provided for @crashAttemptsLeft.
  ///
  /// In es, this message translates to:
  /// **'¡Choque! Intentos restantes: {count}. Reiniciando...'**
  String crashAttemptsLeft(String count);

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Agotaste tus intentos!'**
  String get outOfAttempts;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡FALLASTE!'**
  String get failedTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'CUÁNTO ES'**
  String get howMuchIs;

  ///
  ///
  /// In es, this message translates to:
  /// **'DE'**
  String get ofLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'ELIGE EL RESULTADO'**
  String get chooseResult;

  ///
  ///
  /// In es, this message translates to:
  /// **'PROGRESO'**
  String get progressHeader;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIEMPO'**
  String get timeHeader;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cálculo erróneo. Sin vidas.'**
  String get wrongCalculationNoLives;

  /// No description provided for @versionLabel.
  ///
  /// In es, this message translates to:
  /// **'Versión {number}'**
  String versionLabel(String number);

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Qué hay de nuevo?'**
  String get updatesTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Detección de nuevas anomalías corregidas y optimizaciones de red completadas:'**
  String get anomaliesDetected;

  ///
  ///
  /// In es, this message translates to:
  /// **'Mejoras de rendimiento y corrección de errores generales.'**
  String get performanceImprovements;

  ///
  ///
  /// In es, this message translates to:
  /// **'TRÉBOL OBTENIDO'**
  String get cloverObtained;

  /// No description provided for @goldenClover.
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado {number}'**
  String goldenClover(String number);

  ///
  ///
  /// In es, this message translates to:
  /// **'SALTAR'**
  String get skipLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMA ACTUALIZADO'**
  String get systemUpdated;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECIBIDO Y ENTENDIDO'**
  String get receivedAndUnderstood;

  ///
  ///
  /// In es, this message translates to:
  /// **'RESPUESTA INCORRECTA'**
  String get incorrectAnswer;

  ///
  ///
  /// In es, this message translates to:
  /// **'ADIVINA LA PELÍCULA'**
  String get guessTheMovie;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Fallaste! Sigue buscando.'**
  String get failTryAgain;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Evita las bombasí!'**
  String get avoidBombs;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡EMPATE!'**
  String get drawTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Nadie gana esta ronda.\n¡Inténtalo de nuevo!'**
  String get drawMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ubicación Falsa Detectada'**
  String get fakeGpsDetected;

  ///
  ///
  /// In es, this message translates to:
  /// **'VERIFICAR CÓDIGO'**
  String get verifyCode;

  /// No description provided for @giftReceived.
  ///
  /// In es, this message translates to:
  /// **'¡{name} te ha regalado un {power}!'**
  String giftReceived(String name, String power);

  ///
  ///
  /// In es, this message translates to:
  /// **'Sesión no válida.'**
  String get invalidSession;

  ///
  ///
  /// In es, this message translates to:
  /// **'Estás suspendido de esta competencia. Solo puedes observar.'**
  String get suspendedMessage;

  /// No description provided for @entryFeeMessage.
  ///
  /// In es, this message translates to:
  /// **'Este evento requiere una inscripción de {fee} tréboles'**
  String entryFeeMessage(String fee);

  ///
  ///
  /// In es, this message translates to:
  /// **'SERVIR CÓCTEL'**
  String get serveCocktail;

  ///
  ///
  /// In es, this message translates to:
  /// **'ERROR CRÍTICO'**
  String get criticalError;

  ///
  ///
  /// In es, this message translates to:
  /// **'FALLO DE SINCRONÍA'**
  String get syncFailure;

  ///
  ///
  /// In es, this message translates to:
  /// **'CAPTURA EL NÚMERO'**
  String get captureTheNumber;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Evita las bombasí!'**
  String get avoidTheBombs;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cargando desafío...'**
  String get loadingChallenge;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿CUÁL ES LA CAPITAL DE ESTA BANDERA?'**
  String get whatIsTheCapital;

  ///
  ///
  /// In es, this message translates to:
  /// **'Escudo Activo: Bloqueará el próximo ataque'**
  String get activeShieldMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'Debes iniciar sesión para observar.'**
  String get mustLoginToSpectate;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Dron estrellado!'**
  String get droneCrash;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Cuál resultado es MAYOR?'**
  String get whichResultIsGreater;

  ///
  ///
  /// In es, this message translates to:
  /// **'Elección incorrecta. Sin vidas.'**
  String get wrongChoiceNoLives;

  ///
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiar de modo de juego o salir de la aplicación.'**
  String get changeModeOrExit;

  ///
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 1'**
  String get storyTitle1;

  ///
  ///
  /// In es, this message translates to:
  /// **'El Despertar'**
  String get storySubtitle1;

  ///
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 2'**
  String get storyTitle2;

  ///
  ///
  /// In es, this message translates to:
  /// **'El Código de Acceso'**
  String get storySubtitle2;

  ///
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 3'**
  String get storyTitle3;

  ///
  ///
  /// In es, this message translates to:
  /// **'Archivos Históricos'**
  String get storySubtitle3;

  ///
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 4'**
  String get storyTitle4;

  ///
  ///
  /// In es, this message translates to:
  /// **'La Señal Oculta'**
  String get storySubtitle4;

  ///
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 5'**
  String get storyTitle5;

  ///
  ///
  /// In es, this message translates to:
  /// **'Laberinto Urbano'**
  String get storySubtitle5;

  ///
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 6'**
  String get storyTitle6;

  ///
  ///
  /// In es, this message translates to:
  /// **'Realidad Codificada'**
  String get storySubtitle6;

  ///
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 7'**
  String get storyTitle7;

  ///
  ///
  /// In es, this message translates to:
  /// **'El Nexo'**
  String get storySubtitle7;

  ///
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 8'**
  String get storyTitle8;

  ///
  ///
  /// In es, this message translates to:
  /// **'Paradoja Final'**
  String get storySubtitle8;

  ///
  ///
  /// In es, this message translates to:
  /// **'Trébol Dorado 9'**
  String get storyTitle9;

  ///
  ///
  /// In es, this message translates to:
  /// **'Soberanía Global'**
  String get storySubtitle9;

  ///
  ///
  /// In es, this message translates to:
  /// **'El mapa de tu reino está corrupto en la base de datos del futuro. Deberás reconstruirlo pieza por pieza para calibrar tu brújula temporal.'**
  String get storyDesc1;

  ///
  ///
  /// In es, this message translates to:
  /// **'La terminal de seguridad no reconoce tu lenguaje antiguo. Deberás descifrar las palabras clave antes de que el sistema te bloquee permanentemente.'**
  String get storyDesc2;

  ///
  ///
  /// In es, this message translates to:
  /// **'Para confirmar tu procedencia, el ordenador central te pondrá a prueba sobre los símbolos de los reinos que dejaron de existir hace siglos.'**
  String get storyDesc3;

  ///
  ///
  /// In es, this message translates to:
  /// **'El camino hacia la zona de carga está plagado de peligros ocultos. Deberás avanzar con extrema precaución para no activar las defensas automáticas.'**
  String get storyDesc4;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los circuitos de la ciudad están al límite. Deberás navegar por el flujo de información sin tocar las paredes de datos o el sistema colapsará.'**
  String get storyDesc5;

  ///
  ///
  /// In es, this message translates to:
  /// **'Una imagen de tu castillo está fragmentada por el tiempo. Deberás restaurarla completamente para anclar tu mente al pasado.'**
  String get storyDesc6;

  ///
  ///
  /// In es, this message translates to:
  /// **'El futuro está intentando engañarte con una copia falsa de tu realidad. Deberás encontrar las anomalías en la matriz para romper el encantamiento.'**
  String get storyDesc7;

  ///
  ///
  /// In es, this message translates to:
  /// **'Un último ajuste de sistemas antes de la gran apertura del portal. Cada segundo cuenta.'**
  String get storyDesc8;

  ///
  ///
  /// In es, this message translates to:
  /// **'La realidad se está desmoronando mientras el portal se abre. Deberás estabilizar la brecha cuántica con precisión perfecta para permitir tu regreso a Asthoria.'**
  String get storyDesc9;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTABLECER CONEXIÓN'**
  String get establishConnection;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMAS CALIBRANDO...'**
  String get calibratingSystems;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Error de cálculo! -1 vida'**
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

  ///
  ///
  /// In es, this message translates to:
  /// **'Módulo en desarrollo'**
  String get moduleUnderDevelopment;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay productos configurados aún.'**
  String get noProductsConfigured;

  ///
  ///
  /// In es, this message translates to:
  /// **'Eliminar Producto'**
  String get deleteProduct;

  /// No description provided for @deleteProductConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas eliminar \'{name}\'?'**
  String deleteProductConfirm(String name);

  ///
  ///
  /// In es, this message translates to:
  /// **'GUARDAR'**
  String get saveLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancelLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'APROBAR'**
  String get approveLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECHAZAR'**
  String get rejectLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'MARCAR ENVIADO'**
  String get markAsSent;

  ///
  ///
  /// In es, this message translates to:
  /// **'MARCAR ENTREGADO'**
  String get markAsDelivered;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿DE QUÉ PAÍS ES ESTA BANDERA?'**
  String get whatCountryIsThisFlag;

  ///
  ///
  /// In es, this message translates to:
  /// **'El evento no tiene ubicación definida.'**
  String get eventLocationNotDefined;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay solicitudes en este estado.'**
  String get noRedemptionsInStatus;

  ///
  ///
  /// In es, this message translates to:
  /// **'Bronce'**
  String get bronzeLevel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Plata'**
  String get silverLevel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Oro'**
  String get goldLevel;

  ///
  ///
  /// In es, this message translates to:
  /// **'GUARDAR SPONSOR'**
  String get saveSponsor;

  ///
  ///
  /// In es, this message translates to:
  /// **'Solicitudes de Canje'**
  String get redemptionRequests;

  ///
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

  ///
  ///
  /// In es, this message translates to:
  /// **'¡TU ATAQUE FUE BLOQUEADO!'**
  String get attackWasBlocked;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Salir del Evento?'**
  String get exitEventTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Perdiste conexión durante el misión!\nHas perdido una vida.'**
  String get connectionLostDuringMinigame;

  ///
  ///
  /// In es, this message translates to:
  /// **'🛡️💔 ¡ESCUDO ROTO!'**
  String get shieldBrokenToast;

  ///
  ///
  /// In es, this message translates to:
  /// **'🛡️ ¡ATAQUE BLOQUEADO!'**
  String get attackBlockedToast;

  ///
  ///
  /// In es, this message translates to:
  /// **'⛔ ¡TU ATAQUE FUE BLOQUEADO!'**
  String get attackBlockedByEnemyToast;

  ///
  ///
  /// In es, this message translates to:
  /// **'El objetivo tenía un escudo activo'**
  String get targetHadShield;

  /// No description provided for @youHaveLivesNow.
  ///
  /// In es, this message translates to:
  /// **'Ahora tienes {count} vidas.\nPuedes continuar jugando.'**
  String youHaveLivesNow(int count);

  ///
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes vidas.\nNecesitas comprar más vidas para continuar.'**
  String get stillNoLives;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡SIN VIDAS!'**
  String get noLivesTitleLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si sales ahora, podrías perder tu progreso o tu posición en el ranking.'**
  String get exitEventMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Perdiste conexión a internet.\nPor favor, reconéctate e inicia sesión.'**
  String get connectionLostGeneral;

  ///
  ///
  /// In es, this message translates to:
  /// **'SEÑAL BAJA'**
  String get lowSignalLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECONECTANDO...'**
  String get reconnectingLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECONEXIÓN FALLIDA'**
  String get reconnectionFailedLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Serás desconectado si no se recupera la conexión'**
  String get willBeDisconnected;

  ///
  ///
  /// In es, this message translates to:
  /// **'SALIR'**
  String get exitLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Gestión de Mercancía'**
  String get merchandiseManagementTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Gestión de imágenes y recursos de marca'**
  String get merchandiseManagementSubtitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Nuevo Producto'**
  String get newProduct;

  ///
  ///
  /// In es, this message translates to:
  /// **'Editar Producto'**
  String get editProduct;

  ///
  ///
  /// In es, this message translates to:
  /// **'ELIMINAR'**
  String get deleteLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get nameLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Subtítulo (Opcional)'**
  String get subtitleLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get categoryLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Precio (PTS)'**
  String get priceLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'URL Imagen'**
  String get imageUrlLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get descriptionLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Stock Disponible'**
  String get stockLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sponsor guardado correctamente'**
  String get sponsorSavedSuccessfully;

  ///
  ///
  /// In es, this message translates to:
  /// **'Formatos Recomendados'**
  String get recommendedFormats;

  ///
  ///
  /// In es, this message translates to:
  /// **'Banner: 1200x400px'**
  String get bannerGuideline;

  ///
  ///
  /// In es, this message translates to:
  /// **'Logo: 512x512px'**
  String get logoGuideline;

  ///
  ///
  /// In es, this message translates to:
  /// **'Recurso Minijuego: PNG transparente'**
  String get minigameAssetGuideline;

  ///
  ///
  /// In es, this message translates to:
  /// **'Información Básica'**
  String get basicInformation;

  ///
  ///
  /// In es, this message translates to:
  /// **'Imágenes y Recursos'**
  String get imagesAndAssets;

  ///
  ///
  /// In es, this message translates to:
  /// **'Nombre de Marca'**
  String get brandNameLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Activo (visible en juego)'**
  String get activeVisibleInGame;

  ///
  ///
  /// In es, this message translates to:
  /// **'Inactivo'**
  String get inactiveLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Eliminar Patrocinador'**
  String get deleteSponsor;

  ///
  ///
  /// In es, this message translates to:
  /// **'Patrocinador eliminado correctamente'**
  String get sponsorDeletedSuccessfully;

  ///
  ///
  /// In es, this message translates to:
  /// **'Nuevo Patrocinador'**
  String get newSponsor;

  ///
  ///
  /// In es, this message translates to:
  /// **'Gestionar Patrocinadores'**
  String get manageSponsors;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay patrocinadores registrados'**
  String get noSponsorsRegistered;

  ///
  ///
  /// In es, this message translates to:
  /// **'ACTIVO'**
  String get activeLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Auditoría'**
  String get auditTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error cargando logs'**
  String get errorLoadingLogs;

  ///
  ///
  /// In es, this message translates to:
  /// **'Acción'**
  String get actionLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Todas/os'**
  String get allLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Admin'**
  String get adminLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cualquier Fecha'**
  String get anyDateLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se encontraron registros'**
  String get noLogsFound;

  ///
  ///
  /// In es, this message translates to:
  /// **'✅ Inscripción aprobada'**
  String get registrationApproved;

  ///
  ///
  /// In es, this message translates to:
  /// **'🚫 Inscripción rechazada'**
  String get registrationRejected;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Te estrellaste! Sin vidas.'**
  String get droneCrashNoLives;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has perdido'**
  String get youLost;

  ///
  ///
  /// In es, this message translates to:
  /// **'SOBREVIVE'**
  String get surviveLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIEMPO'**
  String get timerLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'META'**
  String get goalLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'DESAFÍO VERDADERO O FALSO'**
  String get trueFalseChallenge;

  ///
  ///
  /// In es, this message translates to:
  /// **'SOBRE:'**
  String get aboutLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'LA REALIDAD:'**
  String get realityLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se acabó el tiempo.'**
  String get timeOut;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Correcto! Es verdad.'**
  String get statementTrue;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Correcto! Es falso.'**
  String get statementFalse;

  ///
  ///
  /// In es, this message translates to:
  /// **'Esa respuesta fue incorrecta.'**
  String get incorrectAnswerMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'REINTENTAR'**
  String get tryAgainTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Eliminar Pista'**
  String get deleteClueTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que quieres eliminar esta pista? Esta acción no se puede deshacer.'**
  String get deleteClueConfirm;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pista eliminada'**
  String get clueDeleted;

  ///
  ///
  /// In es, this message translates to:
  /// **'El título es requerido'**
  String get titleRequired;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pista actualizada'**
  String get clueUpdated;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pista agregada'**
  String get clueAdded;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONFIGURACIÓN'**
  String get configTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tipo de Misión'**
  String get minigameType;

  ///
  ///
  /// In es, this message translates to:
  /// **'Título de la Pista'**
  String get clueTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Instrucción para el Jugador'**
  String get playerInstruction;

  ///
  ///
  /// In es, this message translates to:
  /// **'Respuesta Secreta'**
  String get secretAnswer;

  ///
  ///
  /// In es, this message translates to:
  /// **'Recompensa XP'**
  String get xpReward;

  ///
  ///
  /// In es, this message translates to:
  /// **'UBICACIÓN (OPCIONAL)'**
  String get locationOptional;

  ///
  ///
  /// In es, this message translates to:
  /// **'Referencia Visual (ej: Planta)'**
  String get visualReference;

  ///
  ///
  /// In es, this message translates to:
  /// **'EVENTO'**
  String get eventLocation;

  ///
  ///
  /// In es, this message translates to:
  /// **'MI GPS'**
  String get myGps;

  ///
  ///
  /// In es, this message translates to:
  /// **'CREAR PISTA'**
  String get createClue;

  ///
  ///
  /// In es, this message translates to:
  /// **'Editar Pista / Misión'**
  String get editClue;

  ///
  ///
  /// In es, this message translates to:
  /// **'Nueva Pista'**
  String get newClue;

  ///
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

  ///
  ///
  /// In es, this message translates to:
  /// **'ORDENA LOS EVENTOS'**
  String get orderEventsTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona dos tarjetas para intercambiar su posición.\nEl más antiguo debe ir arriba.'**
  String get orderEventsInstructions;

  ///
  ///
  /// In es, this message translates to:
  /// **'VERIFICAR ORDEN'**
  String get checkOrderButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'El orden correcto era:'**
  String get correctOrderWas;

  ///
  ///
  /// In es, this message translates to:
  /// **'Orden Incorrecto'**
  String get wrongOrder;

  ///
  ///
  /// In es, this message translates to:
  /// **'AHORCADO'**
  String get hangmanTitle;

  /// No description provided for @hintLabel.
  ///
  /// In es, this message translates to:
  /// **'Pista: {hint}'**
  String hintLabel(String hint);

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Te han ahorcado!'**
  String get youWereHanged;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMA BLOQUEADO'**
  String get systemBlockedTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Te has quedado sin vidas. No puedes continuar en este misión.'**
  String get outOfLivesMessage;

  /// No description provided for @failedWithLivesLost.
  ///
  /// In es, this message translates to:
  /// **'{reason}\nHas perdido 1 vida.'**
  String failedWithLivesLost(String reason);

  ///
  ///
  /// In es, this message translates to:
  /// **'ORDENA EL ROMPECABEZAS'**
  String get slidingPuzzleTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Te has rendido.'**
  String get gaveUpReason;

  ///
  ///
  /// In es, this message translates to:
  /// **'META'**
  String get goalLabelShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE'**
  String get nextLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Desliza para mover • Toca para rotar'**
  String get tetrisControlsInstructions;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTADO:'**
  String get stateLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡ATENTO AL NÚMERO!'**
  String get watchTheNumber;

  ///
  ///
  /// In es, this message translates to:
  /// **'INGRESA EL NÚMERO'**
  String get enterTheNumber;

  ///
  ///
  /// In es, this message translates to:
  /// **'PREPARANDO...'**
  String get preparingLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'CAPTURA VELOZ'**
  String get fastCaptureLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'CÓDIGO INCORRECTO'**
  String get wrongCodeLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se agotaron los intentos.'**
  String get attemptsExhaustedReason;

  ///
  ///
  /// In es, this message translates to:
  /// **'Abandono.'**
  String get surrenderReason;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡Explotó una bomba! 💥'**
  String get bombExplodedReason;

  ///
  ///
  /// In es, this message translates to:
  /// **'Perdiste'**
  String get lostReason;

  ///
  ///
  /// In es, this message translates to:
  /// **'VERDADERO'**
  String get trueLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'FALSO'**
  String get falseLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'¿REINICIAR NIVEL?'**
  String get restartLevelTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Reiniciar el nivel te costará 1 VIDA.\n¿Deseas continuar?'**
  String get restartLevelCostMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'REINICIAR'**
  String get restartLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMA REINICIADO'**
  String get systemRestartedTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se ha descontado -1 ❤️ de tu cuenta'**
  String get lifeDeductedMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Desliza el dedo para rellenar todo el camino'**
  String get blockFillInstructions;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESPERANDO...'**
  String get waitingLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'MEMORIZA...'**
  String get memorizeLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'OBSERVA'**
  String get observeLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'TU TURNO'**
  String get yourTurnLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡BIEN!'**
  String get goodJobLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Secuencia Incorrecta.'**
  String get wrongSequenceReason;

  ///
  ///
  /// In es, this message translates to:
  /// **'NIVEL'**
  String get levelLabelShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIC TAC TOE'**
  String get ticTacToeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡La vieja te ha ganado!'**
  String get aiWinReason;

  ///
  ///
  /// In es, this message translates to:
  /// **'La capital de esta bandera:'**
  String get capitalOfThisFlag;

  ///
  ///
  /// In es, this message translates to:
  /// **'es:'**
  String get isLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'IGUALA EL CÓCTEL'**
  String get matchCocktailTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Mezcla los ingredientes para igualar el color objetivo.'**
  String get mixIngredientsHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO'**
  String get targetLabelShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'TU MEZCLA'**
  String get yourMixLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'ERROR DE COLOR'**
  String get colorErrorTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'La película para'**
  String get theMovieFor;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO ANOMALÍA'**
  String get anomalyMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENCUENTRA EL ICONO DIFERENTE'**
  String get findDifferentIcon;

  ///
  ///
  /// In es, this message translates to:
  /// **'Demasiados errores'**
  String get tooManyErrors;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMA: OPERADOR FALTANTE'**
  String get systemMissingOperator;

  ///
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
  /// **'Progreso: {val}%'**
  String progressLabel(Object val);

  ///
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO'**
  String get objectiveLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Operador incorrecto. Sin vidas.'**
  String get wrongOperatorNoLives;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sin vidas para continuar el cálculo'**
  String get calculationErrorNoLives;

  ///
  ///
  /// In es, this message translates to:
  /// **'El juego ha terminado.'**
  String get gameOverReason;

  ///
  ///
  /// In es, this message translates to:
  /// **'EL TRILE: SIGUE EL COLOR'**
  String get bagShuffleTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'MEMORIZA LA POSICIÓN'**
  String get memorizePosition;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡AQUÍ VAN!'**
  String get hereTheyGo;

  ///
  ///
  /// In es, this message translates to:
  /// **'TOCA LA BOLSA CORRECTA'**
  String get tapCorrectBag;

  ///
  ///
  /// In es, this message translates to:
  /// **'BUSCA: '**
  String get lookFor;

  ///
  ///
  /// In es, this message translates to:
  /// **'MEZCLANDO...'**
  String get shuffling;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selección incorrecta'**
  String get incorrectSelection;

  ///
  ///
  /// In es, this message translates to:
  /// **'ROJO'**
  String get redColor;

  ///
  ///
  /// In es, this message translates to:
  /// **'VERDE'**
  String get greenColor;

  ///
  ///
  /// In es, this message translates to:
  /// **'AZUL'**
  String get blueColor;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMA BLOQUEADO'**
  String get systemLocked;

  ///
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO PERDIDO'**
  String get targetLost;

  ///
  ///
  /// In es, this message translates to:
  /// **'Abandono.'**
  String get abandonReason;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡PODER ACTIVADO!'**
  String get powerActivatedLabel;

  /// No description provided for @appliedToLabel.
  ///
  /// In es, this message translates to:
  /// **'Aplicado a: {name}'**
  String appliedToLabel(String name);

  ///
  ///
  /// In es, this message translates to:
  /// **'EN VIVO'**
  String get liveLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'FIN DEL JUEGO'**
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

  ///
  ///
  /// In es, this message translates to:
  /// **'Entrar a Tienda'**
  String get enterStore;

  ///
  ///
  /// In es, this message translates to:
  /// **'Escanea para entrar al evento'**
  String get scanToEnterHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'DEV: Entrar sin QR'**
  String get devBypassQr;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR QR'**
  String get scanQrButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'CÓDIGO INCORRECTO'**
  String get incorrectQrCodeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'El código QR escaneado no pertenece a esta tienda. Intenta de nuevo.'**
  String get incorrectQrDetail;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENTENDIDO'**
  String get understoodButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tienda Online'**
  String get onlineStoreTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tiendas Aliadas'**
  String get alliedStoresTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Directorio de Tiendas'**
  String get storeDirectoryTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Busca sabotajes y vidas en las tiendas aliadas.'**
  String get searchSabotagesHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cargando...'**
  String get loadingStores;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay tiendas disponibles'**
  String get noStoresAvailableTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Aún no se han registrado tiendas para este evento'**
  String get noStoresAvailableDetail;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIENDA'**
  String get merchandiseStoreTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'CATEGORÍAS'**
  String get merchandiseCategories;

  ///
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get merchandiseAllCategory;

  ///
  ///
  /// In es, this message translates to:
  /// **'PREMIUM STORE'**
  String get premiumStoreTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Canjea tus Tréboles'**
  String get redeemCloversHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay productos en esta categoría.'**
  String get noProductsInCategory;

  ///
  ///
  /// In es, this message translates to:
  /// **'AGOTADO'**
  String get outOfStock;

  ///
  ///
  /// In es, this message translates to:
  /// **'DISPONIBLE'**
  String get availableLabelStatus;

  /// No description provided for @missingCloversCount.
  ///
  /// In es, this message translates to:
  /// **'FALTAN {count}'**
  String missingCloversCount(int count);

  ///
  ///
  /// In es, this message translates to:
  /// **'CANJEAR'**
  String get redeemButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'BLOQUEADO'**
  String get lockedButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'Confirmar Canje'**
  String get confirmRedemptionTitle;

  /// No description provided for @confirmRedemptionDetail.
  ///
  /// In es, this message translates to:
  /// **'¿Deseas canjear \'{item}\'?'**
  String confirmRedemptionDetail(String item);

  ///
  ///
  /// In es, this message translates to:
  /// **'Costo:'**
  String get costLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'SÍ, CANJEAR'**
  String get yesRedeemButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'⏳ Solicitud enviada. Un administrador revisará tu canje pronto.'**
  String get redemptionSentMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'El Sol es una estrella.'**
  String get tf_q1;

  ///
  ///
  /// In es, this message translates to:
  /// **'La Gran Muralla China es visible desde la Luna.'**
  String get tf_q2;

  ///
  ///
  /// In es, this message translates to:
  /// **'Es un mito; no se ve a simple vista.'**
  String get tf_q2_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'El agua hierve a 90°C a nivel del mar.'**
  String get tf_q3;

  ///
  ///
  /// In es, this message translates to:
  /// **'Hierve a 100°C.'**
  String get tf_q3_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los delfines son mamíferos.'**
  String get tf_q4;

  ///
  ///
  /// In es, this message translates to:
  /// **'El cuerpo humano adulto tiene 206 huesos.'**
  String get tf_q5;

  ///
  ///
  /// In es, this message translates to:
  /// **'El sonido viaja más rápido que la luz.'**
  String get tf_q6;

  ///
  ///
  /// In es, this message translates to:
  /// **'La luz es 1 millón de veces más rápida.'**
  String get tf_q6_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los pingüinos pueden volar.'**
  String get tf_q7;

  ///
  ///
  /// In es, this message translates to:
  /// **'Son aves nadadoras, no voladoras.'**
  String get tf_q7_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'El elemento químico del oro es Au.'**
  String get tf_q8;

  ///
  ///
  /// In es, this message translates to:
  /// **'Júpiter es el planeta más grande del Sistema Solar.'**
  String get tf_q9;

  ///
  ///
  /// In es, this message translates to:
  /// **'Las nubes están hechas de algodón.'**
  String get tf_q10;

  ///
  ///
  /// In es, this message translates to:
  /// **'Están hechas de vapor y gotas de agua.'**
  String get tf_q10_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'El diamante es el material natural más duro.'**
  String get tf_q11;

  ///
  ///
  /// In es, this message translates to:
  /// **'La ballena azul es el animal más grande del mundo.'**
  String get tf_q12;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los gatos siempre caen de pie.'**
  String get tf_q13;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tienen gran equilibrio, pero no siempre.'**
  String get tf_q13_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'La atmósfera tiene más oxígeno que nitrógeno.'**
  String get tf_q14;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tiene un 78% de nitrógeno.'**
  String get tf_q14_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'Venus es el planeta más caliente del Sistema Solar.'**
  String get tf_q15;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona el Método de Pago'**
  String get selectPaymentMethod;

  /// No description provided for @creditDebitCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta de Crédito / Débito'**
  String get creditDebitCard;

  /// No description provided for @internationalTransfer.
  ///
  /// In es, this message translates to:
  /// **'Transferencia internacional'**
  String get internationalTransfer;

  ///
  ///
  /// In es, this message translates to:
  /// **'Visa, Mastercard, Amex — pago en USD'**
  String get cardDescription;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay métodos de pago disponibles por ahora'**
  String get noPaymentMethods;

  ///
  ///
  /// In es, this message translates to:
  /// **'AGOTADO'**
  String get soldOut;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMPRAR'**
  String get buyButton;

  /// No description provided for @adminControlPanelAccess.
  ///
  /// In es, this message translates to:
  /// **'Acceso al panel de control'**
  String get adminControlPanelAccess;

  /// No description provided for @adminEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Email Administrativo'**
  String get adminEmailLabel;

  /// No description provided for @adminPleaseEnterEmail.
  ///
  /// In es, this message translates to:
  /// **'Por favor ingresa tu email'**
  String get adminPleaseEnterEmail;

  /// No description provided for @adminEnterPanelButton.
  ///
  /// In es, this message translates to:
  /// **'INGRESAR AL PANEL'**
  String get adminEnterPanelButton;

  /// No description provided for @adminEnterAsPlayer.
  ///
  /// In es, this message translates to:
  /// **'Entrar como Jugador'**
  String get adminEnterAsPlayer;

  /// No description provided for @closeLabel.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get closeLabel;

  /// No description provided for @reloadLabel.
  ///
  /// In es, this message translates to:
  /// **'Recargar'**
  String get reloadLabel;

  /// No description provided for @retryLabel.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retryLabel;

  /// No description provided for @editLabel.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get editLabel;

  /// No description provided for @adminByLabel.
  ///
  /// In es, this message translates to:
  /// **'Realizado por'**
  String get adminByLabel;

  /// No description provided for @adminSystemLabel.
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get adminSystemLabel;

  /// No description provided for @adminTableLabel.
  ///
  /// In es, this message translates to:
  /// **'Tabla'**
  String get adminTableLabel;

  /// No description provided for @adminPriceLabel.
  ///
  /// In es, this message translates to:
  /// **'Precio (USD)'**
  String get adminPriceLabel;

  /// No description provided for @adminCloversQuantityLabel.
  ///
  /// In es, this message translates to:
  /// **'Cantidad de Tréboles'**
  String get adminCloversQuantityLabel;

  /// No description provided for @adminActivePlan.
  ///
  /// In es, this message translates to:
  /// **'Plan Activo'**
  String get adminActivePlan;

  /// No description provided for @adminVisibleToUsers.
  ///
  /// In es, this message translates to:
  /// **'Visible para los usuarios'**
  String get adminVisibleToUsers;

  /// No description provided for @adminHiddenFromUsers.
  ///
  /// In es, this message translates to:
  /// **'Oculto para los usuarios'**
  String get adminHiddenFromUsers;

  /// No description provided for @adminInvalidPrice.
  ///
  /// In es, this message translates to:
  /// **'Precio inválido'**
  String get adminInvalidPrice;

  /// No description provided for @adminInvalidQuantity.
  ///
  /// In es, this message translates to:
  /// **'Cantidad inválida'**
  String get adminInvalidQuantity;

  /// No description provided for @adminPlansManagementTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestión de Planes de Tréboles'**
  String get adminPlansManagementTitle;

  /// No description provided for @adminCloverPlansTitle.
  ///
  /// In es, this message translates to:
  /// **'Planes Disponibles'**
  String get adminCloverPlansTitle;

  /// No description provided for @adminInactiveStatus.
  ///
  /// In es, this message translates to:
  /// **'INACTIVO'**
  String get adminInactiveStatus;

  /// No description provided for @adminSavePinFirst.
  ///
  /// In es, this message translates to:
  /// **'Debes guardar el PIN antes de comenzar el evento'**
  String get adminSavePinFirst;

  /// No description provided for @adminAccessQrTitle.
  ///
  /// In es, this message translates to:
  /// **'QR de Acceso'**
  String get adminAccessQrTitle;

  /// No description provided for @adminAccessQrHint.
  ///
  /// In es, this message translates to:
  /// **'Escanea para entrar'**
  String get adminAccessQrHint;

  /// No description provided for @adminManageCompetitionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestionar Competencias'**
  String get adminManageCompetitionsTitle;

  /// No description provided for @adminStatusInProgress.
  ///
  /// In es, this message translates to:
  /// **'En Progreso'**
  String get adminStatusInProgress;

  /// No description provided for @adminStatusUpcoming.
  ///
  /// In es, this message translates to:
  /// **'Próximos'**
  String get adminStatusUpcoming;

  /// No description provided for @adminStatusFinished.
  ///
  /// In es, this message translates to:
  /// **'Finalizados'**
  String get adminStatusFinished;

  /// No description provided for @adminFilterEventType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de Evento'**
  String get adminFilterEventType;

  /// No description provided for @adminFilterAll.
  ///
  /// In es, this message translates to:
  /// **'Todos los tipos'**
  String get adminFilterAll;

  /// No description provided for @adminFilterOnline.
  ///
  /// In es, this message translates to:
  /// **'Online'**
  String get adminFilterOnline;

  /// No description provided for @adminFilterOnSite.
  ///
  /// In es, this message translates to:
  /// **'Presencial'**
  String get adminFilterOnSite;

  /// No description provided for @adminSearchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar por título...'**
  String get adminSearchHint;

  /// No description provided for @adminNoCompetitionsFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron competencias'**
  String get adminNoCompetitionsFound;

  /// No description provided for @adminNoLocation.
  ///
  /// In es, this message translates to:
  /// **'Ubicación no especificada'**
  String get adminNoLocation;

  /// No description provided for @adminViewDetailsAndRequests.
  ///
  /// In es, this message translates to:
  /// **'VER DETALLES Y SOLICITUDES'**
  String get adminViewDetailsAndRequests;

  /// No description provided for @adminLogoutConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Cerrar Sesión'**
  String get adminLogoutConfirmTitle;

  /// No description provided for @adminLogoutConfirmDesc.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas salir del panel de administración?'**
  String get adminLogoutConfirmDesc;

  /// No description provided for @adminRoleAdmin.
  ///
  /// In es, this message translates to:
  /// **'ADMINISTRADOR'**
  String get adminRoleAdmin;

  /// No description provided for @adminRoleStaff.
  ///
  /// In es, this message translates to:
  /// **'STAFF'**
  String get adminRoleStaff;

  /// No description provided for @adminPlayerModeTooltip.
  ///
  /// In es, this message translates to:
  /// **'Ir a Modo Jugador'**
  String get adminPlayerModeTooltip;

  /// No description provided for @adminLogoutTooltip.
  ///
  /// In es, this message translates to:
  /// **'Cerrar Sesión'**
  String get adminLogoutTooltip;

  /// No description provided for @adminStatActiveUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios Activos'**
  String get adminStatActiveUsers;

  /// No description provided for @adminStatCreatedEvents.
  ///
  /// In es, this message translates to:
  /// **'Eventos Creados'**
  String get adminStatCreatedEvents;

  /// No description provided for @adminStatTreasury.
  ///
  /// In es, this message translates to:
  /// **'Tesorería'**
  String get adminStatTreasury;

  /// No description provided for @adminStatTreasuryDesc.
  ///
  /// In es, this message translates to:
  /// **'Fondos acumulados en la plataforma.'**
  String get adminStatTreasuryDesc;

  /// No description provided for @adminStatGrossIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingresos Brutos'**
  String get adminStatGrossIncome;

  /// No description provided for @adminStatGrossIncomeDesc.
  ///
  /// In es, this message translates to:
  /// **'Total recaudado por la plataforma.'**
  String get adminStatGrossIncomeDesc;

  /// No description provided for @adminStatPendingRequests.
  ///
  /// In es, this message translates to:
  /// **'Solicitudes Pendientes'**
  String get adminStatPendingRequests;

  /// No description provided for @adminMinigameMemoryTitle.
  ///
  /// In es, this message translates to:
  /// **'Secuencia de Memoria'**
  String get adminMinigameMemoryTitle;

  /// No description provided for @adminMinigameMemorySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Desafío de repetición de patrones'**
  String get adminMinigameMemorySubtitle;

  /// No description provided for @adminMinigameCocktailTitle.
  ///
  /// In es, this message translates to:
  /// **'Mezclador de Cócteles'**
  String get adminMinigameCocktailTitle;

  /// No description provided for @adminMinigameCocktailSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Juego de mezcla de colores'**
  String get adminMinigameCocktailSubtitle;

  /// No description provided for @adminMinigamesTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestión de Minijuegos'**
  String get adminMinigamesTitle;

  /// No description provided for @adminMinigamesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Configura los parámetros de los juegos incluidos en las competencias.'**
  String get adminMinigamesSubtitle;

  /// No description provided for @adminCreateEventTitle.
  ///
  /// In es, this message translates to:
  /// **'Crear Evento'**
  String get adminCreateEventTitle;

  /// No description provided for @adminCreateEventSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Configura los detalles de tu nueva competencia.'**
  String get adminCreateEventSubtitle;

  /// No description provided for @adminEventModality.
  ///
  /// In es, this message translates to:
  /// **'Modalidad del Evento'**
  String get adminEventModality;

  /// No description provided for @adminEventOnSite.
  ///
  /// In es, this message translates to:
  /// **'Presencial'**
  String get adminEventOnSite;

  /// No description provided for @adminEventOnline.
  ///
  /// In es, this message translates to:
  /// **'Online'**
  String get adminEventOnline;

  /// No description provided for @adminBasicInfo.
  ///
  /// In es, this message translates to:
  /// **'Información Básica'**
  String get adminBasicInfo;

  /// No description provided for @adminEventTitleLabel.
  ///
  /// In es, this message translates to:
  /// **'Título del Evento'**
  String get adminEventTitleLabel;

  /// No description provided for @adminEventTitleHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Gran Carrera Asthoria'**
  String get adminEventTitleHint;

  /// No description provided for @adminDescriptionLabel.
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get adminDescriptionLabel;

  /// No description provided for @adminDescriptionHint.
  ///
  /// In es, this message translates to:
  /// **'Explica de qué trata el evento...'**
  String get adminDescriptionHint;

  /// No description provided for @adminSponsorsLabel.
  ///
  /// In es, this message translates to:
  /// **'Patrocinadores'**
  String get adminSponsorsLabel;

  /// No description provided for @adminSponsorsSubtitleEnabled.
  ///
  /// In es, this message translates to:
  /// **'Patrocinadores habilitados'**
  String get adminSponsorsSubtitleEnabled;

  /// No description provided for @adminSponsorsSubtitleDisabled.
  ///
  /// In es, this message translates to:
  /// **'Sin patrocinadores'**
  String get adminSponsorsSubtitleDisabled;

  /// No description provided for @adminSelectiveSponsorsLabel.
  ///
  /// In es, this message translates to:
  /// **'Selección Manual de Sponsors'**
  String get adminSelectiveSponsorsLabel;

  /// No description provided for @adminSelectiveSponsorsSubtitleEnabled.
  ///
  /// In es, this message translates to:
  /// **'Sponsors seleccionados manualmente'**
  String get adminSelectiveSponsorsSubtitleEnabled;

  /// No description provided for @adminSelectiveSponsorsSubtitleDisabled.
  ///
  /// In es, this message translates to:
  /// **'Se usarán todos los sponsors activos'**
  String get adminSelectiveSponsorsSubtitleDisabled;

  /// No description provided for @adminNoActiveSponsors.
  ///
  /// In es, this message translates to:
  /// **'No hay patrocinadores activos'**
  String get adminNoActiveSponsors;

  /// No description provided for @adminDateTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha y Hora de Inicio'**
  String get adminDateTimeLabel;

  /// No description provided for @adminImageSelected.
  ///
  /// In es, this message translates to:
  /// **'Imagen seleccionada'**
  String get adminImageSelected;

  /// No description provided for @adminSelectCoverImage.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar imagen de portada'**
  String get adminSelectCoverImage;

  /// No description provided for @adminGameConfig.
  ///
  /// In es, this message translates to:
  /// **'Configuración del Juego'**
  String get adminGameConfig;

  /// No description provided for @adminMaxParticipants.
  ///
  /// In es, this message translates to:
  /// **'Máximo de Participantes'**
  String get adminMaxParticipants;

  /// No description provided for @adminRequiredField.
  ///
  /// In es, this message translates to:
  /// **'Campo requerido'**
  String get adminRequiredField;

  /// No description provided for @adminInvalidVal.
  ///
  /// In es, this message translates to:
  /// **'Valor inválido'**
  String get adminInvalidVal;

  /// No description provided for @adminBetPrice.
  ///
  /// In es, this message translates to:
  /// **'Precio de Apuesta'**
  String get adminBetPrice;

  /// No description provided for @adminEntryFee.
  ///
  /// In es, this message translates to:
  /// **'Precio de Entrada'**
  String get adminEntryFee;

  /// No description provided for @adminFreeEntry.
  ///
  /// In es, this message translates to:
  /// **'Deja vacío para GRATIS'**
  String get adminFreeEntry;

  /// No description provided for @adminCreateEventSuccess.
  ///
  /// In es, this message translates to:
  /// **'Evento creado con éxito'**
  String get adminCreateEventSuccess;

  /// No description provided for @adminClueType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de Pista'**
  String get adminClueType;

  /// No description provided for @adminMinigameType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de Minijuego'**
  String get adminMinigameType;

  /// No description provided for @adminEventTitle.
  ///
  /// In es, this message translates to:
  /// **'Título del Evento'**
  String get adminEventTitle;

  /// No description provided for @adminSummaryTab.
  ///
  /// In es, this message translates to:
  /// **'Resumen'**
  String get adminSummaryTab;

  /// No description provided for @adminSettingsTab.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get adminSettingsTab;

  /// No description provided for @adminLocationsTab.
  ///
  /// In es, this message translates to:
  /// **'Ubicaciones'**
  String get adminLocationsTab;

  /// No description provided for @adminBasicInfoTab.
  ///
  /// In es, this message translates to:
  /// **'Info Básica'**
  String get adminBasicInfoTab;

  /// No description provided for @adminWinnersCount.
  ///
  /// In es, this message translates to:
  /// **'Cantidad de Ganadores'**
  String get adminWinnersCount;

  /// No description provided for @adminPlanUpdated.
  ///
  /// In es, this message translates to:
  /// **'Plan {name} actualizado'**
  String adminPlanUpdated(String name);

  /// No description provided for @adminEditCloverPlan.
  ///
  /// In es, this message translates to:
  /// **'Editar Plan: {name}'**
  String adminEditCloverPlan(String name);

  /// No description provided for @adminCloversLabelCount.
  ///
  /// In es, this message translates to:
  /// **'{count} Clovers'**
  String adminCloversLabelCount(int count);

  /// No description provided for @adminPlanLabel.
  ///
  /// In es, this message translates to:
  /// **'Plan: {type}'**
  String adminPlanLabel(String type);

  /// No description provided for @adminMinVal.
  ///
  /// In es, this message translates to:
  /// **'Mínimo: {n}'**
  String adminMinVal(int n);

  /// No description provided for @adminMaxVal.
  ///
  /// In es, this message translates to:
  /// **'Máximo: {n}'**
  String adminMaxVal(int n);

  /// No description provided for @adminCreateEventError.
  ///
  /// In es, this message translates to:
  /// **'Error al crear evento: {msg}'**
  String adminCreateEventError(String msg);

  /// No description provided for @adminClueStep.
  ///
  /// In es, this message translates to:
  /// **'{type} {current} de {total}'**
  String adminClueStep(String type, int current, int total);

  /// No description provided for @adminPrizeLabel.
  ///
  /// In es, this message translates to:
  /// **'Premio #{number}'**
  String adminPrizeLabel(int number);

  /// No description provided for @adminPrizesConfig.
  ///
  /// In es, this message translates to:
  /// **'Configuración de Premios'**
  String get adminPrizesConfig;

  /// No description provided for @adminAccessPin.
  ///
  /// In es, this message translates to:
  /// **'PIN de Acceso'**
  String get adminAccessPin;

  /// No description provided for @adminGenerateQR.
  ///
  /// In es, this message translates to:
  /// **'Generar QR'**
  String get adminGenerateQR;

  /// No description provided for @adminInitialClue.
  ///
  /// In es, this message translates to:
  /// **'Pista Inicial'**
  String get adminInitialClue;

  /// No description provided for @adminMinigameGenerator.
  ///
  /// In es, this message translates to:
  /// **'Generador de Minijuegos'**
  String get adminMinigameGenerator;

  /// No description provided for @adminClueGenerator.
  ///
  /// In es, this message translates to:
  /// **'Generador de Pistas'**
  String get adminClueGenerator;

  /// No description provided for @adminGenerate.
  ///
  /// In es, this message translates to:
  /// **'GENERAR'**
  String get adminGenerate;

  /// No description provided for @adminChallengeType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de Desafío'**
  String get adminChallengeType;

  /// No description provided for @adminClueTitle.
  ///
  /// In es, this message translates to:
  /// **'Título de la Pista'**
  String get adminClueTitle;

  /// No description provided for @adminHangmanClue.
  ///
  /// In es, this message translates to:
  /// **'Pista de Ahorcado'**
  String get adminHangmanClue;

  /// No description provided for @adminClueInstruction.
  ///
  /// In es, this message translates to:
  /// **'Instrucción de la Pista'**
  String get adminClueInstruction;

  /// No description provided for @adminXpReward.
  ///
  /// In es, this message translates to:
  /// **'Recompensa XP'**
  String get adminXpReward;

  /// No description provided for @adminGeolocation.
  ///
  /// In es, this message translates to:
  /// **'Geolocalización'**
  String get adminGeolocation;

  /// No description provided for @adminLocationHintLabel.
  ///
  /// In es, this message translates to:
  /// **'Referencia de Ubicación'**
  String get adminLocationHintLabel;

  /// No description provided for @adminLatitude.
  ///
  /// In es, this message translates to:
  /// **'Latitud'**
  String get adminLatitude;

  /// No description provided for @adminLongitude.
  ///
  /// In es, this message translates to:
  /// **'Longitud'**
  String get adminLongitude;

  /// No description provided for @adminUseEventLocation.
  ///
  /// In es, this message translates to:
  /// **'Usar Ubicación del Evento'**
  String get adminUseEventLocation;

  /// No description provided for @adminMyLocation.
  ///
  /// In es, this message translates to:
  /// **'Mi Ubicación'**
  String get adminMyLocation;

  /// No description provided for @adminAlliedStores.
  ///
  /// In es, this message translates to:
  /// **'Tiendas Aliadas'**
  String get adminAlliedStores;

  /// No description provided for @adminNoStoresAdded.
  ///
  /// In es, this message translates to:
  /// **'No hay tiendas añadidas'**
  String get adminNoStoresAdded;

  /// No description provided for @adminViewStoreQR.
  ///
  /// In es, this message translates to:
  /// **'Ver QR de Tienda'**
  String get adminViewStoreQR;

  /// No description provided for @adminAddStore.
  ///
  /// In es, this message translates to:
  /// **'Añadir Tienda'**
  String get adminAddStore;

  /// No description provided for @adminPlayerStorePrices.
  ///
  /// In es, this message translates to:
  /// **'Precios de Tienda Jugador'**
  String get adminPlayerStorePrices;

  /// No description provided for @adminPlayerStoreSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Configura los costos de los poderes para los jugadores'**
  String get adminPlayerStoreSubtitle;

  /// No description provided for @adminSpectatorPrices.
  ///
  /// In es, this message translates to:
  /// **'Precios de Espectador'**
  String get adminSpectatorPrices;

  /// No description provided for @adminSpectatorPricesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Configura los costos para los espectadores'**
  String get adminSpectatorPricesSubtitle;

  /// No description provided for @adminPublishButton.
  ///
  /// In es, this message translates to:
  /// **'PUBLICAR COMPETENCIA'**
  String get adminPublishButton;

  /// No description provided for @adminSystemTitle.
  ///
  /// In es, this message translates to:
  /// **'SISTEMA DE ADMINISTRACIÓN'**
  String get adminSystemTitle;

  /// No description provided for @adminSystemSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Panel de control y gestión global'**
  String get adminSystemSubtitle;

  /// No description provided for @adminWelcomeTitle.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido al Panel de Control'**
  String get adminWelcomeTitle;

  /// No description provided for @adminWelcomeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Gestiona eventos, usuarios y la economía de la plataforma'**
  String get adminWelcomeSubtitle;

  /// No description provided for @adminDashboard.
  ///
  /// In es, this message translates to:
  /// **'Dashboard'**
  String get adminDashboard;

  /// No description provided for @adminCompetitions.
  ///
  /// In es, this message translates to:
  /// **'Competencias'**
  String get adminCompetitions;

  /// No description provided for @adminOnlineMode.
  ///
  /// In es, this message translates to:
  /// **'Modo Online'**
  String get adminOnlineMode;

  /// No description provided for @adminUsers.
  ///
  /// In es, this message translates to:
  /// **'Usuarios'**
  String get adminUsers;

  /// No description provided for @adminCloverPlans.
  ///
  /// In es, this message translates to:
  /// **'Planes de Tréboles'**
  String get adminCloverPlans;

  /// No description provided for @adminWithdrawalPlans.
  ///
  /// In es, this message translates to:
  /// **'Retiros'**
  String get adminWithdrawalPlans;

  /// No description provided for @adminGameRequests.
  ///
  /// In es, this message translates to:
  /// **'Solicitudes'**
  String get adminGameRequests;

  /// No description provided for @adminOutflow.
  ///
  /// In es, this message translates to:
  /// **'Egresos'**
  String get adminOutflow;

  /// No description provided for @adminStripeOrders.
  ///
  /// In es, this message translates to:
  /// **'Órdenes Stripe'**
  String get adminStripeOrders;

  /// No description provided for @adminMerchandise.
  ///
  /// In es, this message translates to:
  /// **'Mercancía'**
  String get adminMerchandise;

  /// No description provided for @adminMetrics.
  ///
  /// In es, this message translates to:
  /// **'Métricas'**
  String get adminMetrics;

  /// No description provided for @adminMinigames.
  ///
  /// In es, this message translates to:
  /// **'Minijuegos'**
  String get adminMinigames;

  /// No description provided for @adminSponsors.
  ///
  /// In es, this message translates to:
  /// **'Sponsors'**
  String get adminSponsors;

  /// No description provided for @adminAuditLogs.
  ///
  /// In es, this message translates to:
  /// **'Auditoría'**
  String get adminAuditLogs;

  /// No description provided for @adminSettings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get adminSettings;

  /// No description provided for @adminWinnerRecommendation.
  ///
  /// In es, this message translates to:
  /// **'Recomendado: {rec} ganadores para {max} participantes'**
  String adminWinnerRecommendation(int rec, int max);

  /// No description provided for @adminPinGenerated.
  ///
  /// In es, this message translates to:
  /// **'PIN Generado: {pin}'**
  String adminPinGenerated(String pin);

  /// No description provided for @adminMinClueWarning.
  ///
  /// In es, this message translates to:
  /// **'Se requiere al menos un {type}'**
  String adminMinClueWarning(String type);

  /// No description provided for @adminProductsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} productos'**
  String adminProductsCount(int count);

  /// No description provided for @adminDefaultPrice.
  ///
  /// In es, this message translates to:
  /// **'Precio base: {price} ☘️'**
  String adminDefaultPrice(int price);

  /// No description provided for @adminUnsupportedFormat.
  ///
  /// In es, this message translates to:
  /// **'Formato no soportado: {ext}'**
  String adminUnsupportedFormat(String ext);

  /// No description provided for @adminClueLabel.
  ///
  /// In es, this message translates to:
  /// **'Pista {index}'**
  String adminClueLabel(int index);

  /// No description provided for @adminStoreQrTitle.
  ///
  /// In es, this message translates to:
  /// **'QR de la Tienda'**
  String get adminStoreQrTitle;

  /// No description provided for @adminPdfGenerationError.
  ///
  /// In es, this message translates to:
  /// **'Error al generar PDF: {e}'**
  String adminPdfGenerationError(String e);

  /// No description provided for @adminEditBlockedNotPending.
  ///
  /// In es, this message translates to:
  /// **'No se puede editar un evento que ya no está pendiente'**
  String get adminEditBlockedNotPending;

  /// No description provided for @adminCompetitionUpdated.
  ///
  /// In es, this message translates to:
  /// **'Competencia actualizada'**
  String get adminCompetitionUpdated;

  /// No description provided for @adminAcceptAllRequestsConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Aprobar todas?'**
  String get adminAcceptAllRequestsConfirm;

  /// Confirmation message to approve all requests
  ///
  /// In es, this message translates to:
  /// **'Se aprobarán todas las solicitudes de registro pendientes.'**
  String get adminAcceptAllRequestsDesc;

  /// No description provided for @adminAcceptAllButton.
  ///
  /// In es, this message translates to:
  /// **'Aprobar Todo'**
  String get adminAcceptAllButton;

  /// No description provided for @adminRequestsApprovedCount.
  ///
  /// In es, this message translates to:
  /// **'Se aprobaron {successCount} solicitudes.{failedPart}'**
  String adminRequestsApprovedCount(int successCount, String failedPart);

  /// No description provided for @adminRequestsFailedPart.
  ///
  /// In es, this message translates to:
  /// **' Fallaron {count}.'**
  String adminRequestsFailedPart(int count);

  /// No description provided for @adminAccumulatedPot.
  ///
  /// In es, this message translates to:
  /// **'Bote acumulado: {pot}'**
  String adminAccumulatedPot(int pot);

  /// No description provided for @adminPrizeDistributionDesc.
  ///
  /// In es, this message translates to:
  /// **'Distribuir el pozo acumulado entre los ganadores.'**
  String get adminPrizeDistributionDesc;

  /// No description provided for @adminActionIrreversibleWarning.
  ///
  /// In es, this message translates to:
  /// **'Esta acción es irreversible.'**
  String get adminActionIrreversibleWarning;

  /// No description provided for @adminDistributePrizesButton.
  ///
  /// In es, this message translates to:
  /// **'Distribuir Premios'**
  String get adminDistributePrizesButton;

  /// No description provided for @adminPrizesDeliveredTitle.
  ///
  /// In es, this message translates to:
  /// **'Premios Entregados'**
  String get adminPrizesDeliveredTitle;

  /// No description provided for @adminTotalPotLabel.
  ///
  /// In es, this message translates to:
  /// **'Pozo Total: {amount}'**
  String adminTotalPotLabel(String amount);

  /// No description provided for @adminFlowAnalysis.
  ///
  /// In es, this message translates to:
  /// **'Análisis de Flujo'**
  String get adminFlowAnalysis;

  /// No description provided for @adminStartEventButton.
  ///
  /// In es, this message translates to:
  /// **'Iniciar Evento'**
  String get adminStartEventButton;

  /// No description provided for @adminStartEventNowConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Iniciar ahora?'**
  String get adminStartEventNowConfirm;

  /// No description provided for @adminStartEventDesc.
  ///
  /// In es, this message translates to:
  /// **'El evento comenzará inmediatamente para todos los participantes.'**
  String get adminStartEventDesc;

  /// No description provided for @adminStartEventSuccess.
  ///
  /// In es, this message translates to:
  /// **'Evento iniciado con éxito'**
  String get adminStartEventSuccess;

  /// No description provided for @adminResetCompetitionTitle.
  ///
  /// In es, this message translates to:
  /// **'Reiniciar Competencia'**
  String get adminResetCompetitionTitle;

  /// No description provided for @adminTabDetails.
  ///
  /// In es, this message translates to:
  /// **'Detalles'**
  String get adminTabDetails;

  /// No description provided for @adminTabParticipants.
  ///
  /// In es, this message translates to:
  /// **'Participantes'**
  String get adminTabParticipants;

  /// No description provided for @adminTabClues.
  ///
  /// In es, this message translates to:
  /// **'Pistas'**
  String get adminTabClues;

  /// No description provided for @adminTabStores.
  ///
  /// In es, this message translates to:
  /// **'Tiendas'**
  String get adminTabStores;

  /// No description provided for @adminTabFinancials.
  ///
  /// In es, this message translates to:
  /// **'Finanzas'**
  String get adminTabFinancials;

  /// No description provided for @adminResetCompetitionDesc.
  ///
  /// In es, this message translates to:
  /// **'Se borrará todo el progreso y se devolverá a estado pendiente.'**
  String get adminResetCompetitionDesc;

  /// No description provided for @adminResetSuccess.
  ///
  /// In es, this message translates to:
  /// **'Competencia reiniciada'**
  String get adminResetSuccess;

  /// No description provided for @adminResetNowButton.
  ///
  /// In es, this message translates to:
  /// **'Reiniciar Ahora'**
  String get adminResetNowButton;

  /// No description provided for @adminPricesUpdated.
  ///
  /// In es, this message translates to:
  /// **'Precios actualizados: {type}'**
  String adminPricesUpdated(String type);

  /// No description provided for @adminGlobalPrices.
  ///
  /// In es, this message translates to:
  /// **'Precios Globales'**
  String get adminGlobalPrices;

  /// No description provided for @adminStoreCreated.
  ///
  /// In es, this message translates to:
  /// **'Tienda creada'**
  String get adminStoreCreated;

  /// No description provided for @adminStoreUpdated.
  ///
  /// In es, this message translates to:
  /// **'Tienda actualizada'**
  String get adminStoreUpdated;

  /// No description provided for @adminConfirmDeleteStoreTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Tienda'**
  String get adminConfirmDeleteStoreTitle;

  /// No description provided for @adminConfirmDeleteStoreDesc.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de eliminar la tienda {name}?'**
  String adminConfirmDeleteStoreDesc(String name);

  /// No description provided for @adminStoreDeleted.
  ///
  /// In es, this message translates to:
  /// **'Tienda eliminada'**
  String get adminStoreDeleted;

  /// No description provided for @adminDeleteEventConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Evento'**
  String get adminDeleteEventConfirmTitle;

  /// No description provided for @adminDeleteEventConfirmDesc.
  ///
  /// In es, this message translates to:
  /// **'¿Seguro que desea eliminar el evento {name}?'**
  String adminDeleteEventConfirmDesc(String name);

  /// No description provided for @adminDeleteEventSuccess.
  ///
  /// In es, this message translates to:
  /// **'Evento eliminado'**
  String get adminDeleteEventSuccess;

  /// No description provided for @adminDeleteEventError.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar evento: {error}'**
  String adminDeleteEventError(String error);

  /// No description provided for @adminTimeFilterToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get adminTimeFilterToday;

  /// No description provided for @adminTimeFilterWeek.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get adminTimeFilterWeek;

  /// No description provided for @adminOnlineEventHistory.
  ///
  /// In es, this message translates to:
  /// **'Historial de Eventos Online'**
  String get adminOnlineEventHistory;

  /// No description provided for @adminEventsAtHour.
  ///
  /// In es, this message translates to:
  /// **'Real: {real} | Promedio: {avg}'**
  String adminEventsAtHour(int real, int avg);

  /// No description provided for @adminClearFilter.
  ///
  /// In es, this message translates to:
  /// **'Limpiar Filtro'**
  String get adminClearFilter;

  /// No description provided for @adminHourlyDistributionReal.
  ///
  /// In es, this message translates to:
  /// **'Distribución Real'**
  String get adminHourlyDistributionReal;

  /// No description provided for @adminHourlyDistributionAvg.
  ///
  /// In es, this message translates to:
  /// **'Promedio Diario'**
  String get adminHourlyDistributionAvg;

  /// No description provided for @adminHourlyChartTapTooltip.
  ///
  /// In es, this message translates to:
  /// **'Eventos'**
  String get adminHourlyChartTapTooltip;

  /// No description provided for @adminHourlyChartAvgTooltip.
  ///
  /// In es, this message translates to:
  /// **'Promedio'**
  String get adminHourlyChartAvgTooltip;

  /// No description provided for @adminParticipantsLabel.
  ///
  /// In es, this message translates to:
  /// **'Participantes'**
  String get adminParticipantsLabel;

  /// No description provided for @averageLabel.
  ///
  /// In es, this message translates to:
  /// **'Promedio'**
  String get averageLabel;

  /// No description provided for @adminEventMetricsTitle.
  ///
  /// In es, this message translates to:
  /// **'Métricas de Eventos'**
  String get adminEventMetricsTitle;

  /// No description provided for @adminTotalEvents.
  ///
  /// In es, this message translates to:
  /// **'Total de Eventos'**
  String get adminTotalEvents;

  /// No description provided for @adminPeakHourVzla.
  ///
  /// In es, this message translates to:
  /// **'Hora Pico (Vzla)'**
  String get adminPeakHourVzla;

  /// No description provided for @adminTimeFilterAll.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get adminTimeFilterAll;

  /// No description provided for @adminNoEventsForFilter.
  ///
  /// In es, this message translates to:
  /// **'No hay eventos para este filtro'**
  String get adminNoEventsForFilter;

  /// No description provided for @adminExchangeRateTitle.
  ///
  /// In es, this message translates to:
  /// **'Tasa de Cambio'**
  String get adminExchangeRateTitle;

  /// No description provided for @adminGatewayFeeTitle.
  ///
  /// In es, this message translates to:
  /// **'Comisión de Pasarela'**
  String get adminGatewayFeeTitle;

  /// No description provided for @adminRechargeButtonTitle.
  ///
  /// In es, this message translates to:
  /// **'Recargas de Saldo'**
  String get adminRechargeButtonTitle;

  /// No description provided for @adminMerchandiseStoreTitle.
  ///
  /// In es, this message translates to:
  /// **'Tienda de Mercancía'**
  String get adminMerchandiseStoreTitle;

  /// No description provided for @adminPaymentMethodsTitle.
  ///
  /// In es, this message translates to:
  /// **'Métodos de Pago'**
  String get adminPaymentMethodsTitle;

  /// No description provided for @adminPagoMovilTitle.
  ///
  /// In es, this message translates to:
  /// **'Datos de Pago Móvil'**
  String get adminPagoMovilTitle;

  /// No description provided for @adminVersionControlTitle.
  ///
  /// In es, this message translates to:
  /// **'Control de Versiones'**
  String get adminVersionControlTitle;

  /// No description provided for @adminPowerBasePricesTitle.
  ///
  /// In es, this message translates to:
  /// **'Precios Base de Poderes'**
  String get adminPowerBasePricesTitle;

  /// No description provided for @adminMinigameTimingTitle.
  ///
  /// In es, this message translates to:
  /// **'Tiempos de Minijuegos'**
  String get adminMinigameTimingTitle;

  /// No description provided for @adminPrivateMinigamesTitle.
  ///
  /// In es, this message translates to:
  /// **'Minijuegos de Competencias Privadas'**
  String get adminPrivateMinigamesTitle;

  /// No description provided for @adminPaymentMethodsUpdated.
  ///
  /// In es, this message translates to:
  /// **'Métodos de pago actualizados'**
  String get adminPaymentMethodsUpdated;

  /// No description provided for @adminPaymentMethodsUpdateError.
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar métodos de pago'**
  String get adminPaymentMethodsUpdateError;

  /// No description provided for @adminInvalidFormat.
  ///
  /// In es, this message translates to:
  /// **'Formato inválido'**
  String get adminInvalidFormat;

  /// No description provided for @adminVersionConfigUpdated.
  ///
  /// In es, this message translates to:
  /// **'Configuración de versión actualizada'**
  String get adminVersionConfigUpdated;

  /// No description provided for @adminVersionConfigUpdateError.
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar configuración de versión'**
  String get adminVersionConfigUpdateError;

  /// No description provided for @adminRechargeEnabled.
  ///
  /// In es, this message translates to:
  /// **'Recargas habilitadas'**
  String get adminRechargeEnabled;

  /// No description provided for @adminRechargeDisabled.
  ///
  /// In es, this message translates to:
  /// **'Recargas deshabilitadas'**
  String get adminRechargeDisabled;

  /// No description provided for @adminRechargeUpdateError.
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar recargas'**
  String get adminRechargeUpdateError;

  /// No description provided for @adminStoreEnabled.
  ///
  /// In es, this message translates to:
  /// **'Tienda habilitada'**
  String get adminStoreEnabled;

  /// No description provided for @adminStoreDisabled.
  ///
  /// In es, this message translates to:
  /// **'Tienda deshabilitada'**
  String get adminStoreDisabled;

  /// No description provided for @adminStoreUpdateError.
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar tienda'**
  String get adminStoreUpdateError;

  /// No description provided for @adminMinigameTimeInvalid.
  ///
  /// In es, this message translates to:
  /// **'Tiempos de minijuego inválidos'**
  String get adminMinigameTimeInvalid;

  /// No description provided for @adminConfigSavedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Configuración guardada'**
  String get adminConfigSavedSuccess;

  /// No description provided for @adminConfigSavedError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar configuración'**
  String get adminConfigSavedError;

  /// No description provided for @adminGlobalConfigTitle.
  ///
  /// In es, this message translates to:
  /// **'Configuración Global'**
  String get adminGlobalConfigTitle;

  /// No description provided for @adminGlobalConfigSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes del sistema y parámetros generales'**
  String get adminGlobalConfigSubtitle;

  /// No description provided for @adminExpandAll.
  ///
  /// In es, this message translates to:
  /// **'Expandir todo'**
  String get adminExpandAll;

  /// No description provided for @adminCollapseAll.
  ///
  /// In es, this message translates to:
  /// **'Contraer todo'**
  String get adminCollapseAll;

  /// No description provided for @adminSearchSectionHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar sección...'**
  String get adminSearchSectionHint;

  /// No description provided for @adminSaveConfig.
  ///
  /// In es, this message translates to:
  /// **'Guardar Configuración'**
  String get adminSaveConfig;

  /// No description provided for @adminExchangeRateDesc.
  ///
  /// In es, this message translates to:
  /// **'Tasa de cambio oficial para conversiones Bs/USD.'**
  String get adminExchangeRateDesc;

  /// No description provided for @adminEnterValidValue.
  ///
  /// In es, this message translates to:
  /// **'Ingrese un valor válido'**
  String get adminEnterValidValue;

  /// No description provided for @adminGatewayFeeDesc.
  ///
  /// In es, this message translates to:
  /// **'Porcentaje de comisión cobrado por la pasarela de pagos.'**
  String get adminGatewayFeeDesc;

  /// No description provided for @adminGatewayFeeWarning.
  ///
  /// In es, this message translates to:
  /// **'Este valor afecta directamente el costo final para el usuario.'**
  String get adminGatewayFeeWarning;

  /// No description provided for @adminRechargeAvailable.
  ///
  /// In es, this message translates to:
  /// **'Recargas Disponibles'**
  String get adminRechargeAvailable;

  /// No description provided for @adminRechargeMaintenance.
  ///
  /// In es, this message translates to:
  /// **'Recargas en Mantenimiento'**
  String get adminRechargeMaintenance;

  /// No description provided for @adminStoreVisible.
  ///
  /// In es, this message translates to:
  /// **'Tienda Visible'**
  String get adminStoreVisible;

  /// No description provided for @adminStoreHidden.
  ///
  /// In es, this message translates to:
  /// **'Tienda Oculta'**
  String get adminStoreHidden;

  /// No description provided for @adminStoreVisibilityControl.
  ///
  /// In es, this message translates to:
  /// **'Controla si los usuarios ven la pestaña de tienda.'**
  String get adminStoreVisibilityControl;

  /// No description provided for @adminEnableDisableMethods.
  ///
  /// In es, this message translates to:
  /// **'Habilitar/Deshabilitar Métodos'**
  String get adminEnableDisableMethods;

  /// No description provided for @adminPurchaseFlow.
  ///
  /// In es, this message translates to:
  /// **'Flujo de Compra (Ingreso)'**
  String get adminPurchaseFlow;

  /// No description provided for @adminWithdrawalFlow.
  ///
  /// In es, this message translates to:
  /// **'Flujo de Retiro (Egreso)'**
  String get adminWithdrawalFlow;

  /// No description provided for @adminPagoMovilDataDesc.
  ///
  /// In es, this message translates to:
  /// **'Datos para que los usuarios realicen el pago móvil.'**
  String get adminPagoMovilDataDesc;

  /// No description provided for @adminBankCodeLabel.
  ///
  /// In es, this message translates to:
  /// **'Código del Banco'**
  String get adminBankCodeLabel;

  /// No description provided for @adminIdCardLabel.
  ///
  /// In es, this message translates to:
  /// **'Cédula/RIF'**
  String get adminIdCardLabel;

  /// No description provided for @adminPhoneLabel.
  ///
  /// In es, this message translates to:
  /// **'Teléfono'**
  String get adminPhoneLabel;

  /// No description provided for @adminVersionInfoDesc.
  ///
  /// In es, this message translates to:
  /// **'Control de la versión mínima requerida para jugar.'**
  String get adminVersionInfoDesc;

  /// No description provided for @adminPublishedVersion.
  ///
  /// In es, this message translates to:
  /// **'Versión Publicada'**
  String get adminPublishedVersion;

  /// No description provided for @adminPublishedVersionDesc.
  ///
  /// In es, this message translates to:
  /// **'Última versión disponible en tiendas.'**
  String get adminPublishedVersionDesc;

  /// No description provided for @adminMinVersionRequired.
  ///
  /// In es, this message translates to:
  /// **'Versión Mínima'**
  String get adminMinVersionRequired;

  /// No description provided for @adminMinVersionDesc.
  ///
  /// In es, this message translates to:
  /// **'Los usuarios por debajo de esta versión serán bloqueados.'**
  String get adminMinVersionDesc;

  /// No description provided for @adminApkUrlLabel.
  ///
  /// In es, this message translates to:
  /// **'URL de Descarga APK'**
  String get adminApkUrlLabel;

  /// No description provided for @adminOfficialStoreUrls.
  ///
  /// In es, this message translates to:
  /// **'URLs de Tiendas Oficiales'**
  String get adminOfficialStoreUrls;

  /// No description provided for @adminStoreUrlsDesc.
  ///
  /// In es, this message translates to:
  /// **'Enlaces directos a Play Store y App Store.'**
  String get adminStoreUrlsDesc;

  /// No description provided for @adminPlayStoreUrl.
  ///
  /// In es, this message translates to:
  /// **'URL Play Store'**
  String get adminPlayStoreUrl;

  /// No description provided for @adminAppStoreUrl.
  ///
  /// In es, this message translates to:
  /// **'URL App Store'**
  String get adminAppStoreUrl;

  /// No description provided for @adminMaintenanceMode.
  ///
  /// In es, this message translates to:
  /// **'Modo Mantenimiento'**
  String get adminMaintenanceMode;

  /// No description provided for @adminMaintenanceModeActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get adminMaintenanceModeActive;

  /// No description provided for @adminMaintenanceModeInactive.
  ///
  /// In es, this message translates to:
  /// **'Inactivo'**
  String get adminMaintenanceModeInactive;

  /// No description provided for @adminSaveVersion.
  ///
  /// In es, this message translates to:
  /// **'Guardar Versión'**
  String get adminSaveVersion;

  /// No description provided for @adminPowerPricesDesc.
  ///
  /// In es, this message translates to:
  /// **'Costo base en créditos para cada poder.'**
  String get adminPowerPricesDesc;

  /// No description provided for @adminSecondsHint.
  ///
  /// In es, this message translates to:
  /// **'segundos'**
  String get adminSecondsHint;

  /// No description provided for @adminMinigameTimingDesc.
  ///
  /// In es, this message translates to:
  /// **'Tiempo mínimo de espera para completar minijuegos por dificultad.'**
  String get adminMinigameTimingDesc;

  /// No description provided for @adminEnableMinTimings.
  ///
  /// In es, this message translates to:
  /// **'Habilitar Validación de Tiempo'**
  String get adminEnableMinTimings;

  /// No description provided for @adminValidationActive.
  ///
  /// In es, this message translates to:
  /// **'Activada'**
  String get adminValidationActive;

  /// No description provided for @adminValidationInactive.
  ///
  /// In es, this message translates to:
  /// **'Desactivada'**
  String get adminValidationInactive;

  /// No description provided for @adminEasy.
  ///
  /// In es, this message translates to:
  /// **'Fácil'**
  String get adminEasy;

  /// No description provided for @adminMedium.
  ///
  /// In es, this message translates to:
  /// **'Medio'**
  String get adminMedium;

  /// No description provided for @adminHard.
  ///
  /// In es, this message translates to:
  /// **'Difícil'**
  String get adminHard;

  /// No description provided for @adminApproveRegistrationTitle.
  ///
  /// In es, this message translates to:
  /// **'Aprobar Registro'**
  String get adminApproveRegistrationTitle;

  /// No description provided for @adminRejectRegistrationTitle.
  ///
  /// In es, this message translates to:
  /// **'Rechazar Registro'**
  String get adminRejectRegistrationTitle;

  /// No description provided for @adminApproveRegistrationConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Desea aprobar el registro de {user}?'**
  String adminApproveRegistrationConfirm(String user);

  /// No description provided for @adminRejectRegistrationConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Desea rechazar el registro de {user}?'**
  String adminRejectRegistrationConfirm(String user);

  /// No description provided for @adminFilterChipPending.
  ///
  /// In es, this message translates to:
  /// **'Pendientes'**
  String get adminFilterChipPending;

  /// No description provided for @adminFilterChipApproved.
  ///
  /// In es, this message translates to:
  /// **'Aprobados'**
  String get adminFilterChipApproved;

  /// No description provided for @adminFilterChipPaid.
  ///
  /// In es, this message translates to:
  /// **'Pagados'**
  String get adminFilterChipPaid;

  /// No description provided for @adminFilterChipRejected.
  ///
  /// In es, this message translates to:
  /// **'Rechazados'**
  String get adminFilterChipRejected;

  /// No description provided for @adminFilterChipAll.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get adminFilterChipAll;

  /// No description provided for @adminNoRequestsWithFilter.
  ///
  /// In es, this message translates to:
  /// **'No hay solicitudes con este filtro'**
  String get adminNoRequestsWithFilter;

  /// No description provided for @adminSwipeDownToUpdate.
  ///
  /// In es, this message translates to:
  /// **'Desliza hacia abajo para actualizar'**
  String get adminSwipeDownToUpdate;

  /// No description provided for @noEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Sin correo'**
  String get noEmailLabel;

  /// No description provided for @adminUnknownEvent.
  ///
  /// In es, this message translates to:
  /// **'Evento Desconocido'**
  String get adminUnknownEvent;

  /// No description provided for @adminStockLabelCount.
  ///
  /// In es, this message translates to:
  /// **'Stock: {count}'**
  String adminStockLabelCount(int count);

  /// No description provided for @adminUnknownUser.
  ///
  /// In es, this message translates to:
  /// **'Usuario Desconocido'**
  String get adminUnknownUser;

  /// No description provided for @adminStatusPendingLower.
  ///
  /// In es, this message translates to:
  /// **'pendiente'**
  String get adminStatusPendingLower;

  /// No description provided for @adminStatusApprovedLower.
  ///
  /// In es, this message translates to:
  /// **'aprobado'**
  String get adminStatusApprovedLower;

  /// No description provided for @adminStatusShippedLower.
  ///
  /// In es, this message translates to:
  /// **'enviado'**
  String get adminStatusShippedLower;

  /// No description provided for @adminStatusDeliveredLower.
  ///
  /// In es, this message translates to:
  /// **'entregado'**
  String get adminStatusDeliveredLower;

  /// No description provided for @adminStatusRejectedLower.
  ///
  /// In es, this message translates to:
  /// **'rechazado'**
  String get adminStatusRejectedLower;

  /// No description provided for @adminStatusCancelledLower.
  ///
  /// In es, this message translates to:
  /// **'cancelado'**
  String get adminStatusCancelledLower;

  /// No description provided for @adminConfigSaved.
  ///
  /// In es, this message translates to:
  /// **'Configuración guardada'**
  String get adminConfigSaved;

  /// No description provided for @adminErrorSaving.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar'**
  String get adminErrorSaving;

  /// No description provided for @adminEventGenerated.
  ///
  /// In es, this message translates to:
  /// **'Evento generado con ID: {id}'**
  String adminEventGenerated(String id);

  /// No description provided for @adminGenerationFailed.
  ///
  /// In es, this message translates to:
  /// **'Fallo en la generación'**
  String get adminGenerationFailed;

  /// No description provided for @adminNetworkError.
  ///
  /// In es, this message translates to:
  /// **'Error de red'**
  String get adminNetworkError;

  /// No description provided for @adminOnlineAutomationTitle.
  ///
  /// In es, this message translates to:
  /// **'Automatización Online'**
  String get adminOnlineAutomationTitle;

  /// No description provided for @adminOnlineAutomationSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Programación de eventos automáticos'**
  String get adminOnlineAutomationSubtitle;

  /// No description provided for @adminGenerateNow.
  ///
  /// In es, this message translates to:
  /// **'Generar Ahora'**
  String get adminGenerateNow;

  /// No description provided for @adminAutomationActive.
  ///
  /// In es, this message translates to:
  /// **'Automatización Activa'**
  String get adminAutomationActive;

  /// No description provided for @adminAutomationDisabled.
  ///
  /// In es, this message translates to:
  /// **'Automatización Desactivada'**
  String get adminAutomationDisabled;

  /// No description provided for @adminAutomationDesc.
  ///
  /// In es, this message translates to:
  /// **'Si está activa, el sistema generará eventos automáticamente.'**
  String get adminAutomationDesc;

  /// No description provided for @adminCreationModeTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo de Creación'**
  String get adminCreationModeTitle;

  /// No description provided for @adminCreationModeDesc.
  ///
  /// In es, this message translates to:
  /// **'Cómo se deben crear los nuevos eventos.'**
  String get adminCreationModeDesc;

  /// No description provided for @adminAutomaticLabel.
  ///
  /// In es, this message translates to:
  /// **'Automático'**
  String get adminAutomaticLabel;

  /// No description provided for @adminScheduledLabel.
  ///
  /// In es, this message translates to:
  /// **'Programado'**
  String get adminScheduledLabel;

  /// No description provided for @adminScheduledHoursLabel.
  ///
  /// In es, this message translates to:
  /// **'Horas Programadas'**
  String get adminScheduledHoursLabel;

  /// No description provided for @adminNoSchedulesConfigured.
  ///
  /// In es, this message translates to:
  /// **'No hay horarios configurados'**
  String get adminNoSchedulesConfigured;

  /// No description provided for @adminSelectVenezuelaTime.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar hora (Vzla)'**
  String get adminSelectVenezuelaTime;

  /// No description provided for @adminNextEventLabel.
  ///
  /// In es, this message translates to:
  /// **'Próximo evento: {time}'**
  String adminNextEventLabel(String time);

  /// No description provided for @adminGenerationParamsTitle.
  ///
  /// In es, this message translates to:
  /// **'Parámetros de Generación'**
  String get adminGenerationParamsTitle;

  /// No description provided for @adminIntervalMinutesLabel.
  ///
  /// In es, this message translates to:
  /// **'Intervalo (min)'**
  String get adminIntervalMinutesLabel;

  /// No description provided for @adminMinCupPlayersLabel.
  ///
  /// In es, this message translates to:
  /// **'Min Jugadores'**
  String get adminMinCupPlayersLabel;

  /// No description provided for @adminMaxCupPlayersLabel.
  ///
  /// In es, this message translates to:
  /// **'Max Jugadores'**
  String get adminMaxCupPlayersLabel;

  /// No description provided for @adminMinMinigamesLabel.
  ///
  /// In es, this message translates to:
  /// **'Min Minijuegos'**
  String get adminMinMinigamesLabel;

  /// No description provided for @adminMaxMinigamesLabel.
  ///
  /// In es, this message translates to:
  /// **'Max Minijuegos'**
  String get adminMaxMinigamesLabel;

  /// No description provided for @adminMinEntryFeeLabel.
  ///
  /// In es, this message translates to:
  /// **'Min Entrada'**
  String get adminMinEntryFeeLabel;

  /// No description provided for @adminMaxEntryFeeLabel.
  ///
  /// In es, this message translates to:
  /// **'Max Entrada'**
  String get adminMaxEntryFeeLabel;

  /// No description provided for @adminRandomFeeHint.
  ///
  /// In es, this message translates to:
  /// **'Costo aleatorio entre min y max'**
  String get adminRandomFeeHint;

  /// No description provided for @adminRoomStartTitle.
  ///
  /// In es, this message translates to:
  /// **'Inicio de Sala'**
  String get adminRoomStartTitle;

  /// No description provided for @adminWaitBeforeStartLabel.
  ///
  /// In es, this message translates to:
  /// **'Espera (seg)'**
  String get adminWaitBeforeStartLabel;

  /// No description provided for @adminMinPlayersToStartLabel.
  ///
  /// In es, this message translates to:
  /// **'Min para Iniciar'**
  String get adminMinPlayersToStartLabel;

  /// No description provided for @adminMerchRedemptionsTab.
  ///
  /// In es, this message translates to:
  /// **'Canjes de Mercancía'**
  String get adminMerchRedemptionsTab;

  /// No description provided for @adminImageTooLarge.
  ///
  /// In es, this message translates to:
  /// **'Imagen demasiado grande (máx 2MB)'**
  String get adminImageTooLarge;

  /// No description provided for @adminImageSelectError.
  ///
  /// In es, this message translates to:
  /// **'Error al seleccionar imagen: {error}'**
  String adminImageSelectError(Object error);

  /// No description provided for @adminSaveSponsorError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar sponsor: {error}'**
  String adminSaveSponsorError(Object error);

  /// No description provided for @adminNewSponsorTitle.
  ///
  /// In es, this message translates to:
  /// **'Nuevo Sponsor'**
  String get adminNewSponsorTitle;

  /// No description provided for @adminEditSponsorTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar Sponsor'**
  String get adminEditSponsorTitle;

  /// No description provided for @adminBrandNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ingresa el nombre de la marca'**
  String get adminBrandNameHint;

  /// No description provided for @planLabel.
  ///
  /// In es, this message translates to:
  /// **'Plan: {plan}'**
  String planLabel(Object plan);

  /// No description provided for @adminBrandLogoLabel.
  ///
  /// In es, this message translates to:
  /// **'Logo de Marca'**
  String get adminBrandLogoLabel;

  /// No description provided for @adminBrandLogoDesc.
  ///
  /// In es, this message translates to:
  /// **'Logo que aparece en menús'**
  String get adminBrandLogoDesc;

  /// No description provided for @adminAdBannerLabel.
  ///
  /// In es, this message translates to:
  /// **'Banner Publicitario'**
  String get adminAdBannerLabel;

  /// No description provided for @adminAdBannerDesc.
  ///
  /// In es, this message translates to:
  /// **'Banner que aparece en el juego'**
  String get adminAdBannerDesc;

  /// No description provided for @adminCriticalRequirement.
  ///
  /// In es, this message translates to:
  /// **'REQUISITO CRÍTICO'**
  String get adminCriticalRequirement;

  /// No description provided for @adminMinigamePngRequirement.
  ///
  /// In es, this message translates to:
  /// **'Los recursos de minijuegos DEBEN ser PNG transparentes'**
  String get adminMinigamePngRequirement;

  /// No description provided for @adminMinigameAssetLabel.
  ///
  /// In es, this message translates to:
  /// **'Recurso de Minijuego'**
  String get adminMinigameAssetLabel;

  /// No description provided for @adminMinigameAssetDesc.
  ///
  /// In es, this message translates to:
  /// **'Recurso usado en minijuegos'**
  String get adminMinigameAssetDesc;

  /// No description provided for @adminTapToUpload.
  ///
  /// In es, this message translates to:
  /// **'Toca para subir'**
  String get adminTapToUpload;

  /// No description provided for @adminBannerPreviewTitle.
  ///
  /// In es, this message translates to:
  /// **'Vista Previa del Banner'**
  String get adminBannerPreviewTitle;

  /// No description provided for @adminUploadBannerToPreview.
  ///
  /// In es, this message translates to:
  /// **'Sube un banner para ver la vista previa'**
  String get adminUploadBannerToPreview;

  /// No description provided for @adminErrorLoadingSponsors.
  ///
  /// In es, this message translates to:
  /// **'Error al cargar patrocinadores'**
  String get adminErrorLoadingSponsors;

  /// No description provided for @adminDeleteSponsorConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Desea eliminar a {name}?'**
  String adminDeleteSponsorConfirm(String name);

  /// No description provided for @adminErrorDeletingSponsor.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar patrocinador'**
  String get adminErrorDeletingSponsor;

  /// No description provided for @adminVerifyAndCredit.
  ///
  /// In es, this message translates to:
  /// **'Verificar y Acreditar'**
  String get adminVerifyAndCredit;

  /// No description provided for @adminVerifyAndCreditDesc.
  ///
  /// In es, this message translates to:
  /// **'Verifica el pago en Stripe y acredita los tréboles'**
  String get adminVerifyAndCreditDesc;

  /// No description provided for @adminVerifyStripeWarning.
  ///
  /// In es, this message translates to:
  /// **'Atención: Verifica cuidadosamente en el dashboard de Stripe'**
  String get adminVerifyStripeWarning;

  /// No description provided for @adminVerifyingStripe.
  ///
  /// In es, this message translates to:
  /// **'Verificando con Stripe...'**
  String get adminVerifyingStripe;

  /// No description provided for @adminStripeSuccess.
  ///
  /// In es, this message translates to:
  /// **'Pago de Stripe verificado'**
  String get adminStripeSuccess;

  /// No description provided for @adminStripeFailed.
  ///
  /// In es, this message translates to:
  /// **'Verificación de Stripe fallida'**
  String get adminStripeFailed;

  /// No description provided for @adminStripeStatus.
  ///
  /// In es, this message translates to:
  /// **'Estado de Stripe: {status}'**
  String adminStripeStatus(Object status);

  /// No description provided for @adminCopied.
  ///
  /// In es, this message translates to:
  /// **'Copiado: {label}'**
  String adminCopied(Object label);

  /// No description provided for @adminLongPressCopy.
  ///
  /// In es, this message translates to:
  /// **'Mantén presionado para copiar'**
  String get adminLongPressCopy;

  /// No description provided for @adminCloseLabel.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get adminCloseLabel;

  /// No description provided for @adminStatusSuccessful.
  ///
  /// In es, this message translates to:
  /// **'Exitoso'**
  String get adminStatusSuccessful;

  /// No description provided for @adminStatusPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get adminStatusPending;

  /// No description provided for @adminStatusExpired.
  ///
  /// In es, this message translates to:
  /// **'Expirado'**
  String get adminStatusExpired;

  /// No description provided for @adminStatusError.
  ///
  /// In es, this message translates to:
  /// **'Error'**
  String get adminStatusError;

  /// No description provided for @adminStatusCancelled.
  ///
  /// In es, this message translates to:
  /// **'Cancelado'**
  String get adminStatusCancelled;

  /// No description provided for @unknownLabel.
  ///
  /// In es, this message translates to:
  /// **'Desconocido'**
  String get unknownLabel;

  /// No description provided for @adminTotalLabel.
  ///
  /// In es, this message translates to:
  /// **'Total'**
  String get adminTotalLabel;

  /// No description provided for @adminSuccessfulLabel.
  ///
  /// In es, this message translates to:
  /// **'Exitosos'**
  String get adminSuccessfulLabel;

  /// No description provided for @adminPendingLabel.
  ///
  /// In es, this message translates to:
  /// **'Pendientes'**
  String get adminPendingLabel;

  /// No description provided for @adminExpiredLabel.
  ///
  /// In es, this message translates to:
  /// **'Expirados'**
  String get adminExpiredLabel;

  /// No description provided for @adminErrorsLabel.
  ///
  /// In es, this message translates to:
  /// **'Errores'**
  String get adminErrorsLabel;

  /// No description provided for @adminRevenueLabel.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get adminRevenueLabel;

  /// No description provided for @adminStateLabel.
  ///
  /// In es, this message translates to:
  /// **'Estado'**
  String get adminStateLabel;

  /// No description provided for @adminVerifyBeforeComplete.
  ///
  /// In es, this message translates to:
  /// **'Verifica el pago antes de completar'**
  String get adminVerifyBeforeComplete;

  /// No description provided for @adminCreditManually.
  ///
  /// In es, this message translates to:
  /// **'Acreditar Manualmente'**
  String get adminCreditManually;

  /// No description provided for @adminViewStripeInvoice.
  ///
  /// In es, this message translates to:
  /// **'Ver Factura de Stripe'**
  String get adminViewStripeInvoice;

  /// No description provided for @adminStatusAll.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get adminStatusAll;

  /// No description provided for @adminStripeOrdersTitle.
  ///
  /// In es, this message translates to:
  /// **'Órdenes de Stripe'**
  String get adminStripeOrdersTitle;

  /// No description provided for @adminUserManagementTitle.
  ///
  /// In es, this message translates to:
  /// **'Gestión de Usuarios'**
  String get adminUserManagementTitle;

  /// No description provided for @adminSearchUserHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre o correo...'**
  String get adminSearchUserHint;

  /// No description provided for @adminFilterStatusAll.
  ///
  /// In es, this message translates to:
  /// **'Todos los estados'**
  String get adminFilterStatusAll;

  /// No description provided for @adminFilterStatusActive.
  ///
  /// In es, this message translates to:
  /// **'Activos'**
  String get adminFilterStatusActive;

  /// No description provided for @adminFilterStatusBanned.
  ///
  /// In es, this message translates to:
  /// **'Baneados'**
  String get adminFilterStatusBanned;

  /// No description provided for @adminNoUsersFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron usuarios'**
  String get adminNoUsersFound;

  /// No description provided for @adminUserNoName.
  ///
  /// In es, this message translates to:
  /// **'Sin nombre'**
  String get adminUserNoName;

  /// No description provided for @adminUserStatusBanned.
  ///
  /// In es, this message translates to:
  /// **'Baneado'**
  String get adminUserStatusBanned;

  /// No description provided for @adminUserStatusActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get adminUserStatusActive;

  /// No description provided for @adminTooltipUnban.
  ///
  /// In es, this message translates to:
  /// **'Desbanear'**
  String get adminTooltipUnban;

  /// No description provided for @adminTooltipBan.
  ///
  /// In es, this message translates to:
  /// **'Banear'**
  String get adminTooltipBan;

  /// No description provided for @adminTooltipChangeRole.
  ///
  /// In es, this message translates to:
  /// **'Cambiar Rol'**
  String get adminTooltipChangeRole;

  /// No description provided for @adminRoleUser.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get adminRoleUser;

  /// No description provided for @adminRoleStaffShort.
  ///
  /// In es, this message translates to:
  /// **'Staff'**
  String get adminRoleStaffShort;

  /// No description provided for @adminRoleAdminShort.
  ///
  /// In es, this message translates to:
  /// **'Admin'**
  String get adminRoleAdminShort;

  /// No description provided for @adminTooltipDeleteUser.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Usuario'**
  String get adminTooltipDeleteUser;

  /// No description provided for @adminDeleteUserTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar Usuario'**
  String get adminDeleteUserTitle;

  /// No description provided for @adminDeleteUserConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Está seguro de eliminar a {name}?'**
  String adminDeleteUserConfirm(String name);

  /// No description provided for @adminDeleteUserSuccess.
  ///
  /// In es, this message translates to:
  /// **'Usuario eliminado'**
  String get adminDeleteUserSuccess;

  /// No description provided for @adminCreateEvent.
  ///
  /// In es, this message translates to:
  /// **'Crear Evento'**
  String get adminCreateEvent;

  /// No description provided for @adminAddClue.
  ///
  /// In es, this message translates to:
  /// **'Agregar Pista'**
  String get adminAddClue;

  /// No description provided for @adminNoCluesFound.
  ///
  /// In es, this message translates to:
  /// **'No hay pistas configuradas'**
  String get adminNoCluesFound;

  /// No description provided for @adminEditClue.
  ///
  /// In es, this message translates to:
  /// **'Editar Pista'**
  String get adminEditClue;

  /// No description provided for @adminClueDeleted.
  ///
  /// In es, this message translates to:
  /// **'Pista eliminada'**
  String get adminClueDeleted;

  /// No description provided for @adminClueUpdated.
  ///
  /// In es, this message translates to:
  /// **'Pista actualizada'**
  String get adminClueUpdated;

  /// No description provided for @adminClueCreated.
  ///
  /// In es, this message translates to:
  /// **'Pista creada'**
  String get adminClueCreated;

  /// No description provided for @adminAddSegment.
  ///
  /// In es, this message translates to:
  /// **'Agregar Segmento'**
  String get adminAddSegment;

  /// No description provided for @adminEditSegment.
  ///
  /// In es, this message translates to:
  /// **'Editar Segmento'**
  String get adminEditSegment;

  /// No description provided for @adminSegmentDeleted.
  ///
  /// In es, this message translates to:
  /// **'Segmento eliminado'**
  String get adminSegmentDeleted;

  /// No description provided for @adminSegmentUpdated.
  ///
  /// In es, this message translates to:
  /// **'Segmento actualizado'**
  String get adminSegmentUpdated;

  /// No description provided for @adminSegmentCreated.
  ///
  /// In es, this message translates to:
  /// **'Segmento creado'**
  String get adminSegmentCreated;

  /// No description provided for @adminMixerPerfect.
  ///
  /// In es, this message translates to:
  /// **'¡Perfecto! Has dominado la mezcla.'**
  String get adminMixerPerfect;

  /// No description provided for @adminNeonMixologyTitle.
  ///
  /// In es, this message translates to:
  /// **'Configuración: Neon Mixology'**
  String get adminNeonMixologyTitle;

  /// No description provided for @adminMinigameSettings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes del Minijuego'**
  String get adminMinigameSettings;

  /// No description provided for @adminTimeLimitLabel.
  ///
  /// In es, this message translates to:
  /// **'Límite de tiempo: {seconds}s'**
  String adminTimeLimitLabel(int seconds);

  /// No description provided for @adminTestMixerButton.
  ///
  /// In es, this message translates to:
  /// **'Probar Mezclador'**
  String get adminTestMixerButton;

  /// No description provided for @adminMixerDescription.
  ///
  /// In es, this message translates to:
  /// **'En este minijuego, los jugadores deben mezclar colores básicos para igualar el cóctel objetivo.'**
  String get adminMixerDescription;

  /// No description provided for @adminSequenceConfigTitle.
  ///
  /// In es, this message translates to:
  /// **'Configuración: Secuencia'**
  String get adminSequenceConfigTitle;

  /// No description provided for @adminSequenceLengthLabel.
  ///
  /// In es, this message translates to:
  /// **'Longitud de secuencia: {length}'**
  String adminSequenceLengthLabel(int length);

  /// No description provided for @adminTestMiniguardButton.
  ///
  /// In es, this message translates to:
  /// **'Probar Miniguard'**
  String get adminTestMiniguardButton;

  /// No description provided for @adminMinigameSuccess.
  ///
  /// In es, this message translates to:
  /// **'¡Minijuego completado!'**
  String get adminMinigameSuccess;

  /// No description provided for @adminBanUserTitle.
  ///
  /// In es, this message translates to:
  /// **'Banear Usuario'**
  String get adminBanUserTitle;

  /// No description provided for @adminBanUserConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro que deseas {action} a {name}?'**
  String adminBanUserConfirm(String action, String name);

  /// No description provided for @adminBanUserSuccess.
  ///
  /// In es, this message translates to:
  /// **'Usuario {status} exitosamente'**
  String adminBanUserSuccess(String status);

  /// No description provided for @adminBanUserStatusUnbanned.
  ///
  /// In es, this message translates to:
  /// **'No baneado'**
  String get adminBanUserStatusUnbanned;

  /// No description provided for @adminBanUserStatusBanned.
  ///
  /// In es, this message translates to:
  /// **'Baneado'**
  String get adminBanUserStatusBanned;

  /// No description provided for @adminBanUserActionUnban.
  ///
  /// In es, this message translates to:
  /// **'Desbanear'**
  String get adminBanUserActionUnban;

  /// No description provided for @adminBanUserActionBan.
  ///
  /// In es, this message translates to:
  /// **'Banear'**
  String get adminBanUserActionBan;

  /// No description provided for @adminChangeRoleTitle.
  ///
  /// In es, this message translates to:
  /// **'Cambiar Rol'**
  String get adminChangeRoleTitle;

  /// No description provided for @adminChangeRoleConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Cambiar rol de {name} a {role}?'**
  String adminChangeRoleConfirm(String name, String role);

  /// No description provided for @adminChangeRoleSuccess.
  ///
  /// In es, this message translates to:
  /// **'Rol cambiado a {role}'**
  String adminChangeRoleSuccess(String role);

  /// No description provided for @adminEnterValidRate.
  ///
  /// In es, this message translates to:
  /// **'Ingresa una tasa válida'**
  String get adminEnterValidRate;

  /// No description provided for @adminRateUpdated.
  ///
  /// In es, this message translates to:
  /// **'Tasa actualizada'**
  String get adminRateUpdated;

  /// No description provided for @adminErrorUpdatingRate.
  ///
  /// In es, this message translates to:
  /// **'Error actualizando tasa'**
  String get adminErrorUpdatingRate;

  /// No description provided for @adminEditPlan.
  ///
  /// In es, this message translates to:
  /// **'Editar Plan'**
  String get adminEditPlan;

  /// No description provided for @adminCloversCost.
  ///
  /// In es, this message translates to:
  /// **'Costo (Clovers)'**
  String get adminCloversCost;

  /// No description provided for @adminAmountToReceive.
  ///
  /// In es, this message translates to:
  /// **'Monto a recibir'**
  String get adminAmountToReceive;

  /// No description provided for @adminReceptionSimulation.
  ///
  /// In es, this message translates to:
  /// **'Simulación de recepción'**
  String get adminReceptionSimulation;

  /// No description provided for @adminInvalidCloversCost.
  ///
  /// In es, this message translates to:
  /// **'Costo inválido'**
  String get adminInvalidCloversCost;

  /// No description provided for @adminInvalidUsdAmount.
  ///
  /// In es, this message translates to:
  /// **'Monto USD inválido'**
  String get adminInvalidUsdAmount;

  /// No description provided for @adminWithdrawalPlansTitle.
  ///
  /// In es, this message translates to:
  /// **'Planes de Retiro'**
  String get adminWithdrawalPlansTitle;

  /// No description provided for @adminAvailablePlans.
  ///
  /// In es, this message translates to:
  /// **'Planes disponibles'**
  String get adminAvailablePlans;

  /// No description provided for @adminBcvExchangeRate.
  ///
  /// In es, this message translates to:
  /// **'Tasa BCV'**
  String get adminBcvExchangeRate;

  /// No description provided for @adminBcvRateDesc.
  ///
  /// In es, this message translates to:
  /// **'Tasa de cambio actual'**
  String get adminBcvRateDesc;

  /// No description provided for @adminOutdatedRateWarning.
  ///
  /// In es, this message translates to:
  /// **'La tasa puede estar desactualizada'**
  String get adminOutdatedRateWarning;

  /// No description provided for @adminNewRateLabel.
  ///
  /// In es, this message translates to:
  /// **'Nueva tasa'**
  String get adminNewRateLabel;

  /// No description provided for @adminUpdateRateButton.
  ///
  /// In es, this message translates to:
  /// **'Actualizar Tasa'**
  String get adminUpdateRateButton;

  /// No description provided for @adminNewBcvRateLabel.
  ///
  /// In es, this message translates to:
  /// **'Nueva Tasa BCV'**
  String get adminNewBcvRateLabel;

  /// No description provided for @adminConfirmWithdrawal.
  ///
  /// In es, this message translates to:
  /// **'Confirmar Retiro'**
  String get adminConfirmWithdrawal;

  /// No description provided for @adminRejectWithdrawal.
  ///
  /// In es, this message translates to:
  /// **'Rechazar Retiro'**
  String get adminRejectWithdrawal;

  /// No description provided for @adminWithdrawalConfirmDesc.
  ///
  /// In es, this message translates to:
  /// **'Confirmar {action} para {amount} USD de {name}'**
  String adminWithdrawalConfirmDesc(String action, String amount, String name);

  /// No description provided for @adminActionConfirm.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get adminActionConfirm;

  /// No description provided for @adminActionReject.
  ///
  /// In es, this message translates to:
  /// **'Rechazar'**
  String get adminActionReject;

  /// No description provided for @userLabel.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get userLabel;

  /// No description provided for @adminConfirmLabel.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get adminConfirmLabel;

  /// No description provided for @adminRejectLabel.
  ///
  /// In es, this message translates to:
  /// **'Rechazar'**
  String get adminRejectLabel;

  /// No description provided for @adminPendingRequestsTab.
  ///
  /// In es, this message translates to:
  /// **'Pendientes'**
  String get adminPendingRequestsTab;

  /// No description provided for @adminCompletedRequestsTab.
  ///
  /// In es, this message translates to:
  /// **'Completados'**
  String get adminCompletedRequestsTab;

  /// No description provided for @adminFailedRequestsTab.
  ///
  /// In es, this message translates to:
  /// **'Fallidos'**
  String get adminFailedRequestsTab;

  /// No description provided for @adminAllRequestsTab.
  ///
  /// In es, this message translates to:
  /// **'Todos'**
  String get adminAllRequestsTab;

  /// No description provided for @adminNoRequests.
  ///
  /// In es, this message translates to:
  /// **'Sin solicitudes'**
  String get adminNoRequests;

  /// No description provided for @adminMethodLabel.
  ///
  /// In es, this message translates to:
  /// **'Método'**
  String get adminMethodLabel;

  /// No description provided for @adminDateLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get adminDateLabel;

  /// No description provided for @adminConfirmPayment.
  ///
  /// In es, this message translates to:
  /// **'Confirmar Pago'**
  String get adminConfirmPayment;

  /// No description provided for @adminGameRequestApproved.
  ///
  /// In es, this message translates to:
  /// **'Solicitud aprobada'**
  String get adminGameRequestApproved;

  /// No description provided for @adminGameRequestRejected.
  ///
  /// In es, this message translates to:
  /// **'Solicitud rechazada'**
  String get adminGameRequestRejected;

  /// No description provided for @adminGameRequestApprovedDesc.
  ///
  /// In es, this message translates to:
  /// **'Solicitud {id} aprobada'**
  String adminGameRequestApprovedDesc(String id);

  /// No description provided for @adminGameRequestRejectedDesc.
  ///
  /// In es, this message translates to:
  /// **'Solicitud {id} rechazada'**
  String adminGameRequestRejectedDesc(String id);

  /// No description provided for @adminProcessedManuallyNote.
  ///
  /// In es, this message translates to:
  /// **'Procesado manualmente por el admin'**
  String get adminProcessedManuallyNote;

  /// No description provided for @adminRejectedByAdminReason.
  ///
  /// In es, this message translates to:
  /// **'Rechazado por el admin'**
  String get adminRejectedByAdminReason;

  /// No description provided for @adminSelectedLocation.
  ///
  /// In es, this message translates to:
  /// **'Ubicación seleccionada'**
  String get adminSelectedLocation;

  /// No description provided for @adminDefaultMaxParticipants.
  ///
  /// In es, this message translates to:
  /// **'Default: 100'**
  String get adminDefaultMaxParticipants;

  ///
  ///
  /// In es, this message translates to:
  /// **'¡TE HAN CEGADO!'**
  String get youHaveBeenBlinded;

  /// No description provided for @shieldActive.
  ///
  /// In es, this message translates to:
  /// **'ESCUDO ACTIVO'**
  String get shieldActive;

  /// No description provided for @lifeStolenFromYou.
  ///
  /// In es, this message translates to:
  /// **'¡TE HA ROBADO UNA VIDA!'**
  String get lifeStolenFromYou;

  /// No description provided for @sabotageSuccessful.
  ///
  /// In es, this message translates to:
  /// **'¡SABOTAJE EXITOSO!'**
  String get sabotageSuccessful;

  /// No description provided for @noLivesToSteal.
  ///
  /// In es, this message translates to:
  /// **'¡No tiene vidas que robar!'**
  String get noLivesToSteal;

  /// No description provided for @shieldActiveSubtitle.
  ///
  /// In es, this message translates to:
  /// **'El objetivo tenía un escudo activo'**
  String get shieldActiveSubtitle;

  /// No description provided for @reverse.
  ///
  /// In es, this message translates to:
  /// **'REVERSO'**
  String get reverse;

  /// No description provided for @returnFrom.
  ///
  /// In es, this message translates to:
  /// **'DEVOLUCIÓN DE:'**
  String get returnFrom;

  /// No description provided for @aRival.
  ///
  /// In es, this message translates to:
  /// **'UN RIVAL'**
  String get aRival;

  /// No description provided for @youSufferYourPower.
  ///
  /// In es, this message translates to:
  /// **'¡SUFRES TU PODER!'**
  String get youSufferYourPower;

  /// No description provided for @reverseSuccessful.
  ///
  /// In es, this message translates to:
  /// **'¡REBOTE EXITOSO!'**
  String get reverseSuccessful;

  /// No description provided for @returnedAttackTo.
  ///
  /// In es, this message translates to:
  /// **'Has devuelto {power} a {attacker}.'**
  String returnedAttackTo(String power, String attacker);

  /// No description provided for @keepPlaying.
  ///
  /// In es, this message translates to:
  /// **'¡Sigue jugando!'**
  String get keepPlaying;

  /// No description provided for @cloversObtained.
  ///
  /// In es, this message translates to:
  /// **'TRÉBOLES OBTENIDOS'**
  String get cloversObtained;

  /// No description provided for @invisibilityMode.
  ///
  /// In es, this message translates to:
  /// **'MODO INVISIBLE'**
  String get invisibilityMode;

  /// No description provided for @returnActive.
  ///
  /// In es, this message translates to:
  /// **'🔄 Devolución activa'**
  String get returnActive;

  /// No description provided for @congratulationsWinner.
  ///
  /// In es, this message translates to:
  /// **'¡FELICIDADES {name}!'**
  String congratulationsWinner(String name);

  /// No description provided for @allCloversCollected.
  ///
  /// In es, this message translates to:
  /// **'Ha recolectado TODOS los tréboles'**
  String get allCloversCollected;

  /// No description provided for @rankingTitle.
  ///
  /// In es, this message translates to:
  /// **'Ranking'**
  String get rankingTitle;

  /// No description provided for @moreCluesCompleted.
  ///
  /// In es, this message translates to:
  /// **'Más pistas completadas'**
  String get moreCluesCompleted;

  /// No description provided for @loadingRanking.
  ///
  /// In es, this message translates to:
  /// **'Cargando ranking...'**
  String get loadingRanking;

  /// No description provided for @cluesCount.
  ///
  /// In es, this message translates to:
  /// **'{count} Pistas'**
  String cluesCount(int count);

  /// No description provided for @errorSavingAvatar.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar el avatar'**
  String get errorSavingAvatar;

  /// No description provided for @validatePagoMovil.
  ///
  /// In es, this message translates to:
  /// **'Validar Pago Móvil'**
  String get validatePagoMovil;

  /// No description provided for @amountLabel.
  ///
  /// In es, this message translates to:
  /// **'Monto'**
  String get amountLabel;

  /// No description provided for @recipientDataTitle.
  ///
  /// In es, this message translates to:
  /// **'DATOS DEL DESTINATARIO'**
  String get recipientDataTitle;

  /// No description provided for @bankLabel.
  ///
  /// In es, this message translates to:
  /// **'Banco'**
  String get bankLabel;

  /// No description provided for @cedulaLabel.
  ///
  /// In es, this message translates to:
  /// **'Cédula'**
  String get cedulaLabel;

  /// No description provided for @phoneLabel.
  ///
  /// In es, this message translates to:
  /// **'Teléfono'**
  String get phoneLabel;

  /// No description provided for @copyData.
  ///
  /// In es, this message translates to:
  /// **'Copiar datos'**
  String get copyData;

  /// No description provided for @dataCopiedLabel.
  ///
  /// In es, this message translates to:
  /// **'Copiado'**
  String get dataCopiedLabel;

  /// No description provided for @pagoMovilIssuer.
  ///
  /// In es, this message translates to:
  /// **'PAGO MÓVIL EMISOR'**
  String get pagoMovilIssuer;

  /// No description provided for @addNew.
  ///
  /// In es, this message translates to:
  /// **'Añadir nuevo'**
  String get addNew;

  /// No description provided for @noPagoMovilRegistered.
  ///
  /// In es, this message translates to:
  /// **'No tienes pago móvil registrado'**
  String get noPagoMovilRegistered;

  /// No description provided for @aPlayer.
  ///
  /// In es, this message translates to:
  /// **'un jugador'**
  String get aPlayer;

  /// No description provided for @allRivals.
  ///
  /// In es, this message translates to:
  /// **'todos los rivales'**
  String get allRivals;

  /// No description provided for @errorLoadingStore.
  ///
  /// In es, this message translates to:
  /// **'Error cargando tienda'**
  String get errorLoadingStore;

  /// No description provided for @unbanFromCompetition.
  ///
  /// In es, this message translates to:
  /// **'Desbanear de Competencia'**
  String get unbanFromCompetition;

  /// No description provided for @banFromCompetition.
  ///
  /// In es, this message translates to:
  /// **'Banear de Competencia'**
  String get banFromCompetition;

  /// No description provided for @unbanConfirmation.
  ///
  /// In es, this message translates to:
  /// **'¿Permitir el acceso nuevamente a este usuario a esta competencia?'**
  String get unbanConfirmation;

  /// No description provided for @banConfirmation.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro? El usuario será expulsado de esta competencia.'**
  String get banConfirmation;

  /// No description provided for @userUnbannedMsg.
  ///
  /// In es, this message translates to:
  /// **'Usuario desbaneado de competencia'**
  String get userUnbannedMsg;

  /// No description provided for @userBannedMsg.
  ///
  /// In es, this message translates to:
  /// **'Usuario baneado de competencia'**
  String get userBannedMsg;

  /// No description provided for @unbanButtonLabel.
  ///
  /// In es, this message translates to:
  /// **'DESBANEAR'**
  String get unbanButtonLabel;

  /// No description provided for @banButtonLabel.
  ///
  /// In es, this message translates to:
  /// **'BANEAR'**
  String get banButtonLabel;

  /// No description provided for @approvedAndCharged.
  ///
  /// In es, this message translates to:
  /// **'✅ Aprobado y cobrado: {amount} '**
  String approvedAndCharged(String amount);

  /// No description provided for @approvedFreeEvent.
  ///
  /// In es, this message translates to:
  /// **'✅ Aprobado (evento gratuito)'**
  String get approvedFreeEvent;

  /// No description provided for @insufficientUserBalance.
  ///
  /// In es, this message translates to:
  /// **'❌ Saldo insuficiente del usuario'**
  String get insufficientUserBalance;

  /// No description provided for @tapToAddOne.
  ///
  /// In es, this message translates to:
  /// **'Toca para añadir uno'**
  String get tapToAddOne;

  /// No description provided for @last4DigitsReference.
  ///
  /// In es, this message translates to:
  /// **'Últimos 4 dígitos de la referencia'**
  String get last4DigitsReference;

  /// No description provided for @enterLast4Digits.
  ///
  /// In es, this message translates to:
  /// **'Ingresa los últimos 4 dígitos'**
  String get enterLast4Digits;

  /// No description provided for @mustEnter4Digits.
  ///
  /// In es, this message translates to:
  /// **'Debes ingresar 4 dígitos'**
  String get mustEnter4Digits;

  /// No description provided for @validateWithCedula.
  ///
  /// In es, this message translates to:
  /// **'Validar con cédula'**
  String get validateWithCedula;

  /// No description provided for @validatePayment.
  ///
  /// In es, this message translates to:
  /// **'Validar Pago'**
  String get validatePayment;

  /// No description provided for @paymentNotFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontró un pago con esos datos. Verifica la referencia y el teléfono.'**
  String get paymentNotFound;

  /// No description provided for @paymentFoundNotProcessed.
  ///
  /// In es, this message translates to:
  /// **'Pago encontrado pero aún no procesado. Intenta de nuevo en unos minutos.'**
  String get paymentFoundNotProcessed;

  /// No description provided for @paymentAlreadyProcessed.
  ///
  /// In es, this message translates to:
  /// **'Este pago ya fue procesado anteriormente. Usa otra referencia.'**
  String get paymentAlreadyProcessed;

  /// No description provided for @amountLessThenRequired.
  ///
  /// In es, this message translates to:
  /// **'El monto pagado es menor al requerido. La orden no fue completada.'**
  String get amountLessThenRequired;

  /// No description provided for @noCedulaInProfile.
  ///
  /// In es, this message translates to:
  /// **'No tienes cédula registrada en tu perfil.'**
  String get noCedulaInProfile;

  /// No description provided for @selectAPagoMovil.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un pago móvil'**
  String get selectAPagoMovil;

  /// No description provided for @validationError.
  ///
  /// In es, this message translates to:
  /// **'Error al validar el pago'**
  String get validationError;

  /// No description provided for @errorInPayment.
  ///
  /// In es, this message translates to:
  /// **'❌ Error en el pago: {error}'**
  String errorInPayment(String error);

  /// No description provided for @requestNotPending.
  ///
  /// In es, this message translates to:
  /// **'⚠️ La solicitud ya no está pendiente ({status})'**
  String requestNotPending(String status);

  /// No description provided for @requestNotFound.
  ///
  /// In es, this message translates to:
  /// **'⚠️ Solicitud no encontrada'**
  String get requestNotFound;

  /// No description provided for @errorApproving.
  ///
  /// In es, this message translates to:
  /// **'Error al aprobar'**
  String get errorApproving;

  /// No description provided for @adjustLabel.
  ///
  /// In es, this message translates to:
  /// **'Ajustar {label}'**
  String adjustLabel(String label);

  /// No description provided for @coinsLabel.
  ///
  /// In es, this message translates to:
  /// **'Monedas'**
  String get coinsLabel;

  /// No description provided for @livesLabel.
  ///
  /// In es, this message translates to:
  /// **'Vidas'**
  String get livesLabel;

  /// No description provided for @maxLivesNote.
  ///
  /// In es, this message translates to:
  /// **'Máximo: 3 vidas'**
  String get maxLivesNote;

  /// No description provided for @affectPlayer.
  ///
  /// In es, this message translates to:
  /// **'Afectar Jugador'**
  String get affectPlayer;

  /// No description provided for @powerAppliedTo.
  ///
  /// In es, this message translates to:
  /// **'⚡ {power} aplicado a {player}'**
  String powerAppliedTo(String power, String player);

  /// No description provided for @suspendedStatus.
  ///
  /// In es, this message translates to:
  /// **'SUSPENDIDO'**
  String get suspendedStatus;

  /// No description provided for @requestLabel.
  ///
  /// In es, this message translates to:
  /// **'Solicitud'**
  String get requestLabel;

  /// No description provided for @completedClues.
  ///
  /// In es, this message translates to:
  /// **'Pistas completadas: {count}'**
  String completedClues(int count);

  /// No description provided for @updateSuccessful.
  ///
  /// In es, this message translates to:
  /// **'Actualización exitosa'**
  String get updateSuccessful;

  /// No description provided for @searchAddressHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar dirección...'**
  String get searchAddressHint;

  /// No description provided for @selectLocationWithinCountryError.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una ubicación dentro del país'**
  String get selectLocationWithinCountryError;

  /// No description provided for @selectThisLocationButton.
  ///
  /// In es, this message translates to:
  /// **'SELECCIONAR ESTA UBICACIÓN'**
  String get selectThisLocationButton;

  /// No description provided for @liveBetsPotTitle.
  ///
  /// In es, this message translates to:
  /// **'POTE DE APUESTAS EN VIVO'**
  String get liveBetsPotTitle;

  /// No description provided for @bettorsLabel.
  ///
  /// In es, this message translates to:
  /// **'Apostadores'**
  String get bettorsLabel;

  /// No description provided for @ticketsLabel.
  ///
  /// In es, this message translates to:
  /// **'Tickets'**
  String get ticketsLabel;

  /// No description provided for @noBetsYet.
  ///
  /// In es, this message translates to:
  /// **'Sin apuestas aún'**
  String get noBetsYet;

  /// No description provided for @betOnLabel.
  ///
  /// In es, this message translates to:
  /// **'Apostó a'**
  String get betOnLabel;

  /// No description provided for @racerLabel.
  ///
  /// In es, this message translates to:
  /// **'Corredor'**
  String get racerLabel;

  /// No description provided for @prizeLabel.
  ///
  /// In es, this message translates to:
  /// **'Premio'**
  String get prizeLabel;

  /// No description provided for @bettingCommissionLabel.
  ///
  /// In es, this message translates to:
  /// **'Comisión de Apuestas'**
  String get bettingCommissionLabel;

  /// No description provided for @bettingBreakdownTitle.
  ///
  /// In es, this message translates to:
  /// **'DESGLOSE DE APUESTAS'**
  String get bettingBreakdownTitle;

  /// No description provided for @noBetsInEvent.
  ///
  /// In es, this message translates to:
  /// **'No hubieron apuestas en este evento.'**
  String get noBetsInEvent;

  /// No description provided for @wonLabel.
  ///
  /// In es, this message translates to:
  /// **'GANÓ'**
  String get wonLabel;

  /// No description provided for @lostLabel.
  ///
  /// In es, this message translates to:
  /// **'PERDIÓ'**
  String get lostLabel;

  /// No description provided for @distributionPendingDesc.
  ///
  /// In es, this message translates to:
  /// **'La distribución está pendiente hasta que termine la carrera'**
  String get distributionPendingDesc;

  /// No description provided for @distributionInstructions.
  ///
  /// In es, this message translates to:
  /// **'Instrucciones para la distribución'**
  String get distributionInstructions;

  /// No description provided for @loadingResultsError.
  ///
  /// In es, this message translates to:
  /// **'Error al cargar resultados: {error}'**
  String loadingResultsError(Object error);

  /// No description provided for @bettingPotTitle.
  ///
  /// In es, this message translates to:
  /// **'POTE DE APUESTAS'**
  String get bettingPotTitle;

  /// No description provided for @competitionPotTitle.
  ///
  /// In es, this message translates to:
  /// **'POTE DE COMPETENCIA'**
  String get competitionPotTitle;

  /// No description provided for @winnersPodiumTitle.
  ///
  /// In es, this message translates to:
  /// **'PODIO DE GANADORES'**
  String get winnersPodiumTitle;

  /// No description provided for @positionLabel.
  ///
  /// In es, this message translates to:
  /// **'Posición #{rank}'**
  String positionLabel(Object rank);

  /// No description provided for @betAmountLabelShort.
  ///
  /// In es, this message translates to:
  /// **'Apostado'**
  String get betAmountLabelShort;

  /// No description provided for @noParticipantsOrRequests.
  ///
  /// In es, this message translates to:
  /// **'No hay participantes ni solicitudes.'**
  String get noParticipantsOrRequests;

  /// No description provided for @searchByNameOrEmailHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre o email...'**
  String get searchByNameOrEmailHint;

  /// No description provided for @pendingRequestsTitle.
  ///
  /// In es, this message translates to:
  /// **'Solicitudes Pendientes'**
  String get pendingRequestsTitle;

  /// No description provided for @approveAllButton.
  ///
  /// In es, this message translates to:
  /// **'ACEPTAR TODOS'**
  String get approveAllButton;

  /// No description provided for @enrolledParticipantsRanking.
  ///
  /// In es, this message translates to:
  /// **'Participantes Inscritos (Ranking)'**
  String get enrolledParticipantsRanking;

  /// No description provided for @noEnrolledYet.
  ///
  /// In es, this message translates to:
  /// **'Nadie inscrito aún.'**
  String get noEnrolledYet;

  /// No description provided for @noCluesConfigured.
  ///
  /// In es, this message translates to:
  /// **'No hay pistas configuradas para este evento.'**
  String get noCluesConfigured;

  /// No description provided for @viewQR.
  ///
  /// In es, this message translates to:
  /// **'Ver QR'**
  String get viewQR;

  /// No description provided for @clueTypeLabel.
  ///
  /// In es, this message translates to:
  /// **'Pista: {label}'**
  String clueTypeLabel(Object label);

  /// No description provided for @viewEventQR.
  ///
  /// In es, this message translates to:
  /// **'Ver QR del Evento'**
  String get viewEventQR;

  /// No description provided for @saveAllQRsPDF.
  ///
  /// In es, this message translates to:
  /// **'Guardar Todos los QRs (PDF)'**
  String get saveAllQRsPDF;

  /// No description provided for @prizesConfigTitle.
  ///
  /// In es, this message translates to:
  /// **'Configuración de Premios'**
  String get prizesConfigTitle;

  /// No description provided for @winnersCountLabel.
  ///
  /// In es, this message translates to:
  /// **'Cantidad de Ganadores:'**
  String get winnersCountLabel;

  /// No description provided for @storeAndPricesTitle.
  ///
  /// In es, this message translates to:
  /// **'Tienda y Precios'**
  String get storeAndPricesTitle;

  /// No description provided for @playerPricesLabel.
  ///
  /// In es, this message translates to:
  /// **'Precios Jugadores'**
  String get playerPricesLabel;

  /// No description provided for @spectatorPricesLabel.
  ///
  /// In es, this message translates to:
  /// **'Precios Espectadores'**
  String get spectatorPricesLabel;

  /// No description provided for @selectOnMapButton.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar en Mapa'**
  String get selectOnMapButton;

  /// No description provided for @qrStationTitle.
  ///
  /// In es, this message translates to:
  /// **'Estación QR (Tablets)'**
  String get qrStationTitle;

  /// No description provided for @stationCodeLabel.
  ///
  /// In es, this message translates to:
  /// **'Código de Estación'**
  String get stationCodeLabel;

  /// No description provided for @copyCodeButton.
  ///
  /// In es, this message translates to:
  /// **'Copiar código'**
  String get copyCodeButton;

  /// No description provided for @codeCopiedMessage.
  ///
  /// In es, this message translates to:
  /// **'Código copiado'**
  String get codeCopiedMessage;

  /// No description provided for @noStoresRegistered.
  ///
  /// In es, this message translates to:
  /// **'No hay tiendas registradas'**
  String get noStoresRegistered;

  /// No description provided for @onlineEventLabel.
  ///
  /// In es, this message translates to:
  /// **'EVENTO ONLINE'**
  String get onlineEventLabel;

  /// No description provided for @onSiteEventLabel.
  ///
  /// In es, this message translates to:
  /// **'EVENTO PRESENCIAL'**
  String get onSiteEventLabel;

  /// No description provided for @automatedLabel.
  ///
  /// In es, this message translates to:
  /// **'AUTOMATIZADO'**
  String get automatedLabel;

  /// No description provided for @titleLabel.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get titleLabel;

  /// No description provided for @sponsorsLabel.
  ///
  /// In es, this message translates to:
  /// **'Patrocinadores'**
  String get sponsorsLabel;

  /// No description provided for @sponsorsActiveDesc.
  ///
  /// In es, this message translates to:
  /// **'Sponsors activos habilitados en este evento'**
  String get sponsorsActiveDesc;

  /// No description provided for @noSponsorsDesc.
  ///
  /// In es, this message translates to:
  /// **'Sin patrocinadores en este evento'**
  String get noSponsorsDesc;

  /// No description provided for @onlySpecificSponsors.
  ///
  /// In es, this message translates to:
  /// **'Solo ciertos patrocinadores'**
  String get onlySpecificSponsors;

  /// No description provided for @selectSponsorsManualDesc.
  ///
  /// In es, this message translates to:
  /// **'Selecciona manualmente los sponsors'**
  String get selectSponsorsManualDesc;

  /// No description provided for @activateSponsorsFirstDesc.
  ///
  /// In es, this message translates to:
  /// **'Activa patrocinadores primero'**
  String get activateSponsorsFirstDesc;

  /// No description provided for @noActiveSponsorsAvailable.
  ///
  /// In es, this message translates to:
  /// **'No hay sponsors activos disponibles'**
  String get noActiveSponsorsAvailable;

  /// No description provided for @pinLabel.
  ///
  /// In es, this message translates to:
  /// **'PIN (6 dígitos)'**
  String get pinLabel;

  /// No description provided for @mustBe6DigitsError.
  ///
  /// In es, this message translates to:
  /// **'Debe tener 6 dígitos'**
  String get mustBe6DigitsError;

  /// No description provided for @entryFeeLabel.
  ///
  /// In es, this message translates to:
  /// **'Precio Entrada'**
  String get entryFeeLabel;

  /// No description provided for @zeroForFreeDesc.
  ///
  /// In es, this message translates to:
  /// **'0 para GRATIS'**
  String get zeroForFreeDesc;

  /// No description provided for @betPriceLabel.
  ///
  /// In es, this message translates to:
  /// **'Precio Apuesta'**
  String get betPriceLabel;

  /// No description provided for @pricesOverrideDesc.
  ///
  /// In es, this message translates to:
  /// **'Estos precios sobrescriben los valores por defecto de los poderes en este evento.'**
  String get pricesOverrideDesc;

  /// No description provided for @victoryClueLabel.
  ///
  /// In es, this message translates to:
  /// **'Pista de Victoria / Final'**
  String get victoryClueLabel;

  /// No description provided for @locationNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre de Ubicación'**
  String get locationNameLabel;

  /// No description provided for @storeQRLabel.
  ///
  /// In es, this message translates to:
  /// **'QR de Tienda'**
  String get storeQRLabel;

  /// No description provided for @shareCodeWithOperatorsDesc.
  ///
  /// In es, this message translates to:
  /// **'Comparte este código con los operadores de las tablets.'**
  String get shareCodeWithOperatorsDesc;

  /// No description provided for @generateCodeButton.
  ///
  /// In es, this message translates to:
  /// **'Generar Código'**
  String get generateCodeButton;

  /// No description provided for @regenerateCodeButton.
  ///
  /// In es, this message translates to:
  /// **'Regenerar Código'**
  String get regenerateCodeButton;

  /// No description provided for @saveChangesButton.
  ///
  /// In es, this message translates to:
  /// **'Guardar Cambios'**
  String get saveChangesButton;

  /// No description provided for @eventNotEditableLabel.
  ///
  /// In es, this message translates to:
  /// **'Evento No Editable'**
  String get eventNotEditableLabel;

  /// No description provided for @activeStatus.
  ///
  /// In es, this message translates to:
  /// **'En Curso'**
  String get activeStatus;

  /// No description provided for @completedStatus.
  ///
  /// In es, this message translates to:
  /// **'Completado'**
  String get completedStatus;

  /// No description provided for @blockedStatus.
  ///
  /// In es, this message translates to:
  /// **'Bloqueado'**
  String get blockedStatus;

  /// No description provided for @mustBeInEventToBuy.
  ///
  /// In es, this message translates to:
  /// **'Debes estar en un evento para comprar.'**
  String get mustBeInEventToBuy;

  /// No description provided for @notEnoughCoins.
  ///
  /// In es, this message translates to:
  /// **'No tienes suficientes monedas.'**
  String get notEnoughCoins;

  /// No description provided for @outOfLives.
  ///
  /// In es, this message translates to:
  /// **'¡Te has quedado sin vidas!'**
  String get outOfLives;

  /// No description provided for @buyLivesToContinue.
  ///
  /// In es, this message translates to:
  /// **'Compra vidas en la tienda para seguir jugando'**
  String get buyLivesToContinue;

  /// No description provided for @buyCoinsButton.
  ///
  /// In es, this message translates to:
  /// **'COMPRAR MONEDAS'**
  String get buyCoinsButton;

  /// No description provided for @buyLivesButton.
  ///
  /// In es, this message translates to:
  /// **'COMPRAR VIDAS'**
  String get buyLivesButton;

  /// No description provided for @exitButton.
  ///
  /// In es, this message translates to:
  /// **'SALIR'**
  String get exitButton;

  /// No description provided for @accountBlockedMsg.
  ///
  /// In es, this message translates to:
  /// **'Su cuenta ha sido bloqueada por 5 minutos debido a actividad sospechosa. No podrás participar en minijuegos durante este tiempo.'**
  String get accountBlockedMsg;

  /// No description provided for @protectYourself.
  ///
  /// In es, this message translates to:
  /// **'PROTÉGETE'**
  String get protectYourself;

  /// No description provided for @noDefensePowers.
  ///
  /// In es, this message translates to:
  /// **'Sin poderes defensivos'**
  String get noDefensePowers;

  /// No description provided for @noAttackPowers.
  ///
  /// In es, this message translates to:
  /// **'Sin poderes de ataque'**
  String get noAttackPowers;

  /// No description provided for @whoDoYouChoose.
  ///
  /// In es, this message translates to:
  /// **'¿A QUIÉN ELIGES?'**
  String get whoDoYouChoose;

  /// No description provided for @multiplePlayersSamePos.
  ///
  /// In es, this message translates to:
  /// **'Varios jugadores en la misma posición'**
  String get multiplePlayersSamePos;

  /// No description provided for @leaderLabel.
  ///
  /// In es, this message translates to:
  /// **'LÍDER'**
  String get leaderLabel;

  /// No description provided for @powerError.
  ///
  /// In es, this message translates to:
  /// **'Error al usar el poder'**
  String get powerError;

  /// No description provided for @eventFull.
  ///
  /// In es, this message translates to:
  /// **'¡EVENTO LLENO!'**
  String get eventFull;

  /// No description provided for @eventFullSpectatorDesc.
  ///
  /// In es, this message translates to:
  /// **'No te preocupes, aún puedes vivir la experiencia desde el modo espectador.'**
  String get eventFullSpectatorDesc;

  /// No description provided for @playerLabel.
  ///
  /// In es, this message translates to:
  /// **'Jugador'**
  String get playerLabel;

  /// No description provided for @calculatingBetOutcomeSmall.
  ///
  /// In es, this message translates to:
  /// **'Calculando apuesta...'**
  String get calculatingBetOutcomeSmall;

  /// No description provided for @bettorLabel.
  ///
  /// In es, this message translates to:
  /// **'Apostador'**
  String get bettorLabel;

  /// No description provided for @betLabel.
  ///
  /// In es, this message translates to:
  /// **'Apuesta'**
  String get betLabel;

  /// No description provided for @earningsLabel.
  ///
  /// In es, this message translates to:
  /// **'Ganancias'**
  String get earningsLabel;

  /// No description provided for @you.
  ///
  /// In es, this message translates to:
  /// **'Tú'**
  String get you;

  /// No description provided for @visitShopToGetMore.
  ///
  /// In es, this message translates to:
  /// **'Visita la tienda para obtener más'**
  String get visitShopToGetMore;

  /// No description provided for @planTitle.
  ///
  /// In es, this message translates to:
  /// **'Plan'**
  String get planTitle;

  /// No description provided for @cluesTab.
  ///
  /// In es, this message translates to:
  /// **'Pistas'**
  String get cluesTab;

  /// No description provided for @participantsTab.
  ///
  /// In es, this message translates to:
  /// **'Participantes'**
  String get participantsTab;

  /// No description provided for @storesTab.
  ///
  /// In es, this message translates to:
  /// **'Tiendas'**
  String get storesTab;

  /// No description provided for @financialsTab.
  ///
  /// In es, this message translates to:
  /// **'Finanzas'**
  String get financialsTab;

  /// No description provided for @editEventLabel.
  ///
  /// In es, this message translates to:
  /// **'Editar Evento'**
  String get editEventLabel;

  /// No description provided for @prizesConfigLabel.
  ///
  /// In es, this message translates to:
  /// **'Config. Premios'**
  String get prizesConfigLabel;

  /// No description provided for @prizesConfigDesc.
  ///
  /// In es, this message translates to:
  /// **'Configura los premios para los ganadores'**
  String get prizesConfigDesc;

  /// No description provided for @totalPrizePoolLabel.
  ///
  /// In es, this message translates to:
  /// **'Pozo Total de Premios'**
  String get totalPrizePoolLabel;

  /// No description provided for @platformFeeLabel.
  ///
  /// In es, this message translates to:
  /// **'Comisión Plataforma'**
  String get platformFeeLabel;

  /// No description provided for @distributionLabel.
  ///
  /// In es, this message translates to:
  /// **'Distribución'**
  String get distributionLabel;

  /// No description provided for @distributionDesc.
  ///
  /// In es, this message translates to:
  /// **'Cómo se reparten los premios entre los ganadores'**
  String get distributionDesc;

  /// No description provided for @addStoreButton.
  ///
  /// In es, this message translates to:
  /// **'AGREGAR TIENDA'**
  String get addStoreButton;

  /// No description provided for @addClueButton.
  ///
  /// In es, this message translates to:
  /// **'AGREGAR PISTA'**
  String get addClueButton;

  /// No description provided for @eventUpdatedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Evento actualizado correctamente'**
  String get eventUpdatedSuccess;

  /// No description provided for @eventUpdateError.
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar el evento'**
  String get eventUpdateError;

  /// No description provided for @confirmDeleteStoreTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar Tienda?'**
  String get confirmDeleteStoreTitle;

  /// No description provided for @confirmDeleteStoreMessage.
  ///
  /// In es, this message translates to:
  /// **'¿Estás seguro de que deseas eliminar esta tienda?'**
  String get confirmDeleteStoreMessage;

  /// No description provided for @deleteButton.
  ///
  /// In es, this message translates to:
  /// **'ELIMINAR'**
  String get deleteButton;

  /// No description provided for @storeDeletedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Tienda eliminada correctamente'**
  String get storeDeletedSuccess;

  /// No description provided for @storeDeleteError.
  ///
  /// In es, this message translates to:
  /// **'Error al eliminar la tienda'**
  String get storeDeleteError;

  /// No description provided for @allRequestsApprovedSuccess.
  ///
  /// In es, this message translates to:
  /// **'Todas las solicitudes aprobadas correctamente'**
  String get allRequestsApprovedSuccess;

  /// No description provided for @approveError.
  ///
  /// In es, this message translates to:
  /// **'Error al aprobar solicitud'**
  String get approveError;

  /// No description provided for @progressTitle.
  ///
  /// In es, this message translates to:
  /// **'PROGRESO'**
  String get progressTitle;

  /// No description provided for @myself.
  ///
  /// In es, this message translates to:
  /// **'Mí mismo'**
  String get myself;

  /// No description provided for @loadingRivalsError.
  ///
  /// In es, this message translates to:
  /// **'cargando rivales'**
  String get loadingRivalsError;

  /// No description provided for @debugInfo.
  ///
  /// In es, this message translates to:
  /// **'Información de Depuración'**
  String get debugInfo;

  /// No description provided for @okButton.
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get okButton;

  /// No description provided for @gatewayLabel.
  ///
  /// In es, this message translates to:
  /// **'Pasarela'**
  String get gatewayLabel;

  /// No description provided for @cloversUnit.
  ///
  /// In es, this message translates to:
  /// **'tréboles'**
  String get cloversUnit;

  /// No description provided for @bsUnit.
  ///
  /// In es, this message translates to:
  /// **'Bs'**
  String get bsUnit;

  /// No description provided for @bankPrefix.
  ///
  /// In es, this message translates to:
  /// **'Banco'**
  String get bankPrefix;

  /// No description provided for @emptyPaymentResponseError.
  ///
  /// In es, this message translates to:
  /// **'Respuesta vacía del servicio de pagos'**
  String get emptyPaymentResponseError;

  /// No description provided for @paymentServiceNotConfigured.
  ///
  /// In es, this message translates to:
  /// **'Servicio de pagos no configurado'**
  String get paymentServiceNotConfigured;

  /// No description provided for @spanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get spanish;

  /// No description provided for @english.
  ///
  /// In es, this message translates to:
  /// **'Inglés'**
  String get english;

  /// No description provided for @criticalErrorLabel.
  ///
  /// In es, this message translates to:
  /// **'Error crítico'**
  String get criticalErrorLabel;

  /// No description provided for @adminEntryFeeRequired.
  ///
  /// In es, this message translates to:
  /// **'Los eventos de pago requieren una cuota mayor a 0 tréboles'**
  String get adminEntryFeeRequired;

  /// No description provided for @adminEntryFeeMax.
  ///
  /// In es, this message translates to:
  /// **'La cuota máxima es 1.000 tréboles'**
  String get adminEntryFeeMax;

  /// No description provided for @adminAtLeastOneClue.
  ///
  /// In es, this message translates to:
  /// **'Debes agregar al menos un minijuego/pista'**
  String get adminAtLeastOneClue;

  /// No description provided for @adminMissingFields.
  ///
  /// In es, this message translates to:
  /// **'Faltan campos por completar'**
  String get adminMissingFields;

  /// No description provided for @adminRegistrationFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo registrar al administrador para realizar esta acción: {error}'**
  String adminRegistrationFailed(String error);

  /// No description provided for @adminTargetPlayerNotFound.
  ///
  /// In es, this message translates to:
  /// **'Jugador objetivo no encontrado o no está inscrito en este evento'**
  String get adminTargetPlayerNotFound;

  /// No description provided for @safeResetTitle.
  ///
  /// In es, this message translates to:
  /// **'Reinicio Seguro'**
  String get safeResetTitle;

  /// No description provided for @safeResetWillBeDeleted.
  ///
  /// In es, this message translates to:
  /// **'SE ELIMINARÁ:'**
  String get safeResetWillBeDeleted;

  /// No description provided for @safeResetPlayerRegistrations.
  ///
  /// In es, this message translates to:
  /// **'Inscripciones de jugadores'**
  String get safeResetPlayerRegistrations;

  /// No description provided for @safeResetClueProgressAll.
  ///
  /// In es, this message translates to:
  /// **'Progreso de pistas de todos los usuarios'**
  String get safeResetClueProgressAll;

  /// No description provided for @safeResetPowersTxCombat.
  ///
  /// In es, this message translates to:
  /// **'Poderes, transacciones y combates'**
  String get safeResetPowersTxCombat;

  /// No description provided for @safeResetBetsAwards.
  ///
  /// In es, this message translates to:
  /// **'Apuestas y distribuciones de premios'**
  String get safeResetBetsAwards;

  /// No description provided for @safeResetJoinRequests.
  ///
  /// In es, this message translates to:
  /// **'Solicitudes de ingreso'**
  String get safeResetJoinRequests;

  /// No description provided for @safeResetWillBePreserved.
  ///
  /// In es, this message translates to:
  /// **'SE PRESERVARÁ:'**
  String get safeResetWillBePreserved;

  /// No description provided for @safeResetAllClues.
  ///
  /// In es, this message translates to:
  /// **'Todas las pistas y sus ubicaciones'**
  String get safeResetAllClues;

  /// No description provided for @safeResetEventConfig.
  ///
  /// In es, this message translates to:
  /// **'Configuración del evento'**
  String get safeResetEventConfig;

  /// No description provided for @safeResetMallStores.
  ///
  /// In es, this message translates to:
  /// **'Tiendas del centro comercial'**
  String get safeResetMallStores;

  /// No description provided for @safeResetTypeToConfirm.
  ///
  /// In es, this message translates to:
  /// **'Escribe REINICIAR para confirmar:'**
  String get safeResetTypeToConfirm;

  /// No description provided for @safeResetConfirmWord.
  ///
  /// In es, this message translates to:
  /// **'REINICIAR'**
  String get safeResetConfirmWord;

  /// No description provided for @safeResetButton.
  ///
  /// In es, this message translates to:
  /// **'REINICIAR EVENTO'**
  String get safeResetButton;

  /// No description provided for @safeResetTypePlaceholder.
  ///
  /// In es, this message translates to:
  /// **'Escribe REINICIAR...'**
  String get safeResetTypePlaceholder;

  /// No description provided for @resetCompletedTitle.
  ///
  /// In es, this message translates to:
  /// **'Reinicio Completado'**
  String get resetCompletedTitle;

  /// No description provided for @resetCluesIntact.
  ///
  /// In es, this message translates to:
  /// **'{count} pistas intactas e íntegras'**
  String resetCluesIntact(int count);

  /// No description provided for @resetCleanupDetails.
  ///
  /// In es, this message translates to:
  /// **'DETALLES DE LIMPIEZA:'**
  String get resetCleanupDetails;

  /// No description provided for @resetPlayersRemoved.
  ///
  /// In es, this message translates to:
  /// **'Jugadores expulsados'**
  String get resetPlayersRemoved;

  /// No description provided for @resetRequestsCleaned.
  ///
  /// In es, this message translates to:
  /// **'Solicitudes limpiadas'**
  String get resetRequestsCleaned;

  /// No description provided for @resetClueProgress.
  ///
  /// In es, this message translates to:
  /// **'Progreso de pistas'**
  String get resetClueProgress;

  /// No description provided for @resetPowersCleaned.
  ///
  /// In es, this message translates to:
  /// **'Poderes limpiados'**
  String get resetPowersCleaned;

  /// No description provided for @resetTransactions.
  ///
  /// In es, this message translates to:
  /// **'Transacciones'**
  String get resetTransactions;

  /// No description provided for @resetCombatLogs.
  ///
  /// In es, this message translates to:
  /// **'Logs de combate'**
  String get resetCombatLogs;

  /// No description provided for @resetBets.
  ///
  /// In es, this message translates to:
  /// **'Apuestas'**
  String get resetBets;

  /// No description provided for @resetPrizes.
  ///
  /// In es, this message translates to:
  /// **'Premios'**
  String get resetPrizes;

  /// No description provided for @storeGlobalPrices.
  ///
  /// In es, this message translates to:
  /// **'Precios Globales'**
  String get storeGlobalPrices;

  /// No description provided for @storeNewStore.
  ///
  /// In es, this message translates to:
  /// **'Nueva Tienda'**
  String get storeNewStore;

  /// No description provided for @storeEditStore.
  ///
  /// In es, this message translates to:
  /// **'Editar Tienda'**
  String get storeEditStore;

  /// No description provided for @storeImageLabel.
  ///
  /// In es, this message translates to:
  /// **'Imagen de la Tienda'**
  String get storeImageLabel;

  /// No description provided for @storeNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la Tienda'**
  String get storeNameLabel;

  /// No description provided for @storeEnterName.
  ///
  /// In es, this message translates to:
  /// **'Por favor ingresa un nombre'**
  String get storeEnterName;

  /// No description provided for @storeDescriptionOptional.
  ///
  /// In es, this message translates to:
  /// **'Descripción (Opcional)'**
  String get storeDescriptionOptional;

  /// No description provided for @storeDefaultPrices.
  ///
  /// In es, this message translates to:
  /// **'PRECIOS POR DEFECTO'**
  String get storeDefaultPrices;

  /// No description provided for @storeAvailableProducts.
  ///
  /// In es, this message translates to:
  /// **'PRODUCTOS DISPONIBLES'**
  String get storeAvailableProducts;

  /// No description provided for @storeCostClovers.
  ///
  /// In es, this message translates to:
  /// **'Costo (Tréboles)'**
  String get storeCostClovers;

  /// No description provided for @storeCostCoins.
  ///
  /// In es, this message translates to:
  /// **'Costo (Monedas)'**
  String get storeCostCoins;

  /// No description provided for @storeSaveChanges.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR CAMBIOS'**
  String get storeSaveChanges;

  /// No description provided for @storeCurrentPrice.
  ///
  /// In es, this message translates to:
  /// **'Precio actual: {current} (Base: {base})'**
  String storeCurrentPrice(Object current, Object base);

  /// No description provided for @locationSelectThisLocation.
  ///
  /// In es, this message translates to:
  /// **'SELECCIONAR ESTA UBICACIÓN'**
  String get locationSelectThisLocation;

  /// No description provided for @locationSelectedAddress.
  ///
  /// In es, this message translates to:
  /// **'Ubicación: {address}'**
  String locationSelectedAddress(String address);

  /// No description provided for @locationSelectLocation.
  ///
  /// In es, this message translates to:
  /// **'SELECCIONAR UBICACIÓN'**
  String get locationSelectLocation;

  /// No description provided for @participantLabel.
  ///
  /// In es, this message translates to:
  /// **'Participante'**
  String get participantLabel;

  /// No description provided for @defaultOnlineStoreName.
  ///
  /// In es, this message translates to:
  /// **'Tienda Online Oficial'**
  String get defaultOnlineStoreName;

  /// No description provided for @defaultOnlineStoreDescription.
  ///
  /// In es, this message translates to:
  /// **'Tienda oficial para este evento online. ¡Adquiere poderes aquí!'**
  String get defaultOnlineStoreDescription;

  /// No description provided for @defaultOnlineClueText.
  ///
  /// In es, this message translates to:
  /// **'Pista Online'**
  String get defaultOnlineClueText;

  /// No description provided for @validatorEnterValidValue.
  ///
  /// In es, this message translates to:
  /// **'Ingrese un valor v�lido (0 o m�s)'**
  String get validatorEnterValidValue;

  /// No description provided for @validatorPercentageMax.
  ///
  /// In es, this message translates to:
  /// **'El porcentaje no puede ser mayor a 100'**
  String get validatorPercentageMax;

  /// No description provided for @pinMustBeSixDigits.
  ///
  /// In es, this message translates to:
  /// **'6 d�gitos'**
  String get pinMustBeSixDigits;

  /// No description provided for @qrOf.
  ///
  /// In es, this message translates to:
  /// **'QR DE: {label}'**
  String qrOf(String label);

  /// No description provided for @qrClueLabel.
  ///
  /// In es, this message translates to:
  /// **'QR Pista'**
  String get qrClueLabel;

  /// No description provided for @adminWordToGuessLabel.
  ///
  /// In es, this message translates to:
  /// **'Palabra a Adivinar'**
  String get adminWordToGuessLabel;

  /// No description provided for @adminNoSpacesHelper.
  ///
  /// In es, this message translates to:
  /// **'Sin espacios'**
  String get adminNoSpacesHelper;

  /// No description provided for @shieldActiveTooltip.
  ///
  /// In es, this message translates to:
  /// **'Escudo Activo: Bloquear� el pr�ximo ataque'**
  String get shieldActiveTooltip;

  /// No description provided for @emojiMoviePlaceholderOption.
  ///
  /// In es, this message translates to:
  /// **'Pel�cula {number}'**
  String emojiMoviePlaceholderOption(int number);

  /// No description provided for @lcValidateTitleRequired.
  ///
  /// In es, this message translates to:
  /// **'Ponle un título a tu competencia.'**
  String get lcValidateTitleRequired;

  /// No description provided for @lcValidateWinnersRange.
  ///
  /// In es, this message translates to:
  /// **'La cantidad de ganadores debe estar entre 1 y 3.'**
  String get lcValidateWinnersRange;

  /// No description provided for @lcValidateWinnersVsParticipants.
  ///
  /// In es, this message translates to:
  /// **'Debe haber al menos un perdedor: los ganadores ({winners}) no pueden igualar ni superar el máximo de participantes ({participants}).'**
  String lcValidateWinnersVsParticipants(int winners, int participants);

  /// No description provided for @lcValidateLocationRequired.
  ///
  /// In es, this message translates to:
  /// **'Selecciona la ubicación de la competencia presencial.'**
  String get lcValidateLocationRequired;

  /// No description provided for @lcValidateAddOneClue.
  ///
  /// In es, this message translates to:
  /// **'Agrega al menos una pista.'**
  String get lcValidateAddOneClue;

  /// No description provided for @lcValidateWriteClueForMinigame.
  ///
  /// In es, this message translates to:
  /// **'Escribe la pista del minijuego {index}.'**
  String lcValidateWriteClueForMinigame(int index);

  /// No description provided for @lcValidateSelectMinigame.
  ///
  /// In es, this message translates to:
  /// **'Selecciona al menos un minijuego permitido.'**
  String get lcValidateSelectMinigame;

  /// No description provided for @lcValidateAtLeastOneClue.
  ///
  /// In es, this message translates to:
  /// **'Debe haber al menos 1 pista.'**
  String get lcValidateAtLeastOneClue;

  /// No description provided for @lcChangesSaved.
  ///
  /// In es, this message translates to:
  /// **'Cambios guardados'**
  String get lcChangesSaved;

  /// No description provided for @lcErrorCouldNotCreate.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear la competencia.'**
  String get lcErrorCouldNotCreate;

  /// No description provided for @lcErrorSaving.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar: {error}'**
  String lcErrorSaving(String error);

  /// No description provided for @lcErrorCreating.
  ///
  /// In es, this message translates to:
  /// **'Error al crear: {error}'**
  String lcErrorCreating(String error);

  /// No description provided for @lcEditCompetitionTitle.
  ///
  /// In es, this message translates to:
  /// **'EDITAR COMPETENCIA'**
  String get lcEditCompetitionTitle;

  /// No description provided for @lcCreateCompetitionTitle.
  ///
  /// In es, this message translates to:
  /// **'CREAR COMPETENCIA'**
  String get lcCreateCompetitionTitle;

  /// No description provided for @lcTitleFieldLabel.
  ///
  /// In es, this message translates to:
  /// **'Título *'**
  String get lcTitleFieldLabel;

  /// No description provided for @lcDescriptionFieldLabel.
  ///
  /// In es, this message translates to:
  /// **'Descripción (opcional)'**
  String get lcDescriptionFieldLabel;

  /// No description provided for @lcSectionCompetitionType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de competencia'**
  String get lcSectionCompetitionType;

  /// No description provided for @lcSectionLocation.
  ///
  /// In es, this message translates to:
  /// **'Ubicación'**
  String get lcSectionLocation;

  /// No description provided for @lcSectionPowerStore.
  ///
  /// In es, this message translates to:
  /// **'Tienda de poderes'**
  String get lcSectionPowerStore;

  /// No description provided for @lcPowerStoreDescription.
  ///
  /// In es, this message translates to:
  /// **'Elige cómo comprarán poderes los jugadores. Los precios son los oficiales del juego y no se pueden modificar.'**
  String get lcPowerStoreDescription;

  /// No description provided for @lcStepperMaxParticipants.
  ///
  /// In es, this message translates to:
  /// **'Máx. participantes'**
  String get lcStepperMaxParticipants;

  /// No description provided for @lcStepperWinnersCount.
  ///
  /// In es, this message translates to:
  /// **'Cantidad de ganadores'**
  String get lcStepperWinnersCount;

  /// No description provided for @lcWinnersHint.
  ///
  /// In es, this message translates to:
  /// **'Siempre debe haber al menos un perdedor: los ganadores no pueden igualar ni superar a los participantes.'**
  String get lcWinnersHint;

  /// No description provided for @lcStepperNumberOfClues.
  ///
  /// In es, this message translates to:
  /// **'Número de pistas (máx {max})'**
  String lcStepperNumberOfClues(int max);

  /// No description provided for @lcSectionMinigames.
  ///
  /// In es, this message translates to:
  /// **'Minijuegos'**
  String get lcSectionMinigames;

  /// No description provided for @lcMinigamesDescription.
  ///
  /// In es, this message translates to:
  /// **'Activa los permitidos para tu competencia. Los marcados con 🔒 no están disponibles en el modo privado.'**
  String get lcMinigamesDescription;

  /// No description provided for @lcMinigamesRandomTitle.
  ///
  /// In es, this message translates to:
  /// **'Minijuegos aleatorios'**
  String get lcMinigamesRandomTitle;

  /// No description provided for @lcMinigamesRandomHint.
  ///
  /// In es, this message translates to:
  /// **'Cada pista recibe un minijuego al azar entre todos los disponibles.'**
  String get lcMinigamesRandomHint;

  /// No description provided for @lcMinigamesRandomAllNote.
  ///
  /// In es, this message translates to:
  /// **'🎲 Se usarán TODOS los minijuegos disponibles al azar. No necesitas elegir ninguno.'**
  String get lcMinigamesRandomAllNote;

  /// No description provided for @lcMinigamesSelectedCount.
  ///
  /// In es, this message translates to:
  /// **'Seleccionados: {selected}/{total}'**
  String lcMinigamesSelectedCount(int selected, int total);

  /// No description provided for @lcMinigamesCapReached.
  ///
  /// In es, this message translates to:
  /// **'Solo puedes elegir {count} (el número de pistas). Desmarca uno o activa los aleatorios.'**
  String lcMinigamesCapReached(int count);

  /// No description provided for @lcSectionClues.
  ///
  /// In es, this message translates to:
  /// **'Pistas'**
  String get lcSectionClues;

  /// No description provided for @lcCluesDescription.
  ///
  /// In es, this message translates to:
  /// **'Cada pista lleva a un minijuego. Escribe la pista que verán los jugadores para encontrarlo.'**
  String get lcCluesDescription;

  /// No description provided for @lcAddClueButton.
  ///
  /// In es, this message translates to:
  /// **'Agregar pista'**
  String get lcAddClueButton;

  /// No description provided for @lcMaxCluesButton.
  ///
  /// In es, this message translates to:
  /// **'Máximo {max} pistas'**
  String lcMaxCluesButton(int max);

  /// No description provided for @lcClueTileLabel.
  ///
  /// In es, this message translates to:
  /// **'Pista'**
  String get lcClueTileLabel;

  /// No description provided for @lcRemoveClueTooltip.
  ///
  /// In es, this message translates to:
  /// **'Quitar pista'**
  String get lcRemoveClueTooltip;

  /// No description provided for @lcClueForPlayersLabel.
  ///
  /// In es, this message translates to:
  /// **'Pista para los jugadores'**
  String get lcClueForPlayersLabel;

  /// No description provided for @lcTypeOnline.
  ///
  /// In es, this message translates to:
  /// **'Online'**
  String get lcTypeOnline;

  /// No description provided for @lcTypeOnSite.
  ///
  /// In es, this message translates to:
  /// **'Presencial'**
  String get lcTypeOnSite;

  /// No description provided for @lcStoreModeOnline.
  ///
  /// In es, this message translates to:
  /// **'Online'**
  String get lcStoreModeOnline;

  /// No description provided for @lcStoreModeOnlineHint.
  ///
  /// In es, this message translates to:
  /// **'Compra directa en la app'**
  String get lcStoreModeOnlineHint;

  /// No description provided for @lcStoreModeOnSite.
  ///
  /// In es, this message translates to:
  /// **'Presencial'**
  String get lcStoreModeOnSite;

  /// No description provided for @lcStoreModeOnSiteHint.
  ///
  /// In es, this message translates to:
  /// **'Escaneando el QR de tienda'**
  String get lcStoreModeOnSiteHint;

  /// No description provided for @lcSubmitSaving.
  ///
  /// In es, this message translates to:
  /// **'Guardando...'**
  String get lcSubmitSaving;

  /// No description provided for @lcSubmitCreating.
  ///
  /// In es, this message translates to:
  /// **'Creando...'**
  String get lcSubmitCreating;

  /// No description provided for @lcSubmitSaveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get lcSubmitSaveChanges;

  /// No description provided for @lcSubmitCreate.
  ///
  /// In es, this message translates to:
  /// **'Crear competencia'**
  String get lcSubmitCreate;

  /// No description provided for @lcCompetitionNoLongerAvailable.
  ///
  /// In es, this message translates to:
  /// **'Esta competencia ya no está disponible.'**
  String get lcCompetitionNoLongerAvailable;

  /// No description provided for @lcCanOnlyEditPending.
  ///
  /// In es, this message translates to:
  /// **'Solo puedes editar una competencia que aún no ha comenzado.'**
  String get lcCanOnlyEditPending;

  /// No description provided for @lcCouldNotOpenEdit.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la edición: {error}'**
  String lcCouldNotOpenEdit(String error);

  /// No description provided for @lcThisCompetitionFallback.
  ///
  /// In es, this message translates to:
  /// **'esta competencia'**
  String get lcThisCompetitionFallback;

  /// No description provided for @lcDeleteCompetitionTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar competencia?'**
  String get lcDeleteCompetitionTitle;

  /// No description provided for @lcDeleteCompetitionContent.
  ///
  /// In es, this message translates to:
  /// **'Se eliminará \"{title}\" de forma permanente, junto con sus participantes y resultados. Esta acción no se puede deshacer.'**
  String lcDeleteCompetitionContent(String title);

  /// No description provided for @lcCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get lcCancel;

  /// No description provided for @lcDelete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get lcDelete;

  /// No description provided for @lcCompetitionDeleted.
  ///
  /// In es, this message translates to:
  /// **'Competencia eliminada'**
  String get lcCompetitionDeleted;

  /// No description provided for @lcMyCompetitionsTitle.
  ///
  /// In es, this message translates to:
  /// **'MIS COMPETENCIAS'**
  String get lcMyCompetitionsTitle;

  /// No description provided for @lcEmptyStateTitle.
  ///
  /// In es, this message translates to:
  /// **'No estás en ninguna competencia'**
  String get lcEmptyStateTitle;

  /// No description provided for @lcEmptyStateSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Crea una competencia privada o únete con un PIN para verla aquí.'**
  String get lcEmptyStateSubtitle;

  /// No description provided for @lcCompetitionFallback.
  ///
  /// In es, this message translates to:
  /// **'Competencia'**
  String get lcCompetitionFallback;

  /// No description provided for @lcStatusActive.
  ///
  /// In es, this message translates to:
  /// **'EN CURSO'**
  String get lcStatusActive;

  /// No description provided for @lcStatusCompleted.
  ///
  /// In es, this message translates to:
  /// **'FINALIZADA'**
  String get lcStatusCompleted;

  /// No description provided for @lcStatusPending.
  ///
  /// In es, this message translates to:
  /// **'EN ESPERA'**
  String get lcStatusPending;

  /// No description provided for @lcWinnerLabel.
  ///
  /// In es, this message translates to:
  /// **'🏆 Ganador: {name}'**
  String lcWinnerLabel(String name);

  /// No description provided for @lcSeeResults.
  ///
  /// In es, this message translates to:
  /// **'🏆 Ver resultados'**
  String get lcSeeResults;

  /// No description provided for @lcWillBeDeletedSoon.
  ///
  /// In es, this message translates to:
  /// **'Se eliminará pronto (1 h tras finalizar).'**
  String get lcWillBeDeletedSoon;

  /// No description provided for @lcParticipantsCount.
  ///
  /// In es, this message translates to:
  /// **'{count} participantes'**
  String lcParticipantsCount(int count);

  /// No description provided for @lcEditCompetitionTooltip.
  ///
  /// In es, this message translates to:
  /// **'Editar competencia'**
  String get lcEditCompetitionTooltip;

  /// No description provided for @lcDeleteCompetitionTooltip.
  ///
  /// In es, this message translates to:
  /// **'Eliminar competencia'**
  String get lcDeleteCompetitionTooltip;

  /// No description provided for @lcJoinErrorEmptyPin.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un PIN o escanea un código QR.'**
  String get lcJoinErrorEmptyPin;

  /// No description provided for @lcJoinErrorNotFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontró ninguna competencia privada con ese código.'**
  String get lcJoinErrorNotFound;

  /// No description provided for @lcJoinTitle.
  ///
  /// In es, this message translates to:
  /// **'UNIRSE A COMPETENCIA'**
  String get lcJoinTitle;

  /// No description provided for @lcJoinSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Pídele el código al organizador o escanea el QR de la competencia.'**
  String get lcJoinSubtitle;

  /// No description provided for @lcJoinEnterPinLabel.
  ///
  /// In es, this message translates to:
  /// **'INGRESA EL PIN DE ACCESO'**
  String get lcJoinEnterPinLabel;

  /// No description provided for @lcJoinButton.
  ///
  /// In es, this message translates to:
  /// **'Unirse'**
  String get lcJoinButton;

  /// No description provided for @lcJoinOrDivider.
  ///
  /// In es, this message translates to:
  /// **'o'**
  String get lcJoinOrDivider;

  /// No description provided for @lcJoinScanQr.
  ///
  /// In es, this message translates to:
  /// **'Escanear QR'**
  String get lcJoinScanQr;

  /// No description provided for @lcHubTitle.
  ///
  /// In es, this message translates to:
  /// **'MODO LOCAL'**
  String get lcHubTitle;

  /// No description provided for @lcHubSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Competencias privadas para jugar con amigos.'**
  String get lcHubSubtitle;

  /// No description provided for @lcHubCreateTitle.
  ///
  /// In es, this message translates to:
  /// **'CREAR COMPETENCIA'**
  String get lcHubCreateTitle;

  /// No description provided for @lcHubCreateDescription.
  ///
  /// In es, this message translates to:
  /// **'Configura un torneo privado: pistas, minijuegos permitidos y código de acceso (PIN/QR).'**
  String get lcHubCreateDescription;

  /// No description provided for @lcHubJoinTitle.
  ///
  /// In es, this message translates to:
  /// **'UNIRSE A COMPETENCIA'**
  String get lcHubJoinTitle;

  /// No description provided for @lcHubJoinDescription.
  ///
  /// In es, this message translates to:
  /// **'Ingresa el PIN o escanea el QR que te compartió el organizador.'**
  String get lcHubJoinDescription;

  /// No description provided for @lcHubMineTitle.
  ///
  /// In es, this message translates to:
  /// **'MIS COMPETENCIAS'**
  String get lcHubMineTitle;

  /// No description provided for @lcHubMineDescription.
  ///
  /// In es, this message translates to:
  /// **'Vuelve a las competencias activas o mira al ganador de las que terminaron.'**
  String get lcHubMineDescription;

  /// No description provided for @wltUnknownError.
  ///
  /// In es, this message translates to:
  /// **'Error desconocido'**
  String get wltUnknownError;

  /// No description provided for @wltNotDefined.
  ///
  /// In es, this message translates to:
  /// **'No definido'**
  String get wltNotDefined;

  /// No description provided for @wltToLinkedStripeAccount.
  ///
  /// In es, this message translates to:
  /// **'A: Tu cuenta Stripe vinculada'**
  String get wltToLinkedStripeAccount;

  /// No description provided for @wltToStripe.
  ///
  /// In es, this message translates to:
  /// **'A: Stripe ({email})'**
  String wltToStripe(String email);

  /// No description provided for @wltToPaypal.
  ///
  /// In es, this message translates to:
  /// **'A: PayPal ({email})'**
  String wltToPaypal(String email);

  /// No description provided for @wltToBank.
  ///
  /// In es, this message translates to:
  /// **'A: {bankCode} - {phone}'**
  String wltToBank(String bankCode, String phone);

  /// No description provided for @svcEventFull.
  ///
  /// In es, this message translates to:
  /// **'La competencia ya alcanzó su cupo máximo.'**
  String get svcEventFull;

  /// No description provided for @svcEventCompleted.
  ///
  /// In es, this message translates to:
  /// **'Esta competencia ya finalizó.'**
  String get svcEventCompleted;

  /// No description provided for @svcEventNotFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontró la competencia.'**
  String get svcEventNotFound;

  /// No description provided for @svcAuthRequiredJoin.
  ///
  /// In es, this message translates to:
  /// **'Debes iniciar sesión para unirte.'**
  String get svcAuthRequiredJoin;

  /// No description provided for @svcCouldNotJoin.
  ///
  /// In es, this message translates to:
  /// **'No se pudo unir a la competencia.'**
  String get svcCouldNotJoin;

  /// No description provided for @svcNotEnoughParticipants.
  ///
  /// In es, this message translates to:
  /// **'Necesitas más participantes para iniciar: hay {participants} inscritos y necesitas al menos {minNeeded} participantes. Debe quedar al menos un perdedor. Comparte el PIN para que se unan más.'**
  String svcNotEnoughParticipants(int participants, int minNeeded);

  /// No description provided for @svcOnlyOwnerStart.
  ///
  /// In es, this message translates to:
  /// **'Solo el creador puede iniciar esta competencia.'**
  String get svcOnlyOwnerStart;

  /// No description provided for @svcAuthRequiredStart.
  ///
  /// In es, this message translates to:
  /// **'Debes iniciar sesión para iniciar la competencia.'**
  String get svcAuthRequiredStart;

  /// No description provided for @svcNotEligibleStart.
  ///
  /// In es, this message translates to:
  /// **'La competencia no se puede iniciar en su estado actual.'**
  String get svcNotEligibleStart;

  /// No description provided for @svcCouldNotStart.
  ///
  /// In es, this message translates to:
  /// **'No se pudo iniciar la competencia.'**
  String get svcCouldNotStart;

  /// No description provided for @svcOnlyOwnerDelete.
  ///
  /// In es, this message translates to:
  /// **'Solo el creador puede eliminar esta competencia.'**
  String get svcOnlyOwnerDelete;

  /// No description provided for @svcCannotDeleteEvent.
  ///
  /// In es, this message translates to:
  /// **'Esta competencia no se puede eliminar.'**
  String get svcCannotDeleteEvent;

  /// No description provided for @svcAuthRequiredDelete.
  ///
  /// In es, this message translates to:
  /// **'Debes iniciar sesión para eliminar la competencia.'**
  String get svcAuthRequiredDelete;

  /// No description provided for @svcCouldNotDelete.
  ///
  /// In es, this message translates to:
  /// **'No se pudo eliminar la competencia.'**
  String get svcCouldNotDelete;

  /// No description provided for @svcShieldBroken.
  ///
  /// In es, this message translates to:
  /// **'Escudo roto'**
  String get svcShieldBroken;

  /// No description provided for @svcNoPlayer.
  ///
  /// In es, this message translates to:
  /// **'Sin jugador'**
  String get svcNoPlayer;

  /// No description provided for @svcEverythingAtMax.
  ///
  /// In es, this message translates to:
  /// **'¡Todo está ya al máximo!'**
  String get svcEverythingAtMax;

  /// No description provided for @svcNotEnoughCoins.
  ///
  /// In es, this message translates to:
  /// **'Monedas insuficientes. Costo: {cost}, Tienes: {coins}'**
  String svcNotEnoughCoins(int cost, int coins);

  /// No description provided for @svcBulkPurchaseComplete.
  ///
  /// In es, this message translates to:
  /// **'Compra masiva completada. Ítems comprados: {count} por {cost} monedas.'**
  String svcBulkPurchaseComplete(int count, int cost);

  /// No description provided for @svcBulkPurchaseError.
  ///
  /// In es, this message translates to:
  /// **'Error durante la compra masiva: {error}'**
  String svcBulkPurchaseError(String error);

  /// No description provided for @svcARival.
  ///
  /// In es, this message translates to:
  /// **'Un rival'**
  String get svcARival;

  /// No description provided for @svcUnknownExecutionError.
  ///
  /// In es, this message translates to:
  /// **'Error desconocido tras ejecución'**
  String get svcUnknownExecutionError;

  /// No description provided for @svcBannedByAdmin.
  ///
  /// In es, this message translates to:
  /// **'Has sido baneado por un administrador.'**
  String get svcBannedByAdmin;

  /// No description provided for @svcSessionOnAnotherDevice.
  ///
  /// In es, this message translates to:
  /// **'Tu sesión se inició en otro dispositivo.'**
  String get svcSessionOnAnotherDevice;

  /// No description provided for @svcConnectionError.
  ///
  /// In es, this message translates to:
  /// **'Error de conexión: {error}'**
  String svcConnectionError(String error);

  /// No description provided for @svcErrorStatusData.
  ///
  /// In es, this message translates to:
  /// **'Error {status}: {data}'**
  String svcErrorStatusData(String status, String data);

  /// No description provided for @svcErrorFunctionException.
  ///
  /// In es, this message translates to:
  /// **'Error: {details} ({reasonPhrase})'**
  String svcErrorFunctionException(String details, String reasonPhrase);

  /// No description provided for @svcException.
  ///
  /// In es, this message translates to:
  /// **'Excepción: {error}'**
  String svcException(String error);

  /// No description provided for @svcErrorStatus.
  ///
  /// In es, this message translates to:
  /// **'Error {status}'**
  String svcErrorStatus(String status);

  /// No description provided for @svcNetworkError.
  ///
  /// In es, this message translates to:
  /// **'Error de red: {error}'**
  String svcNetworkError(String error);

  /// No description provided for @svcSessionExpired.
  ///
  /// In es, this message translates to:
  /// **'La sesión expiró. Por favor inicia sesión de nuevo.'**
  String get svcSessionExpired;

  /// No description provided for @svcFailedToStartGame.
  ///
  /// In es, this message translates to:
  /// **'No se pudo iniciar el juego: {status}'**
  String svcFailedToStartGame(String status);

  /// No description provided for @svcUserNotAuthenticated.
  ///
  /// In es, this message translates to:
  /// **'Usuario no autenticado'**
  String get svcUserNotAuthenticated;

  /// No description provided for @svcUnknownResetError.
  ///
  /// In es, this message translates to:
  /// **'Error desconocido al reiniciar evento'**
  String get svcUnknownResetError;

  /// No description provided for @svcEventNotFoundStream.
  ///
  /// In es, this message translates to:
  /// **'Evento no encontrado'**
  String get svcEventNotFoundStream;

  /// No description provided for @svcRpcReturnedFalse.
  ///
  /// In es, this message translates to:
  /// **'La función RPC retornó false (no se encontró el registro o falló)'**
  String get svcRpcReturnedFalse;

  /// No description provided for @svcUnknownUser.
  ///
  /// In es, this message translates to:
  /// **'Usuario desconocido'**
  String get svcUnknownUser;

  /// No description provided for @svcDistributionCompleted.
  ///
  /// In es, this message translates to:
  /// **'Distribución completada'**
  String get svcDistributionCompleted;

  /// No description provided for @svcUnknownError.
  ///
  /// In es, this message translates to:
  /// **'Error desconocido'**
  String get svcUnknownError;

  /// No description provided for @svcConnectionOrRpcError.
  ///
  /// In es, this message translates to:
  /// **'Error de conexión o RPC: {error}'**
  String svcConnectionOrRpcError(String error);

  /// No description provided for @svcPlayerNotFoundInEvent.
  ///
  /// In es, this message translates to:
  /// **'Jugador no encontrado en el evento'**
  String get svcPlayerNotFoundInEvent;

  /// No description provided for @svcNoAuthenticatedAdmin.
  ///
  /// In es, this message translates to:
  /// **'No hay un administrador autenticado'**
  String get svcNoAuthenticatedAdmin;

  /// No description provided for @svcPowerNotFoundInDb.
  ///
  /// In es, this message translates to:
  /// **'Poder \"{powerSlug}\" no encontrado en la base de datos.'**
  String svcPowerNotFoundInDb(String powerSlug);

  /// No description provided for @svcUser.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get svcUser;

  /// No description provided for @svcPlayerFallback.
  ///
  /// In es, this message translates to:
  /// **'Jugador'**
  String get svcPlayerFallback;

  /// No description provided for @svcBettor.
  ///
  /// In es, this message translates to:
  /// **'Apostador'**
  String get svcBettor;

  /// No description provided for @svcWinner.
  ///
  /// In es, this message translates to:
  /// **'Ganador'**
  String get svcWinner;

  /// No description provided for @svcInvalidWinnersCount.
  ///
  /// In es, this message translates to:
  /// **'configuredWinners debe ser 1, 2 o 3 (recibido: {received}).'**
  String svcInvalidWinnersCount(int received);

  /// No description provided for @svcWinnersMustBeLessThanMax.
  ///
  /// In es, this message translates to:
  /// **'En competencias privadas los ganadores ({winners}) deben ser menos que el máximo de participantes ({maxParticipants}).'**
  String svcWinnersMustBeLessThanMax(int winners, int maxParticipants);

  /// No description provided for @svcAccountNotActive.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta aún no está activa. Por favor verifica tu correo electrónico.'**
  String get svcAccountNotActive;

  /// No description provided for @svcCommunicationError.
  ///
  /// In es, this message translates to:
  /// **'Error de comunicación: el servidor envió una respuesta con formato inválido. ({message})'**
  String svcCommunicationError(String message);

  /// No description provided for @svcIncorrectEmailOrPassword.
  ///
  /// In es, this message translates to:
  /// **'Correo o contraseña incorrectos. Verifica tus credenciales e inténtalo de nuevo.'**
  String get svcIncorrectEmailOrPassword;

  /// No description provided for @svcIncorrectPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña incorrecta. Verifica e inténtalo de nuevo.'**
  String get svcIncorrectPassword;

  /// No description provided for @svcIdAlreadyRegistered.
  ///
  /// In es, this message translates to:
  /// **'Esta cédula ya está registrada. Por favor prueba con otra.'**
  String get svcIdAlreadyRegistered;

  /// No description provided for @svcPhoneAlreadyRegistered.
  ///
  /// In es, this message translates to:
  /// **'Este número de teléfono ya está registrado. Por favor prueba con otro.'**
  String get svcPhoneAlreadyRegistered;

  /// No description provided for @svcInvalidIdFormat.
  ///
  /// In es, this message translates to:
  /// **'Formato de cédula inválido. Usa V12345678 o E12345678.'**
  String get svcInvalidIdFormat;

  /// No description provided for @svcInvalidPhoneFormat.
  ///
  /// In es, this message translates to:
  /// **'Formato de teléfono inválido. Usa formato internacional (+584121234567) o local (04121234567).'**
  String get svcInvalidPhoneFormat;

  /// No description provided for @svcEmailAlreadyRegistered.
  ///
  /// In es, this message translates to:
  /// **'Este correo ya está registrado. Por favor inicia sesión.'**
  String get svcEmailAlreadyRegistered;

  /// No description provided for @svcRegistrationCouldNotComplete.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar el registro. La cédula o el teléfono ya están en uso por otra cuenta.'**
  String get svcRegistrationCouldNotComplete;

  /// No description provided for @svcNoAccountWithEmail.
  ///
  /// In es, this message translates to:
  /// **'No se encontró ninguna cuenta con este correo electrónico.'**
  String get svcNoAccountWithEmail;

  /// No description provided for @svcPasswordMinLength.
  ///
  /// In es, this message translates to:
  /// **'La contraseña debe tener al menos 6 caracteres.'**
  String get svcPasswordMinLength;

  /// No description provided for @svcConnectionErrorRetry.
  ///
  /// In es, this message translates to:
  /// **'Error de conexión. Verifica tu internet e inténtalo de nuevo.'**
  String get svcConnectionErrorRetry;

  /// No description provided for @svcMustConfirmEmail.
  ///
  /// In es, this message translates to:
  /// **'Debes confirmar tu correo electrónico antes de iniciar sesión.'**
  String get svcMustConfirmEmail;

  /// No description provided for @svcTooManyAttempts.
  ///
  /// In es, this message translates to:
  /// **'Demasiados intentos. Espera unos minutos antes de intentarlo de nuevo.'**
  String get svcTooManyAttempts;

  /// No description provided for @svcNewPasswordMustDiffer.
  ///
  /// In es, this message translates to:
  /// **'La nueva contraseña debe ser diferente de la anterior.'**
  String get svcNewPasswordMustDiffer;

  /// No description provided for @svcAccountSuspended.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta ha sido suspendida permanentemente.'**
  String get svcAccountSuspended;

  /// No description provided for @gmPdfAccessPin.
  ///
  /// In es, this message translates to:
  /// **'PIN de acceso: {pin}'**
  String gmPdfAccessPin(String pin);

  /// No description provided for @gmPowersStore.
  ///
  /// In es, this message translates to:
  /// **'Tienda de poderes'**
  String get gmPowersStore;

  /// No description provided for @gmStoreQrHint.
  ///
  /// In es, this message translates to:
  /// **'Coloca este QR en el punto de venta para entrar a la tienda.'**
  String get gmStoreQrHint;

  /// No description provided for @gmClueNumber.
  ///
  /// In es, this message translates to:
  /// **'Pista {number}'**
  String gmClueNumber(String number);

  /// No description provided for @gmPdfGenerationError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo generar el PDF: {error}'**
  String gmPdfGenerationError(String error);

  /// No description provided for @gmConfirmStartAloneBody.
  ///
  /// In es, this message translates to:
  /// **'Vas a iniciar la competencia tú solo. Aún no se ha unido nadie más.\n\n¿Deseas comenzar de todas formas?'**
  String get gmConfirmStartAloneBody;

  /// No description provided for @gmConfirmStartWithOthersBody.
  ///
  /// In es, this message translates to:
  /// **'Se unirán {count} {count, plural, one{jugador} other{jugadores}} además de ti.\n\nUna vez iniciada, el juego comenzará para todos. ¿Seguro que quieres iniciar?'**
  String gmConfirmStartWithOthersBody(int count);

  /// No description provided for @gmStartCompetitionQuestion.
  ///
  /// In es, this message translates to:
  /// **'¿Iniciar competencia?'**
  String get gmStartCompetitionQuestion;

  /// No description provided for @gmYesStart.
  ///
  /// In es, this message translates to:
  /// **'Sí, iniciar'**
  String get gmYesStart;

  /// No description provided for @gmNotEnoughParticipantsTitle.
  ///
  /// In es, this message translates to:
  /// **'Faltan participantes'**
  String get gmNotEnoughParticipantsTitle;

  /// No description provided for @gmNotEnoughParticipantsBody.
  ///
  /// In es, this message translates to:
  /// **'Hay {participants} {participants, plural, one{participante} other{participantes}} y configuraste {winners} {winners, plural, one{ganador} other{ganadores}}.\n\nSiempre debe quedar al menos un perdedor, así que necesitas al menos {needed} participantes para iniciar. Comparte el PIN o el QR para que se unan más jugadores.'**
  String gmNotEnoughParticipantsBody(int participants, int winners, int needed);

  /// No description provided for @gmCouldNotStart.
  ///
  /// In es, this message translates to:
  /// **'No se pudo iniciar: {error}'**
  String gmCouldNotStart(String error);

  /// No description provided for @gmAccessCode.
  ///
  /// In es, this message translates to:
  /// **'CÓDIGO DE ACCESO'**
  String get gmAccessCode;

  /// No description provided for @gmPinCopied.
  ///
  /// In es, this message translates to:
  /// **'PIN copiado'**
  String get gmPinCopied;

  /// No description provided for @gmCopyPin.
  ///
  /// In es, this message translates to:
  /// **'Copiar PIN'**
  String get gmCopyPin;

  /// No description provided for @gmShareCodeHint.
  ///
  /// In es, this message translates to:
  /// **'Comparte este código o QR para que se unan los participantes.'**
  String get gmShareCodeHint;

  /// No description provided for @gmEnrolledCount.
  ///
  /// In es, this message translates to:
  /// **'INSCRITOS ({count})'**
  String gmEnrolledCount(String count);

  /// No description provided for @gmNobodyJoinedYet.
  ///
  /// In es, this message translates to:
  /// **'Aún no se ha unido nadie. Puedes iniciar aunque estés solo.'**
  String get gmNobodyJoinedYet;

  /// No description provided for @gmMoreCount.
  ///
  /// In es, this message translates to:
  /// **'+{count} más'**
  String gmMoreCount(String count);

  /// No description provided for @gmGeneratingPdf.
  ///
  /// In es, this message translates to:
  /// **'Generando PDF...'**
  String get gmGeneratingPdf;

  /// No description provided for @gmDownloadAccessPdf.
  ///
  /// In es, this message translates to:
  /// **'Descargar PDF de acceso'**
  String get gmDownloadAccessPdf;

  /// No description provided for @gmDownloadCluePdf.
  ///
  /// In es, this message translates to:
  /// **'Descargar QRs de pista (PDF)'**
  String get gmDownloadCluePdf;

  /// No description provided for @gmEnrolledLabel.
  ///
  /// In es, this message translates to:
  /// **'INSCRITOS: {count}'**
  String gmEnrolledLabel(String count);

  /// No description provided for @gmStayTunedHint.
  ///
  /// In es, this message translates to:
  /// **'Manténte atento, la partida está por comenzar.'**
  String get gmStayTunedHint;

  /// No description provided for @gmStarting.
  ///
  /// In es, this message translates to:
  /// **'INICIANDO...'**
  String get gmStarting;

  /// No description provided for @gmStartCompetition.
  ///
  /// In es, this message translates to:
  /// **'INICIAR COMPETENCIA'**
  String get gmStartCompetition;

  /// No description provided for @gmDevSkipWait.
  ///
  /// In es, this message translates to:
  /// **'DEV: Saltar Espera'**
  String get gmDevSkipWait;

  /// No description provided for @gmBuyAllDev.
  ///
  /// In es, this message translates to:
  /// **'Comprar Todo (DEV)'**
  String get gmBuyAllDev;

  /// No description provided for @admMaxCluesInvalid.
  ///
  /// In es, this message translates to:
  /// **'Máximo de pistas inválido (mínimo 1)'**
  String get admMaxCluesInvalid;

  /// No description provided for @admSelectAtLeastOneMinigame.
  ///
  /// In es, this message translates to:
  /// **'Selecciona al menos un minijuego para las competencias privadas'**
  String get admSelectAtLeastOneMinigame;

  /// No description provided for @admErrorWithMessage.
  ///
  /// In es, this message translates to:
  /// **'Error: {message}'**
  String admErrorWithMessage(String message);

  /// No description provided for @admExchangeRateHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 56.50'**
  String get admExchangeRateHint;

  /// No description provided for @admPerOneUsd.
  ///
  /// In es, this message translates to:
  /// **'por 1 USD'**
  String get admPerOneUsd;

  /// No description provided for @admGatewayFeeHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 3.0'**
  String get admGatewayFeeHint;

  /// No description provided for @admBankCodeHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 0134'**
  String get admBankCodeHint;

  /// No description provided for @admIdCardHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 12345678'**
  String get admIdCardHint;

  /// No description provided for @admPhoneHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: 04121234567'**
  String get admPhoneHint;

  /// No description provided for @admPrivateMinigamesDesc.
  ///
  /// In es, this message translates to:
  /// **'Define qué minijuegos estarán disponibles para los usuarios que creen competencias privadas. Los no seleccionados aparecerán bloqueados (🔒).'**
  String get admPrivateMinigamesDesc;

  /// No description provided for @admMaxCluesLabel.
  ///
  /// In es, this message translates to:
  /// **'Máximo de pistas por competencia'**
  String get admMaxCluesLabel;

  /// No description provided for @admMinimumOne.
  ///
  /// In es, this message translates to:
  /// **'Mínimo 1'**
  String get admMinimumOne;

  /// No description provided for @admAvailableMinigames.
  ///
  /// In es, this message translates to:
  /// **'Minijuegos disponibles'**
  String get admAvailableMinigames;

  /// No description provided for @admSelectedCount.
  ///
  /// In es, this message translates to:
  /// **'({count} seleccionados)'**
  String admSelectedCount(int count);

  /// No description provided for @admCloversAmount.
  ///
  /// In es, this message translates to:
  /// **'Tréboles: {amount}'**
  String admCloversAmount(String amount);

  /// No description provided for @admNoOrders.
  ///
  /// In es, this message translates to:
  /// **'No hay órdenes'**
  String get admNoOrders;

  /// No description provided for @admNoOrdersWithStatus.
  ///
  /// In es, this message translates to:
  /// **'No hay órdenes con estado \"{status}\"'**
  String admNoOrdersWithStatus(String status);

  /// No description provided for @admQrHintLabel.
  ///
  /// In es, this message translates to:
  /// **'Pista: {hint}'**
  String admQrHintLabel(String hint);

  /// No description provided for @admQrScanToAccess.
  ///
  /// In es, this message translates to:
  /// **'Escanea este código para acceder'**
  String get admQrScanToAccess;

  /// No description provided for @admPrintButton.
  ///
  /// In es, this message translates to:
  /// **'IMPRIMIR'**
  String get admPrintButton;

  /// No description provided for @admSaveButton.
  ///
  /// In es, this message translates to:
  /// **'GUARDAR'**
  String get admSaveButton;

  /// No description provided for @admDoneButton.
  ///
  /// In es, this message translates to:
  /// **'LISTO'**
  String get admDoneButton;

  /// No description provided for @authxResend.
  ///
  /// In es, this message translates to:
  /// **'REENVIAR'**
  String get authxResend;

  /// No description provided for @authxErrorWithDetail.
  ///
  /// In es, this message translates to:
  /// **'Error: {detail}'**
  String authxErrorWithDetail(String detail);

  /// Botón de login con Hubmy (solo web)
  ///
  /// In es, this message translates to:
  /// **'ENTRAR CON HUBMY'**
  String get hubmyLoginButton;

  /// Ayuda bajo el email bloqueado de una cuenta de Hubmy
  ///
  /// In es, this message translates to:
  /// **'Gestionado por Hubmy'**
  String get hubmyManagedEmail;

  /// ELIMINAR no se traduce: auth-service lo compara literal
  ///
  /// In es, this message translates to:
  /// **'Escribe ELIMINAR para confirmar:'**
  String get hubmyDeletePrompt;

  /// ELIMINAR no se traduce: auth-service lo compara literal
  ///
  /// In es, this message translates to:
  /// **'Escribe ELIMINAR para confirmar'**
  String get hubmyDeleteConfirmError;

  /// No description provided for @hubmyProfileCompletionDescription.
  ///
  /// In es, this message translates to:
  /// **'Entraste con Hubmy. Para jugar y cobrar premios necesitamos completar tu perfil con estos datos.'**
  String get hubmyProfileCompletionDescription;

  /// No description provided for @hubmyIdDigitsRange.
  ///
  /// In es, this message translates to:
  /// **'Debe tener entre 6 y 9 dígitos'**
  String get hubmyIdDigitsRange;

  /// No description provided for @hubmyConnectedBadge.
  ///
  /// In es, this message translates to:
  /// **'Cuenta Hubmy conectada'**
  String get hubmyConnectedBadge;

  /// No description provided for @hubmyProfileDocumentSection.
  ///
  /// In es, this message translates to:
  /// **'Documento de identidad'**
  String get hubmyProfileDocumentSection;

  /// No description provided for @hubmyProfilePhoneSection.
  ///
  /// In es, this message translates to:
  /// **'Teléfono de contacto'**
  String get hubmyProfilePhoneSection;

  /// No description provided for @phoneRequired.
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu número de teléfono'**
  String get phoneRequired;

  /// No description provided for @phoneMinDigits.
  ///
  /// In es, this message translates to:
  /// **'Mínimo {count} dígitos'**
  String phoneMinDigits(int count);

  /// No description provided for @hubmyErrorUnavailable.
  ///
  /// In es, this message translates to:
  /// **'El login con Hubmy no está disponible.'**
  String get hubmyErrorUnavailable;

  /// No description provided for @hubmyErrorInvalidResponse.
  ///
  /// In es, this message translates to:
  /// **'Respuesta de Hubmy inválida. Intenta de nuevo.'**
  String get hubmyErrorInvalidResponse;

  /// No description provided for @hubmyErrorStateMismatch.
  ///
  /// In es, this message translates to:
  /// **'La respuesta de Hubmy no corresponde a este intento de login. Intenta de nuevo.'**
  String get hubmyErrorStateMismatch;

  /// No description provided for @hubmyErrorMissingSession.
  ///
  /// In es, this message translates to:
  /// **'Hubmy no devolvió una sesión válida.'**
  String get hubmyErrorMissingSession;

  /// No description provided for @hubmyErrorAccessExpired.
  ///
  /// In es, this message translates to:
  /// **'El acceso de Hubmy expiró o ya fue usado. Intenta de nuevo.'**
  String get hubmyErrorAccessExpired;

  /// No description provided for @hubmyErrorSignInFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo iniciar sesión con Hubmy.'**
  String get hubmyErrorSignInFailed;

  /// No description provided for @hubmyErrorNotBetaTester.
  ///
  /// In es, this message translates to:
  /// **'MapHunter está en revisión en Hubmy y tu cuenta no está habilitada como beta tester.'**
  String get hubmyErrorNotBetaTester;

  /// No description provided for @hubmyErrorSessionInvalid.
  ///
  /// In es, this message translates to:
  /// **'La sesión de Hubmy expiró o no es válida. Intenta de nuevo.'**
  String get hubmyErrorSessionInvalid;

  /// No description provided for @hubmyErrorEmailMissing.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta de Hubmy no tiene un correo asociado.'**
  String get hubmyErrorEmailMissing;

  /// No description provided for @hubmyErrorEmailNotVerified.
  ///
  /// In es, this message translates to:
  /// **'Verifica tu correo en Hubmy para poder entrar a MapHunter.'**
  String get hubmyErrorEmailNotVerified;

  /// No description provided for @hubmyErrorAccountLinkedElsewhere.
  ///
  /// In es, this message translates to:
  /// **'Este correo ya está vinculado a otra cuenta de Hubmy.'**
  String get hubmyErrorAccountLinkedElsewhere;

  /// No description provided for @hubmyErrorBanned.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta ha sido suspendida permanentemente.'**
  String get hubmyErrorBanned;

  /// No description provided for @hubmyErrorUnknown.
  ///
  /// In es, this message translates to:
  /// **'No se pudo iniciar sesión con Hubmy ({code}). Intenta de nuevo.'**
  String hubmyErrorUnknown(String code);

  /// No description provided for @svcNotEnoughCloversDetail.
  ///
  /// In es, this message translates to:
  /// **'No tienes suficientes tréboles (tienes: {available}, necesitas: {required})'**
  String svcNotEnoughCloversDetail(String available, String required);

  /// No description provided for @svcNoServerResponse.
  ///
  /// In es, this message translates to:
  /// **'No se recibió respuesta del servidor'**
  String get svcNoServerResponse;

  /// No description provided for @svcInvalidServerJson.
  ///
  /// In es, this message translates to:
  /// **'Respuesta inválida del servidor: se esperaba JSON'**
  String get svcInvalidServerJson;

  /// No description provided for @svcMissingRefreshToken.
  ///
  /// In es, this message translates to:
  /// **'La sesión no contiene un token de actualización válido'**
  String get svcMissingRefreshToken;

  /// No description provided for @svcNoUserInfo.
  ///
  /// In es, this message translates to:
  /// **'No se recibió información del usuario'**
  String get svcNoUserInfo;

  /// No description provided for @svcNoValidSession.
  ///
  /// In es, this message translates to:
  /// **'No se recibió una sesión válida'**
  String get svcNoValidSession;

  /// No description provided for @svcAccessDeniedInsufficientPermissions.
  ///
  /// In es, this message translates to:
  /// **'Acceso denegado: permisos insuficientes.'**
  String get svcAccessDeniedInsufficientPermissions;

  /// No description provided for @reasonWithNoLivesLeft.
  ///
  /// In es, this message translates to:
  /// **'{reason} - Sin vidas.'**
  String reasonWithNoLivesLeft(String reason);

  /// No description provided for @minigameLockedTitle.
  ///
  /// In es, this message translates to:
  /// **'Minijuego bloqueado'**
  String get minigameLockedTitle;

  /// No description provided for @minigameNotEnabledInPrivateCompetition.
  ///
  /// In es, this message translates to:
  /// **'Este minijuego no está habilitado en esta competencia privada.'**
  String get minigameNotEnabledInPrivateCompetition;

  /// No description provided for @understoodSentenceCase.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get understoodSentenceCase;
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
