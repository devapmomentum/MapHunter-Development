import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; // Importar dotenv
import 'package:supabase_flutter/supabase_flutter.dart'; // Importar Supabase
import 'dart:ui'; // For Helper -> PointerDeviceKind
import 'dart:io' show Platform;
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'core/services/stripe_service.dart';
import 'core/providers/language_provider.dart';

// Imports existentes
import 'features/auth/screens/splash_screen.dart';
import 'features/game/providers/game_provider.dart';
import 'features/game/services/penalty_service.dart';
import 'features/auth/providers/player_provider.dart';
import 'features/auth/providers/profile_registration_provider.dart';
import 'features/auth/services/auth_service.dart';
import 'features/auth/services/inventory_service.dart';
import 'features/auth/services/power_service.dart';
import 'features/admin/services/admin_service.dart';
import 'features/game/providers/game_request_provider.dart';
import 'core/theme/app_theme.dart';

import 'features/game/providers/event_provider.dart';
import 'features/game/providers/power_effect_provider.dart';
import 'features/game/providers/connectivity_provider.dart';
import 'shared/widgets/sabotage_overlay.dart';
import 'shared/widgets/connectivity_monitor.dart';
import 'shared/utils/global_keys.dart'; // Importar llaves globales
import 'features/auth/widgets/auth_monitor.dart'; // Importar AuthMonitor
import 'shared/widgets/game_session_monitor.dart'; // Nuevo
import 'features/mall/providers/store_provider.dart';
import 'core/providers/app_mode_provider.dart';

import 'features/game/services/game_service.dart';

import 'features/mall/services/store_service.dart';
import 'features/events/services/event_service.dart';
import 'shared/widgets/version_monitor.dart';

// --- NEW: Phase 1 Refactoring Imports ---
import 'features/wallet/providers/payment_method_provider.dart';
import 'features/wallet/repositories/payment_method_repository.dart';
import 'features/auth/providers/player_inventory_provider.dart';
import 'core/services/effect_timer_service.dart';
import 'features/game/repositories/power_repository_impl.dart';
import 'features/game/strategies/power_strategy_factory.dart';
import 'features/game/repositories/game_request_repository.dart';
import 'features/game/providers/game_flow_provider.dart';
import 'core/providers/payment_methods_config_provider.dart';
import 'features/mall/providers/merchandise_provider.dart';
import 'features/admin/services/merchandise_service.dart';

import 'core/storage/secure_local_storage.dart';
import 'core/storage/supabase_project_guard.dart';
import 'shared/widgets/retryable_error_view.dart';
import 'package:flutter/foundation.dart';
import 'core/services/app_config_service.dart'; // NEW
import 'features/mall/models/power_item.dart'; // NEW

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 0. Configurar captura de errores globales
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    debugPrint('[CRITICAL_ERROR] Flutter Error: ${details.exception}');
    debugPrint('[CRITICAL_ERROR] Stack: ${details.stack}');
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    debugPrint('[CRITICAL_ERROR] Platform Error: $error');
    debugPrint('[CRITICAL_ERROR] Stack: $stack');
    return true; // Mark as handled
  };

  // 1. Pantalla de error amigable para el usuario
  ErrorWidget.builder = (FlutterErrorDetails details) =>
      RetryableErrorView(isEnglish: globalLanguageCode == 'en');

  // Cargar variables de entorno
  debugPrint('[MAIN] Intentando cargar .env...');
  await dotenv.load(fileName: ".env");
  debugPrint('[MAIN] .env cargado correctamente.');

  final supabaseUrl = dotenv.env['SUPABASE_URL']!;
  final supabaseAnonKey = dotenv.env['SUPABASE_ANON_KEY']!;
  debugPrint('[MAIN] Conectando a Supabase: $supabaseUrl');

  debugPrint('[MAIN] Verificando cambio de proyecto Supabase...');
  await SupabaseProjectGuard.clearSessionDataIfProjectChanged(supabaseUrl);

  // Inicializar Supabase
  debugPrint('[MAIN] Inicializando Supabase...');
  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseAnonKey,
    authOptions: FlutterAuthClientOptions(
      localStorage: SecureLocalStorage(),
      authFlowType: AuthFlowType.pkce,
    ),
  );
  debugPrint('[MAIN] Supabase inicializado.');

  // Load global default power costs
  try {
    debugPrint('[MAIN] Cargando costos de poderes...');
    final appConfigService =
        AppConfigService(supabaseClient: Supabase.instance.client);
    final globalPowerCosts = await appConfigService.getPowerDefaultCosts();
    PowerItem.updateGlobalCosts(globalPowerCosts);
    debugPrint('[DEBUG] Power default costs loaded: $globalPowerCosts');
  } catch (e) {
    debugPrint('[ERROR] Failed to load power default costs: $e');
  }

  // Initialize Stripe (Android/iOS only — guard is inside the service)
  debugPrint('[MAIN] Inicializando Stripe...');
  await StripeService.init();
  debugPrint('[MAIN] Stripe inicializado.');

  // Initialize OneSignal
  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
    final oneSignalAppId = dotenv.env['ONESIGNAL_APP_ID'];
    if (oneSignalAppId != null && oneSignalAppId.isNotEmpty) {
      if (kDebugMode) OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
      OneSignal.initialize(oneSignalAppId);
      OneSignal.Notifications.requestPermission(true);

      // --- AUTO-TAGGING: Distinguir Dev/Prod sin crear dos apps ---
      final String envTag = kDebugMode ? 'dev' : 'prod';
      OneSignal.User.addTagWithKey("app_env", envTag);
      debugPrint('OneSignal user tagged as: $envTag');
    } else {
      debugPrint(
          '[WARN] ONESIGNAL_APP_ID not found in .env. Push notifications disabled.');
    }
  }

  // 3. La configuración de orientación y UI Overlay es solo para MÓVIL (Android/iOS)
  // En Web esto puede causar errores o no es necesario.
  if (!kIsWeb) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Color(0xFF0A0E27),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  debugPrint('[MAIN] ¡Lanzando aplicación (runApp)!');
  runApp(const MapHunterApp());
}

