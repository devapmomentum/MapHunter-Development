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
  /// **'Idioma cambiado a EspaÃ±ol'**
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
  /// **'CONTRASEÃ‘A'**
  String get passwordLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿Â¿Olvidaste tu contraseÃ±a?'**
  String get forgotPassword;

  ///
  ///
  /// In es, this message translates to:
  /// **'INICIAR SESIÃ“N'**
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
  /// **'Â¡Â¡La carrera comienza! ðŸƒðŸ’¨'**
  String get raceStart;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Â¡META ALCANZADA! ðŸŽ‰'**
  String get raceFinish;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Vas LÃDER! ðŸ†'**
  String get raceLeader;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Te estÃ¡s acercando!'**
  String get raceClose;

  /// Progreso en la carrera actual
  ///
  /// In es, this message translates to:
  /// **'Pista {current} de {total}. Â¡Sigue asÃ­! ðŸš€'**
  String raceProgress(String current, String total);

  ///
  ///
  /// In es, this message translates to:
  /// **'OBJETIVO'**
  String get objective;

  ///
  ///
  /// In es, this message translates to:
  /// **'Encuentra la ubicaciÃ³n...'**
  String get findLocation;

  ///
  ///
  /// In es, this message translates to:
  /// **'Buscando seÃ±al GPS... Esto puede tardar unos segundos dependiendo de tu ubicaciÃ³n.'**
  String get searchingGps;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR AHORA'**
  String get scanNow;

  ///
  ///
  /// In es, this message translates to:
  /// **'Calibrando brÃºjula...,Descifrando mapas antiguos...,Escondiendo tesoros...,Convocando a los espÃ­ritus...,Afilando espadas...'**
  String get loadingPhrases;

  ///
  ///
  /// In es, this message translates to:
  /// **'BÃºsqueda del tesoro â˜˜ï¸'**
  String get treasureHunt;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu email'**
  String get emailHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Email invÃ¡lido'**
  String get emailInvalid;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu contraseÃ±a'**
  String get passwordHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'MÃ­nimo 6 caracteres'**
  String get passwordTooShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡BIENVENIDO AGENTE!'**
  String get tutorialWelcomeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'EstÃ¡s dentro del Protocolo Asthoria. Tu objetivo: recolectar los TrÃ©boles Dorados antes que tus rivales.'**
  String get tutorialWelcomeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTA ES TU BASE'**
  String get tutorialBaseTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'AquÃ­ verÃ¡s tu progreso, vidas y el acceso a todas las secciones del sistema: Pistas, Inventario y Ranking.'**
  String get tutorialBaseDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'RUIDO EN EL MAPA'**
  String get tutorialCluesTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cada punto el mapa es una pista. Algunas son online (hackeo directo) y otras fÃ­sicas (debes buscar el QR real).'**
  String get tutorialCluesDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'LA CARRERA'**
  String get tutorialRaceTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Observa la pista superior: muestra en tiempo real tu posiciÃ³n respecto a los demÃ¡s jugadores. Â¡No te dejes alcanzar!'**
  String get tutorialRaceDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'MERCADO DE PODERES'**
  String get tutorialShopTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Usa tus monedas para comprar ventajas tÃ¡cticas. Los Escudos bloquean ataques y los Sabotajes frenan a otros.'**
  String get tutorialShopDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'TU ARSENAL'**
  String get tutorialArsenalTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Desde aquÃ­ puedes activar tus poderes. Toca un Ã­tem para usarlo en el momento justo del juego.'**
  String get tutorialArsenalDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMA DE HACKEO'**
  String get tutorialHackTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cada pista es una misiÃ³n diferente. ResuÃ©lvelo rÃ¡pido para obtener el TrÃ©bol Dorado de esta zona.'**
  String get tutorialHackDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ZONA DE PELIGRO'**
  String get tutorialDangerTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si fallas o el tiempo se acaba, perderÃ¡s una vida. Al llegar a 0 vidas, quedarÃ¡s fuera de la pista temporalmente.'**
  String get tutorialDangerDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'TABLA DE LÃDERES'**
  String get tutorialRankingTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'AquÃ­ verÃ¡s quiÃ©n domina la ciudad. El XP acumulado determina tu nivel y prestigio como Agente.'**
  String get tutorialRankingDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'PANTALLA DE ESCENARIOS'**
  String get tutorialScenariosTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'AquÃ­ aparecen todos los eventos disponibles. Selecciona uno para entrar a la carrera.'**
  String get tutorialScenariosDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTADO DEL EVENTO'**
  String get tutorialEventStatusTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los eventos pueden estar ACTIVOS (puedes jugar ya), PENDIENTES (aÃºn no comienzan) o COMPLETADOS (ya finalizaron).'**
  String get tutorialEventStatusDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'GEOLOCALIZACIÃ“N'**
  String get tutorialGeoTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Algunos eventos requieren que estÃ©s cerca del lugar fÃ­sico para poder entrar. Si aparece \'Fuera de Rango\', acÃ©rcate al punto de inicio.'**
  String get tutorialGeoDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONGELADO/DESCONGELADO'**
  String get tutorialFrozenTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si un evento aparece congelado (con icono de candado), significa que aÃºn no cumples los requisitos para entrar (puede ser por distancia, cupo lleno, o que aÃºn no inicia).'**
  String get tutorialFrozenDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SELECCIÃ“N DE MODO'**
  String get tutorialModeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'MapHunter tiene dos modos de juego: PRESENCIAL (debes estar en el lugar fÃ­sico) y ONLINE (juega desde cualquier parte).'**
  String get tutorialModeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO PRESENCIAL'**
  String get tutorialPresentialTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Este modo requiere que estÃ©s fÃ­sicamente en los lugares de las pistas. Usa tu GPS para navegar y encontrar los cÃ³digos QR reales.'**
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
  /// **'SISTEMA FRÃO/CALIENTE'**
  String get tutorialHotColdTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'En modo presencial, tu pantalla te dirÃ¡ quÃ© tan cerca estÃ¡s del cÃ³digo QR. Sigue las indicaciones de temperatura para encontrarlo.'**
  String get tutorialHotColdDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'NAVEGANDO AL OBJETIVO'**
  String get tutorialNavigationTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONGELADO significa muy lejos (500m+), FRÃO (200m+), TIBIO (50m+), CALIENTE (10m+). Cuando veas \'Â¡AQUÃ ESTÃ!\' significa que llegaste.'**
  String get tutorialNavigationDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'EN LA ZONA'**
  String get tutorialInZoneTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cuando estÃ©s a menos de 20 metros, aparecerÃ¡ el botÃ³n \'ESCANEAR AHORA\'. Busca el cÃ³digo QR fÃ­sico y escanÃ©alo para desbloquear el evento.'**
  String get tutorialInZoneDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEANDO PISTAS'**
  String get tutorialClueScannerTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ya estÃ¡s en el juego. Cada punto del mapa es una pista que debes completar. Navega hacia ella usando el sistema frÃ­o/caliente.'**
  String get tutorialClueScannerDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'LLEGASTE A LA ZONA'**
  String get tutorialLlegasteTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cuando estÃ©s cerca (menos de 35m), aparecerÃ¡ el botÃ³n \'ESCANEAR CÃ“DIGO\'. Busca el QR fÃ­sico y escanÃ©alo para desbloquear el misiÃ³n.'**
  String get tutorialLlegasteDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMPLETA EL DESAFÃO'**
  String get tutorialChallengeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'DespuÃ©s de escanear, resolverÃ¡s una misiÃ³n. Â¡Si la completas, ganas el TrÃ©bol Dorado de esa pista! Â¡Cuidado con tus vidasÃ­!'**
  String get tutorialChallengeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTÃS OBSERVANDO'**
  String get tutorialSpectatorTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'En el modo espectador puedes seguir la carrera de otros jugadores en tiempo real. Â¡Elige a tu favorito!'**
  String get tutorialSpectatorDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'POTE DE APUESTAS'**
  String get tutorialBettingTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Puedes apostar trÃ©boles a tu jugador favorito. Si Ã©l gana, tÃº tambiÃ©n ganas. Â¡Mira cÃ³mo sube el premio total!'**
  String get tutorialBettingDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SABOTAJE TÃCTICO'**
  String get tutorialSabotageTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Desde la tienda de espectador puedes comprar poderes para frenar a los jugadores que no quieres que ganen. Â¡TÃº controlas el caos!'**
  String get tutorialSabotageDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'EL PODIO'**
  String get tutorialPodioTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sigue el ranking en tiempo real. Los tres primeros lugares recibirÃ¡n los mayores premios del evento.'**
  String get tutorialPodioDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡MisiÃ³n completada!'**
  String get minigameSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'MISIÃ“N'**
  String get minijuego;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡FALLASTE!'**
  String get minigameFailure;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Se acabÃ³ el tiempo!'**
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
  /// **'ATRÃS'**
  String get back;

  ///
  ///
  /// In es, this message translates to:
  /// **'SIGUIENTE'**
  String get next;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡LISTO PARA JUGAR!'**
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
  /// **'POSICIÃ“N EN CARRERA'**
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
  /// **'Â¡CONGELADO!'**
  String get frozenEffectTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'FRÃO'**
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
  /// **'Â¡AQUÃ ESTÃ!'**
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
  /// **'ESCANEAR CÃ“DIGO'**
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
  /// **'Â¿QuÃ© deseas hacer?'**
  String get whatDoYouWantToDo;

  ///
  ///
  /// In es, this message translates to:
  /// **'CAMBIAR MODO'**
  String get changeMode;

  /// No description provided for @logout.
  ///
  /// In es, this message translates to:
  /// **'CERRAR SESIÃ“N'**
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
  /// **'TrÃ©boles'**
  String get clovers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ganados'**
  String get won;

  ///
  ///
  /// In es, this message translates to:
  /// **'VISUALIZACIÃ“N'**
  String get visualization;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tema AutomÃ¡tico'**
  String get autoTheme;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cambia segÃºn la hora del dÃ­a'**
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
  /// **'GESTIÃ“N DE PERFIL'**
  String get profileManagement;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cambiar Personaje / Avatar'**
  String get changeAvatar;

  ///
  ///
  /// In es, this message translates to:
  /// **'Editar InformaciÃ³n'**
  String get editInfo;

  ///
  ///
  /// In es, this message translates to:
  /// **'Panel de AdministraciÃ³n'**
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
  /// **'Para dudas tÃ©cnicas o problemas con tu cuenta, contacta a nuestro equipo de soporte.'**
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
  /// **'Â¿No tienes cuenta? '**
  String get dontHaveAccount;

  ///
  ///
  /// In es, this message translates to:
  /// **'RegÃ­strate'**
  String get register;

  ///
  ///
  /// In es, this message translates to:
  /// **'SELECCIONA TU MODO'**
  String get selectYourMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿CÃ³mo deseas participar hoy?'**
  String get howDoYouWantToParticipate;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO PRESENCIAL'**
  String get presentialMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Vive la aventura en el mundo real. Requiere GPS y escanear cÃ³digos QR en ubicaciones fÃ­sicas.'**
  String get presentialModeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO ONLINE'**
  String get onlineMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Participa desde cualquier lugar. Acceso mediante cÃ³digo PIN y multijuegos digitales.'**
  String get onlineModeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO LOCAL'**
  String get localMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Juega en casa con amigos. PrÃ³ximamente.'**
  String get localModeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'PrÃ³ximamente'**
  String get comingSoon;

  /// No description provided for @featureComingSoon.
  ///
  /// In es, this message translates to:
  /// **'La secciÃ³n \"{name}\" estarÃ¡ disponible muy pronto. Â¡Mantente atento a las actualizaciones!'**
  String featureComingSoon(String name);

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿CERRAR SESIÃ“N?'**
  String get logoutConfirmTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿EstÃ¡s seguro de que deseas salir? TendrÃ¡s que iniciar sesiÃ³n de nuevo para jugar.'**
  String get logoutConfirmDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiar de modo de juego o cerrar tu sesiÃ³n.'**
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
  /// **'Â¡EmbÃ¡rcate en una emocionante bÃºsqueda del tesoro resolviendo pistas intrigantes para descubrir el gran premio oculto!'**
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
  /// **'PrÃ³ximos'**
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
  /// **'ConÃ³cenos'**
  String get aboutUs;

  ///
  ///
  /// In es, this message translates to:
  /// **'TÃ©rminos'**
  String get terms;

  ///
  ///
  /// In es, this message translates to:
  /// **'Soporte'**
  String get support;

  ///
  ///
  /// In es, this message translates to:
  /// **'ConÃ³cenos'**
  String get knowUsTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'MapHunter es una experiencia de bÃºsqueda del tesoro con realidad aumentada. Â¡Explora, resuelve pistas y compite por premios increÃ­bles!'**
  String get knowUsDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'XP Total'**
  String get totalXPLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©boles'**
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
  /// **'Â¿EstÃ¡s seguro de que deseas salir del evento actual? Tu progreso se guardarÃ¡, pero dejarÃ¡s la carrera momentÃ¡neamente.'**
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
  /// **'Â¿Necesitas ayuda con el protocolo Asthoria?'**
  String get needHelp;

  ///
  ///
  /// In es, this message translates to:
  /// **'Contactar Soporte TÃ©cnico'**
  String get contactSupport;

  ///
  ///
  /// In es, this message translates to:
  /// **'tÃ©rminos y condiciones de uso.'**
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
  /// **'Al cambiar tu correo, se enviarÃ¡ un email de verificaciÃ³n. No podrÃ¡s participar en eventos hasta que lo verifiques.\\n\\nÂ¿Deseas continuar?'**
  String get emailChangeDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SÃ, CAMBIAR'**
  String get yesChange;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se enviÃ³ un email de verificaciÃ³n a tu nuevo correo. VerifÃ­calo para continuar jugando.'**
  String get emailVerificationSent;

  ///
  ///
  /// In es, this message translates to:
  /// **'Debes ingresar tu contraseÃ±a'**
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
  /// **'Inicia una visiÃ³n para recolectar sellos'**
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
  /// **'Formato de email invÃ¡lido'**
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
  /// **'Hemos detectado una anomalÃ­a en el sistema. Estamos trabajando para restaurar la conexiÃ³n.'**
  String get errorDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pista Completada'**
  String get completedClue;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Ya completaste este desafÃ­o!'**
  String get clueAlreadyCompleted;

  ///
  ///
  /// In es, this message translates to:
  /// **'MISIÃ“N CUMPLIDA'**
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
  /// **'Para acceder a esta misiÃ³n, debes encontrar el cÃ³digo QR en la ubicaciÃ³n real.'**
  String get scanQrToUnlockDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR QR'**
  String get scanQr;

  ///
  ///
  /// In es, this message translates to:
  /// **'CÃ³digo QR incorrecto para esta misiÃ³n.'**
  String get incorrectQrCode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡COMPETENCIA FINALIZADA!'**
  String get competitionFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'La sincronizaciÃ³n del podio puede tardar unos momentos. Sal y vuelve a entrar al evento para ver los resultados actualizados.'**
  String get podiumSyncWait;

  ///
  ///
  /// In es, this message translates to:
  /// **'TU POSICIÃ“N'**
  String get yourPosition;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cargando tu posiciÃ³n...'**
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
  /// **'Fallo en la sincronizaciÃ³n del podio. Sal y vuelve a entrar a la competencia para ver las posiciones respectivas.'**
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
  /// **'Â¡GANASTE LA APUESTA! ðŸŽ‰'**
  String get wonTheBet;

  ///
  ///
  /// In es, this message translates to:
  /// **'APUESTA PERDIDA ðŸ€'**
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
  /// **'Â¡Eres el CampeÃ³n!'**
  String get champion;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Podio Merecido!'**
  String get podiumDeserved;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Carrera Completada!'**
  String get raceCompleted;

  ///
  ///
  /// In es, this message translates to:
  /// **'Abandonar Competencia'**
  String get exitCompetitionTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿EstÃ¡s seguro de que deseas abandonar? Tu progreso se guardarÃ¡ pero no podrÃ¡s ganar premios si la carrera termina mientras estÃ¡s fuera.'**
  String get exitCompetitionDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Reto Superado!'**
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
  /// **'TransmisiÃ³n enviada. Revisa tu correo.'**
  String get resetEmailSent;

  ///
  ///
  /// In es, this message translates to:
  /// **'TU IDENTIDAD'**
  String get yourIdentity;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu cÃ©dula y telÃ©fono correctamente. Estos datos son vitales para validar tu identidad en el gremio.'**
  String get identityTutorialDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'DATOS DE ACCESO'**
  String get accessData;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu correo y contraseÃ±a serÃ¡n tus credenciales Ãºnicas para entrar al mundo de MapHunter. Â¡No las compartasÃ­!'**
  String get accessDataTutorialDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'TÃ‰RMINOS DEL GREMIO'**
  String get guildTerms;

  ///
  ///
  /// In es, this message translates to:
  /// **'Lee con atenciÃ³n y acepta las reglas del juego para poder registrarte y comenzar tu aventura.'**
  String get guildTermsTutorialDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Debes aceptar los tÃ©rminos y condiciones para continuar.'**
  String get acceptTermsWarning;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Registro exitoso!'**
  String get registrationSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Por favor, revisa tu correo para activar tu cuenta antes de iniciar sesiÃ³n.'**
  String get checkEmailToActivate;

  ///
  ///
  /// In es, this message translates to:
  /// **'Datos Existentes'**
  String get existingData;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ya existe una cuenta registrada con este correo o telÃ©fono. Por favor, intenta iniciar sesiÃ³n o recupera tu contraseÃ±a.'**
  String get existingDataDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'CREAR CUENTA'**
  String get createAccount;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ãšnete a la aventura â˜˜ï¸'**
  String get joinAdventure;

  ///
  ///
  /// In es, this message translates to:
  /// **'CÃ‰DULA / PASAPORTE'**
  String get idPassportLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu identificaciÃ³n'**
  String get idHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'MÃ­nimo 5 caracteres'**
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
  /// **'CONFIRMAR CONTRASEÃ‘A'**
  String get confirmPasswordLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Confirma tu contraseÃ±a'**
  String get confirmPasswordHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Las contraseÃ±as no coinciden'**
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
  /// **'Experto en mapas y brÃºjulas legendarias.'**
  String get explorerDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'HACKER'**
  String get hackerName;

  ///
  ///
  /// In es, this message translates to:
  /// **'Capaz de descifrar cualquier cÃ³digo de red.'**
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
  /// **'Usa visiÃ³n VR para ver lo invisible.'**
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
  /// **'Silenciosa como una sombra elÃ©ctrica.'**
  String get warriorFemaleDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESPECIALISTA'**
  String get specialistFemaleName;

  ///
  ///
  /// In es, this message translates to:
  /// **'TecnologÃ­a de punta a su servicio.'**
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
  /// **'AÃ±o 2084. El mundo digital y el fÃ­sico se han fusionado.'**
  String get storyLine1;

  ///
  ///
  /// In es, this message translates to:
  /// **'Bajo las calles neÃ³n de la ciudad, se ocultan secretos de una era olvidada.'**
  String get storyLine2;

  ///
  ///
  /// In es, this message translates to:
  /// **'TÃº, un Cazador de Ã©lite, has sido convocado para recuperar las Reliquias de Red.'**
  String get storyLine3;

  ///
  ///
  /// In es, this message translates to:
  /// **'El administrador ha aprobado tu incursiÃ³n. EstÃ¡s dentro.'**
  String get storyLine4;

  ///
  ///
  /// In es, this message translates to:
  /// **'Recuerda: El tiempo es dinero, y los rivales no perdonan.'**
  String get storyLine5;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Tu bÃºsqueda comienza ahora!'**
  String get storyLine6;

  ///
  ///
  /// In es, this message translates to:
  /// **'CORREO ENTRANTE... [CONTINUAR]'**
  String get incomingMailContinue;

  ///
  ///
  /// In es, this message translates to:
  /// **'INICIAR MISIÃ“N'**
  String get startMission;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡ContraseÃ±a actualizada con Ã©xito!'**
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
  /// **'NUEVA CONTRASEÃ‘A'**
  String get newPasswordLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'ACTUALIZAR CONTRASEÃ‘A'**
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
  /// **'VERIFICACIÃ“N REQUERIDA'**
  String get verificationRequired;

  ///
  ///
  /// In es, this message translates to:
  /// **'Debes verificar tu correo electrÃ³nico antes de participar en eventos. Revisa tu bandeja de entrada.'**
  String get verificationEmailDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'EDITAR CORREO'**
  String get editEmail;

  ///
  ///
  /// In es, this message translates to:
  /// **'YA VERIFIQUÃ‰'**
  String get iVerified;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Email verificado! Ya puedes participar.'**
  String get emailVerifiedSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu email aÃºn no estÃ¡ verificado. Revisa tu bandeja.'**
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
  /// **'Â¡ADVERTENCIA!'**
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
  /// **'BOTÃN'**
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
  /// **'NÃšMERO DE TELÃ‰FONO'**
  String get phoneNumberLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'SELECCIONA TU PAÃS'**
  String get selectCountry;

  ///
  ///
  /// In es, this message translates to:
  /// **'Buscar paÃ­s o cÃ³digo...'**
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
  /// **'BÃºsqueda del tesoro â˜˜ï¸'**
  String get treasureHuntEmoji;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO ENTRENAMIENTO'**
  String get trainingMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'JUGAR PRÃCTICA'**
  String get playPractice;

  ///
  ///
  /// In es, this message translates to:
  /// **'MISIÃ“N: ENTRENAMIENTO'**
  String get missionTraining;

  ///
  ///
  /// In es, this message translates to:
  /// **'Arena de PrÃ¡ctica'**
  String get practiceArena;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTACIÃ“N ACTUAL'**
  String get currentStation;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEANDO ESTACIÃ“N...'**
  String get scanningStation;

  ///
  ///
  /// In es, this message translates to:
  /// **'TU EQUIPO'**
  String get yourEquipment;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona un mÃ³dulo tÃ¡ctico para activarlo.'**
  String get selectTacticalModule;

  ///
  ///
  /// In es, this message translates to:
  /// **'Escudo Digital'**
  String get digitalShield;

  ///
  ///
  /// In es, this message translates to:
  /// **'Bloquea el prÃ³ximo sabotaje de un oponente.'**
  String get blockNextSabotage;

  ///
  ///
  /// In es, this message translates to:
  /// **'USAR'**
  String get use;

  ///
  ///
  /// In es, this message translates to:
  /// **'Inventario vacÃ­o'**
  String get emptyInventory;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡MÃ³dulo de Defensa Activado!'**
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
  /// **'JUGAR MISIÃ“N'**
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
  /// **'Â¡Bienvenido, Recluta! Esta es una simulaciÃ³n de un evento real. Tu objetivo es encontrar estaciones y ganar XP.'**
  String get welcomeRecruit;

  ///
  ///
  /// In es, this message translates to:
  /// **'Primero, lee el acertijo en la pestaÃ±a de \'Pistas\'. Te dirÃ¡ dÃ³nde estÃ¡ el nodo de red oculto.'**
  String get readRiddle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Has llegado a la estaciÃ³n! Simula el escaneo del cÃ³digo QR para desbloquear el misiÃ³n.'**
  String get reachedStation;

  ///
  ///
  /// In es, this message translates to:
  /// **'Supera este desafÃ­o para avanzar. Los bots estÃ¡n jugando al mismo tiempo, Â¡no te demores!'**
  String get overcomeChallenge;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Excelente! Has ganado XP. Mira cÃ³mo has subido en el Ranking contra los otros bots.'**
  String get excellentXP;

  ///
  ///
  /// In es, this message translates to:
  /// **'En el juego real, otros pueden atacarte. Te he dado un \'Escudo\' en tu inventario. ProtÃ©gete.'**
  String get realGamePowers;

  ///
  ///
  /// In es, this message translates to:
  /// **'EstÃ¡s listo para la arena real. Completa tu entrenamiento y domina la red.'**
  String get readyForRealArena;

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸ›¡ï¸ Â¡SABOTAJE BLOQUEADO! Tu escudo te protegiÃ³ del ataque.'**
  String get sabotageBlocked;

  ///
  ///
  /// In es, this message translates to:
  /// **'âš ï¸ Â¡CONGELADO! No te protegiste a tiempo del ataque del bot.'**
  String get frozenBotAttack;

  ///
  ///
  /// In es, this message translates to:
  /// **'CUENTA BLOQUEADA'**
  String get accountBlocked;

  ///
  ///
  /// In es, this message translates to:
  /// **'Su cuenta ha sido bloqueada por 5 minutos debido a actividad sospechosa. No podrÃ¡s participar en misiÃ³ns durante este tiempo.'**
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
  /// **'â›” Acceso Denegado'**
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
  /// **'Â¿RENDIRSE?'**
  String get surrenderTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡LÃ¡stima! Si te rindes, NO podrÃ¡s desbloquear la siguiente pista porque no resolviste este desafÃ­o.'**
  String get surrenderDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'MISIÃ“N CANCELADA'**
  String get missionCanceled;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has perdido una vida (-1 â¤ï¸). ReintÃ©ntalo cuando estÃ©s listo.'**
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
  /// **'No se pudo validar el resultado. Debes reintentar el misiÃ³n.'**
  String get couldNotValidateResult;

  ///
  ///
  /// In es, this message translates to:
  /// **'Actividad Sospechosa'**
  String get suspiciousActivity;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se ha detectado algo sospechoso, que no lo vuelva a intentar o serÃ¡ baneado permanentemente.'**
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
  /// **'Tu sesion expiro. Debes reintentar el misiÃ³n.'**
  String get sessionExpiredDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Conexion inestable'**
  String get unstableConnection;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu conexion cambio durante el misiÃ³n. Asegurate de tener una conexion estable e intentalo de nuevo.'**
  String get unstableConnectionDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Validacion fallida'**
  String get validationFailed;

  ///
  ///
  /// In es, this message translates to:
  /// **'Descifra el cÃ³digo'**
  String get decipherCode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Adivina la imagen'**
  String get guessImage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Resuelve el desafÃ­o!'**
  String get solveChallenge;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ordena los nÃºmeros (1 al 8)'**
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
  /// **'Completa las lÃ­neas'**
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
  /// **'Iguala el cÃ³ctel'**
  String get instrDrinkMixer;

  ///
  ///
  /// In es, this message translates to:
  /// **'Captura el nÃºmero'**
  String get instrFastNumber;

  ///
  ///
  /// In es, this message translates to:
  /// **'Sigue la bolsa'**
  String get instrBagShuffle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Adivina la pelÃ­cula'**
  String get instrEmojiMovie;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Aplasta los virus!'**
  String get instrVirusTap;

  ///
  ///
  /// In es, this message translates to:
  /// **'Esquiva obstÃ¡culos'**
  String get instrDroneDodge;

  ///
  ///
  /// In es, this message translates to:
  /// **'Elige el mayor valor'**
  String get instrHolographicPanels;

  ///
  ///
  /// In es, this message translates to:
  /// **'Completa la ecuaciÃ³n'**
  String get instrMissingOperator;

  ///
  ///
  /// In es, this message translates to:
  /// **'Solo nÃºmeros primos'**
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
  /// **'Esta acciÃ³n ELIMINARÃ permanentemente:'**
  String get deleteAccountWarning;

  ///
  ///
  /// In es, this message translates to:
  /// **'â€¢ Todo tu progreso\nâ€¢ Tus Ã­tems y monedas\nâ€¢ Tu historial de eventos\nâ€¢ Todos tus datos'**
  String get deleteAccountItems;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa tu contraseÃ±a:'**
  String get enterPasswordToDelete;

  ///
  ///
  /// In es, this message translates to:
  /// **'ContraseÃ±a'**
  String get passwordHintDelete;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta ha sido eliminada permanentemente.'**
  String get accountDeletedSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'ContraseÃ±a incorrecta'**
  String get wrongPassword;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡ADVERTENCIA!'**
  String get spectatorWarningTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'En el modo espectador no puedes ganar premios ni completar pistas. Solo serÃ¡s testigo de la carrera. Â¿Deseas continuar?'**
  String get spectatorWarningDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿CÃ³mo deseas participar en esta aventura?'**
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
  /// **'Â¿EstÃ¡s seguro de que quieres cancelar esta orden pendiente?'**
  String get cancelOrderConfirm;

  ///
  ///
  /// In es, this message translates to:
  /// **'SÃ­, Cancelar'**
  String get yesCancel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Orden cancelada'**
  String get orderCancelled;

  ///
  ///
  /// In es, this message translates to:
  /// **'Retiro cancelado y trÃ©boles devueltos'**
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
  /// **'El sistema de recargas estÃ¡ temporalmente en mantenimiento. IntÃ©ntalo de nuevo mÃ¡s tarde.'**
  String get rechargeMaintenanceDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'TRÃ‰BOLES:'**
  String get trebolesTitle;

  /// No description provided for @underMaintenance.
  ///
  /// In es, this message translates to:
  /// **'En Mantenimiento'**
  String get underMaintenance;

  /// No description provided for @appMaintenanceDesc.
  ///
  /// In es, this message translates to:
  /// **'La aplicaciÃ³n estÃ¡ en mantenimiento temporalmente.\nIntenta nuevamente en unos minutos.'**
  String get appMaintenanceDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'El sistema de recargas estÃ¡ temporalmente en mantenimiento.\n\nPronto estarÃ¡ disponible nuevamente. Disculpa las molestias.'**
  String get maintenanceMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Comprar TrÃ©boles'**
  String get buyClovers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona un plan de trÃ©boles:'**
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
  /// **'Se usarÃ¡ tu tarjeta guardada'**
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
  /// **'Tu prÃ³xima recarga serÃ¡ mÃ¡s rÃ¡pida'**
  String get saveCardSub;

  ///
  ///
  /// In es, this message translates to:
  /// **'Retirar TrÃ©boles'**
  String get withdrawClovers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona cuÃ¡ntos trÃ©boles quieres retirar:'**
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
  /// **'Para realizar operaciones de pago mÃ³vil, necesitamos completar tu perfil con datos vÃ¡lidos.'**
  String get paymentProfileUpdateDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get typeLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'CÃ©dula / RIF (NÃºmeros)'**
  String get idRifNumbers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Requerido'**
  String get required;

  ///
  ///
  /// In es, this message translates to:
  /// **'InvÃ¡lido'**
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
  /// **'AÃ‘ADIR PAGO MÃ“VIL'**
  String get addPagoMovil;

  ///
  ///
  /// In es, this message translates to:
  /// **'AÃ‘ADIR PAYPAL'**
  String get addPaypal;

  ///
  ///
  /// In es, this message translates to:
  /// **'PAGO MÃ“VIL'**
  String get pagoMovil;

  ///
  ///
  /// In es, this message translates to:
  /// **'PAYPAL'**
  String get paypal;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se vincularÃ¡n estos datos para tus retiros:'**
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
  /// **'Ingresa el correo electrÃ³nico de tu cuenta PayPal:'**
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
  /// **'Email invÃ¡lido'**
  String get paypalEmailInvalid;

  ///
  ///
  /// In es, this message translates to:
  /// **'AsegÃºrate de que sea tu correo principal de PayPal para evitar retrasos.'**
  String get paypalEmailWarning;

  ///
  ///
  /// In es, this message translates to:
  /// **'Por favor selecciona un banco'**
  String get selectBankError;

  ///
  ///
  /// In es, this message translates to:
  /// **'MÃ©todo de pago agregado correctamente'**
  String get paymentMethodAdded;

  ///
  ///
  /// In es, this message translates to:
  /// **'EDITAR PAGO MÃ“VIL'**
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
  /// **'Pago MÃ³vil actualizado'**
  String get pagoMovilUpdated;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona MÃ©todo de Retiro'**
  String get selectWithdrawalMethod;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay mÃ©todos de retiro disponibles'**
  String get noWithdrawalMethods;

  ///
  ///
  /// In es, this message translates to:
  /// **'Agregar MÃ©todo'**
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
  /// **'Transferencia automÃ¡tica directa'**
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
  /// **'TelÃ©fono no configurado'**
  String get phoneNotConfigured;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pago MÃ³vil - Banco'**
  String get pagoMovilBank;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONFIGURACIÃ“N STRIPE'**
  String get addStripeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONFIGURACIÃ“N PAYPAL'**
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
  /// **'Perfil incompleto (DNI y TelÃ©fono requeridos para Pago MÃ³vil)'**
  String get incompleteProfileError;

  ///
  ///
  /// In es, this message translates to:
  /// **'MÃ©todo de retiro agregado'**
  String get withdrawalMethodAdded;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error eliminando mÃ©todo'**
  String get deleteMethodError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Comprar Monedas'**
  String get buyCoins;

  ///
  ///
  /// In es, this message translates to:
  /// **'Usa tus trÃ©boles para obtener monedas'**
  String get buyCoinsSubtitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'No tienes trÃ©boles suficientes para este plan.'**
  String get notEnoughClovers;

  /// No description provided for @obtainedCoins.
  ///
  /// In es, this message translates to:
  /// **'Â¡Has obtenido {amount} monedasÃ­!'**
  String obtainedCoins(String amount);

  /// No description provided for @transactionError.
  ///
  /// In es, this message translates to:
  /// **'Error en la transacciÃ³n: {error}'**
  String transactionError(String error);

  ///
  ///
  /// In es, this message translates to:
  /// **'Confirmar Compra'**
  String get confirmPurchase;

  /// No description provided for @exchangeConfirm.
  ///
  /// In es, this message translates to:
  /// **'Â¿Deseas canjear {clovers} trÃ©boles por {coins} monedas?'**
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
  /// **'Saldo insuficiente de trÃ©boles para esta apuesta.'**
  String get insufficientCloversForBet;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Apuestas realizadas con Ã©xito!'**
  String get betsPlacedSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'FallÃ³ la apuesta'**
  String get betFailed;

  ///
  ///
  /// In es, this message translates to:
  /// **'No tienes suficientes trÃ©boles para esta cantidad'**
  String get insufficientClovers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Monto de apuesta invÃ¡lido'**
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
  /// **'Â¡ActualizaciÃ³n Requerida!'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredDesc.
  ///
  /// In es, this message translates to:
  /// **'Tu versiÃ³n actual ({current}) ya no es compatible. Descarga la versiÃ³n {min} o superior para seguir jugando.'**
  String updateRequiredDesc(String current, String min);

  ///
  ///
  /// In es, this message translates to:
  /// **'DESCARGAR NUEVA VERSIÃ“N'**
  String get downloadNewVersion;

  ///
  ///
  /// In es, this message translates to:
  /// **'Contacta al administrador para obtener el enlace de descarga.'**
  String get contactAdminForLink;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡SIN VIDAS!'**
  String get noLivesTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Te han robado tu Ãºltima vida!\nNecesitas comprar mÃ¡s vidas para continuar.'**
  String get noLivesMessage;

  /// No description provided for @lifeStealBanner.
  ///
  /// In es, this message translates to:
  /// **'Â¡{name} te ha quitado una vida!'**
  String lifeStealBanner(String name);

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸŽ Â¡Has recibido un regalo!'**
  String get giftReceivedBanner;

  /// No description provided for @blurAttemptBanner.
  ///
  /// In es, this message translates to:
  /// **'ðŸŒ«ï¸ Â¡{name} intentÃ³ nublarte!'**
  String blurAttemptBanner(String name);

  /// No description provided for @blurSuccessBanner.
  ///
  /// In es, this message translates to:
  /// **'ðŸŒ«ï¸ Â¡{name} te nublÃ³ la vista!'**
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
  /// **'Correo de verificaciÃ³n reenviado'**
  String get verificationEmailResent;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECUPERAR ACCESO'**
  String get recoverAccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si perdiste el acceso a tu cuenta, ingresa tu correo para recibir un enlace de recuperaciÃ³n.'**
  String get recoverAccessDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'CORREO DEL GREMIO'**
  String get guildEmail;

  ///
  ///
  /// In es, this message translates to:
  /// **'Se requieren permisos de ubicaciÃ³n para participar'**
  String get locationRequired;

  ///
  ///
  /// In es, this message translates to:
  /// **'Para identificar pistas y participar en eventos, necesitamos acceso a tu ubicaciÃ³n.'**
  String get locationRequiredDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ACTIVAR UBICACIÃ“N'**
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
  /// **'MISIÃ“N DISPONIBLE'**
  String get missionAvailable;

  ///
  ///
  /// In es, this message translates to:
  /// **'ENVIAR ENLACE'**
  String get sendLink;

  ///
  ///
  /// In es, this message translates to:
  /// **'Usuario no identificado. Inicia sesiÃ³n de nuevo.'**
  String get userNotIdentifiedError;

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸ’° Evento de Pago'**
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
  /// **'YA VERIFIQUÃ‰'**
  String get alreadyVerified;

  ///
  ///
  /// In es, this message translates to:
  /// **'VOLVER A ESCENARIOS'**
  String get backToScenarios;

  ///
  ///
  /// In es, this message translates to:
  /// **'Confirmar InscripciÃ³n'**
  String get confirmEnrollment;

  ///
  ///
  /// In es, this message translates to:
  /// **'DespuÃ©s del pago:'**
  String get afterPaymentLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Minijuego no implementado aÃºn'**
  String get minigameNotImplemented;

  ///
  ///
  /// In es, this message translates to:
  /// **'âš ï¸ Redirigiendo al modo Jugador...'**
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
  /// **'Â¡JUEGO FINALIZADO!'**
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
  /// **'ðŸ‘ï¸ Â¿QuÃ© es el Modo Espectador?'**
  String get spectatorTutorialWhatIs;

  ///
  ///
  /// In es, this message translates to:
  /// **'Puedes ver la carrera en tiempo real, ver quiÃ©n va ganando y quÃ© estÃ¡ pasando en el feed de actividad en vivo.'**
  String get spectatorTutorialWhatIsDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'âš¡ Poderes y Sabotaje'**
  String get spectatorTutorialPowers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ayuda a tu jugador favorito con escudos o sabotea a sus rivales con hielo, apagones o desenfoque. Â¡Compra poderes en la tienda!'**
  String get spectatorTutorialPowersDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸ€ TrÃ©boles'**
  String get spectatorTutorialCurrency;

  ///
  ///
  /// In es, this message translates to:
  /// **'La moneda oficial de la red. Ãšsala para comprar poderes y sabotear jugadores. ConsÃ­guelos ganando apuestas o comprando en el mall.'**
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
  /// **'Elige una vÃ­ctima para {power}'**
  String chooseVictimToSabotage(String power);

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay jugadores disponibles'**
  String get noPlayersAvailable;

  /// No description provided for @giftSentTo.
  ///
  /// In es, this message translates to:
  /// **'ðŸŽ Â¡Regalo enviado a {name}!'**
  String giftSentTo(String name);

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸ›¡ï¸ Â¡Ataque bloqueado por escudo!'**
  String get attackBlockedByShield;

  /// No description provided for @sabotagedPlayerWith.
  ///
  /// In es, this message translates to:
  /// **'Â¡Has saboteado a {name} con {power}!'**
  String sabotagedPlayerWith(String name, String power);

  /// No description provided for @attackReflected.
  ///
  /// In es, this message translates to:
  /// **'Â¡El ataque a {name} fue reflejado!'**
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
  /// **'MÃXIMO'**
  String get maxLimitReached;

  /// No description provided for @buyPowerConfirm.
  ///
  /// In es, this message translates to:
  /// **'Â¿Comprar {name}?'**
  String buyPowerConfirm(String name);

  /// No description provided for @cloversPrice.
  ///
  /// In es, this message translates to:
  /// **'{amount} trÃ©boles'**
  String cloversPrice(int amount);

  ///
  ///
  /// In es, this message translates to:
  /// **'Los trÃ©boles son moneda premium'**
  String get premiumCurrencyDisclaimer;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©boles insuficientes. Recarga en la tienda.'**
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
  /// **'La transacciÃ³n no pudo completarse'**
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
  /// **'Â¿Salir del modo espectador?'**
  String get exitSpectatorTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has sido baneado de la competencia.'**
  String get bannedFromCompetitionMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu sesiÃ³n en el evento ha sido reiniciada por un administrador.'**
  String get sessionResetByAdminMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'PerderÃ¡s la vista en tiempo real de la carrera.'**
  String get exitSpectatorDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si tienes apuestas activas, seguirÃ¡n vigentes. PodrÃ¡s volver a entrar en cualquier momento.'**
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
  /// **'UbicaciÃ³n Falsa Detectada'**
  String get fakeGpsDetectedTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Para jugar limpio, debes desactivar las aplicaciones de ubicaciÃ³n falsa (Fake GPS).\n\nEl juego se detendrÃ¡ hasta que uses tu ubicaciÃ³n real.'**
  String get fakeGpsDetectedDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'SALIR DEL JUEGO'**
  String get exitGame;

  ///
  ///
  /// In es, this message translates to:
  /// **'El cÃ³digo escaneado no coincide.'**
  String get scannedCodeNotMatch;

  ///
  ///
  /// In es, this message translates to:
  /// **'El cÃ³digo no coincide.'**
  String get codeNotMatch;

  ///
  ///
  /// In es, this message translates to:
  /// **'CONGELADO'**
  String get tempFrozen;

  ///
  ///
  /// In es, this message translates to:
  /// **'FRÃO'**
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
  /// **'Â¡AQUÃ ESTÃ!'**
  String get tempFound;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ingresa los 6 dÃ­gitos'**
  String get enterSixDigits;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡CÃ“DIGO ENCONTRADO!'**
  String get codeFoundTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has descifrado el cÃ³digo de seguridad. Â¡MisiÃ³n cumplida!'**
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
  /// **'Â¿DETENER BÃšSQUEDA?'**
  String get stopSearchTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si sales ahora, podrÃ­as perder el progreso de tu bÃºsqueda actual.'**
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
  /// **'Â¿PROBLEMAS CON EL GPS? ESTOY AQUÃ'**
  String get gpsIssuesPrompt;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡ESTÃS EN LA ZONA!'**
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
  /// **'PREPÃRATE'**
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
  /// **'Iniciamos cuando lleguen {min} jugadores\no cuando la sala estÃ© llena.'**
  String waitingPlayersDesc(String min);

  ///
  ///
  /// In es, this message translates to:
  /// **'El contador ha terminado.\nEsperando seÃ±al del administrador para iniciar el evento...'**
  String get waitingAdminDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'El tesoro aguarda por el mÃ¡s valiente.\nMantÃ©nte alerta.'**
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
  /// **'jugadores mÃ­nimos para comenzar'**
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
  /// **'DÃAS'**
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
  /// **'Â¡Solicitud enviada! Espera la aprobaciÃ³n del administrador.'**
  String get requestSentMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'Ya tienes una solicitud pendiente para este evento.'**
  String get alreadyRequestedMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Ya eres participante de este evento! Puedes empezar a jugar.'**
  String get alreadyParticipantMsg;

  /// No description provided for @eventFullMsg.
  ///
  /// In es, this message translates to:
  /// **'Â¡Evento lleno! El lÃ­mite es de {max} participantes. Puedes entrar como espectador.'**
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
  /// **'Â¡NUEVO MENSAJE DE RADIO!'**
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
  /// **'Â¡SOLICITUD APROBADA!'**
  String get requestApproved;

  ///
  ///
  /// In es, this message translates to:
  /// **'Entrando al evento...'**
  String get enteringEvent;

  /// No description provided for @welcomePlayer.
  ///
  /// In es, this message translates to:
  /// **'Â¡Bienvenido {name}!'**
  String welcomePlayer(String name);

  ///
  ///
  /// In es, this message translates to:
  /// **'LA COMPETENCIA INICIA EN:'**
  String get competitionStartsIn;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡COMPETENCIA EN CURSO!'**
  String get competitionInProgress;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Corre a buscar las pistasÃ­!'**
  String get runForClues;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿Te gustarÃ­a participar?'**
  String get wouldYouLikeToParticipate;

  ///
  ///
  /// In es, this message translates to:
  /// **'EnvÃ­a tu solicitud para que el administrador la revise.'**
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
  /// **'â›” Este jugador ya terminÃ³ la carrera.'**
  String get playerAlreadyFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo lanzar el poder'**
  String get couldNotLaunchPower;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Carrera terminada! No puedes usar poderes.'**
  String get raceFinishedNoPowers;

  ///
  ///
  /// In es, this message translates to:
  /// **'El objetivo ya terminÃ³ la carrera.'**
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
  /// **'No tienes trÃ©boles suficientes. Recarga en la tienda.'**
  String get notEnoughCloves;

  ///
  ///
  /// In es, this message translates to:
  /// **'CÃ³digo QR no vÃ¡lido'**
  String get invalidQrCode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error al inicializar el juego.'**
  String get gameInitError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Email verificado correctamente. Â¡Bienvenido!'**
  String get emailVerifiedMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'AÃºn no has verificado tu email.'**
  String get emailNotVerifiedMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'BÃºsqueda por UbicaciÃ³n'**
  String get locationSearch;

  ///
  ///
  /// In es, this message translates to:
  /// **'Esta pista requiere presencia fÃ­sica.'**
  String get physicalPresenceRequired;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Pista completada correctamente!'**
  String get clueCompletedMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡MODO TURBO ACTIVADO! ðŸŠðŸ’¨'**
  String get turboModeActivated;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡ALARMA! No es Primo. -1 Vida'**
  String get notPrimeAlarm;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡ERROR DE CÃLCULO! -1 Vida'**
  String get calculationError;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡INCORRECTO! -1 Vida'**
  String get incorrectAlarm;

  ///
  ///
  /// In es, this message translates to:
  /// **'No quedan banderas ðŸš©'**
  String get noFlagsLeft;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡ERROR! -1 Vida'**
  String get errorMinusLife;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Fallaste! Sigue buscando.'**
  String get failedKeepSearching;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡VELOCIDAD AUMENTADA!'**
  String get speedIncreased;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡CRASH! -1 Vida. Tiempo reiniciado.'**
  String get crashMinusLife;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODOS'**
  String get modesTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿CÃ³mo deseas jugar hoy?'**
  String get howToPlayToday;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO PRESENCIAL'**
  String get presencialMode;

  ///
  ///
  /// In es, this message translates to:
  /// **'Aventura real con GPS y cÃ³digos QR.'**
  String get presencialDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'Juega desde cualquier lugar.'**
  String get onlineDesc;

  ///
  ///
  /// In es, this message translates to:
  /// **'VERIFICACIÃ“N REQUERIDA'**
  String get verificationRequiredTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Debes verificar tu correo electrÃ³nico antes de acceder a las diferentes secciones.\n\nRevisa tu bandeja de entrada o dirÃ­gete a tu perfil para actualizar o reenviar el enlace de verificaciÃ³n.'**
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
  /// **'Los servicios de ubicaciÃ³n estÃ¡n desactivados.'**
  String get locationDisabled;

  ///
  ///
  /// In es, this message translates to:
  /// **'Permiso de ubicaciÃ³n denegado.'**
  String get locationDenied;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los permisos de ubicaciÃ³n estÃ¡n denegados permanentemente.'**
  String get locationPermanentlyDenied;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡UbicaciÃ³n Encontrada!'**
  String get locationFound;

  ///
  ///
  /// In es, this message translates to:
  /// **'â„ï¸ FRÃO'**
  String get coldLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸŒ¡ï¸ TIBIO'**
  String get lukewarmLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸ”¥ CALIENTE'**
  String get hotLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸŽ¯ Â¡MUY CERCA!'**
  String get veryNearLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'metros'**
  String get metersLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'AcÃ©rcate a la ubicaciÃ³n indicada para desbloquear.'**
  String get approachLocationHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESCANEAR QR'**
  String get scanQrTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Busca el cÃ³digo QR de la pista'**
  String get findClueQrHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Apunta la cÃ¡mara al cÃ³digo QR'**
  String get pointCameraQrHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'El escaneo es automÃ¡tico'**
  String get automaticScanHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'Procesando...'**
  String get processingLabel;

  /// No description provided for @minigameLoadError.
  ///
  /// In es, this message translates to:
  /// **'Error: No se pudo cargar el misiÃ³n. {error}'**
  String minigameLoadError(String error);

  ///
  ///
  /// In es, this message translates to:
  /// **'Cooldown activo'**
  String get cooldownActiveTitle;

  /// No description provided for @waitCooldownDesc.
  ///
  /// In es, this message translates to:
  /// **'Espera {seconds} s para volver a entrar al misiÃ³n.'**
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
  /// **'AÃ±o 2412. Te despiertas en una ciudad de neÃ³n y metal frÃ­o. No recuerdas cÃ³mo llegaste aquÃ­, pero tu armadura de caballero desentona con las pantallas hologrÃ¡ficas que te rodean.\n\nUn anciano que se hace llamar \"El Arquitecto\" te contacta por un visor: un experimento de alquimia prohibida te lanzÃ³ al futuro.\n\nPara volver a tu hogar en el Reino de Asthoria, debes localizar 9 Fallas Temporales (cÃ³digos QR) y extraer su energÃ­a a travÃ©s de simulaciones de datos.'**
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
  /// **'LÃ­mite alcanzado: mÃ¡ximo {count} {name} por evento.'**
  String limitReachedMsg(String count, String name);

  /// No description provided for @purchaseSuccessMsg.
  ///
  /// In es, this message translates to:
  /// **'Â¡{name} comprado con {price} trÃ©boles!'**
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
  /// **'Los pagos no estÃ¡n disponibles en esta plataforma.'**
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
  /// **'Respuesta invÃ¡lida del servidor'**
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
  /// **'Â¡Pago verificado! Actualizando saldo...'**
  String get paymentVerified;

  ///
  ///
  /// In es, this message translates to:
  /// **'Expira'**
  String get expiresShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'No tienes movimientos aÃºn.'**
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
  /// **'Ya completÃ© mi pago'**
  String get iAlreadyCompletedPayment;

  ///
  ///
  /// In es, this message translates to:
  /// **'Inicializando motor de pagos...'**
  String get initializingPaymentEngine;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Bienvenido!'**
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
  /// **'Â¡Compra Exitosa!'**
  String get purchaseSuccess;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Compras ExitosasÃ­!'**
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
  /// **'Algunas compras fallaron o alcanzaste un lÃ­mite.'**
  String get somePurchasesFailed;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMISION POR APUESTAS A TU VICTORIA'**
  String get betVictoryCommission;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMISIÃ“N POR ATAQUE'**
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
  /// **'PAGO CON TRÃ‰BOLES'**
  String get cloverPayment;

  ///
  ///
  /// In es, this message translates to:
  /// **'COMPRA DE TRÃ‰BOLES'**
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
  /// **'TRANSACCIÃ“N'**
  String get genericTransaction;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pago Seguro'**
  String get securePayment;

  ///
  ///
  /// In es, this message translates to:
  /// **'La pasarela de pagos se abre en una pestaÃ±a nueva por seguridad del navegador.'**
  String get webviewWebNotice;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir automÃ¡ticamente la pasarela. Usa el botÃ³n para reintentar.'**
  String get webviewLaunchErrorManual;

  ///
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir la pasarela en una nueva pestaÃ±a. Usa el botÃ³n para reintentar.'**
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
  /// **'Â¿Saltar la validaciÃ³n QR? Este bypass solo estÃ¡ disponible para administradores.'**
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
  /// **'SÃ, CANCELAR'**
  String get yesCancelLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡UPS! ALGO FALLÃ“'**
  String get upsSomethingFailed;

  ///
  ///
  /// In es, this message translates to:
  /// **'ANOMALÃA DETECTADA'**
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
  /// **'CatÃ¡logo de poderes disponibles para el evento online.'**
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
  /// **'AÃºn no entras al evento activo'**
  String get noGamePlayerIdMessage;

  /// No description provided for @errorSendingBlur.
  ///
  /// In es, this message translates to:
  /// **'Error enviando Pantalla Borrosa: {error}'**
  String errorSendingBlur(String error);

  ///
  ///
  /// In es, this message translates to:
  /// **'Sin VÃ­ctimas'**
  String get noVictimsTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay otros jugadores disponibles para sabotear.'**
  String get noVictimsMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'SELECCIONA TU VÃCTIMA'**
  String get selectYourVictim;

  ///
  ///
  /// In es, this message translates to:
  /// **'El rival no tiene gamePlayerId'**
  String get rivalNoGamePlayerId;

  /// No description provided for @attackSentTo.
  ///
  /// In es, this message translates to:
  /// **'Â¡Ataque enviado correctamente a {name}!'**
  String attackSentTo(String name);

  /// No description provided for @powerActivated.
  ///
  /// In es, this message translates to:
  /// **'Â¡{name} activado correctamente!'**
  String powerActivated(String name);

  ///
  ///
  /// In es, this message translates to:
  /// **'âš ï¸ No puedes usar poderes porque ya terminaste la carrera.'**
  String get cannotUsePowerFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'âš ï¸ El objetivo ya terminÃ³ la carrera.'**
  String get targetFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error: No se pudo usar el objeto (Â¿Sin municiÃ³n o error de conexiÃ³n?)'**
  String get errorUsingItem;

  ///
  ///
  /// In es, this message translates to:
  /// **'Visita La Tiendita para comprar poderes'**
  String get visitStoreToBuy;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡ATAQUE ENVIADO!'**
  String get attackSent;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡USADO!'**
  String get usedLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡LANZADO!'**
  String get launchedLabel;

  /// No description provided for @targetLabel.
  ///
  /// In es, this message translates to:
  /// **'Objetivo: {name}'**
  String targetLabel(Object name);

  ///
  ///
  /// In es, this message translates to:
  /// **'OperaciÃ³n cancelada o pendiente.'**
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
  /// **'MÃ©todo no disponible por el momento'**
  String get paymentMethodNotAvailable;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay planes de retiro disponibles'**
  String get noWithdrawalPlans;

  ///
  ///
  /// In es, this message translates to:
  /// **'El sistema de cambio estÃ¡ en mantenimiento temporal.'**
  String get exchangeMaintenanceTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los retiros no estÃ¡n disponibles en este momento.'**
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
  /// **'Â¡Retiro procesado exitosamente!'**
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
  /// **'Faltan datos para habilitar tus cobros automÃ¡ticamente.'**
  String get missingStripeData;

  ///
  ///
  /// In es, this message translates to:
  /// **'Vincula tu cuenta para retirar tus premios de forma instantÃ¡nea.'**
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
  /// **'Tu cuenta estÃ¡ vinculada. El dinero se enviarÃ¡ automÃ¡ticamente a tu balance de Stripe.'**
  String get automatedStripeNote;

  ///
  ///
  /// In es, this message translates to:
  /// **'â›” UbicaciÃ³n Falsa'**
  String get fakeGpsTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error al inscribirse. Intenta de nuevo.'**
  String get errorJoiningEvent;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡EVENTO LLENO!'**
  String get eventFullTitle;

  /// No description provided for @eventFullDesc.
  ///
  /// In es, this message translates to:
  /// **'El cupo de jugadores activos ({val}) ha sido alcanzado.'**
  String eventFullDesc(Object val);

  ///
  ///
  /// In es, this message translates to:
  /// **'No te preocupes, aÃºn puedes vivir la experiencia desde el modo espectador.'**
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
  /// **'ðŸš« SUSPENDIDO - OBSERVAR'**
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
  /// **'PRÃ“XIMAMENTE'**
  String get comingSoonCaps;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error al usar el poder'**
  String get errorUsingPower;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡FELICIDADES!'**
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
  /// **'MÃXIMO'**
  String get maxed;

  /// No description provided for @buyPowerQuestion.
  ///
  /// In es, this message translates to:
  /// **'Â¿Comprar {name}?'**
  String buyPowerQuestion(String name);

  /// No description provided for @priceWithClovers.
  ///
  /// In es, this message translates to:
  /// **'{amount} trÃ©boles'**
  String priceWithClovers(String amount);

  /// No description provided for @yourBalance.
  ///
  /// In es, this message translates to:
  /// **'Tu saldo: {amount}'**
  String yourBalance(String amount);

  ///
  ///
  /// In es, this message translates to:
  /// **'Los trÃ©boles son moneda premium'**
  String get cloversPremiumWarning;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©boles insuficientes. Recarga en la tienda.'**
  String get insufficientCloversStore;

  ///
  ///
  /// In es, this message translates to:
  /// **'La transacciÃ³n no pudo completarse'**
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
  /// **'TIENDA RÃPIDA'**
  String get quickShopTitle;

  /// No description provided for @cloverCollectedMsg.
  ///
  /// In es, this message translates to:
  /// **'Has recolectado el trÃ©bol {current} de {total}.'**
  String cloverCollectedMsg(Object current, Object total);

  ///
  ///
  /// In es, this message translates to:
  /// **'PRÃ“XIMA UBICACIÃ“N'**
  String get nextLocation;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has dominado el entrenamiento de este minijuego.'**
  String get masteredMinigameTraining;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Siguiente misiÃ³n desbloqueada en el mapa!'**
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
  /// **'TIENDA RÃPIDA'**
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
  /// **'MÃX'**
  String get max;

  ///
  ///
  /// In es, this message translates to:
  /// **'Has completado todas las misiones.'**
  String get allMissionsCompleted;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡YA!'**
  String get go;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡A JUGAR!'**
  String get letsPlay;

  ///
  ///
  /// In es, this message translates to:
  /// **'Revisa tu conexiÃ³n a internet, la aventura no puede comenzar sin conexiÃ³n.'**
  String get errorNetwork;

  ///
  ///
  /// In es, this message translates to:
  /// **'Este correo ya estÃ¡ registrado. Intenta iniciar sesiÃ³n.'**
  String get errorEmailRegistered;

  ///
  ///
  /// In es, this message translates to:
  /// **'Credenciales incorrectas. Verifica tu email y contraseÃ±a.'**
  String get errorInvalidCredentials;

  ///
  ///
  /// In es, this message translates to:
  /// **'No existe una cuenta con este correo electrÃ³nico.'**
  String get errorUserNotFound;

  ///
  ///
  /// In es, this message translates to:
  /// **'La contraseÃ±a es muy corta.'**
  String get errorPasswordTooShort;

  ///
  ///
  /// In es, this message translates to:
  /// **'La nueva contraseÃ±a debe ser diferente a la anterior.'**
  String get errorPasswordSameAsOld;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta ha sido suspendida permanentemente.'**
  String get errorAccountSuspended;

  /// No description provided for @errorUnexpected.
  ///
  /// In es, this message translates to:
  /// **'OcurriÃ³ un error inesperado ({message})'**
  String errorUnexpected(String message);

  /// No description provided for @stripePaymentFailed.
  ///
  /// In es, this message translates to:
  /// **'El pago fallÃ³: {message}'**
  String stripePaymentFailed(String message);

  ///
  ///
  /// In es, this message translates to:
  /// **'VER MÃS'**
  String get stripeViewMore;

  ///
  ///
  /// In es, this message translates to:
  /// **'Detalle del Rechazo'**
  String get stripeRejectionDetail;

  /// No description provided for @stripeErrorCode.
  ///
  /// In es, this message translates to:
  /// **'CÃ³digo de Error: {code}'**
  String stripeErrorCode(String code);

  /// No description provided for @stripeDeclineReason.
  ///
  /// In es, this message translates to:
  /// **'RazÃ³n del Rechazo: {reason}'**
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
  /// **'OcurriÃ³ un error inesperado durante el pago.'**
  String get stripeUnexpectedError;

  ///
  ///
  /// In es, this message translates to:
  /// **'MisiÃ³n desbloqueada'**
  String get missionUnlocked;

  /// No description provided for @mineDetonated.
  ///
  /// In es, this message translates to:
  /// **'Â¡Mina detonada! Escudos restantes: {count}'**
  String mineDetonated(String count);

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡ERROR! -1 Vida'**
  String get genericErrorMinusLife;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡INCORRECTO! -1 Vida'**
  String get incorrectMinusLife;

  ///
  ///
  /// In es, this message translates to:
  /// **'El objetivo ya terminÃ³ la carrera.'**
  String get targetAlreadyFinished;

  ///
  ///
  /// In es, this message translates to:
  /// **'No quedan banderas ðŸš©'**
  String get noMoreFlags;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Tiempo agotado!'**
  String get timeUp;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡BOOM! Te quedaste sin escudos.'**
  String get boomNoShields;

  ///
  ///
  /// In es, this message translates to:
  /// **'Te has quedado sin vidas globales.'**
  String get outOfGlobalLives;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡EXPLOSIÃ“N!'**
  String get explosionTitle;

  /// No description provided for @lostALifeMsg.
  ///
  /// In es, this message translates to:
  /// **'{reason}\nHas perdido 1 vida.'**
  String lostALifeMsg(String reason);

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡VIDAS OBTENIDAS!'**
  String get livesObtained;

  ///
  ///
  /// In es, this message translates to:
  /// **'Puedes continuar jugando.'**
  String get canContinuePlaying;

  ///
  ///
  /// In es, this message translates to:
  /// **'Toca para abrir. MantÃ©n para marcar ðŸš©'**
  String get tapToOpenLongPressToFlag;

  ///
  ///
  /// In es, this message translates to:
  /// **'TOCA SOLO LOS NÃšMEROS PRIMOS'**
  String get tapOnlyPrimeNumbers;

  /// No description provided for @figuresLabel.
  ///
  /// In es, this message translates to:
  /// **'Cifras: {count} / {total}'**
  String figuresLabel(String count, String total);

  ///
  ///
  /// In es, this message translates to:
  /// **'Se acabÃ³ el tiempo.'**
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
  /// **'ðŸ CARRERA EN VIVO'**
  String get liveRace;

  ///
  ///
  /// In es, this message translates to:
  /// **'RENDIRSE'**
  String get surrender;

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸ‘† Toca un avatar para usar poderes'**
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
  /// **'TÃš'**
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
  /// **'â›” Ya terminaste la carrera. No puedes usar poderes en la sala de espera.'**
  String get waitingRoomNoPowers;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Chocaste con la pared!'**
  String get hitWall;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Te mordiste la cola!'**
  String get hitSelf;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Chocaste con una roca!'**
  String get hitRock;

  /// No description provided for @crashAttemptsLeft.
  ///
  /// In es, this message translates to:
  /// **'Â¡Choque! Intentos restantes: {count}. Reiniciando...'**
  String crashAttemptsLeft(String count);

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Agotaste tus intentos!'**
  String get outOfAttempts;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡FALLASTE!'**
  String get failedTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'CUÃNTO ES'**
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
  /// **'CÃ¡lculo errÃ³neo. Sin vidas.'**
  String get wrongCalculationNoLives;

  /// No description provided for @versionLabel.
  ///
  /// In es, this message translates to:
  /// **'VersiÃ³n {number}'**
  String versionLabel(String number);

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿QuÃ© hay de nuevo?'**
  String get updatesTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'DetecciÃ³n de nuevas anomalÃ­as corregidas y optimizaciones de red completadas:'**
  String get anomaliesDetected;

  ///
  ///
  /// In es, this message translates to:
  /// **'Mejoras de rendimiento y correcciÃ³n de errores generales.'**
  String get performanceImprovements;

  ///
  ///
  /// In es, this message translates to:
  /// **'TRÃ‰BOL OBTENIDO'**
  String get cloverObtained;

  /// No description provided for @goldenClover.
  ///
  /// In es, this message translates to:
  /// **'TrÃ©bol Dorado {number}'**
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
  /// **'ADIVINA LA PELÃCULA'**
  String get guessTheMovie;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Fallaste! Sigue buscando.'**
  String get failTryAgain;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Evita las bombasÃ­!'**
  String get avoidBombs;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡EMPATE!'**
  String get drawTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Nadie gana esta ronda.\nÂ¡IntÃ©ntalo de nuevo!'**
  String get drawMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'UbicaciÃ³n Falsa Detectada'**
  String get fakeGpsDetected;

  ///
  ///
  /// In es, this message translates to:
  /// **'VERIFICAR CÃ“DIGO'**
  String get verifyCode;

  /// No description provided for @giftReceived.
  ///
  /// In es, this message translates to:
  /// **'Â¡{name} te ha regalado un {power}!'**
  String giftReceived(String name, String power);

  ///
  ///
  /// In es, this message translates to:
  /// **'SesiÃ³n no vÃ¡lida.'**
  String get invalidSession;

  ///
  ///
  /// In es, this message translates to:
  /// **'EstÃ¡s suspendido de esta competencia. Solo puedes observar.'**
  String get suspendedMessage;

  /// No description provided for @entryFeeMessage.
  ///
  /// In es, this message translates to:
  /// **'Este evento requiere una inscripciÃ³n de {fee} trÃ©boles'**
  String entryFeeMessage(String fee);

  ///
  ///
  /// In es, this message translates to:
  /// **'SERVIR CÃ“CTEL'**
  String get serveCocktail;

  ///
  ///
  /// In es, this message translates to:
  /// **'ERROR CRÃTICO'**
  String get criticalError;

  ///
  ///
  /// In es, this message translates to:
  /// **'FALLO DE SINCRONÃA'**
  String get syncFailure;

  ///
  ///
  /// In es, this message translates to:
  /// **'CAPTURA EL NÃšMERO'**
  String get captureTheNumber;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Evita las bombasÃ­!'**
  String get avoidTheBombs;

  ///
  ///
  /// In es, this message translates to:
  /// **'Cargando desafÃ­o...'**
  String get loadingChallenge;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿CUÃL ES LA CAPITAL DE ESTA BANDERA?'**
  String get whatIsTheCapital;

  ///
  ///
  /// In es, this message translates to:
  /// **'Escudo Activo: BloquearÃ¡ el prÃ³ximo ataque'**
  String get activeShieldMsg;

  ///
  ///
  /// In es, this message translates to:
  /// **'Debes iniciar sesiÃ³n para observar.'**
  String get mustLoginToSpectate;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Dron estrellado!'**
  String get droneCrash;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿CuÃ¡l resultado es MAYOR?'**
  String get whichResultIsGreater;

  ///
  ///
  /// In es, this message translates to:
  /// **'ElecciÃ³n incorrecta. Sin vidas.'**
  String get wrongChoiceNoLives;

  ///
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiar de modo de juego o salir de la aplicaciÃ³n.'**
  String get changeModeOrExit;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©bol Dorado 1'**
  String get storyTitle1;

  ///
  ///
  /// In es, this message translates to:
  /// **'El Despertar'**
  String get storySubtitle1;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©bol Dorado 2'**
  String get storyTitle2;

  ///
  ///
  /// In es, this message translates to:
  /// **'El CÃ³digo de Acceso'**
  String get storySubtitle2;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©bol Dorado 3'**
  String get storyTitle3;

  ///
  ///
  /// In es, this message translates to:
  /// **'Archivos HistÃ³ricos'**
  String get storySubtitle3;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©bol Dorado 4'**
  String get storyTitle4;

  ///
  ///
  /// In es, this message translates to:
  /// **'La SeÃ±al Oculta'**
  String get storySubtitle4;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©bol Dorado 5'**
  String get storyTitle5;

  ///
  ///
  /// In es, this message translates to:
  /// **'Laberinto Urbano'**
  String get storySubtitle5;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©bol Dorado 6'**
  String get storyTitle6;

  ///
  ///
  /// In es, this message translates to:
  /// **'Realidad Codificada'**
  String get storySubtitle6;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©bol Dorado 7'**
  String get storyTitle7;

  ///
  ///
  /// In es, this message translates to:
  /// **'El Nexo'**
  String get storySubtitle7;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©bol Dorado 8'**
  String get storyTitle8;

  ///
  ///
  /// In es, this message translates to:
  /// **'Paradoja Final'**
  String get storySubtitle8;

  ///
  ///
  /// In es, this message translates to:
  /// **'TrÃ©bol Dorado 9'**
  String get storyTitle9;

  ///
  ///
  /// In es, this message translates to:
  /// **'SoberanÃ­a Global'**
  String get storySubtitle9;

  ///
  ///
  /// In es, this message translates to:
  /// **'El mapa de tu reino estÃ¡ corrupto en la base de datos del futuro. DeberÃ¡s reconstruirlo pieza por pieza para calibrar tu brÃºjula temporal.'**
  String get storyDesc1;

  ///
  ///
  /// In es, this message translates to:
  /// **'La terminal de seguridad no reconoce tu lenguaje antiguo. DeberÃ¡s descifrar las palabras clave antes de que el sistema te bloquee permanentemente.'**
  String get storyDesc2;

  ///
  ///
  /// In es, this message translates to:
  /// **'Para confirmar tu procedencia, el ordenador central te pondrÃ¡ a prueba sobre los sÃ­mbolos de los reinos que dejaron de existir hace siglos.'**
  String get storyDesc3;

  ///
  ///
  /// In es, this message translates to:
  /// **'El camino hacia la zona de carga estÃ¡ plagado de peligros ocultos. DeberÃ¡s avanzar con extrema precauciÃ³n para no activar las defensas automÃ¡ticas.'**
  String get storyDesc4;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los circuitos de la ciudad estÃ¡n al lÃ­mite. DeberÃ¡s navegar por el flujo de informaciÃ³n sin tocar las paredes de datos o el sistema colapsarÃ¡.'**
  String get storyDesc5;

  ///
  ///
  /// In es, this message translates to:
  /// **'Una imagen de tu castillo estÃ¡ fragmentada por el tiempo. DeberÃ¡s restaurarla completamente para anclar tu mente al pasado.'**
  String get storyDesc6;

  ///
  ///
  /// In es, this message translates to:
  /// **'El futuro estÃ¡ intentando engaÃ±arte con una copia falsa de tu realidad. DeberÃ¡s encontrar las anomalÃ­as en la matriz para romper el encantamiento.'**
  String get storyDesc7;

  ///
  ///
  /// In es, this message translates to:
  /// **'Un Ãºltimo ajuste de sistemas antes de la gran apertura del portal. Cada segundo cuenta.'**
  String get storyDesc8;

  ///
  ///
  /// In es, this message translates to:
  /// **'La realidad se estÃ¡ desmoronando mientras el portal se abre. DeberÃ¡s estabilizar la brecha cuÃ¡ntica con precisiÃ³n perfecta para permitir tu regreso a Asthoria.'**
  String get storyDesc9;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTABLECER CONEXIÃ“N'**
  String get establishConnection;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMAS CALIBRANDO...'**
  String get calibratingSystems;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Error de cÃ¡lculo! -1 vida'**
  String get calculationErrorMinusLife;

  /// No description provided for @incorrectAttemptsLeft.
  ///
  /// In es, this message translates to:
  /// **'Incorrecto. Te quedan {count} intentos.'**
  String incorrectAttemptsLeft(int count);

  /// No description provided for @merchandiseError.
  ///
  /// In es, this message translates to:
  /// **'Error de MercancÃ­a: {message}'**
  String merchandiseError(String message);

  /// No description provided for @errorGeneral.
  ///
  /// In es, this message translates to:
  /// **'Error: {message}'**
  String errorGeneral(String message);

  ///
  ///
  /// In es, this message translates to:
  /// **'MÃ³dulo en desarrollo'**
  String get moduleUnderDevelopment;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay productos configurados aÃºn.'**
  String get noProductsConfigured;

  ///
  ///
  /// In es, this message translates to:
  /// **'Eliminar Producto'**
  String get deleteProduct;

  /// No description provided for @deleteProductConfirm.
  ///
  /// In es, this message translates to:
  /// **'Â¿EstÃ¡s seguro de que deseas eliminar \'{name}\'?'**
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
  /// **'Â¿DE QUÃ‰ PAÃS ES ESTA BANDERA?'**
  String get whatCountryIsThisFlag;

  ///
  ///
  /// In es, this message translates to:
  /// **'El evento no tiene ubicaciÃ³n definida.'**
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
  /// **'Â¡ATAQUE BLOQUEADO!'**
  String get attackBlocked;

  /// No description provided for @shieldBroken.
  ///
  /// In es, this message translates to:
  /// **'Â¡ESCUDO ROTO!'**
  String get shieldBroken;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡TU ATAQUE FUE BLOQUEADO!'**
  String get attackWasBlocked;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¿Salir del Evento?'**
  String get exitEventTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Perdiste conexiÃ³n durante el misiÃ³n!\nHas perdido una vida.'**
  String get connectionLostDuringMinigame;

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸ›¡ï¸ðŸ’” Â¡ESCUDO ROTO!'**
  String get shieldBrokenToast;

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸ›¡ï¸ Â¡ATAQUE BLOQUEADO!'**
  String get attackBlockedToast;

  ///
  ///
  /// In es, this message translates to:
  /// **'â›” Â¡TU ATAQUE FUE BLOQUEADO!'**
  String get attackBlockedByEnemyToast;

  ///
  ///
  /// In es, this message translates to:
  /// **'El objetivo tenÃ­a un escudo activo'**
  String get targetHadShield;

  /// No description provided for @youHaveLivesNow.
  ///
  /// In es, this message translates to:
  /// **'Ahora tienes {count} vidas.\nPuedes continuar jugando.'**
  String youHaveLivesNow(int count);

  ///
  ///
  /// In es, this message translates to:
  /// **'AÃºn no tienes vidas.\nNecesitas comprar mÃ¡s vidas para continuar.'**
  String get stillNoLives;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡SIN VIDAS!'**
  String get noLivesTitleLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Si sales ahora, podrÃ­as perder tu progreso o tu posiciÃ³n en el ranking.'**
  String get exitEventMessage;

  ///
  ///
  /// In es, this message translates to:
  /// **'Perdiste conexiÃ³n a internet.\nPor favor, reconÃ©ctate e inicia sesiÃ³n.'**
  String get connectionLostGeneral;

  ///
  ///
  /// In es, this message translates to:
  /// **'SEÃ‘AL BAJA'**
  String get lowSignalLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECONECTANDO...'**
  String get reconnectingLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'RECONEXIÃ“N FALLIDA'**
  String get reconnectionFailedLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'SerÃ¡s desconectado si no se recupera la conexiÃ³n'**
  String get willBeDisconnected;

  ///
  ///
  /// In es, this message translates to:
  /// **'SALIR'**
  String get exitLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'GestiÃ³n de MercancÃ­a'**
  String get merchandiseManagementTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'GestiÃ³n de imÃ¡genes y recursos de marca'**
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
  /// **'SubtÃ­tulo (Opcional)'**
  String get subtitleLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'CategorÃ­a'**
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
  /// **'DescripciÃ³n'**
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
  /// **'InformaciÃ³n BÃ¡sica'**
  String get basicInformation;

  ///
  ///
  /// In es, this message translates to:
  /// **'ImÃ¡genes y Recursos'**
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
  /// **'AuditorÃ­a'**
  String get auditTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Error cargando logs'**
  String get errorLoadingLogs;

  ///
  ///
  /// In es, this message translates to:
  /// **'AcciÃ³n'**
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
  /// **'âœ… InscripciÃ³n aprobada'**
  String get registrationApproved;

  ///
  ///
  /// In es, this message translates to:
  /// **'ðŸš« InscripciÃ³n rechazada'**
  String get registrationRejected;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Te estrellaste! Sin vidas.'**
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
  /// **'DESAFÃO VERDADERO O FALSO'**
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
  /// **'Se acabÃ³ el tiempo.'**
  String get timeOut;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Correcto! Es verdad.'**
  String get statementTrue;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡Correcto! Es falso.'**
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
  /// **'Â¿EstÃ¡s seguro de que quieres eliminar esta pista? Esta acciÃ³n no se puede deshacer.'**
  String get deleteClueConfirm;

  ///
  ///
  /// In es, this message translates to:
  /// **'Pista eliminada'**
  String get clueDeleted;

  ///
  ///
  /// In es, this message translates to:
  /// **'El tÃ­tulo es requerido'**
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
  /// **'CONFIGURACIÃ“N'**
  String get configTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tipo de MisiÃ³n'**
  String get minigameType;

  ///
  ///
  /// In es, this message translates to:
  /// **'TÃ­tulo de la Pista'**
  String get clueTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'InstrucciÃ³n para el Jugador'**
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
  /// **'UBICACIÃ“N (OPCIONAL)'**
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
  /// **'Editar Pista / MisiÃ³n'**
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
  /// **'Selecciona dos tarjetas para intercambiar su posiciÃ³n.\nEl mÃ¡s antiguo debe ir arriba.'**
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
  /// **'Â¡Te han ahorcado!'**
  String get youWereHanged;

  ///
  ///
  /// In es, this message translates to:
  /// **'SISTEMA BLOQUEADO'**
  String get systemBlockedTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Te has quedado sin vidas. No puedes continuar en este misiÃ³n.'**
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
  /// **'Desliza para mover â€¢ Toca para rotar'**
  String get tetrisControlsInstructions;

  ///
  ///
  /// In es, this message translates to:
  /// **'ESTADO:'**
  String get stateLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡ATENTO AL NÃšMERO!'**
  String get watchTheNumber;

  ///
  ///
  /// In es, this message translates to:
  /// **'INGRESA EL NÃšMERO'**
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
  /// **'CÃ“DIGO INCORRECTO'**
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
  /// **'Â¡ExplotÃ³ una bomba! ðŸ’¥'**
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
  /// **'Â¿REINICIAR NIVEL?'**
  String get restartLevelTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'Reiniciar el nivel te costarÃ¡ 1 VIDA.\nÂ¿Deseas continuar?'**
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
  /// **'Se ha descontado -1 â¤ï¸ de tu cuenta'**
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
  /// **'Â¡BIEN!'**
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
  /// **'Â¡La vieja te ha ganado!'**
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
  /// **'IGUALA EL CÃ“CTEL'**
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
  /// **'La pelÃ­cula para'**
  String get theMovieFor;

  ///
  ///
  /// In es, this message translates to:
  /// **'MODO ANOMALÃA'**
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
  /// **'Sin vidas para continuar el cÃ¡lculo'**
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
  /// **'MEMORIZA LA POSICIÃ“N'**
  String get memorizePosition;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡AQUÃ VAN!'**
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
  /// **'SelecciÃ³n incorrecta'**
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
  /// **'Â¡PODER ACTIVADO!'**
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
  /// **'CÃ“DIGO INCORRECTO'**
  String get incorrectQrCodeTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'El cÃ³digo QR escaneado no pertenece a esta tienda. Intenta de nuevo.'**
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
  /// **'AÃºn no se han registrado tiendas para este evento'**
  String get noStoresAvailableDetail;

  ///
  ///
  /// In es, this message translates to:
  /// **'TIENDA'**
  String get merchandiseStoreTitle;

  ///
  ///
  /// In es, this message translates to:
  /// **'CATEGORÃAS'**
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
  /// **'Canjea tus TrÃ©boles'**
  String get redeemCloversHint;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay productos en esta categorÃ­a.'**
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
  /// **'Â¿Deseas canjear \'{item}\'?'**
  String confirmRedemptionDetail(String item);

  ///
  ///
  /// In es, this message translates to:
  /// **'Costo:'**
  String get costLabel;

  ///
  ///
  /// In es, this message translates to:
  /// **'SÃ, CANJEAR'**
  String get yesRedeemButton;

  ///
  ///
  /// In es, this message translates to:
  /// **'â³ Solicitud enviada. Un administrador revisarÃ¡ tu canje pronto.'**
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
  /// **'El agua hierve a 90Â°C a nivel del mar.'**
  String get tf_q3;

  ///
  ///
  /// In es, this message translates to:
  /// **'Hierve a 100Â°C.'**
  String get tf_q3_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los delfines son mamÃ­feros.'**
  String get tf_q4;

  ///
  ///
  /// In es, this message translates to:
  /// **'El cuerpo humano adulto tiene 206 huesos.'**
  String get tf_q5;

  ///
  ///
  /// In es, this message translates to:
  /// **'El sonido viaja mÃ¡s rÃ¡pido que la luz.'**
  String get tf_q6;

  ///
  ///
  /// In es, this message translates to:
  /// **'La luz es 1 millÃ³n de veces mÃ¡s rÃ¡pida.'**
  String get tf_q6_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'Los pingÃ¼inos pueden volar.'**
  String get tf_q7;

  ///
  ///
  /// In es, this message translates to:
  /// **'Son aves nadadoras, no voladoras.'**
  String get tf_q7_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'El elemento quÃ­mico del oro es Au.'**
  String get tf_q8;

  ///
  ///
  /// In es, this message translates to:
  /// **'JÃºpiter es el planeta mÃ¡s grande del Sistema Solar.'**
  String get tf_q9;

  ///
  ///
  /// In es, this message translates to:
  /// **'Las nubes estÃ¡n hechas de algodÃ³n.'**
  String get tf_q10;

  ///
  ///
  /// In es, this message translates to:
  /// **'EstÃ¡n hechas de vapor y gotas de agua.'**
  String get tf_q10_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'El diamante es el material natural mÃ¡s duro.'**
  String get tf_q11;

  ///
  ///
  /// In es, this message translates to:
  /// **'La ballena azul es el animal mÃ¡s grande del mundo.'**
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
  /// **'La atmÃ³sfera tiene mÃ¡s oxÃ­geno que nitrÃ³geno.'**
  String get tf_q14;

  ///
  ///
  /// In es, this message translates to:
  /// **'Tiene un 78% de nitrÃ³geno.'**
  String get tf_q14_c;

  ///
  ///
  /// In es, this message translates to:
  /// **'Venus es el planeta mÃ¡s caliente del Sistema Solar.'**
  String get tf_q15;

  ///
  ///
  /// In es, this message translates to:
  /// **'Selecciona el MÃ©todo de Pago'**
  String get selectPaymentMethod;

  /// No description provided for @creditDebitCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta de CrÃ©dito / DÃ©bito'**
  String get creditDebitCard;

  /// No description provided for @internationalTransfer.
  ///
  /// In es, this message translates to:
  /// **'Transferencia internacional'**
  String get internationalTransfer;

  ///
  ///
  /// In es, this message translates to:
  /// **'Visa, Mastercard, Amex â€” pago en USD'**
  String get cardDescription;

  ///
  ///
  /// In es, this message translates to:
  /// **'No hay mÃ©todos de pago disponibles por ahora'**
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
  /// **'Cantidad de TrÃ©boles'**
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
  /// **'Precio invÃ¡lido'**
  String get adminInvalidPrice;

  /// No description provided for @adminInvalidQuantity.
  ///
  /// In es, this message translates to:
  /// **'Cantidad invÃ¡lida'**
  String get adminInvalidQuantity;

  /// No description provided for @adminPlansManagementTitle.
  ///
  /// In es, this message translates to:
  /// **'GestiÃ³n de Planes de TrÃ©boles'**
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
  /// **'PrÃ³ximos'**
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
  /// **'Buscar por tÃ­tulo...'**
  String get adminSearchHint;

  /// No description provided for @adminNoCompetitionsFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontraron competencias'**
  String get adminNoCompetitionsFound;

  /// No description provided for @adminNoLocation.
  ///
  /// In es, this message translates to:
  /// **'UbicaciÃ³n no especificada'**
  String get adminNoLocation;

  /// No description provided for @adminViewDetailsAndRequests.
  ///
  /// In es, this message translates to:
  /// **'VER DETALLES Y SOLICITUDES'**
  String get adminViewDetailsAndRequests;

  /// No description provided for @adminLogoutConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Cerrar SesiÃ³n'**
  String get adminLogoutConfirmTitle;

  /// No description provided for @adminLogoutConfirmDesc.
  ///
  /// In es, this message translates to:
  /// **'Â¿EstÃ¡s seguro de que deseas salir del panel de administraciÃ³n?'**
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
  /// **'Cerrar SesiÃ³n'**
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
  /// **'TesorerÃ­a'**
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
  /// **'DesafÃ­o de repeticiÃ³n de patrones'**
  String get adminMinigameMemorySubtitle;

  /// No description provided for @adminMinigameCocktailTitle.
  ///
  /// In es, this message translates to:
  /// **'Mezclador de CÃ³cteles'**
  String get adminMinigameCocktailTitle;

  /// No description provided for @adminMinigameCocktailSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Juego de mezcla de colores'**
  String get adminMinigameCocktailSubtitle;

  /// No description provided for @adminMinigamesTitle.
  ///
  /// In es, this message translates to:
  /// **'GestiÃ³n de Minijuegos'**
  String get adminMinigamesTitle;

  /// No description provided for @adminMinigamesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Configura los parÃ¡metros de los juegos incluidos en las competencias.'**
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
  /// **'InformaciÃ³n BÃ¡sica'**
  String get adminBasicInfo;

  /// No description provided for @adminEventTitleLabel.
  ///
  /// In es, this message translates to:
  /// **'TÃ­tulo del Evento'**
  String get adminEventTitleLabel;

  /// No description provided for @adminEventTitleHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Gran Carrera Asthoria'**
  String get adminEventTitleHint;

  /// No description provided for @adminDescriptionLabel.
  ///
  /// In es, this message translates to:
  /// **'DescripciÃ³n'**
  String get adminDescriptionLabel;

  /// No description provided for @adminDescriptionHint.
  ///
  /// In es, this message translates to:
  /// **'Explica de quÃ© trata el evento...'**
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
  /// **'SelecciÃ³n Manual de Sponsors'**
  String get adminSelectiveSponsorsLabel;

  /// No description provided for @adminSelectiveSponsorsSubtitleEnabled.
  ///
  /// In es, this message translates to:
  /// **'Sponsors seleccionados manualmente'**
  String get adminSelectiveSponsorsSubtitleEnabled;

  /// No description provided for @adminSelectiveSponsorsSubtitleDisabled.
  ///
  /// In es, this message translates to:
  /// **'Se usarÃ¡n todos los sponsors activos'**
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
  /// **'ConfiguraciÃ³n del Juego'**
  String get adminGameConfig;

  /// No description provided for @adminMaxParticipants.
  ///
  /// In es, this message translates to:
  /// **'MÃ¡ximo de Participantes'**
  String get adminMaxParticipants;

  /// No description provided for @adminRequiredField.
  ///
  /// In es, this message translates to:
  /// **'Campo requerido'**
  String get adminRequiredField;

  /// No description provided for @adminInvalidVal.
  ///
  /// In es, this message translates to:
  /// **'Valor invÃ¡lido'**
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
  /// **'Deja vacÃ­o para GRATIS'**
  String get adminFreeEntry;

  /// No description provided for @adminCreateEventSuccess.
  ///
  /// In es, this message translates to:
  /// **'Evento creado con Ã©xito'**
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
  /// **'TÃ­tulo del Evento'**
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
  /// **'Info BÃ¡sica'**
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
  /// **'MÃ­nimo: {n}'**
  String adminMinVal(int n);

  /// No description provided for @adminMaxVal.
  ///
  /// In es, this message translates to:
  /// **'MÃ¡ximo: {n}'**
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
  /// **'ConfiguraciÃ³n de Premios'**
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
  /// **'Tipo de DesafÃ­o'**
  String get adminChallengeType;

  /// No description provided for @adminClueTitle.
  ///
  /// In es, this message translates to:
  /// **'TÃ­tulo de la Pista'**
  String get adminClueTitle;

  /// No description provided for @adminHangmanClue.
  ///
  /// In es, this message translates to:
  /// **'Pista de Ahorcado'**
  String get adminHangmanClue;

  /// No description provided for @adminClueInstruction.
  ///
  /// In es, this message translates to:
  /// **'InstrucciÃ³n de la Pista'**
  String get adminClueInstruction;

  /// No description provided for @adminXpReward.
  ///
  /// In es, this message translates to:
  /// **'Recompensa XP'**
  String get adminXpReward;

  /// No description provided for @adminGeolocation.
  ///
  /// In es, this message translates to:
  /// **'GeolocalizaciÃ³n'**
  String get adminGeolocation;

  /// No description provided for @adminLocationHintLabel.
  ///
  /// In es, this message translates to:
  /// **'Referencia de UbicaciÃ³n'**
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
  /// **'Usar UbicaciÃ³n del Evento'**
  String get adminUseEventLocation;

  /// No description provided for @adminMyLocation.
  ///
  /// In es, this message translates to:
  /// **'Mi UbicaciÃ³n'**
  String get adminMyLocation;

  /// No description provided for @adminAlliedStores.
  ///
  /// In es, this message translates to:
  /// **'Tiendas Aliadas'**
  String get adminAlliedStores;

  /// No description provided for @adminNoStoresAdded.
  ///
  /// In es, this message translates to:
  /// **'No hay tiendas aÃ±adidas'**
  String get adminNoStoresAdded;

  /// No description provided for @adminViewStoreQR.
  ///
  /// In es, this message translates to:
  /// **'Ver QR de Tienda'**
  String get adminViewStoreQR;

  /// No description provided for @adminAddStore.
  ///
  /// In es, this message translates to:
  /// **'AÃ±adir Tienda'**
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
  /// **'SISTEMA DE ADMINISTRACIÃ“N'**
  String get adminSystemTitle;

  /// No description provided for @adminSystemSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Panel de control y gestiÃ³n global'**
  String get adminSystemSubtitle;

  /// No description provided for @adminWelcomeTitle.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido al Panel de Control'**
  String get adminWelcomeTitle;

  /// No description provided for @adminWelcomeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Gestiona eventos, usuarios y la economÃ­a de la plataforma'**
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
  /// **'Planes de TrÃ©boles'**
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
  /// **'Ã“rdenes Stripe'**
  String get adminStripeOrders;

  /// No description provided for @adminMerchandise.
  ///
  /// In es, this message translates to:
  /// **'MercancÃ­a'**
  String get adminMerchandise;

  /// No description provided for @adminMetrics.
  ///
  /// In es, this message translates to:
  /// **'MÃ©tricas'**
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
  /// **'AuditorÃ­a'**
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
  /// **'Precio base: {price} â˜˜ï¸'**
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
  /// **'No se puede editar un evento que ya no estÃ¡ pendiente'**
  String get adminEditBlockedNotPending;

  /// No description provided for @adminCompetitionUpdated.
  ///
  /// In es, this message translates to:
  /// **'Competencia actualizada'**
  String get adminCompetitionUpdated;

  /// No description provided for @adminAcceptAllRequestsConfirm.
  ///
  /// In es, this message translates to:
  /// **'Â¿Aprobar todas?'**
  String get adminAcceptAllRequestsConfirm;

  /// Confirmation message to approve all requests
  ///
  /// In es, this message translates to:
  /// **'Se aprobarÃ¡n todas las solicitudes de registro pendientes.'**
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
  /// **'Esta acciÃ³n es irreversible.'**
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
  /// **'AnÃ¡lisis de Flujo'**
  String get adminFlowAnalysis;

  /// No description provided for @adminStartEventButton.
  ///
  /// In es, this message translates to:
  /// **'Iniciar Evento'**
  String get adminStartEventButton;

  /// No description provided for @adminStartEventNowConfirm.
  ///
  /// In es, this message translates to:
  /// **'Â¿Iniciar ahora?'**
  String get adminStartEventNowConfirm;

  /// No description provided for @adminStartEventDesc.
  ///
  /// In es, this message translates to:
  /// **'El evento comenzarÃ¡ inmediatamente para todos los participantes.'**
  String get adminStartEventDesc;

  /// No description provided for @adminStartEventSuccess.
  ///
  /// In es, this message translates to:
  /// **'Evento iniciado con Ã©xito'**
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
  /// **'Se borrarÃ¡ todo el progreso y se devolverÃ¡ a estado pendiente.'**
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
  /// **'Â¿EstÃ¡s seguro de eliminar la tienda {name}?'**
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
  /// **'Â¿Seguro que desea eliminar el evento {name}?'**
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
  /// **'DistribuciÃ³n Real'**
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
  /// **'MÃ©tricas de Eventos'**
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
  /// **'ComisiÃ³n de Pasarela'**
  String get adminGatewayFeeTitle;

  /// No description provided for @adminRechargeButtonTitle.
  ///
  /// In es, this message translates to:
  /// **'Recargas de Saldo'**
  String get adminRechargeButtonTitle;

  /// No description provided for @adminMerchandiseStoreTitle.
  ///
  /// In es, this message translates to:
  /// **'Tienda de MercancÃ­a'**
  String get adminMerchandiseStoreTitle;

  /// No description provided for @adminPaymentMethodsTitle.
  ///
  /// In es, this message translates to:
  /// **'MÃ©todos de Pago'**
  String get adminPaymentMethodsTitle;

  /// No description provided for @adminPagoMovilTitle.
  ///
  /// In es, this message translates to:
  /// **'Datos de Pago MÃ³vil'**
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

  /// No description provided for @adminPaymentMethodsUpdated.
  ///
  /// In es, this message translates to:
  /// **'MÃ©todos de pago actualizados'**
  String get adminPaymentMethodsUpdated;

  /// No description provided for @adminPaymentMethodsUpdateError.
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar mÃ©todos de pago'**
  String get adminPaymentMethodsUpdateError;

  /// No description provided for @adminInvalidFormat.
  ///
  /// In es, this message translates to:
  /// **'Formato invÃ¡lido'**
  String get adminInvalidFormat;

  /// No description provided for @adminVersionConfigUpdated.
  ///
  /// In es, this message translates to:
  /// **'ConfiguraciÃ³n de versiÃ³n actualizada'**
  String get adminVersionConfigUpdated;

  /// No description provided for @adminVersionConfigUpdateError.
  ///
  /// In es, this message translates to:
  /// **'Error al actualizar configuraciÃ³n de versiÃ³n'**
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
  /// **'Tiempos de minijuego invÃ¡lidos'**
  String get adminMinigameTimeInvalid;

  /// No description provided for @adminConfigSavedSuccess.
  ///
  /// In es, this message translates to:
  /// **'ConfiguraciÃ³n guardada'**
  String get adminConfigSavedSuccess;

  /// No description provided for @adminConfigSavedError.
  ///
  /// In es, this message translates to:
  /// **'Error al guardar configuraciÃ³n'**
  String get adminConfigSavedError;

  /// No description provided for @adminGlobalConfigTitle.
  ///
  /// In es, this message translates to:
  /// **'ConfiguraciÃ³n Global'**
  String get adminGlobalConfigTitle;

  /// No description provided for @adminGlobalConfigSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes del sistema y parÃ¡metros generales'**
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
  /// **'Buscar secciÃ³n...'**
  String get adminSearchSectionHint;

  /// No description provided for @adminSaveConfig.
  ///
  /// In es, this message translates to:
  /// **'Guardar ConfiguraciÃ³n'**
  String get adminSaveConfig;

  /// No description provided for @adminExchangeRateDesc.
  ///
  /// In es, this message translates to:
  /// **'Tasa de cambio oficial para conversiones Bs/USD.'**
  String get adminExchangeRateDesc;

  /// No description provided for @adminEnterValidValue.
  ///
  /// In es, this message translates to:
  /// **'Ingrese un valor vÃ¡lido'**
  String get adminEnterValidValue;

  /// No description provided for @adminGatewayFeeDesc.
  ///
  /// In es, this message translates to:
  /// **'Porcentaje de comisiÃ³n cobrado por la pasarela de pagos.'**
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
  /// **'Controla si los usuarios ven la pestaÃ±a de tienda.'**
  String get adminStoreVisibilityControl;

  /// No description provided for @adminEnableDisableMethods.
  ///
  /// In es, this message translates to:
  /// **'Habilitar/Deshabilitar MÃ©todos'**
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
  /// **'Datos para que los usuarios realicen el pago mÃ³vil.'**
  String get adminPagoMovilDataDesc;

  /// No description provided for @adminBankCodeLabel.
  ///
  /// In es, this message translates to:
  /// **'CÃ³digo del Banco'**
  String get adminBankCodeLabel;

  /// No description provided for @adminIdCardLabel.
  ///
  /// In es, this message translates to:
  /// **'CÃ©dula/RIF'**
  String get adminIdCardLabel;

  /// No description provided for @adminPhoneLabel.
  ///
  /// In es, this message translates to:
  /// **'TelÃ©fono'**
  String get adminPhoneLabel;

  /// No description provided for @adminVersionInfoDesc.
  ///
  /// In es, this message translates to:
  /// **'Control de la versiÃ³n mÃ­nima requerida para jugar.'**
  String get adminVersionInfoDesc;

  /// No description provided for @adminPublishedVersion.
  ///
  /// In es, this message translates to:
  /// **'VersiÃ³n Publicada'**
  String get adminPublishedVersion;

  /// No description provided for @adminPublishedVersionDesc.
  ///
  /// In es, this message translates to:
  /// **'Ãšltima versiÃ³n disponible en tiendas.'**
  String get adminPublishedVersionDesc;

  /// No description provided for @adminMinVersionRequired.
  ///
  /// In es, this message translates to:
  /// **'VersiÃ³n MÃ­nima'**
  String get adminMinVersionRequired;

  /// No description provided for @adminMinVersionDesc.
  ///
  /// In es, this message translates to:
  /// **'Los usuarios por debajo de esta versiÃ³n serÃ¡n bloqueados.'**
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
  /// **'Guardar VersiÃ³n'**
  String get adminSaveVersion;

  /// No description provided for @adminPowerPricesDesc.
  ///
  /// In es, this message translates to:
  /// **'Costo base en crÃ©ditos para cada poder.'**
  String get adminPowerPricesDesc;

  /// No description provided for @adminSecondsHint.
  ///
  /// In es, this message translates to:
  /// **'segundos'**
  String get adminSecondsHint;

  /// No description provided for @adminMinigameTimingDesc.
  ///
  /// In es, this message translates to:
  /// **'Tiempo mÃ­nimo de espera para completar minijuegos por dificultad.'**
  String get adminMinigameTimingDesc;

  /// No description provided for @adminEnableMinTimings.
  ///
  /// In es, this message translates to:
  /// **'Habilitar ValidaciÃ³n de Tiempo'**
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
  /// **'FÃ¡cil'**
  String get adminEasy;

  /// No description provided for @adminMedium.
  ///
  /// In es, this message translates to:
  /// **'Medio'**
  String get adminMedium;

  /// No description provided for @adminHard.
  ///
  /// In es, this message translates to:
  /// **'DifÃ­cil'**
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
  /// **'Â¿Desea aprobar el registro de {user}?'**
  String adminApproveRegistrationConfirm(String user);

  /// No description provided for @adminRejectRegistrationConfirm.
  ///
  /// In es, this message translates to:
  /// **'Â¿Desea rechazar el registro de {user}?'**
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
  /// **'ConfiguraciÃ³n guardada'**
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
  /// **'Fallo en la generaciÃ³n'**
  String get adminGenerationFailed;

  /// No description provided for @adminNetworkError.
  ///
  /// In es, this message translates to:
  /// **'Error de red'**
  String get adminNetworkError;

  /// No description provided for @adminOnlineAutomationTitle.
  ///
  /// In es, this message translates to:
  /// **'AutomatizaciÃ³n Online'**
  String get adminOnlineAutomationTitle;

  /// No description provided for @adminOnlineAutomationSubtitle.
  ///
  /// In es, this message translates to:
  /// **'ProgramaciÃ³n de eventos automÃ¡ticos'**
  String get adminOnlineAutomationSubtitle;

  /// No description provided for @adminGenerateNow.
  ///
  /// In es, this message translates to:
  /// **'Generar Ahora'**
  String get adminGenerateNow;

  /// No description provided for @adminAutomationActive.
  ///
  /// In es, this message translates to:
  /// **'AutomatizaciÃ³n Activa'**
  String get adminAutomationActive;

  /// No description provided for @adminAutomationDisabled.
  ///
  /// In es, this message translates to:
  /// **'AutomatizaciÃ³n Desactivada'**
  String get adminAutomationDisabled;

  /// No description provided for @adminAutomationDesc.
  ///
  /// In es, this message translates to:
  /// **'Si estÃ¡ activa, el sistema generarÃ¡ eventos automÃ¡ticamente.'**
  String get adminAutomationDesc;

  /// No description provided for @adminCreationModeTitle.
  ///
  /// In es, this message translates to:
  /// **'Modo de CreaciÃ³n'**
  String get adminCreationModeTitle;

  /// No description provided for @adminCreationModeDesc.
  ///
  /// In es, this message translates to:
  /// **'CÃ³mo se deben crear los nuevos eventos.'**
  String get adminCreationModeDesc;

  /// No description provided for @adminAutomaticLabel.
  ///
  /// In es, this message translates to:
  /// **'AutomÃ¡tico'**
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
  /// **'PrÃ³ximo evento: {time}'**
  String adminNextEventLabel(String time);

  /// No description provided for @adminGenerationParamsTitle.
  ///
  /// In es, this message translates to:
  /// **'ParÃ¡metros de GeneraciÃ³n'**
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
  /// **'Canjes de MercancÃ­a'**
  String get adminMerchRedemptionsTab;

  /// No description provided for @adminImageTooLarge.
  ///
  /// In es, this message translates to:
  /// **'Imagen demasiado grande (mÃ¡x 2MB)'**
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
  /// **'Logo que aparece en menÃºs'**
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
  /// **'REQUISITO CRÃTICO'**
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
  /// **'Â¿Desea eliminar a {name}?'**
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
  /// **'Verifica el pago en Stripe y acredita los trÃ©boles'**
  String get adminVerifyAndCreditDesc;

  /// No description provided for @adminVerifyStripeWarning.
  ///
  /// In es, this message translates to:
  /// **'AtenciÃ³n: Verifica cuidadosamente en el dashboard de Stripe'**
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
  /// **'VerificaciÃ³n de Stripe fallida'**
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
  /// **'MantÃ©n presionado para copiar'**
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
  /// **'Ã“rdenes de Stripe'**
  String get adminStripeOrdersTitle;

  /// No description provided for @adminUserManagementTitle.
  ///
  /// In es, this message translates to:
  /// **'GestiÃ³n de Usuarios'**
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
  /// **'Â¿EstÃ¡ seguro de eliminar a {name}?'**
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
  /// **'Â¡Perfecto! Has dominado la mezcla.'**
  String get adminMixerPerfect;

  /// No description provided for @adminNeonMixologyTitle.
  ///
  /// In es, this message translates to:
  /// **'ConfiguraciÃ³n: Neon Mixology'**
  String get adminNeonMixologyTitle;

  /// No description provided for @adminMinigameSettings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes del Minijuego'**
  String get adminMinigameSettings;

  /// No description provided for @adminTimeLimitLabel.
  ///
  /// In es, this message translates to:
  /// **'LÃ­mite de tiempo: {seconds}s'**
  String adminTimeLimitLabel(int seconds);

  /// No description provided for @adminTestMixerButton.
  ///
  /// In es, this message translates to:
  /// **'Probar Mezclador'**
  String get adminTestMixerButton;

  /// No description provided for @adminMixerDescription.
  ///
  /// In es, this message translates to:
  /// **'En este minijuego, los jugadores deben mezclar colores bÃ¡sicos para igualar el cÃ³ctel objetivo.'**
  String get adminMixerDescription;

  /// No description provided for @adminSequenceConfigTitle.
  ///
  /// In es, this message translates to:
  /// **'ConfiguraciÃ³n: Secuencia'**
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
  /// **'Â¡Minijuego completado!'**
  String get adminMinigameSuccess;

  /// No description provided for @adminBanUserTitle.
  ///
  /// In es, this message translates to:
  /// **'Banear Usuario'**
  String get adminBanUserTitle;

  /// No description provided for @adminBanUserConfirm.
  ///
  /// In es, this message translates to:
  /// **'Â¿EstÃ¡s seguro que deseas {action} a {name}?'**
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
  /// **'Â¿Cambiar rol de {name} a {role}?'**
  String adminChangeRoleConfirm(String name, String role);

  /// No description provided for @adminChangeRoleSuccess.
  ///
  /// In es, this message translates to:
  /// **'Rol cambiado a {role}'**
  String adminChangeRoleSuccess(String role);

  /// No description provided for @adminEnterValidRate.
  ///
  /// In es, this message translates to:
  /// **'Ingresa una tasa vÃ¡lida'**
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
  /// **'SimulaciÃ³n de recepciÃ³n'**
  String get adminReceptionSimulation;

  /// No description provided for @adminInvalidCloversCost.
  ///
  /// In es, this message translates to:
  /// **'Costo invÃ¡lido'**
  String get adminInvalidCloversCost;

  /// No description provided for @adminInvalidUsdAmount.
  ///
  /// In es, this message translates to:
  /// **'Monto USD invÃ¡lido'**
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
  /// **'MÃ©todo'**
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
  /// **'UbicaciÃ³n seleccionada'**
  String get adminSelectedLocation;

  /// No description provided for @adminDefaultMaxParticipants.
  ///
  /// In es, this message translates to:
  /// **'Default: 100'**
  String get adminDefaultMaxParticipants;

  ///
  ///
  /// In es, this message translates to:
  /// **'Â¡TE HAN CEGADO!'**
  String get youHaveBeenBlinded;

  /// No description provided for @shieldActive.
  ///
  /// In es, this message translates to:
  /// **'ESCUDO ACTIVO'**
  String get shieldActive;

  /// No description provided for @lifeStolenFromYou.
  ///
  /// In es, this message translates to:
  /// **'Â¡TE HA ROBADO UNA VIDA!'**
  String get lifeStolenFromYou;

  /// No description provided for @sabotageSuccessful.
  ///
  /// In es, this message translates to:
  /// **'Â¡SABOTAJE EXITOSO!'**
  String get sabotageSuccessful;

  /// No description provided for @noLivesToSteal.
  ///
  /// In es, this message translates to:
  /// **'Â¡No tiene vidas que robar!'**
  String get noLivesToSteal;

  /// No description provided for @shieldActiveSubtitle.
  ///
  /// In es, this message translates to:
  /// **'El objetivo tenÃ­a un escudo activo'**
  String get shieldActiveSubtitle;

  /// No description provided for @reverse.
  ///
  /// In es, this message translates to:
  /// **'REVERSO'**
  String get reverse;

  /// No description provided for @returnFrom.
  ///
  /// In es, this message translates to:
  /// **'DEVOLUCIÃ“N DE:'**
  String get returnFrom;

  /// No description provided for @aRival.
  ///
  /// In es, this message translates to:
  /// **'UN RIVAL'**
  String get aRival;

  /// No description provided for @youSufferYourPower.
  ///
  /// In es, this message translates to:
  /// **'Â¡SUFRES TU PODER!'**
  String get youSufferYourPower;

  /// No description provided for @reverseSuccessful.
  ///
  /// In es, this message translates to:
  /// **'Â¡REBOTE EXITOSO!'**
  String get reverseSuccessful;

  /// No description provided for @returnedAttackTo.
  ///
  /// In es, this message translates to:
  /// **'Has devuelto {power} a {attacker}.'**
  String returnedAttackTo(String power, String attacker);

  /// No description provided for @keepPlaying.
  ///
  /// In es, this message translates to:
  /// **'Â¡Sigue jugando!'**
  String get keepPlaying;

  /// No description provided for @cloversObtained.
  ///
  /// In es, this message translates to:
  /// **'TRÃ‰BOLES OBTENIDOS'**
  String get cloversObtained;

  /// No description provided for @invisibilityMode.
  ///
  /// In es, this message translates to:
  /// **'MODO INVISIBLE'**
  String get invisibilityMode;

  /// No description provided for @returnActive.
  ///
  /// In es, this message translates to:
  /// **'ðŸ”„ DevoluciÃ³n activa'**
  String get returnActive;

  /// No description provided for @congratulationsWinner.
  ///
  /// In es, this message translates to:
  /// **'Â¡FELICIDADES {name}!'**
  String congratulationsWinner(String name);

  /// No description provided for @allCloversCollected.
  ///
  /// In es, this message translates to:
  /// **'Ha recolectado TODOS los trÃ©boles'**
  String get allCloversCollected;

  /// No description provided for @rankingTitle.
  ///
  /// In es, this message translates to:
  /// **'Ranking'**
  String get rankingTitle;

  /// No description provided for @moreCluesCompleted.
  ///
  /// In es, this message translates to:
  /// **'MÃ¡s pistas completadas'**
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
  /// **'Validar Pago MÃ³vil'**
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
  /// **'CÃ©dula'**
  String get cedulaLabel;

  /// No description provided for @phoneLabel.
  ///
  /// In es, this message translates to:
  /// **'TelÃ©fono'**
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
  /// **'PAGO MÃ“VIL EMISOR'**
  String get pagoMovilIssuer;

  /// No description provided for @addNew.
  ///
  /// In es, this message translates to:
  /// **'AÃ±adir nuevo'**
  String get addNew;

  /// No description provided for @noPagoMovilRegistered.
  ///
  /// In es, this message translates to:
  /// **'No tienes pago mÃ³vil registrado'**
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
  /// **'Â¿Permitir el acceso nuevamente a este usuario a esta competencia?'**
  String get unbanConfirmation;

  /// No description provided for @banConfirmation.
  ///
  /// In es, this message translates to:
  /// **'Â¿EstÃ¡s seguro? El usuario serÃ¡ expulsado de esta competencia.'**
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
  /// **'âœ… Aprobado y cobrado: {amount} '**
  String approvedAndCharged(String amount);

  /// No description provided for @approvedFreeEvent.
  ///
  /// In es, this message translates to:
  /// **'âœ… Aprobado (evento gratuito)'**
  String get approvedFreeEvent;

  /// No description provided for @insufficientUserBalance.
  ///
  /// In es, this message translates to:
  /// **'âŒ Saldo insuficiente del usuario'**
  String get insufficientUserBalance;

  /// No description provided for @tapToAddOne.
  ///
  /// In es, this message translates to:
  /// **'Toca para aÃ±adir uno'**
  String get tapToAddOne;

  /// No description provided for @last4DigitsReference.
  ///
  /// In es, this message translates to:
  /// **'Ãšltimos 4 dÃ­gitos de la referencia'**
  String get last4DigitsReference;

  /// No description provided for @enterLast4Digits.
  ///
  /// In es, this message translates to:
  /// **'Ingresa los Ãºltimos 4 dÃ­gitos'**
  String get enterLast4Digits;

  /// No description provided for @mustEnter4Digits.
  ///
  /// In es, this message translates to:
  /// **'Debes ingresar 4 dÃ­gitos'**
  String get mustEnter4Digits;

  /// No description provided for @validateWithCedula.
  ///
  /// In es, this message translates to:
  /// **'Validar con cÃ©dula'**
  String get validateWithCedula;

  /// No description provided for @validatePayment.
  ///
  /// In es, this message translates to:
  /// **'Validar Pago'**
  String get validatePayment;

  /// No description provided for @paymentNotFound.
  ///
  /// In es, this message translates to:
  /// **'No se encontrÃ³ un pago con esos datos. Verifica la referencia y el telÃ©fono.'**
  String get paymentNotFound;

  /// No description provided for @paymentFoundNotProcessed.
  ///
  /// In es, this message translates to:
  /// **'Pago encontrado pero aÃºn no procesado. Intenta de nuevo en unos minutos.'**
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
  /// **'No tienes cÃ©dula registrada en tu perfil.'**
  String get noCedulaInProfile;

  /// No description provided for @selectAPagoMovil.
  ///
  /// In es, this message translates to:
  /// **'Selecciona un pago mÃ³vil'**
  String get selectAPagoMovil;

  /// No description provided for @validationError.
  ///
  /// In es, this message translates to:
  /// **'Error al validar el pago'**
  String get validationError;

  /// No description provided for @errorInPayment.
  ///
  /// In es, this message translates to:
  /// **'âŒ Error en el pago: {error}'**
  String errorInPayment(String error);

  /// No description provided for @requestNotPending.
  ///
  /// In es, this message translates to:
  /// **'âš ï¸ La solicitud ya no estÃ¡ pendiente ({status})'**
  String requestNotPending(String status);

  /// No description provided for @requestNotFound.
  ///
  /// In es, this message translates to:
  /// **'âš ï¸ Solicitud no encontrada'**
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
  /// **'MÃ¡ximo: 3 vidas'**
  String get maxLivesNote;

  /// No description provided for @affectPlayer.
  ///
  /// In es, this message translates to:
  /// **'Afectar Jugador'**
  String get affectPlayer;

  /// No description provided for @powerAppliedTo.
  ///
  /// In es, this message translates to:
  /// **'âš¡ {power} aplicado a {player}'**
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
  /// **'ActualizaciÃ³n exitosa'**
  String get updateSuccessful;

  /// No description provided for @searchAddressHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar direcciÃ³n...'**
  String get searchAddressHint;

  /// No description provided for @selectLocationWithinCountryError.
  ///
  /// In es, this message translates to:
  /// **'Selecciona una ubicaciÃ³n dentro del paÃ­s'**
  String get selectLocationWithinCountryError;

  /// No description provided for @selectThisLocationButton.
  ///
  /// In es, this message translates to:
  /// **'SELECCIONAR ESTA UBICACIÃ“N'**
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
  /// **'Sin apuestas aÃºn'**
  String get noBetsYet;

  /// No description provided for @betOnLabel.
  ///
  /// In es, this message translates to:
  /// **'ApostÃ³ a'**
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
  /// **'ComisiÃ³n de Apuestas'**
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
  /// **'GANÃ“'**
  String get wonLabel;

  /// No description provided for @lostLabel.
  ///
  /// In es, this message translates to:
  /// **'PERDIÃ“'**
  String get lostLabel;

  /// No description provided for @distributionPendingDesc.
  ///
  /// In es, this message translates to:
  /// **'La distribuciÃ³n estÃ¡ pendiente hasta que termine la carrera'**
  String get distributionPendingDesc;

  /// No description provided for @distributionInstructions.
  ///
  /// In es, this message translates to:
  /// **'Instrucciones para la distribuciÃ³n'**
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
  /// **'PosiciÃ³n #{rank}'**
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
  /// **'Nadie inscrito aÃºn.'**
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
  /// **'ConfiguraciÃ³n de Premios'**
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
  /// **'EstaciÃ³n QR (Tablets)'**
  String get qrStationTitle;

  /// No description provided for @stationCodeLabel.
  ///
  /// In es, this message translates to:
  /// **'CÃ³digo de EstaciÃ³n'**
  String get stationCodeLabel;

  /// No description provided for @copyCodeButton.
  ///
  /// In es, this message translates to:
  /// **'Copiar cÃ³digo'**
  String get copyCodeButton;

  /// No description provided for @codeCopiedMessage.
  ///
  /// In es, this message translates to:
  /// **'CÃ³digo copiado'**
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
  /// **'TÃ­tulo'**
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
  /// **'PIN (6 dÃ­gitos)'**
  String get pinLabel;

  /// No description provided for @mustBe6DigitsError.
  ///
  /// In es, this message translates to:
  /// **'Debe tener 6 dÃ­gitos'**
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
  /// **'Nombre de UbicaciÃ³n'**
  String get locationNameLabel;

  /// No description provided for @storeQRLabel.
  ///
  /// In es, this message translates to:
  /// **'QR de Tienda'**
  String get storeQRLabel;

  /// No description provided for @shareCodeWithOperatorsDesc.
  ///
  /// In es, this message translates to:
  /// **'Comparte este cÃ³digo con los operadores de las tablets.'**
  String get shareCodeWithOperatorsDesc;

  /// No description provided for @generateCodeButton.
  ///
  /// In es, this message translates to:
  /// **'Generar CÃ³digo'**
  String get generateCodeButton;

  /// No description provided for @regenerateCodeButton.
  ///
  /// In es, this message translates to:
  /// **'Regenerar CÃ³digo'**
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
  /// **'Â¡Te has quedado sin vidas!'**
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
  /// **'Su cuenta ha sido bloqueada por 5 minutos debido a actividad sospechosa. No podrÃ¡s participar en minijuegos durante este tiempo.'**
  String get accountBlockedMsg;

  /// No description provided for @protectYourself.
  ///
  /// In es, this message translates to:
  /// **'PROTÃ‰GETE'**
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
  /// **'Â¿A QUIÃ‰N ELIGES?'**
  String get whoDoYouChoose;

  /// No description provided for @multiplePlayersSamePos.
  ///
  /// In es, this message translates to:
  /// **'Varios jugadores en la misma posiciÃ³n'**
  String get multiplePlayersSamePos;

  /// No description provided for @leaderLabel.
  ///
  /// In es, this message translates to:
  /// **'LÃDER'**
  String get leaderLabel;

  /// No description provided for @powerError.
  ///
  /// In es, this message translates to:
  /// **'Error al usar el poder'**
  String get powerError;

  /// No description provided for @eventFull.
  ///
  /// In es, this message translates to:
  /// **'Â¡EVENTO LLENO!'**
  String get eventFull;

  /// No description provided for @eventFullSpectatorDesc.
  ///
  /// In es, this message translates to:
  /// **'No te preocupes, aÃºn puedes vivir la experiencia desde el modo espectador.'**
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
  /// **'TÃº'**
  String get you;

  /// No description provided for @visitShopToGetMore.
  ///
  /// In es, this message translates to:
  /// **'Visita la tienda para obtener mÃ¡s'**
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
  /// **'ComisiÃ³n Plataforma'**
  String get platformFeeLabel;

  /// No description provided for @distributionLabel.
  ///
  /// In es, this message translates to:
  /// **'DistribuciÃ³n'**
  String get distributionLabel;

  /// No description provided for @distributionDesc.
  ///
  /// In es, this message translates to:
  /// **'CÃ³mo se reparten los premios entre los ganadores'**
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
  /// **'Â¿Eliminar Tienda?'**
  String get confirmDeleteStoreTitle;

  /// No description provided for @confirmDeleteStoreMessage.
  ///
  /// In es, this message translates to:
  /// **'Â¿EstÃ¡s seguro de que deseas eliminar esta tienda?'**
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
  /// **'MÃ­ mismo'**
  String get myself;

  /// No description provided for @loadingRivalsError.
  ///
  /// In es, this message translates to:
  /// **'cargando rivales'**
  String get loadingRivalsError;

  /// No description provided for @debugInfo.
  ///
  /// In es, this message translates to:
  /// **'InformaciÃ³n de DepuraciÃ³n'**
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
  /// **'trÃ©boles'**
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
  /// **'Respuesta vacÃ­a del servicio de pagos'**
  String get emptyPaymentResponseError;

  /// No description provided for @paymentServiceNotConfigured.
  ///
  /// In es, this message translates to:
  /// **'Servicio de pagos no configurado'**
  String get paymentServiceNotConfigured;

  /// No description provided for @spanish.
  ///
  /// In es, this message translates to:
  /// **'EspaÃ±ol'**
  String get spanish;

  /// No description provided for @english.
  ///
  /// In es, this message translates to:
  /// **'InglÃ©s'**
  String get english;

  /// No description provided for @criticalErrorLabel.
  ///
  /// In es, this message translates to:
  /// **'Error crÃ­tico'**
  String get criticalErrorLabel;

  /// No description provided for @adminEntryFeeRequired.
  ///
  /// In es, this message translates to:
  /// **'Los eventos de pago requieren una cuota mayor a 0 trÃ©boles'**
  String get adminEntryFeeRequired;

  /// No description provided for @adminEntryFeeMax.
  ///
  /// In es, this message translates to:
  /// **'La cuota mÃ¡xima es 1.000 trÃ©boles'**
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
  /// **'No se pudo registrar al administrador para realizar esta acciÃ³n: {error}'**
  String adminRegistrationFailed(String error);

  /// No description provided for @adminTargetPlayerNotFound.
  ///
  /// In es, this message translates to:
  /// **'Jugador objetivo no encontrado o no estÃ¡ inscrito en este evento'**
  String get adminTargetPlayerNotFound;

  /// No description provided for @safeResetTitle.
  ///
  /// In es, this message translates to:
  /// **'Reinicio Seguro'**
  String get safeResetTitle;

  /// No description provided for @safeResetWillBeDeleted.
  ///
  /// In es, this message translates to:
  /// **'SE ELIMINARÃ:'**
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
  /// **'SE PRESERVARÃ:'**
  String get safeResetWillBePreserved;

  /// No description provided for @safeResetAllClues.
  ///
  /// In es, this message translates to:
  /// **'Todas las pistas y sus ubicaciones'**
  String get safeResetAllClues;

  /// No description provided for @safeResetEventConfig.
  ///
  /// In es, this message translates to:
  /// **'ConfiguraciÃ³n del evento'**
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
  /// **'{count} pistas intactas e Ã­ntegras'**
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
  /// **'DescripciÃ³n (Opcional)'**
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
  /// **'Costo (TrÃ©boles)'**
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
  /// **'SELECCIONAR ESTA UBICACIÃ“N'**
  String get locationSelectThisLocation;

  /// No description provided for @locationSelectedAddress.
  ///
  /// In es, this message translates to:
  /// **'UbicaciÃ³n: {address}'**
  String locationSelectedAddress(String address);

  /// No description provided for @locationSelectLocation.
  ///
  /// In es, this message translates to:
  /// **'SELECCIONAR UBICACIÃ“N'**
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
  /// **'Tienda oficial para este evento online. Â¡Adquiere poderes aquÃ­!'**
  String get defaultOnlineStoreDescription;

  /// No description provided for @defaultOnlineClueText.
  ///
  /// In es, this message translates to:
  /// **'Pista Online'**
  String get defaultOnlineClueText;

  /// No description provided for @validatorEnterValidValue.
  ///
  /// In es, this message translates to:
  /// **'Ingrese un valor válido (0 o más)'**
  String get validatorEnterValidValue;

  /// No description provided for @validatorPercentageMax.
  ///
  /// In es, this message translates to:
  /// **'El porcentaje no puede ser mayor a 100'**
  String get validatorPercentageMax;

  /// No description provided for @pinMustBeSixDigits.
  ///
  /// In es, this message translates to:
  /// **'6 dígitos'**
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
  /// **'Escudo Activo: Bloqueará el próximo ataque'**
  String get shieldActiveTooltip;

  /// No description provided for @emojiMoviePlaceholderOption.
  ///
  /// In es, this message translates to:
  /// **'Película {number}'**
  String emojiMoviePlaceholderOption(int number);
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