class MapHunterApp extends StatefulWidget {
  const MapHunterApp({super.key});

  @override
  State<MapHunterApp> createState() => _MapHunterAppState();
}

class _MapHunterAppState extends State<MapHunterApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    // Re-apply immersive mode when app resumes
    if (state == AppLifecycleState.resumed && !kIsWeb) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    }
  }

  void _forceImmersiveMode() {
    if (!kIsWeb) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        // --- Shared AuthService (Single Source of Truth) ---
        Provider<AuthService>(
            create: (_) =>
                AuthService(supabaseClient: Supabase.instance.client)),

        Provider<AdminService>(
            create: (context) => AdminService(
                  supabaseClient: Supabase.instance.client,
                  authService: Provider.of<AuthService>(context, listen: false),
                )),

        // --- Existing Providers ---
        ChangeNotifierProvider(create: (_) => ProfileRegistrationProvider()),
        ChangeNotifierProvider(create: (context) {
          final supabase = Supabase.instance.client;
          final authService = Provider.of<AuthService>(context,
              listen: false); // Use shared instance

          final provider = PlayerProvider(
            supabaseClient: supabase,
            authService: authService,
            adminService: Provider.of<AdminService>(context, listen: false),
            inventoryService: InventoryService(supabaseClient: supabase),
            powerService: PowerService(supabaseClient: supabase),
          );

          // Cargar tema guardado
          provider.loadTheme();

          // Register cleanup for logout
          authService.onLogout(() async => provider.resetState());

          return provider;
        }),
        ChangeNotifierProvider(create: (_) {
          final supabase = Supabase.instance.client;
          return EventProvider(eventService: EventService(supabase));
        }),
        // --- NEW: Phase 2 - Game Request Repository ---
        Provider<GameRequestRepository>(
          create: (_) =>
              GameRequestRepository(supabaseClient: Supabase.instance.client),
        ),
        ChangeNotifierProvider(create: (context) {
          final repository =
              Provider.of<GameRequestRepository>(context, listen: false);
          return GameRequestProvider(repository: repository);
        }),
        ChangeNotifierProvider(create: (context) {
          final supabase = Supabase.instance.client;
          final authService = Provider.of<AuthService>(context, listen: false);

          final provider = GameProvider(gameService: GameService(supabase));

          // Register cleanup for logout
          authService.onLogout(() async => provider.resetState());

          return provider;
        }),
        Provider(create: (_) {
          final supabase = Supabase.instance.client;
          return PenaltyService(supabase);
        }),
        ChangeNotifierProvider(create: (_) {
          final supabase = Supabase.instance.client;
          return StoreProvider(storeService: StoreService(supabase));
        }),
        ChangeNotifierProvider(create: (context) {
          final supabase = Supabase.instance.client;
          final timerService = EffectTimerService();
          final repository = PowerRepositoryImpl(supabaseClient: supabase);
          final strategyFactory = PowerStrategyFactory(supabase);

          final provider = PowerEffectProvider(
            repository: repository,
            timerService: timerService,
            strategyFactory: strategyFactory,
          );
          final authService = Provider.of<AuthService>(context, listen: false);
          authService.onLogout(() async => provider.resetState());
          return provider;
        }),
        // ISP Proxies
        ListenableProxyProvider<PowerEffectProvider, PowerEffectReader>(
          update: (_, provider, __) => provider,
        ),
        ListenableProxyProvider<PowerEffectProvider, PowerEffectManager>(
          update: (_, provider, __) => provider,
        ),
        ChangeNotifierProvider(create: (_) => ConnectivityProvider()),
        ChangeNotifierProvider(create: (_) => AppModeProvider()),
        ChangeNotifierProvider(create: (_) {
          final configService =
              AppConfigService(supabaseClient: Supabase.instance.client);
          final provider =
              PaymentMethodsConfigProvider(configService: configService);
          provider.load();
          return provider;
        }),
        ChangeNotifierProvider(create: (context) {
          final provider = GameFlowProvider();
          final authService = Provider.of<AuthService>(context, listen: false);
          authService.onLogout(() async => provider.resetState());
          provider.restorePendingAction();
          return provider;
        }),

        // --- NEW: SRP-Segregated Providers ---
        ChangeNotifierProvider(create: (context) {
          final supabase = Supabase.instance.client;
          final authService = Provider.of<AuthService>(context, listen: false);

          final provider = PlayerInventoryProvider(
            inventoryService: InventoryService(supabaseClient: supabase),
          );

          // Register cleanup for logout
          authService.onLogout(() async => provider.resetState());

          return provider;
        }),

        // --- NEW: Payment Method Management ---
        Provider<PaymentMethodRepository>(
          create: (_) =>
              PaymentMethodRepository(supabaseClient: Supabase.instance.client),
        ),
        ChangeNotifierProvider(create: (context) {
          final repo =
              Provider.of<PaymentMethodRepository>(context, listen: false);
          final authService = Provider.of<AuthService>(context, listen: false);

          final provider = PaymentMethodProvider(repository: repo);

          // Register cleanup for logout
          authService.onLogout(() async => provider.resetState());

          return provider;
        }),

        // --- NEW: Merchandise Store Provider ---
        ChangeNotifierProvider(create: (context) {
          final supabase = Supabase.instance.client;
          final authService = Provider.of<AuthService>(context, listen: false);
          final service = MerchandiseService(supabase);
          final provider = MerchandiseProvider(service);

          // Register cleanup for logout
          authService.onLogout(() async => provider.resetState());

          return provider;
        }),
      ],
      // [FIX] Use Selector instead of Consumer to only rebuild MaterialApp
      // when isDarkMode changes. This prevents the entire widget tree
      // (including monitors) from rebuilding during logout's notifyListeners(),
      // which was causing the _dependents.isEmpty assertion crash.
      child: Selector<PlayerProvider, bool>(
        selector: (_, provider) => provider.isDarkMode,
        builder: (context, isDarkMode, child) {
          return MaterialApp(
            title: 'MapHunter',
            navigatorKey: rootNavigatorKey,
            navigatorObservers: [routeObserver],
            debugShowCheckedModeBanner: false,
            locale: context.watch<LanguageProvider>().currentLocale,
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('es'),
              Locale('en'),
            ],
            // Fallback seguro: si llega un locale no soportado, resolvemos por
            // código de idioma y, en último caso, usamos español.
            localeResolutionCallback: (locale, supportedLocales) {
              if (locale != null) {
                for (final supported in supportedLocales) {
                  if (supported.languageCode == locale.languageCode) {
                    return supported;
                  }
                }
              }
              return const Locale('es');
            },
            scrollBehavior: const MaterialScrollBehavior().copyWith(
              dragDevices: {
                PointerDeviceKind.mouse,
                PointerDeviceKind.touch,
                PointerDeviceKind.stylus,
                PointerDeviceKind.trackpad,
                PointerDeviceKind.unknown,
              },
            ),
            theme: isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme,
            builder: (context, child) {
              _forceImmersiveMode();

              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.noScaling,
                ),
                child: VersionMonitor(
                  child: AuthMonitor(
                    child: ConnectivityMonitor(
                      child: GameSessionMonitor(
                        child:
                            SabotageOverlay(child: child ?? const SizedBox()),
                      ),
                    ),
                  ),
                ),
              );
            },

            // 5. LÓGICA PRINCIPAL Unificada:
            // Tanto Web como Móvil inician con el Splash Screen.
            // El LoginScreen manejará la redirección de Admins al Dashboard.
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
