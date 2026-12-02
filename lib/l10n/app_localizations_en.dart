// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get languageChanged => 'Language changed to English';

  @override
  String get loginTitle => 'START YOUR ADVENTURE';

  @override
  String get emailLabel => 'EMAIL';

  @override
  String get passwordLabel => 'PASSWORD';

  @override
  String get forgotPassword => 'Forgot your password?';

  @override
  String get loginButton => 'LOG IN';

  @override
  String get level => 'Level';

  @override
  String get progress => 'Progress';

  @override
  String get raceStart => 'The race begins! 🏃💨';

  @override
  String get raceFinish => 'FINISH LINE REACHED! 🎉';

  @override
  String get raceLeader => 'You are the LEADER! 🏆';

  @override
  String get raceClose => 'You\'re getting closer!';

  @override
  String raceProgress(String current, String total) {
    return 'Clue $current of $total. Keep it up! 🚀';
  }

  @override
  String get objective => 'OBJECTIVE';

  @override
  String get findLocation => 'Find the location...';

  @override
  String get searchingGps =>
      'Searching for GPS signal... This may take a few seconds depending on your location.';

  @override
  String get scanNow => 'SCAN NOW';

  @override
  String get loadingPhrases =>
      'Calibrating compass...,Deciphering ancient maps...,Hiding treasures...,Summoning spirits...,Sharpening swords...';

  @override
  String get treasureHunt => 'Treasure Hunt ☘️';

  @override
  String get emailHint => 'Enter your email';

  @override
  String get emailInvalid => 'Invalid email';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get passwordTooShort => 'Minimum 6 characters';

  @override
  String get tutorialWelcomeTitle => 'WELCOME AGENT!';

  @override
  String get tutorialWelcomeDesc =>
      'You are inside the Asthoria Protocol. Your goal: collect the Golden Clovers before your rivals.';

  @override
  String get tutorialBaseTitle => 'THIS IS YOUR BASE';

  @override
  String get tutorialBaseDesc =>
      'Here you will see your progress, lives and access to all system sections: Clues, Inventory and Ranking.';

  @override
  String get tutorialCluesTitle => 'NOISE ON THE MAP';

  @override
  String get tutorialCluesDesc =>
      'Each point on the map is a clue. Some are online (direct hacking) and others physical (you must search for the real QR).';

  @override
  String get tutorialRaceTitle => 'THE RACE';

  @override
  String get tutorialRaceDesc =>
      'Observe the upper track: it shows in real time your position relative to other players. Don\'t let them catch you!';

  @override
  String get tutorialShopTitle => 'POWER MARKET';

  @override
  String get tutorialShopDesc =>
      'Use your coins to buy tactical advantages. Shields block attacks and Sabotages slow others down.';

  @override
  String get tutorialArsenalTitle => 'YOUR ARSENAL';

  @override
  String get tutorialArsenalDesc =>
      'From here you can activate your powers. Tap an item to use it at the right moment of the game.';

  @override
  String get tutorialHackTitle => 'HACKING SYSTEM';

  @override
  String get tutorialHackDesc =>
      'Each clue is a different mission. Solve it quickly to get the Golden Clover of this area.';

  @override
  String get tutorialDangerTitle => 'DANGER ZONE';

  @override
  String get tutorialDangerDesc =>
      'If you fail or time runs out, you will lose a life. Upon reaching 0 lives, you will be temporarily out of the track.';

  @override
  String get tutorialRankingTitle => 'LEADERBOARD';

  @override
  String get tutorialRankingDesc =>
      'Here you will see who dominates the city. The accumulated XP determines your level and prestige as an Agent.';

  @override
  String get tutorialScenariosTitle => 'SCENARIOS SCREEN';

  @override
  String get tutorialScenariosDesc =>
      'Here all available events appear. Select one to enter the race.';

  @override
  String get tutorialEventStatusTitle => 'EVENT STATUS';

  @override
  String get tutorialEventStatusDesc =>
      'Events can be ACTIVE (you can play now), PENDING (not started yet) or COMPLETED (already finished).';

  @override
  String get tutorialGeoTitle => 'GEOLOCATION';

  @override
  String get tutorialGeoDesc =>
      'Some events require you to be near the physical location to enter. If \'Out of Range\' appears, move closer to the starting point.';

  @override
  String get tutorialFrozenTitle => 'FROZEN/UNFROZEN';

  @override
  String get tutorialFrozenDesc =>
      'If an event appears frozen (with a lock icon), it means you don\'t yet meet the requirements to enter (it could be due to distance, full capacity, or not starting yet).';

  @override
  String get tutorialModeTitle => 'MODE SELECTION';

  @override
  String get tutorialModeDesc =>
      'MapHunter has two game modes: ON-SITE (you must be at the physical location) and ONLINE (play from anywhere).';

  @override
  String get tutorialPresentialTitle => 'ON-SITE MODE';

  @override
  String get tutorialPresentialDesc =>
      'This mode requires you to be physically at the clue locations. Use your GPS to navigate and find the real QR codes.';

  @override
  String get tutorialOnlineTitle => 'ONLINE MODE';

  @override
  String get tutorialOnlineDesc =>
      'Play from your home. All missions are digital and don\'t require moving. Perfect for practicing or competing from a distance.';

  @override
  String get tutorialHotColdTitle => 'HOT/COLD SYSTEM';

  @override
  String get tutorialHotColdDesc =>
      'In on-site mode, your screen will tell you how close you are to the QR code. Follow the temperature indications to find it.';

  @override
  String get tutorialNavigationTitle => 'NAVIGATING TO TARGET';

  @override
  String get tutorialNavigationDesc =>
      'FROZEN means very far (500m+), COLD (200m+), WARM (50m+), HOT (10m+). When you see \'HERE IT IS!\' it means you arrived.';

  @override
  String get tutorialInZoneTitle => 'IN THE ZONE';

  @override
  String get tutorialInZoneDesc =>
      'When you are less than 20 meters away, the \'SCAN NOW\' button will appear. Look for the physical QR code and scan it to unlock the event.';

  @override
  String get tutorialClueScannerTitle => 'SCANNING CLUES';

  @override
  String get tutorialClueScannerDesc =>
      'You are already in the game. Each point on the map is a clue you must complete. Navigate to it using the hot/cold system.';

  @override
  String get tutorialLlegasteTitle => 'ARRIVED AT THE ZONE';

  @override
  String get tutorialLlegasteDesc =>
      'When you are close (less than 35m), the \'SCAN CODE\' button will appear. Look for the physical QR and scan it to unlock the mission.';

  @override
  String get tutorialChallengeTitle => 'COMPLETE THE CHALLENGE';

  @override
  String get tutorialChallengeDesc =>
      'After scanning, you will solve a mission. If you complete it, you win the Golden Clover of that clue. Watch your lives!';

  @override
  String get tutorialSpectatorTitle => 'YOU ARE WATCHING';

  @override
  String get tutorialSpectatorDesc =>
      'In spectator mode you can follow the race of other players in real time. Choose your favorite!';

  @override
  String get tutorialBettingTitle => 'BETTING POT';

  @override
  String get tutorialBettingDesc =>
      'You can bet clovers on your favorite player. If they win, you win too. Watch how the total prize goes up!';

  @override
  String get tutorialSabotageTitle => 'TACTICAL SABOTAGE';

  @override
  String get tutorialSabotageDesc =>
      'From the spectator shop you can buy powers to slow down players you don\'t want to win. You control the chaos!';

  @override
  String get tutorialPodioTitle => 'THE PODIUM';

  @override
  String get tutorialPodioDesc =>
      'Follow the ranking in real time. The top three places will receive the biggest prizes of the event.';

  @override
  String get minigameSuccess => 'Mission completed!';

  @override
  String get minijuego => 'MISSION';

  @override
  String get minigameFailure => 'FAILED!';

  @override
  String get minigameTimeUp => 'Time\'s up!';

  @override
  String get minigameNoLives =>
      'You\'ve run out of lives. You cannot continue.';

  @override
  String get retry => 'RETRY';

  @override
  String get exit => 'EXIT';

  @override
  String get shop => 'SHOP';

  @override
  String get back => 'BACK';

  @override
  String get next => 'NEXT';

  @override
  String get readyToPlay => 'READY TO PLAY!';

  @override
  String get skipTutorial => 'SKIP TUTORIAL';

  @override
  String get identityConfirmed => 'IDENTITY CONFIRMED';

  @override
  String get pistas => 'CLUES';

  @override
  String get items => 'ITEMS';

  @override
  String get rank => 'RANK';

  @override
  String get racePosition => 'RACE POSITION';

  @override
  String get active => 'ACTIVE';

  @override
  String get pending => 'Pending';

  @override
  String get completed => 'Completed';

  @override
  String get congelado => 'FROZEN';

  @override
  String get frozenEffectTitle => 'FROZEN!';

  @override
  String get frio => 'COLD';

  @override
  String get tibio => 'WARM';

  @override
  String get caliente => 'HOT';

  @override
  String get aquiEsta => 'HERE IT IS!';

  @override
  String get presencial => 'ON-SITE';

  @override
  String get online => 'ONLINE';

  @override
  String get actual => 'CURRENT';

  @override
  String get escanearAhora => 'SCAN NOW';

  @override
  String get escanearCodigo => 'SCAN CODE';

  @override
  String get vigilanciaActiva => 'ACTIVE SURVEILLANCE';

  @override
  String get poteTotal => 'TOTAL POT';

  @override
  String get apostarAhora => 'BET NOW';

  @override
  String get congelar => 'FREEZE';

  @override
  String get difuminar => 'BLUR';

  @override
  String get saboteaRivales => 'SABOTAGE RIVALS';

  @override
  String get oneLifeRemaining => '1 LIFE REMAINING';

  @override
  String get playerID => 'PLAYER ID';

  @override
  String get whatDoYouWantToDo => 'What do you want to do?';

  @override
  String get changeMode => 'CHANGE MODE';

  @override
  String get logout => 'LOGOUT';

  @override
  String get continueAsAdmin => 'CONTINUE AS ADMIN';

  @override
  String get cancel => 'Cancel';

  @override
  String get experienceXP => 'EXPERIENCE (XP)';

  @override
  String get totalXP => 'Total XP';

  @override
  String get clovers => 'Clovers';

  @override
  String get won => 'Won';

  @override
  String get visualization => 'VISUALIZATION';

  @override
  String get autoTheme => 'Auto Theme';

  @override
  String get autoThemeDesc => 'Changes by time of day';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get activated => 'Activated';

  @override
  String get disabled => 'Disabled';

  @override
  String get profileManagement => 'PROFILE MANAGEMENT';

  @override
  String get changeAvatar => 'Change Character / Avatar';

  @override
  String get editInfo => 'Edit Information';

  @override
  String get adminPanel => 'Admin Dashboard';

  @override
  String get supportAndAccount => 'SUPPORT & ACCOUNT';

  @override
  String get supportCenter => 'Support Center';

  @override
  String get supportCenterDesc =>
      'For technical questions or account issues, contact our support team.';

  @override
  String get deleteAccount => 'Permanently Delete Account';

  @override
  String get language => 'Language';

  @override
  String get dontHaveAccount => 'Don\'t have an account? ';

  @override
  String get register => 'Register';

  @override
  String get selectYourMode => 'SELECT YOUR MODE';

  @override
  String get howDoYouWantToParticipate =>
      'How do you want to participate today?';

  @override
  String get presentialMode => 'ON-SITE MODE';

  @override
  String get presentialModeDesc =>
      'Live the adventure in the real world. Requires GPS and scanning QR codes in physical locations.';

  @override
  String get onlineMode => 'ONLINE MODE';

  @override
  String get onlineModeDesc =>
      'Participate from anywhere. Access via PIN code and digital missions.';

  @override
  String get localMode => 'LOCAL MODE';

  @override
  String get localModeDesc =>
      'Join a private competition with your PIN or by scanning the organizer\'s QR.';

  @override
  String get comingSoon => 'Coming Soon';

  @override
  String featureComingSoon(String name) {
    return 'The section \"$name\" will be available very soon. Stay tuned for updates!';
  }

  @override
  String get logoutConfirmTitle => 'LOG OUT?';

  @override
  String get logoutConfirmDesc =>
      'Are you sure you want to exit? You will have to log in again to play.';

  @override
  String get logoutOptionsDesc => 'You can change your game mode or log out.';

  @override
  String get confirmExit => 'EXIT';

  @override
  String get chooseYourAdventure => 'CHOOSE YOUR ADVENTURE';

  @override
  String get treasureHuntDesc =>
      'Embark on an exciting treasure hunt by solving intriguing clues to discover the great hidden prize!';

  @override
  String get all => 'All';

  @override
  String get inProgress => 'In Progress';

  @override
  String get upcoming => 'Upcoming';

  @override
  String get finished => 'Finished';

  @override
  String get noCompetitionsAvailable => 'No competitions available';

  @override
  String get gameModes => 'Modes';

  @override
  String get scenarios => 'Scenarios';

  @override
  String get wallet => 'Wallet';

  @override
  String get aboutUs => 'About Us';

  @override
  String get terms => 'Terms';

  @override
  String get support => 'Support';

  @override
  String get knowUsTitle => 'About Us';

  @override
  String get knowUsDesc =>
      'MapHunter is an augmented reality treasure hunt experience. Explore, solve clues and compete for amazing prizes!';

  @override
  String get totalXPLabel => 'Total XP';

  @override
  String get cloversLabel => 'Clovers';

  @override
  String get wonEventsLabel => 'Won';

  @override
  String get rankNovice => 'Novice';

  @override
  String get rankSpeedrunner => 'Speedrunner';

  @override
  String get rankWarrior => 'Warrior';

  @override
  String get rankStrategist => 'Strategist';

  @override
  String get rankBalanced => 'Balanced';

  @override
  String get inventory => 'Inventory';

  @override
  String get liveFeed => 'Live Feed';

  @override
  String get sabotage => 'SABOTAGE';

  @override
  String get profile => 'Profile';

  @override
  String get local => 'Local';

  @override
  String get exitEvent => 'Exit Event';

  @override
  String get exitEventDesc =>
      'Are you sure you want to exit the current event? Your progress will be saved, but you will momentarily leave the race.';

  @override
  String get understood => 'UNDERSTOOD';

  @override
  String get helpCenter => 'Help Center';

  @override
  String get needHelp => 'Need help with the Asthoria protocol?';

  @override
  String get contactSupport => 'Contact Technical Support';

  @override
  String get termsAndConditions => 'terms and conditions of use.';

  @override
  String get contactingSystem => 'Contacting the central system...';

  @override
  String get saveChanges => 'SAVE CHANGES';

  @override
  String get profileUpdated => 'Profile updated successfully';

  @override
  String get emailChangeTitle => 'Email Change';

  @override
  String get emailChangeDesc =>
      'By changing your email, a verification email will be sent. You will not be able to participate in events until you verify it.\\n\\nDo you wish to continue?';

  @override
  String get yesChange => 'YES, CHANGE';

  @override
  String get emailVerificationSent =>
      'A verification email was sent to your new email. Verify it to continue playing.';

  @override
  String get enterPassword => 'You must enter your password';

  @override
  String get delete => 'Delete';

  @override
  String get temporaryStamps => 'TEMPORARY STAMPS';

  @override
  String get collectStampsHint => 'Start a vision to collect stamps';

  @override
  String get editProfile => 'EDIT PROFILE';

  @override
  String get fullName => 'FULL NAME';

  @override
  String get enterName => 'Enter your name';

  @override
  String get bannedWordsError => 'The name contains forbidden words';

  @override
  String get invalidEmailFormat => 'Invalid email format';

  @override
  String get enterEmail => 'Enter your email';

  @override
  String get errorTitle => 'Error';

  @override
  String get errorDesc =>
      'We have detected a system anomaly. We are working to restore the connection.';

  @override
  String get completedClue => 'Clue Completed';

  @override
  String get clueAlreadyCompleted => 'You already completed this challenge!';

  @override
  String get missionCompleted => 'MISSION COMPLETED';

  @override
  String get clueLoadError => 'Error loading clues';

  @override
  String get noCluesAvailable => 'No clues available';

  @override
  String get completePreviousClueFirst =>
      'You must complete the previous clue first.';

  @override
  String get unlock => 'UNLOCK';

  @override
  String get scanQrToUnlockDesc =>
      'To access this mission, you must find the QR code at the physical location.';

  @override
  String get scanQr => 'SCAN QR';

  @override
  String get incorrectQrCode => 'Incorrect QR code for this mission.';

  @override
  String get competitionFinished => 'COMPETITION FINISHED!';

  @override
  String get podiumSyncWait =>
      'Podium synchronization may take a few moments. Exit and re-enter the event to see updated results.';

  @override
  String get yourPosition => 'YOUR POSITION';

  @override
  String get loadingYourPosition => 'Loading your position...';

  @override
  String get didNotParticipate => 'You did not participate in this event';

  @override
  String get racePodium => 'RACE PODIUM';

  @override
  String get podiumSyncError =>
      'Podium synchronization failed. Exit and re-enter the competition to see respective positions.';

  @override
  String cluesCompleted(Object count) {
    return '$count clues completed';
  }

  @override
  String get backToStart => 'BACK TO START';

  @override
  String get syncingPodium => 'Syncing podium results...';

  @override
  String get betOutcomeLoadError => 'Error loading bet outcome';

  @override
  String get calculatingBetOutcome => 'Calculating bet outcome...';

  @override
  String get wonTheBet => '¡YOU WON THE BET! 🎉';

  @override
  String get lostTheBet => 'LOST BET 🍀';

  @override
  String get pool => 'Pool';

  @override
  String get winnersLabel => 'Winners';

  @override
  String get payoutPerTicket => 'Payout/Ticket';

  @override
  String get runnerCommission => 'Comm. Runner';

  @override
  String get yourWinnings => 'Your Winnings';

  @override
  String get champion => 'You are the Champion!';

  @override
  String get podiumDeserved => 'Well Deserved Podium!';

  @override
  String get raceCompleted => 'Race Completed!';

  @override
  String get exitCompetitionTitle => 'Exit Competition';

  @override
  String get exitCompetitionDesc =>
      'Are you sure you want to exit? Your progress will be saved but you won\'t win prizes if the race ends while you are away.';

  @override
  String get challengeCompleted => 'Challenge Completed!';

  @override
  String get waitingForFinalResults => 'Waiting for final results...';

  @override
  String get rankLabel => 'RANK';

  @override
  String get liveLeaderboard => 'LIVE LEADERBOARD';

  @override
  String get live => 'LIVE';

  @override
  String get liveActivity => 'LIVE ACTIVITY';

  @override
  String get updating => 'Updating...';

  @override
  String get noRecentActivity => 'No recent activity';

  @override
  String get locked => 'Locked';

  @override
  String get resetEmailSent => 'Transmission sent. Check your email.';

  @override
  String get yourIdentity => 'YOUR IDENTITY';

  @override
  String get identityTutorialDesc =>
      'Enter your ID and phone correctly. These data are vital to validate your identity in the guild.';

  @override
  String get accessData => 'ACCESS DATA';

  @override
  String get accessDataTutorialDesc =>
      'Your email and password will be your unique credentials to enter the world of MapHunter. Do not share them!';

  @override
  String get guildTerms => 'GUILD TERMS';

  @override
  String get guildTermsTutorialDesc =>
      'Read carefully and accept the rules of the game to be able to register and start your adventure.';

  @override
  String get acceptTermsWarning =>
      'You must accept the terms and conditions to continue.';

  @override
  String get registrationSuccess => 'Registration successful!';

  @override
  String get checkEmailToActivate =>
      'Please, check your email to activate your account before logging in.';

  @override
  String get existingData => 'Existing Data';

  @override
  String get existingDataDesc =>
      'An account is already registered with this email or phone. Please, try to log in or recover your password.';

  @override
  String get createAccount => 'CREATE ACCOUNT';

  @override
  String get joinAdventure => 'Join the adventure ☘️';

  @override
  String get idPassportLabel => 'ID / PASSPORT';

  @override
  String get idHint => 'Enter your identification';

  @override
  String get idTooShort => 'Minimum 5 characters';

  @override
  String get fullNameLabel => 'FULL NAME';

  @override
  String get fullNameHint => 'Enter your name';

  @override
  String get fullNameInvalid => 'Enter First and Last Name';

  @override
  String get nameBannedWords => 'The name contains banned words';

  @override
  String get confirmPasswordLabel => 'CONFIRM PASSWORD';

  @override
  String get confirmPasswordHint => 'Confirm your password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get iAcceptThe => 'I accept the ';

  @override
  String get explorerName => 'EXPLORER';

  @override
  String get explorerDesc => 'Expert in legendary maps and compasses.';

  @override
  String get hackerName => 'HACKER';

  @override
  String get hackerDesc => 'Capable of deciphering any network code.';

  @override
  String get warriorName => 'CYBER WARRIOR';

  @override
  String get warriorDesc => 'Brute strength and increased reflexes.';

  @override
  String get specialistName => 'SPECIALIST';

  @override
  String get specialistDesc => 'Uses VR vision to see the invisible.';

  @override
  String get explorerFemaleName => 'EXPLORER';

  @override
  String get explorerFemaleDesc => 'Searches for relics in the unknown.';

  @override
  String get hackerFemaleName => 'CYBER-HACKER';

  @override
  String get hackerFemaleDesc => 'Master of the network with lethal elegance.';

  @override
  String get warriorFemaleName => 'NEON ASSASSIN';

  @override
  String get warriorFemaleDesc => 'Silent as an electric shadow.';

  @override
  String get specialistFemaleName => 'SPECIALIST';

  @override
  String get specialistFemaleDesc => 'Cutting-edge technology at your service.';

  @override
  String get chooseYourIdentity => 'CHOOSE YOUR IDENTITY';

  @override
  String get confirmIdentity => 'CONFIRM IDENTITY';

  @override
  String get storyLine1 =>
      'Year 2084. The digital and physical worlds have merged.';

  @override
  String get storyLine2 =>
      'Beneath the neon streets of the city, secrets of a forgotten era are hidden.';

  @override
  String get storyLine3 =>
      'You, an elite Hunter, have been summoned to recover the Red Relics.';

  @override
  String get storyLine4 =>
      'The administrator has approved your incursion. You are in.';

  @override
  String get storyLine5 =>
      'Remember: Time is money, and rivals do not forgive.';

  @override
  String get storyLine6 => 'Your search begins now!';

  @override
  String get incomingMailContinue => 'INCOMING MAIL... [CONTINUE]';

  @override
  String get startMission => 'START MISSION';

  @override
  String get passwordUpdatedSuccess => 'Password updated successfully!';

  @override
  String get resetAccess => 'RESET ACCESS';

  @override
  String get enterNewSecurityKey => 'Enter your new security key';

  @override
  String get newPasswordLabel => 'NEW PASSWORD';

  @override
  String get updatePasswordButton => 'UPDATE PASSWORD';

  @override
  String get cancelAndBackToLogin => 'CANCEL AND BACK TO LOGIN';

  @override
  String get requiredField => 'Required field';

  @override
  String get verificationRequired => 'VERIFICATION REQUIRED';

  @override
  String get verificationEmailDesc =>
      'You must verify your email before participating in events. Check your inbox.';

  @override
  String get editEmail => 'EDIT EMAIL';

  @override
  String get iVerified => 'I VERIFIED';

  @override
  String get emailVerifiedSuccess => 'Email verified! You can now participate.';

  @override
  String get emailNotVerified =>
      'Your email is not verified yet. Check your inbox.';

  @override
  String get joinAsPlayer => 'JOIN AS PLAYER';

  @override
  String get playerMode => 'PLAYER MODE';

  @override
  String get spectatorMode => 'SPECTATOR MODE';

  @override
  String get warning => 'WARNING!';

  @override
  String get enterAsSpectator => 'ENTER AS SPECTATOR';

  @override
  String get viewPodium => 'VIEW PODIUM';

  @override
  String get enterEvent => 'ENTER EVENT';

  @override
  String get registerFree => 'REGISTER (FREE)';

  @override
  String get registerWithFee => 'REGISTER';

  @override
  String get loot => 'LOOT';

  @override
  String get bets => 'BETS';

  @override
  String get inProgressCaps => 'IN PROGRESS';

  @override
  String get waitingAdmin => 'WAITING FOR ADMIN';

  @override
  String get maxPlayersLabel => 'Max. Players';

  @override
  String get finishedCaps => 'FINISHED';

  @override
  String get phoneNumberLabel => 'PHONE NUMBER';

  @override
  String get selectCountry => 'SELECT YOUR COUNTRY';

  @override
  String get searchCountry => 'Search country or code...';

  @override
  String get protocolVersion => 'ASTHORIA PROTOCOL v1.0.5';

  @override
  String get by => 'BY';

  @override
  String get createAccountCaps => 'CREATE ACCOUNT';

  @override
  String get treasureHuntEmoji => 'Treasure Hunt ☘️';

  @override
  String get trainingMode => 'TRAINING MODE';

  @override
  String get playPractice => 'PLAY PRACTICE';

  @override
  String get missionTraining => 'MISSION: TRAINING';

  @override
  String get practiceArena => 'Practice Arena';

  @override
  String get currentStation => 'CURRENT STATION';

  @override
  String get scanningStation => 'SCANNING STATION...';

  @override
  String get yourEquipment => 'YOUR EQUIPMENT';

  @override
  String get selectTacticalModule => 'Select a tactical module to activate it.';

  @override
  String get digitalShield => 'Digital Shield';

  @override
  String get blockNextSabotage => 'Blocks the next sabotage from an opponent.';

  @override
  String get use => 'USE';

  @override
  String get emptyInventory => 'Empty Inventory';

  @override
  String get defenseModuleActivated => 'Defense Module Activated!';

  @override
  String get system => 'SYSTEM';

  @override
  String get continue_ => 'CONTINUE';

  @override
  String get playMinigame => 'PLAY MISSION';

  @override
  String get viewRanking => 'VIEW RANKING';

  @override
  String get okLetsGo => 'OK, LET\'S GO';

  @override
  String get finishAndPlay => 'FINISH AND PLAY';

  @override
  String get welcomeRecruit =>
      'Welcome, Recruit! This is a simulation of a real event. Your goal is to find stations and earn XP.';

  @override
  String get readRiddle =>
      'First, read the riddle in the \'Clues\' tab. It will tell you where the hidden network node is.';

  @override
  String get reachedStation =>
      'You have reached the station! Simulate scanning the QR code to unlock the mission.';

  @override
  String get overcomeChallenge =>
      'Overcome this challenge to advance. Bots are playing at the same time, don\'t delay!';

  @override
  String get excellentXP =>
      'Excellent! You have earned XP. See how you\'ve climbed the Ranking against the other bots.';

  @override
  String get realGamePowers =>
      'In the real game, others can attack you. I\'ve given you a \'Shield\' in your inventory. Protect yourself.';

  @override
  String get readyForRealArena =>
      'You are ready for the real arena. Complete your training and dominate the network.';

  @override
  String get sabotageBlocked =>
      '🛡️ SABOTAGE BLOCKED! Your shield protected you from the attack.';

  @override
  String get frozenBotAttack =>
      '⚠️ FROZEN! You didn\'t protect yourself in time from the bot\'s attack.';

  @override
  String get accountBlocked => 'ACCOUNT BLOCKED';

  @override
  String get accountBlockedDesc =>
      'Your account has been blocked for 5 minutes due to suspicious activity. You will not be able to participate in missions during this time.';

  @override
  String get removeBanAdmin => 'Remove Ban (Admin)';

  @override
  String get serverError => 'Server error, please try again';

  @override
  String couldNotStartMinigame(Object error) {
    return 'Could not start minigame: $error';
  }

  @override
  String get accessDenied => '⛔ Access Denied';

  @override
  String get bannedFromCompetition =>
      'You have been banned from this competition by an administrator.';

  @override
  String get changeClue => 'Change Clue';

  @override
  String get surrenderTitle => 'SURRENDER?';

  @override
  String get surrenderDesc =>
      'Too bad! If you surrender, you will NOT be able to unlock the next clue because you didn\'t solve this challenge.';

  @override
  String get missionCanceled => 'MISSION CANCELED';

  @override
  String get lostLifeDesc =>
      'You have lost a life (-1 ❤️). Retry when you are ready.';

  @override
  String get validatingResult => 'Validating result...';

  @override
  String get connectionError => 'Connection error';

  @override
  String get couldNotValidateResult =>
      'Could not validate the result. You must retry the mission.';

  @override
  String get suspiciousActivity => 'Suspicious Activity';

  @override
  String get suspiciousActivityDesc =>
      'Something suspicious has been detected, do not try it again or you will be permanently banned.';

  @override
  String get removeBansFlagsAdmin => 'REMOVE BANS / FLAGS (ADMIN)';

  @override
  String get permanentlyBanned => 'Permanently Banned';

  @override
  String get permanentlyBannedDesc =>
      'You have been permanently banned from the system due to repeated suspicious activity. This is a final measure.';

  @override
  String get sessionExpired => 'Session expired';

  @override
  String get sessionExpiredDesc =>
      'Your session expired. You must retry the mission.';

  @override
  String get unstableConnection => 'Unstable connection';

  @override
  String get unstableConnectionDesc =>
      'Your connection changed during the mission. Make sure you have a stable connection and try again.';

  @override
  String get validationFailed => 'Validation failed';

  @override
  String get decipherCode => 'Decipher the code';

  @override
  String get guessImage => 'Guess the image';

  @override
  String get solveChallenge => 'Solve the challenge!';

  @override
  String get instrSlidingPuzzle => 'Sort the numbers (1 to 8)';

  @override
  String get instrTicTacToe => 'Tic Tac Toe';

  @override
  String get instrHangman => 'Guess the word';

  @override
  String get instrTetris => 'Complete the lines';

  @override
  String get instrFindDifference => 'Find the extra icon and tap that box';

  @override
  String get instrFlags => 'Guess the flags';

  @override
  String get instrMinesweeper => 'Clear the mines';

  @override
  String get instrSnake => 'Handle the little snake';

  @override
  String get instrBlockFill => 'Fill the blocks';

  @override
  String get instrMemorySequence => 'Remember the sequence';

  @override
  String get instrDrinkMixer => 'Match the cocktail';

  @override
  String get instrFastNumber => 'Capture the number';

  @override
  String get instrBagShuffle => 'Follow the bag';

  @override
  String get instrEmojiMovie => 'Guess the movie';

  @override
  String get instrVirusTap => 'Smash the viruses!';

  @override
  String get instrDroneDodge => 'Dodge obstacles';

  @override
  String get instrHolographicPanels => 'Choose the highest value';

  @override
  String get instrMissingOperator => 'Complete the equation';

  @override
  String get instrPrimeNetwork => 'Only prime numbers';

  @override
  String get instrPercentageCalculation => 'Calculate the percentage';

  @override
  String get instrChronologicalOrder => 'Sort by date';

  @override
  String get instrCapitalCities => 'Select the capital';

  @override
  String get instrTrueFalse => 'True or False';

  @override
  String get deleteAccountConfirmTitle => 'Permanently Delete Account';

  @override
  String get deleteAccountWarning => 'This action will PERMANENTLY remove:';

  @override
  String get deleteAccountItems =>
      '• All your progress\n• Your items and coins\n• Your event history\n• All your data';

  @override
  String get enterPasswordToDelete => 'Enter your password:';

  @override
  String get passwordHintDelete => 'Password';

  @override
  String get accountDeletedSuccess =>
      'Your account has been permanently deleted.';

  @override
  String get wrongPassword => 'Incorrect password';

  @override
  String get spectatorWarningTitle => 'WARNING!';

  @override
  String get spectatorWarningDesc =>
      'In spectator mode you cannot win prizes or complete clues. You will only be a witness to the race. Do you wish to continue?';

  @override
  String get howToParticipate =>
      'How do you want to participate in this adventure?';

  @override
  String get recharge => 'RECHARGE';

  @override
  String get withdraw => 'WITHDRAW';

  @override
  String get recentHistory => 'RECENT HISTORY';

  @override
  String get viewAll => 'View All';

  @override
  String get noRecentTransactions => 'No recent transactions';

  @override
  String get cancelOrder => 'Cancel Order';

  @override
  String get cancelOrderConfirm =>
      'Are you sure you want to cancel this pending order?';

  @override
  String get yesCancel => 'Yes, Cancel';

  @override
  String get orderCancelled => 'Order cancelled';

  @override
  String get withdrawalCancelled => 'Withdrawal cancelled and clovers returned';

  @override
  String get cancelError => 'Error cancelling';

  @override
  String get rechargeMaintenance => 'Recharge Maintenance';

  @override
  String get rechargeMaintenanceDesc =>
      'The recharge system is temporarily under maintenance. Try again later.';

  @override
  String get trebolesTitle => 'CLOVERS:';

  @override
  String get underMaintenance => 'Under Maintenance';

  @override
  String get appMaintenanceDesc =>
      'The application is temporarily under maintenance.\nPlease try again in a few minutes.';

  @override
  String get maintenanceMessage =>
      'The recharge system is temporarily under maintenance.\n\nIt will be available again soon. Sorry for the inconvenience.';

  @override
  String get buyClovers => 'Buy Clovers';

  @override
  String get selectPlan => 'Select a clover plan:';

  @override
  String get pay => 'Pay';

  @override
  String get payWithCard => 'Pay with Card';

  @override
  String get savedCardUsed => 'Your saved card will be used';

  @override
  String get useAnother => 'Use another';

  @override
  String get useSaved => 'Use saved';

  @override
  String get saveCard => 'Save card for future payments';

  @override
  String get saveCardSub => 'Your next recharge will be faster';

  @override
  String get withdrawClovers => 'Withdraw Clovers';

  @override
  String get selectWithdrawAmount =>
      'Select how many clovers you want to withdraw:';

  @override
  String get cost => 'Cost';

  @override
  String get no => 'No';

  @override
  String get completeData => 'COMPLETE DATA';

  @override
  String get paymentProfileUpdateDesc =>
      'To perform mobile payment operations, we need to complete your profile with valid data.';

  @override
  String get typeLabel => 'Type';

  @override
  String get idRifNumbers => 'ID / RIF (Numbers)';

  @override
  String get required => 'Required';

  @override
  String get invalid => 'Invalid';

  @override
  String get save => 'SAVE';

  @override
  String get paymentProfileUpdated => 'Payment profile updated';

  @override
  String get addPagoMovil => 'ADD MOBILE PAYMENT';

  @override
  String get addPaypal => 'ADD PAYPAL';

  @override
  String get pagoMovil => 'MOBILE PAYMENT';

  @override
  String get paypal => 'PAYPAL';

  @override
  String get linkedDataDesc => 'This data will be linked for your withdrawals:';

  @override
  String get selectBank => 'Select your bank';

  @override
  String get issuingBank => 'Issuing Bank';

  @override
  String get enterPaypalEmail => 'Enter your PayPal account email:';

  @override
  String get paypalEmailLabel => 'PayPal Email';

  @override
  String get paypalEmailRequired => 'Email is required';

  @override
  String get paypalEmailInvalid => 'Invalid email';

  @override
  String get paypalEmailWarning =>
      'Make sure it\'s your main PayPal email to avoid delays.';

  @override
  String get selectBankError => 'Please select a bank';

  @override
  String get paymentMethodAdded => 'Payment method added successfully';

  @override
  String get editPagoMovil => 'EDIT MOBILE PAYMENT';

  @override
  String get changeBank => 'Change bank';

  @override
  String get selectBankLabel => 'Select Bank';

  @override
  String get update => 'UPDATE';

  @override
  String get pagoMovilUpdated => 'Mobile Payment updated';

  @override
  String get selectWithdrawalMethod => 'Select Withdrawal Method';

  @override
  String get noWithdrawalMethods => 'No withdrawal methods available';

  @override
  String get addMethod => 'Add Method';

  @override
  String get addStripe => 'Add Stripe';

  @override
  String get stripeConfigSubtitle =>
      'Set up your email for international withdrawals';

  @override
  String get linkedStripeAccount => 'Linked Stripe Account';

  @override
  String get linkedStripeSubtitle => 'Direct automatic transfer';

  @override
  String get stripe => 'Stripe';

  @override
  String get emailNotConfigured => 'Email not configured';

  @override
  String get phoneNotConfigured => 'Phone not configured';

  @override
  String get pagoMovilBank => 'Mobile Payment - Bank';

  @override
  String get addStripeTitle => 'STRIPE CONFIGURATION';

  @override
  String get addPaypalTitle => 'PAYPAL CONFIGURATION';

  @override
  String emailLabelWithPlatform(String platform) {
    return 'Email of your $platform account';
  }

  @override
  String get securityWithdrawalWarning =>
      'For security, you can only withdraw to accounts associated with your registered identity.';

  @override
  String get incompleteProfileError =>
      'Incomplete profile (DNI and Phone required for Mobile Payment)';

  @override
  String get withdrawalMethodAdded => 'Withdrawal method added';

  @override
  String get deleteMethodError => 'Error deleting method';

  @override
  String get buyCoins => 'Buy Coins';

  @override
  String get buyCoinsSubtitle => 'Use your clovers to get coins';

  @override
  String get notEnoughClovers =>
      'You don\'t have enough clovers for this plan.';

  @override
  String obtainedCoins(String amount) {
    return 'You have obtained $amount coins!';
  }

  @override
  String transactionError(String error) {
    return 'Transaction error: $error';
  }

  @override
  String get confirmPurchase => 'Confirm Purchase';

  @override
  String exchangeConfirm(String clovers, String coins) {
    return 'Do you want to exchange $clovers clovers for $coins coins?';
  }

  @override
  String get exchange => 'Exchange';

  @override
  String get placeBets => 'Place Bets';

  @override
  String get insufficientCloversForBet =>
      'Insufficient clover balance for this bet.';

  @override
  String get betsPlacedSuccess => 'Bets placed successfully!';

  @override
  String get betFailed => 'Bet failed';

  @override
  String get insufficientClovers =>
      'You don\'t have enough clovers for this amount';

  @override
  String get invalidBetAmount => 'Invalid bet amount';

  @override
  String get noRacersAvailable => 'No racers available';

  @override
  String get cluesLabel => 'Clues';

  @override
  String get betStatusBet => 'BET';

  @override
  String get totalToPay => 'Total to pay:';

  @override
  String betButton(String count) {
    return 'BET ($count)';
  }

  @override
  String get updateRequiredTitle => 'Update Required!';

  @override
  String updateRequiredDesc(String current, String min) {
    return 'Your current version ($current) is no longer compatible. Please download version $min or higher to continue playing.';
  }

  @override
  String get downloadNewVersion => 'DOWNLOAD NEW VERSION';

  @override
  String get contactAdminForLink =>
      'Contact the administrator to get the download link.';

  @override
  String get noLivesTitle => 'NO LIVES!';

  @override
  String get noLivesMessage =>
      'Your last life has been stolen!\nYou need to buy more lives to continue.';

  @override
  String lifeStealBanner(String name) {
    return '¡$name has taken a life from you!';
  }

  @override
  String get giftReceivedBanner => '🎁 You have received a gift!';

  @override
  String blurAttemptBanner(String name) {
    return '🌫️ $name tried to blur you!';
  }

  @override
  String blurSuccessBanner(String name) {
    return '🌫️ $name blurred your vision!';
  }

  @override
  String get spectatorName => 'A spectator';

  @override
  String get accountSuspended => 'Account Suspended';

  @override
  String get verificationEmailResent => 'Verification email resent';

  @override
  String get recoverAccess => 'RECOVER ACCESS';

  @override
  String get recoverAccessDesc =>
      'If you lost access to your account, enter your email to receive a recovery link.';

  @override
  String get guildEmail => 'GUILD EMAIL';

  @override
  String get locationRequired =>
      'Location permissions are required to participate';

  @override
  String get locationRequiredDesc =>
      'To identify clues and participate in events, we need access to your location.';

  @override
  String get activateLocation => 'ACTIVATE LOCATION';

  @override
  String get skipForNow => 'SKIP FOR NOW';

  @override
  String get close => 'CLOSE';

  @override
  String get loading => 'LOADING...';

  @override
  String get reload => 'RELOAD';

  @override
  String get missionAvailable => 'MISSION AVAILABLE';

  @override
  String get sendLink => 'SEND LINK';

  @override
  String get userNotIdentifiedError =>
      'User not identified. Please log in again.';

  @override
  String get paidEventTitle => '💰 Paid Event';

  @override
  String get eventCostLabel => 'This event costs';

  @override
  String yourBalanceLabel(int amount) {
    return 'Your balance: $amount';
  }

  @override
  String get payAndEnter => 'PAY AND ENTER';

  @override
  String get insufficientBalanceTitle => 'Insufficient Balance';

  @override
  String get onlyHaveLabel => '.\nYou only have';

  @override
  String get availableLabel => 'Available';

  @override
  String get goToWallet => 'GO TO WALLET';

  @override
  String get goToProfile => 'GO TO PROFILE';

  @override
  String get alreadyVerified => 'I VERIFIED';

  @override
  String get backToScenarios => 'BACK TO SCENARIOS';

  @override
  String get confirmEnrollment => 'Confirm Enrollment';

  @override
  String get afterPaymentLabel => 'After payment:';

  @override
  String get minigameNotImplemented => 'Minigame not implemented yet';

  @override
  String get redirectingToPlayerMode => '⚠️ Redirecting to Player mode...';

  @override
  String get redirectingToGameApproved =>
      'Redirecting to the competition: request approved...';

  @override
  String get eventNotFound => 'Event not found';

  @override
  String get gameFinished => 'GAME FINISHED!';

  @override
  String get waitingRaceStart => 'Waiting for the race to start...';

  @override
  String get spectatorTutorialTitle => 'SPECTATOR MODE';

  @override
  String get spectatorTutorialWhatIs => '👁️ What is Spectator Mode?';

  @override
  String get spectatorTutorialWhatIsDesc =>
      'You can watch the race in real-time, see who\'s winning and what\'s happening in the live activity feed.';

  @override
  String get spectatorTutorialPowers => '⚡ Powers & Sabotage';

  @override
  String get spectatorTutorialPowersDesc =>
      'Help your favorite player with shields or sabotage rivals with ice, blackouts or screen blurring. Buy powers in the store!';

  @override
  String get spectatorTutorialCurrency => '🍀 Tréboles';

  @override
  String get spectatorTutorialCurrencyDesc =>
      'The official currency of the red. Use it to buy powers and sabotage players. Earn them by winning bets or purchasing in the mall.';

  @override
  String get activityTab => 'Activity';

  @override
  String get rankingTab => 'Ranking';

  @override
  String get storeTab => 'Store';

  @override
  String get myPowersTitle => 'MY POWERS (Tap to use)';

  @override
  String get sendHelpTitle => 'SEND HELP';

  @override
  String get sabotagePlayerTitle => 'SABOTAGE PLAYER';

  @override
  String chooseAllyToHelp(String power) {
    return 'Choose an ally to send $power';
  }

  @override
  String chooseVictimToSabotage(String power) {
    return 'Choose a victim for $power';
  }

  @override
  String get noPlayersAvailable => 'No players available';

  @override
  String giftSentTo(String name) {
    return '🎁 Gift sent to $name!';
  }

  @override
  String get attackBlockedByShield => '🛡️ Attack blocked by shield!';

  @override
  String sabotagedPlayerWith(String name, String power) {
    return 'You sabotaged $name with $power!';
  }

  @override
  String attackReflected(String name) {
    return 'The attack on $name was reflected!';
  }

  @override
  String get liveActivityTitle => 'LIVE ACTIVITY';

  @override
  String get waitingActivity => 'Waiting for activity...';

  @override
  String get noActivePlayers => 'No active players';

  @override
  String get eventStatusActive => 'In Progress';

  @override
  String get eventStatusPending => 'Pending';

  @override
  String get eventStatusFinished => 'Finished';

  @override
  String get powerStore => 'POWER STORE';

  @override
  String get maxLimitReached => 'MAX LIMIT';

  @override
  String buyPowerConfirm(String name) {
    return 'Buy $name?';
  }

  @override
  String cloversPrice(int amount) {
    return '$amount clovers';
  }

  @override
  String get premiumCurrencyDisclaimer => 'Clovers are premium currency';

  @override
  String get insufficientCloversStoreMsg =>
      'Insufficient clovers. Recharge in the wallet.';

  @override
  String get confirmPurchaseButton => 'CONFIRM PURCHASE';

  @override
  String get noBalanceButton => 'NO BALANCE';

  @override
  String get transactionFailedError => 'Transaction could not be completed';

  @override
  String get rankingHeader => 'RANKING';

  @override
  String get betResultsHeader => 'Results';

  @override
  String youWonAmount(String amount) {
    return 'You won $amount';
  }

  @override
  String get noWinningsMessage => 'You did not get any prizes in this event.';

  @override
  String get exitSpectatorTitle => 'Exit spectator mode?';

  @override
  String get bannedFromCompetitionMessage =>
      'You have been banned from the competition.';

  @override
  String get sessionResetByAdminMessage =>
      'Your session in the event has been reset by an administrator.';

  @override
  String get exitSpectatorDesc =>
      'You will lose the real-time view of the race.';

  @override
  String get exitSpectatorDescBet =>
      'If you have active bets, they will remain valid. You can re-enter at any time.';

  @override
  String get myActiveBets => 'My Active Bets';

  @override
  String get noBetsPlaced => 'You haven\'t placed any bets on this event.';

  @override
  String get unknownRacer => 'Unknown Racer';

  @override
  String get betAmountLabel => 'Bet:';

  @override
  String get fakeGpsDetectedTitle => 'Fake GPS Detected';

  @override
  String get fakeGpsDetectedDesc =>
      'To play fair, you must disable fake location apps (Fake GPS).\n\nThe game will stop until you use your real location.';

  @override
  String get exitGame => 'EXIT GAME';

  @override
  String get scannedCodeNotMatch => 'The scanned code does not match.';

  @override
  String get codeNotMatch => 'The code does not match.';

  @override
  String get tempFrozen => 'FROZEN';

  @override
  String get tempCold => 'COLD';

  @override
  String get tempWarm => 'WARM';

  @override
  String get tempHot => 'HOT';

  @override
  String get tempFound => 'IT\'S HERE!';

  @override
  String get enterSixDigits => 'Enter the 6 digits';

  @override
  String get codeFoundTitle => 'CODE FOUND!';

  @override
  String get codeFoundDesc =>
      'You have deciphered the security code. Mission accomplished!';

  @override
  String get unlockedScenarioDesc =>
      'You have unlocked access to the scenario.';

  @override
  String get requestAccess => 'REQUEST ACCESS';

  @override
  String get confirmRequestTitle => 'Confirm Request';

  @override
  String get eventCostPrefix => 'This event has a cost of ';

  @override
  String get requestButton => 'REQUEST';

  @override
  String get stopSearchTitle => 'STOP SEARCH?';

  @override
  String get stopSearchDesc =>
      'If you exit now, you might lose the progress of your current search.';

  @override
  String get initialClueTitle => 'INITIAL CLUE';

  @override
  String metersFromTarget(String meters) {
    return '${meters}m from target';
  }

  @override
  String get restoreRealGps => 'RESTORE REAL GPS';

  @override
  String get gpsIssuesPrompt => 'GPS PROBLEMS? I\'M HERE';

  @override
  String get youAreInZone => 'YOU ARE IN THE ZONE!';

  @override
  String get scanEventQr => 'Scan the event QR';

  @override
  String get waitingRoom => 'WAITING ROOM';

  @override
  String get countdownFinished => 'COUNTDOWN FINISHED';

  @override
  String get getReady => 'GET READY';

  @override
  String get waitingPlayers => 'WAITING FOR PLAYERS...';

  @override
  String get adventureStartsSoon => 'ADVENTURE STARTS SOON';

  @override
  String waitingPlayersDesc(String min) {
    return 'Starting when $min players arrive\nor when the room is full.';
  }

  @override
  String get waitingAdminDesc =>
      'The countdown has ended.\nWaiting for admin signal to start the event...';

  @override
  String get waitingCreator => 'WAITING FOR THE CREATOR';

  @override
  String get privateAllReady => 'ALL SET!';

  @override
  String get privateOwnerStartHint => 'Tap START whenever you want.';

  @override
  String get privateWaitingCreatorDesc =>
      'The creator will start the competition\nat any moment.';

  @override
  String get treasureAwaitsDesc =>
      'The treasure awaits the bravest.\nStay alert.';

  @override
  String get waitingManualStart => 'WAITING FOR MANUAL START';

  @override
  String get startingSoon => 'Starting soon...';

  @override
  String get minPlayersToStartLabel => 'minimum players to start';

  @override
  String get adminMustPressPlay => 'The admin must press ';

  @override
  String participantsCount(String count, String max) {
    return 'Participants: $count / $max';
  }

  @override
  String get eventCancelled => 'Event Cancelled';

  @override
  String get eventCanceledByAdminDesc =>
      'The match has been canceled by an administrator.';

  @override
  String notEnoughPlayersDesc(String min, String count) {
    return 'Not enough players joined before time ran out.\n\n$min players were needed and only $count joined.';
  }

  @override
  String get backToRooms => 'BACK TO ROOMS';

  @override
  String get daysLabel => 'DAYS';

  @override
  String get hoursLabel => 'HRS';

  @override
  String get minutesLabel => 'MIN';

  @override
  String get secondsLabel => 'SEC';

  @override
  String get timeRemaining => 'TIME REMAINING';

  @override
  String get daysShort => 'd';

  @override
  String get hoursShort => 'h';

  @override
  String get minutesShort => 'm';

  @override
  String get secondsShort => 's';

  @override
  String get requestSentMsg => 'Request sent! Wait for admin approval.';

  @override
  String get alreadyRequestedMsg =>
      'You already have a pending request for this event.';

  @override
  String get alreadyParticipantMsg =>
      'You are already a participant of this event! You can start playing.';

  @override
  String eventFullMsg(String max) {
    return 'Event full! The limit is $max participants. You can enter as a spectator.';
  }

  @override
  String get enterButton => 'ENTER';

  @override
  String get suspendedMsg =>
      'You have been suspended from this competition. You cannot participate.';

  @override
  String unexpectedError(String error) {
    return 'Unexpected error: $error';
  }

  @override
  String get requestStatusTitle => 'Request status';

  @override
  String get enterGame => 'ENTER GAME';

  @override
  String get newRadioMessage => 'NEW RADIO MESSAGE!';

  @override
  String get tuningFrequency => 'Tuning frequency...';

  @override
  String get requestedAccessTo => 'You have requested access to:';

  @override
  String get statusLabel => 'STATUS:';

  @override
  String get participantsLabel => 'PARTICIPANTS:';

  @override
  String get pendingStatus => 'PENDING';

  @override
  String get rejectedStatus => 'REJECTED';

  @override
  String get requestToJoin => 'REQUEST TO JOIN';

  @override
  String get viewStatus => 'VIEW STATUS';

  @override
  String get requestApproved => 'REQUEST APPROVED!';

  @override
  String get enteringEvent => 'Entering event...';

  @override
  String welcomePlayer(String name) {
    return 'Welcome $name!';
  }

  @override
  String get competitionStartsIn => 'THE COMPETITION STARTS IN:';

  @override
  String get competitionInProgress => 'COMPETITION IN PROGRESS!';

  @override
  String get runForClues => 'Run to find the clues!';

  @override
  String get wouldYouLikeToParticipate => 'Would you like to participate?';

  @override
  String get sendRequestToAdmin =>
      'Send your request for the administrator to review.';

  @override
  String get sendRequestButton => 'SEND REQUEST';

  @override
  String get viewRequestStatus => 'VIEW REQUEST STATUS';

  @override
  String get playerAlreadyFinished =>
      '⛔ This player already finished the race.';

  @override
  String get couldNotLaunchPower => 'Could not launch power';

  @override
  String get raceFinishedNoPowers => 'Race finished! You cannot use powers.';

  @override
  String get targetFinishedRace => 'The target already finished the race.';

  @override
  String get previousButton => 'Previous';

  @override
  String get cancelButton => 'CANCEL';

  @override
  String get notEnoughCloves =>
      'You don\'t have enough cloves. Refill in the shop.';

  @override
  String get invalidQrCode => 'Invalid QR code';

  @override
  String get gameInitError => 'Error initializing game.';

  @override
  String get emailVerifiedMsg => 'Email verified successfully. Welcome!';

  @override
  String get emailNotVerifiedMsg => 'You have not verified your email yet.';

  @override
  String get continueButton => 'Continue';

  @override
  String get locationSearch => 'Location Search';

  @override
  String get physicalPresenceRequired =>
      'This clue requires physical presence.';

  @override
  String get clueCompletedMsg => 'Clue completed successfully!';

  @override
  String get turboModeActivated => 'TURBO MODE ACTIVATED! 🍊💨';

  @override
  String get notPrimeAlarm => 'ALARM! Not a Prime. -1 Life';

  @override
  String get calculationError => 'CALCULATION ERROR! -1 Life';

  @override
  String get incorrectAlarm => 'INCORRECT! -1 Life';

  @override
  String get noFlagsLeft => 'No flags left 🚩';

  @override
  String get errorMinusLife => 'ERROR! -1 Life';

  @override
  String get failedKeepSearching => 'You failed! Keep searching.';

  @override
  String get speedIncreased => 'SPEED INCREASED!';

  @override
  String get crashMinusLife => 'CRASH! -1 Life. Time restarted.';

  @override
  String get modesTitle => 'MODES';

  @override
  String get howToPlayToday => 'How do you want to play today?';

  @override
  String get presencialMode => 'ON-SITE MODE';

  @override
  String get presencialDesc => 'Real adventure with GPS and QR codes.';

  @override
  String get onlineDesc => 'Play from anywhere.';

  @override
  String get verificationRequiredTitle => 'VERIFICATION REQUIRED';

  @override
  String get verificationRequiredDesc =>
      'You must verify your email before accessing the different sections.\n\nCheck your inbox or go to your profile to update or resend the verification link.';

  @override
  String get trainingDesc => 'Practice and level up.';

  @override
  String get noCoordsError => 'Error: Clue has no coordinates defined.';

  @override
  String get clueNotFoundError => 'Error: Clue not found.';

  @override
  String get locationDisabled => 'Location services are disabled.';

  @override
  String get locationDenied => 'Location permission denied.';

  @override
  String get locationPermanentlyDenied =>
      'Location permissions are permanently denied.';

  @override
  String get locationFound => 'Location Found!';

  @override
  String get coldLabel => '❄️ COLD';

  @override
  String get lukewarmLabel => '🌡️ LUKEWARM';

  @override
  String get hotLabel => '🔥 HOT';

  @override
  String get veryNearLabel => '🎯 VERY NEAR!';

  @override
  String get metersLabel => 'meters';

  @override
  String get approachLocationHint =>
      'Approach the indicated location to unlock.';

  @override
  String get scanQrTitle => 'SCAN QR';

  @override
  String get findClueQrHint => 'Look for the clue QR code';

  @override
  String get pointCameraQrHint => 'Point the camera at the QR code';

  @override
  String get automaticScanHint => 'The scan is automatic';

  @override
  String get processingLabel => 'Processing...';

  @override
  String minigameLoadError(String error) {
    return 'Error: Could not load the mission. $error';
  }

  @override
  String get cooldownActiveTitle => 'Cooldown active';

  @override
  String waitCooldownDesc(String seconds) {
    return 'Wait $seconds s to re-enter the mission.';
  }

  @override
  String get nextButton => 'Next';

  @override
  String get storyTitle => 'Asthoria Protocol';

  @override
  String get storySubtitle => 'The Time Jump';

  @override
  String get storyDescription =>
      'Year 2412. You wake up in a city of neon and cold metal. You don\'t remember how you got here, but your knight armor clashes with the holographic screens surrounding you.\n\nAn old man who calls himself \'The Architect\' contacts you through a visor: a forbidden alchemy experiment threw you into the future.\n\nTo return to your home in the Kingdom of Asthoria, you must locate 9 Time Rifts (QR codes) and extract their energy through data simulations.';

  @override
  String get skipButton => 'Skip';

  @override
  String get startButton => 'START';

  @override
  String get noBalance => 'No Balance';

  @override
  String limitReachedMsg(String count, String name) {
    return 'Limit reached: maximum $count $name per event.';
  }

  @override
  String purchaseSuccessMsg(String name, String price) {
    return '$name purchased with $price clovers!';
  }

  @override
  String get historyTitle => 'HISTORY';

  @override
  String get filterSuccessful => 'Successful';

  @override
  String get filterPending => 'Pending';

  @override
  String get filterCancelled => 'Cancelled';

  @override
  String get filterExpired => 'Expired';

  @override
  String get paymentCompleted => 'Payment completed. Updating...';

  @override
  String get stripeNotAvailable =>
      'Payments are not available on this platform.';

  @override
  String get resumingPayment => 'Resuming payment...';

  @override
  String get unknownError => 'Unknown error';

  @override
  String get invalidServerResponse => 'Invalid server response';

  @override
  String get couldNotOpenPaymentUrl => 'Could not open payment URL';

  @override
  String get couldNotRecoverPaymentData =>
      'Could not recover payment data. Try creating a new purchase.';

  @override
  String get completePaymentWebWarning =>
      'To complete this payment on web, please create a new purchase.';

  @override
  String get paymentCompletedSuccess =>
      'Payment completed successfully. Updating...';

  @override
  String get paymentVerified => 'Payment verified! Updating balance...';

  @override
  String get expiresShort => 'Expires';

  @override
  String get noMovementsYet => 'You don\'t have any movements yet.';

  @override
  String get noTransactionsFilter => 'No transactions';

  @override
  String get cancellingWithdrawal =>
      'Cancelling withdrawal and returning balance...';

  @override
  String get cancellingOrder => 'Cancelling order...';

  @override
  String errorLoadingHistory(String error) {
    return 'Error loading history: $error';
  }

  @override
  String get completePayment => 'Complete Payment';

  @override
  String get viewInvoice => 'View Invoice';

  @override
  String get openPaymentGateway => 'Open payment gateway';

  @override
  String get iAlreadyCompletedPayment => 'I already completed my payment';

  @override
  String get initializingPaymentEngine => 'Initializing payment engine...';

  @override
  String get welcomeTitle => 'Welcome!';

  @override
  String get shopWelcomeDesc => 'Buy powers for your adventure';

  @override
  String get insufficientCoins =>
      'You don\'t have enough coins for this amount';

  @override
  String get purchaseSuccess => 'Successful Purchase!';

  @override
  String get purchasesSuccess => 'Successful Purchases!';

  @override
  String obtainedItem(String count, String name) {
    return 'You have obtained $count x $name';
  }

  @override
  String get shopErrorEvent => 'Error: You must be in an event to purchase.';

  @override
  String get somePurchasesFailed =>
      'Some purchases failed or you reached a limit.';

  @override
  String get betVictoryCommission => 'COMMISSION FOR BETS ON YOUR VICTORY';

  @override
  String get attackCommission => 'ATTACK COMMISSION';

  @override
  String get prizeObtained => 'PRIZE OBTAINED';

  @override
  String get betWinnings => 'BET WINNINGS';

  @override
  String get powerPurchase => 'POWER PURCHASE';

  @override
  String get eventEntry => 'EVENT ENTRY';

  @override
  String get cloverPayment => 'CLOVER PAYMENT';

  @override
  String get cloverPurchase => 'CLOVER PURCHASE';

  @override
  String get balanceWithdrawal => 'BALANCE WITHDRAWAL';

  @override
  String get balanceRecharge => 'BALANCE RECHARGE';

  @override
  String get genericTransaction => 'TRANSACTION';

  @override
  String get securePayment => 'Secure Payment';

  @override
  String get webviewWebNotice =>
      'The payment gateway opens in a new tab for browser security.';

  @override
  String get webviewLaunchErrorManual =>
      'Could not automatically open the gateway. Use the button to retry.';

  @override
  String get webviewLaunchErrorTabs =>
      'Could not open the gateway in a new tab. Use the button to retry.';

  @override
  String get availableProducts => 'Available Products';

  @override
  String get noProductsAvailable => 'No products available at the moment.';

  @override
  String get insufficientBalanceToProcess =>
      'Insufficient balance when processing payment.';

  @override
  String get errorProcessingPayment => 'Error processing payment.';

  @override
  String get bet => 'Bet';

  @override
  String get myBets => 'My Bets';

  @override
  String get devBypassTitle => 'Development Bypass';

  @override
  String get devBypassDesc =>
      'Skip QR validation? This bypass is only available to administrators.';

  @override
  String get devSkipQR => 'DEV: Skip QR';

  @override
  String get confirm => 'Confirm';

  @override
  String get cancelOrderTitle => 'Cancel Order';

  @override
  String get yesCancelLabel => 'YES, CANCEL';

  @override
  String get upsSomethingFailed => 'UPS! SOMETHING FAILED';

  @override
  String get anomalyDetected => 'ANOMALY DETECTED';

  @override
  String get userNotIdentified => 'User not identified';

  @override
  String get errorUpdating => 'Error updating';

  @override
  String get defenseInUse => 'ANOTHER DEFENSE IN USE';

  @override
  String get globalStoreName => 'Global Store';

  @override
  String get globalStoreDesc =>
      'Catalog of powers available for the online event.';

  @override
  String get mall => 'Mall';

  @override
  String get goToMall => 'Go to Mall';

  @override
  String get noGamePlayerIdTitle => 'No gamePlayerId';

  @override
  String get noGamePlayerIdMessage =>
      'You haven\'t entered the active event yet';

  @override
  String errorSendingBlur(String error) {
    return 'Error sending Blurred Screen: $error';
  }

  @override
  String get noVictimsTitle => 'No Victims';

  @override
  String get noVictimsMessage => 'No other players available to sabotage.';

  @override
  String get selectYourVictim => 'SELECT YOUR VICTIM';

  @override
  String get rivalNoGamePlayerId => 'Rival has no gamePlayerId';

  @override
  String attackSentTo(String name) {
    return 'Attack successfully sent to $name!';
  }

  @override
  String powerActivated(String name) {
    return '$name activated successfully!';
  }

  @override
  String get cannotUsePowerFinished =>
      '⚠️ You cannot use powers because you already finished the race.';

  @override
  String get targetFinished => '⚠️ The target already finished the race.';

  @override
  String get errorUsingItem =>
      'Error: Could not use item (Out of ammo or connection error?)';

  @override
  String get visitStoreToBuy => 'Visit The Store to buy powers';

  @override
  String get attackSent => 'ATTACK SENT!';

  @override
  String get usedLabel => 'USED!';

  @override
  String get launchedLabel => 'LAUNCHED!';

  @override
  String targetLabel(Object name) {
    return 'Target: $name';
  }

  @override
  String get operationCancelled => 'Operation cancelled or pending.';

  @override
  String get notAuthenticated => 'Error: User not authenticated.';

  @override
  String get scanQR => 'SCAN QR';

  @override
  String get errorCreatingStripeAccount => 'Could not create Stripe account';

  @override
  String get errorGeneratingOnboardingLink =>
      'Could not generate onboarding link';

  @override
  String get errorOpeningBrowser => 'Could not open browser';

  @override
  String get errorCancelling => 'Error cancelling';

  @override
  String get paymentMethodNotAvailable => 'Method not available at the moment';

  @override
  String get noWithdrawalPlans => 'No withdrawal plans available';

  @override
  String get exchangeMaintenanceTitle =>
      'The exchange system is under temporary maintenance.';

  @override
  String get exchangeMaintenanceDesc =>
      'Withdrawals are not available at this time.';

  @override
  String get confirmWithdrawal => 'Confirm Withdrawal';

  @override
  String get inMaintenance => 'In Maintenance';

  @override
  String get withdrawalInProcess =>
      'Withdrawal in process. It will be confirmed soon.';

  @override
  String get withdrawalSuccess => 'Withdrawal processed successfully!';

  @override
  String get stripeVerified => 'Stripe Account Verified';

  @override
  String get completeStripeRegistration => 'COMPLETE STRIPE REGISTRATION';

  @override
  String get receiveStripePayments => 'RECEIVE PAYMENTS VIA STRIPE';

  @override
  String get missingStripeData =>
      'Data is missing to enable your payments automatically.';

  @override
  String get linkStripeAccount =>
      'Link your account to withdraw your prizes instantly.';

  @override
  String get continueLabel => 'CONTINUE';

  @override
  String get linkNow => 'LINK NOW';

  @override
  String get automatedStripeNote =>
      'Your account is linked. Money will be automatically sent to your Stripe balance.';

  @override
  String get fakeGpsTitle => '⛔ Fake Location';

  @override
  String get errorJoiningEvent => 'Error joining. Please try again.';

  @override
  String get eventFullTitle => 'EVENT FULL!';

  @override
  String eventFullDesc(Object val) {
    return 'The active players limit ($val) has been reached.';
  }

  @override
  String get spectatorAlternative =>
      'Don\'t worry, you can still live the experience from spectator mode.';

  @override
  String get spectatorModeCaps => 'SPECTATOR MODE';

  @override
  String get backToHomeCaps => 'BACK TO HOME';

  @override
  String get suspendedObserve => '🚫 SUSPENDED - OBSERVE';

  @override
  String get allModality => 'All';

  @override
  String get presencialModality => 'On-site';

  @override
  String get onlineModality => 'Online';

  @override
  String get modes => 'Modes';

  @override
  String get store => 'Store';

  @override
  String get exitApp => 'Exit App';

  @override
  String get comingSoonCaps => 'COMING SOON';

  @override
  String get errorUsingPower => 'Error using power';

  @override
  String get congratulations => 'CONGRATULATIONS!';

  @override
  String get results => 'Results';

  @override
  String youHaveWon(String amount) {
    return 'You have won $amount';
  }

  @override
  String get noPrizesWon => 'No prizes won in this event.';

  @override
  String get powerShop => 'POWER SHOP';

  @override
  String get noPowersAvailable => 'No powers available';

  @override
  String get maxed => 'MAXED';

  @override
  String buyPowerQuestion(String name) {
    return 'Buy $name?';
  }

  @override
  String priceWithClovers(String amount) {
    return '$amount clovers';
  }

  @override
  String yourBalance(String amount) {
    return 'Your balance: $amount';
  }

  @override
  String get cloversPremiumWarning => 'Clovers are premium currency';

  @override
  String get insufficientCloversStore =>
      'Insufficient clovers. Top up in the store.';

  @override
  String get transactionFailed => 'Transaction could not be completed';

  @override
  String get powerFreeze => 'Freeze';

  @override
  String get powerShield => 'Shield';

  @override
  String get powerInvisibility => 'Invisibility';

  @override
  String get powerLifeSteal => 'Life Steal';

  @override
  String get powerBlurScreen => 'Blur Screen';

  @override
  String get powerReturn => 'Return';

  @override
  String get powerBlackScreen => 'Black Screen';

  @override
  String get powerExtraLife => 'Extra Life';

  @override
  String get powerBlackScreenDesc => 'Blinds the opponent for 25s';

  @override
  String get powerBlurScreenDesc =>
      'Applies a blur effect on all opponents\' screens.';

  @override
  String get powerExtraLifeDesc => 'Recovers a lost life';

  @override
  String get powerReturnDesc => 'Returns the attack to the source';

  @override
  String get powerFreezeDesc => 'Freezes the opponent for 30s';

  @override
  String get powerShieldDesc => 'Blocks sabotages for 120s';

  @override
  String get powerLifeStealDesc => 'Steals a life from an opponent';

  @override
  String get powerInvisibilityDesc => 'Makes you invisible for 45s';

  @override
  String get trainingCompleted => 'Training Completed';

  @override
  String get quickShopTitle => 'QUICK SHOP';

  @override
  String cloverCollectedMsg(Object current, Object total) {
    return 'You have collected clover $current of $total.';
  }

  @override
  String get nextLocation => 'NEXT LOCATION';

  @override
  String get masteredMinigameTraining =>
      'You have mastered this minigame training.';

  @override
  String get nextMissionUnlocked => 'Next mission unlocked on the map!';

  @override
  String get backToMap => 'BACK TO MAP';

  @override
  String get errorLabel => 'Error';

  @override
  String get quickShop => 'QUICK SHOP';

  @override
  String get player => 'Player';

  @override
  String itemPurchasedMsg(String icon, String name) {
    return '$icon $name purchased';
  }

  @override
  String get max => 'MAX';

  @override
  String get allMissionsCompleted => 'You have completed all missions.';

  @override
  String get go => 'GO!';

  @override
  String get letsPlay => 'LET\'S PLAY!';

  @override
  String get errorNetwork =>
      'Check your internet connection, the adventure cannot start without connection.';

  @override
  String get errorEmailRegistered =>
      'This email is already registered. Try logging in.';

  @override
  String get errorInvalidCredentials =>
      'Incorrect credentials. Check your email and password.';

  @override
  String get errorUserNotFound =>
      'There is no account with this email address.';

  @override
  String get errorPasswordTooShort => 'The password is too short.';

  @override
  String get errorPasswordSameAsOld =>
      'The new password must be different from the previous one.';

  @override
  String get errorAccountSuspended =>
      'Your account has been permanently suspended.';

  @override
  String errorUnexpected(String message) {
    return 'An unexpected error occurred ($message)';
  }

  @override
  String stripePaymentFailed(String message) {
    return 'Payment failed: $message';
  }

  @override
  String get stripeViewMore => 'VIEW MORE';

  @override
  String get stripeRejectionDetail => 'Rejection Detail';

  @override
  String stripeErrorCode(String code) {
    return 'Error Code: $code';
  }

  @override
  String stripeDeclineReason(String reason) {
    return 'Decline Reason: $reason';
  }

  @override
  String stripeStripeMessage(String message) {
    return 'Gateway Message: $message';
  }

  @override
  String get stripeSuggestion => 'Check your balance or contact your bank.';

  @override
  String get stripeUnderstood => 'UNDERSTOOD';

  @override
  String get stripeProcessError => 'Processing Error';

  @override
  String get stripeUnexpectedError =>
      'An unexpected error occurred during payment.';

  @override
  String get missionUnlocked => 'Mission unlocked';

  @override
  String mineDetonated(String count) {
    return 'Mine detonated! Shields remaining: $count';
  }

  @override
  String get genericErrorMinusLife => 'ERROR! -1 Life';

  @override
  String get incorrectMinusLife => 'Incorrect! -1 Life';

  @override
  String get targetAlreadyFinished => 'The target already finished the race.';

  @override
  String get noMoreFlags => 'No flags left 🚩';

  @override
  String get timeUp => 'Time\'s up!';

  @override
  String get boomNoShields => 'BOOM! You\'re out of shields.';

  @override
  String get outOfGlobalLives => 'You\'ve run out of global lives.';

  @override
  String get explosionTitle => 'EXPLOSION!';

  @override
  String lostALifeMsg(String reason) {
    return '$reason\nYou have lost 1 life.';
  }

  @override
  String get livesObtained => 'LIVES OBTAINED!';

  @override
  String get canContinuePlaying => 'You can continue playing.';

  @override
  String get tapToOpenLongPressToFlag => 'Tap to open. Long press to flag 🚩';

  @override
  String get tapOnlyPrimeNumbers => 'TAP ONLY PRIME NUMBERS';

  @override
  String figuresLabel(String count, String total) {
    return 'Figures: $count / $total';
  }

  @override
  String get outOfTime => 'Out of time.';

  @override
  String get alarmNotPrime => 'Alarm triggered! (Not a prime).';

  @override
  String get lostLifeReason => 'You lost 1 life.';

  @override
  String get liveRace => '🏁 LIVE RACE';

  @override
  String get surrender => 'SURRENDER';

  @override
  String get tapAvatarHint => '👆 Tap an avatar to use powers';

  @override
  String get finishLine => 'FINISH';

  @override
  String get startLine => 'START';

  @override
  String get executingPower => 'Executing power...';

  @override
  String get powerLaunchError => 'Could not launch power';

  @override
  String get youLabel => 'YOU';

  @override
  String get yourself => 'Yourself';

  @override
  String get rival => 'Rival';

  @override
  String get waitingRoomNoPowers =>
      '⛔ You already finished the race. You cannot use powers in the waiting room.';

  @override
  String get hitWall => 'You hit the wall!';

  @override
  String get hitSelf => 'You bit your tail!';

  @override
  String get hitRock => 'You hit a rock!';

  @override
  String crashAttemptsLeft(String count) {
    return 'Crash! Attempts left: $count. Restarting...';
  }

  @override
  String get outOfAttempts => 'You\'re out of attempts!';

  @override
  String get failedTitle => 'FAILED!';

  @override
  String get howMuchIs => 'HOW MUCH IS';

  @override
  String get ofLabel => 'OF';

  @override
  String get chooseResult => 'CHOOSE THE RESULT';

  @override
  String get progressHeader => 'PROGRESS';

  @override
  String get timeHeader => 'TIME';

  @override
  String get wrongCalculationNoLives => 'Wrong calculation. Out of lives.';

  @override
  String versionLabel(String number) {
    return 'Version $number';
  }

  @override
  String get updatesTitle => 'What\'s New';

  @override
  String get anomaliesDetected =>
      'Detection of new corrected anomalies and completed network optimizations:';

  @override
  String get performanceImprovements =>
      'Performance improvements and general bug fixes.';

  @override
  String get cloverObtained => 'CLOVER OBTAINED';

  @override
  String goldenClover(String number) {
    return 'Golden Clover $number';
  }

  @override
  String get skipLabel => 'SKIP';

  @override
  String get systemUpdated => 'SYSTEM UPDATED';

  @override
  String get receivedAndUnderstood => 'RECEIVED AND UNDERSTOOD';

  @override
  String get incorrectAnswer => 'INCORRECT ANSWER';

  @override
  String get guessTheMovie => 'GUESS THE MOVIE';

  @override
  String get failTryAgain => 'You failed! Keep looking.';

  @override
  String get avoidBombs => 'Avoid the bombs!';

  @override
  String get drawTitle => 'DRAW!';

  @override
  String get drawMessage => 'Nobody wins this round.\nTry again!';

  @override
  String get fakeGpsDetected => 'Fake GPS Detected';

  @override
  String get verifyCode => 'VERIFY CODE';

  @override
  String giftReceived(String name, String power) {
    return '$name has gifted you a $power!';
  }

  @override
  String get invalidSession => 'Invalid session.';

  @override
  String get suspendedMessage =>
      'You are suspended from this competition. You can only spectate.';

  @override
  String entryFeeMessage(String fee) {
    return 'This event requires an entry fee of $fee clovers';
  }

  @override
  String get serveCocktail => 'SERVE COCKTAIL';

  @override
  String get criticalError => 'CRITICAL ERROR';

  @override
  String get syncFailure => 'SYNC FAILURE';

  @override
  String get captureTheNumber => 'CAPTURE THE NUMBER';

  @override
  String get avoidTheBombs => 'Avoid the bombs!';

  @override
  String get loadingChallenge => 'Loading challenge...';

  @override
  String get whatIsTheCapital => 'WHAT IS THE CAPITAL OF THIS FLAG?';

  @override
  String get activeShieldMsg => 'Active Shield: Will block the next attack';

  @override
  String get mustLoginToSpectate => 'You must log in to spectate.';

  @override
  String get droneCrash => 'Drone crash!';

  @override
  String get whichResultIsGreater => 'Which result is GREATER?';

  @override
  String get wrongChoiceNoLives => 'Wrong choice. Out of lives.';

  @override
  String get changeModeOrExit =>
      'You can change the game mode or exit the application.';

  @override
  String get storyTitle1 => 'Golden Clover 1';

  @override
  String get storySubtitle1 => 'The Awakening';

  @override
  String get storyTitle2 => 'Golden Clover 2';

  @override
  String get storySubtitle2 => 'The Access Code';

  @override
  String get storyTitle3 => 'Golden Clover 3';

  @override
  String get storySubtitle3 => 'Historical Archives';

  @override
  String get storyTitle4 => 'Golden Clover 4';

  @override
  String get storySubtitle4 => 'The Hidden Signal';

  @override
  String get storyTitle5 => 'Golden Clover 5';

  @override
  String get storySubtitle5 => 'Urban Labyrinth';

  @override
  String get storyTitle6 => 'Golden Clover 6';

  @override
  String get storySubtitle6 => 'Encoded Reality';

  @override
  String get storyTitle7 => 'Golden Clover 7';

  @override
  String get storySubtitle7 => 'The Nexus';

  @override
  String get storyTitle8 => 'Golden Clover 8';

  @override
  String get storySubtitle8 => 'Final Paradox';

  @override
  String get storyTitle9 => 'Golden Clover 9';

  @override
  String get storySubtitle9 => 'Global Sovereignty';

  @override
  String get storyDesc1 =>
      'The map of your kingdom is corrupt in the database of the future. You must reconstruct it piece by piece to calibrate your temporal compass.';

  @override
  String get storyDesc2 =>
      'The security terminal does not recognize your ancient language. You must decipher the keywords before the system locks you out permanently.';

  @override
  String get storyDesc3 =>
      'To confirm your origin, the central computer will test you on the symbols of the kingdoms that ceased to exist centuries ago.';

  @override
  String get storyDesc4 =>
      'The path to the loading zone is riddled with hidden dangers. You must proceed with extreme caution to not activate the automatic defenses.';

  @override
  String get storyDesc5 =>
      'The city\'s circuits are at their limit. You must navigate through the information flow without touching the data walls or the system will collapse.';

  @override
  String get storyDesc6 =>
      'An image of your castle is fragmented by time. You must restore it completely to anchor your mind to the past.';

  @override
  String get storyDesc7 =>
      'The future is trying to deceive you with a fake copy of your reality. You must find the anomalies in the matrix to break the enchantment.';

  @override
  String get storyDesc8 =>
      'One last system adjustment before the grand opening of the portal. Every second counts.';

  @override
  String get storyDesc9 =>
      'Reality is crumbling as the portal opens. You must stabilize the quantum breach with perfect precision to allow your return to Asthoria.';

  @override
  String get establishConnection => 'ESTABLISH CONNECTION';

  @override
  String get calibratingSystems => 'SYSTEMS CALIBRATING...';

  @override
  String get calculationErrorMinusLife => 'Calculation error! -1 life';

  @override
  String incorrectAttemptsLeft(int count) {
    return 'Incorrect. You have $count attempts left.';
  }

  @override
  String merchandiseError(String message) {
    return 'Merchandise Error: $message';
  }

  @override
  String errorGeneral(String message) {
    return 'Error: $message';
  }

  @override
  String get moduleUnderDevelopment => 'Module under development';

  @override
  String get noProductsConfigured => 'No products configured yet.';

  @override
  String get deleteProduct => 'Delete Product';

  @override
  String deleteProductConfirm(String name) {
    return 'Are you sure you want to delete \'$name\'?';
  }

  @override
  String get saveLabel => 'Save';

  @override
  String get cancelLabel => 'Cancel';

  @override
  String get approveLabel => 'APPROVE';

  @override
  String get rejectLabel => 'REJECT';

  @override
  String get markAsSent => 'MARK AS SENT';

  @override
  String get markAsDelivered => 'MARK AS DELIVERED';

  @override
  String get whatCountryIsThisFlag => 'WHICH COUNTRY DOES THIS FLAG BELONG TO?';

  @override
  String get eventLocationNotDefined =>
      'The event does not have a defined location.';

  @override
  String get noRedemptionsInStatus => 'No redemptions found in this status.';

  @override
  String get bronzeLevel => 'Bronze';

  @override
  String get silverLevel => 'Silver';

  @override
  String get goldLevel => 'Gold';

  @override
  String get saveSponsor => 'SAVE SPONSOR';

  @override
  String get redemptionRequests => 'Redemption Requests';

  @override
  String get processProductRequests => 'Process user product requests.';

  @override
  String get attackBlocked => 'ATTACK BLOCKED!';

  @override
  String get shieldBroken => 'SHIELD BROKEN!';

  @override
  String get attackWasBlocked => 'YOUR ATTACK WAS BLOCKED!';

  @override
  String get exitEventTitle => 'Exit Event?';

  @override
  String get connectionLostDuringMinigame =>
      'Connection lost during mission!\nYou have lost a life.';

  @override
  String get shieldBrokenToast => '🛡️💔 SHIELD BROKEN!';

  @override
  String get attackBlockedToast => '🛡️ ATTACK BLOCKED!';

  @override
  String get attackBlockedByEnemyToast => '⛔ YOUR ATTACK WAS BLOCKED!';

  @override
  String get targetHadShield => 'The target had an active shield';

  @override
  String youHaveLivesNow(int count) {
    return 'You now have $count lives.\nYou can continue playing.';
  }

  @override
  String get stillNoLives =>
      'You still have no lives.\nYou need to buy more lives to continue.';

  @override
  String get noLivesTitleLabel => 'NO LIVES!';

  @override
  String get exitEventMessage =>
      'If you leave now, you could lose your progress or your ranking position.';

  @override
  String get connectionLostGeneral =>
      'You lost your internet connection.\nPlease reconnect and log in.';

  @override
  String get lowSignalLabel => 'LOW SIGNAL';

  @override
  String get reconnectingLabel => 'RECONNECTING...';

  @override
  String get reconnectionFailedLabel => 'RECONNECTION FAILED';

  @override
  String get willBeDisconnected =>
      'You will be disconnected if connection is not recovered';

  @override
  String get exitLabel => 'EXIT';

  @override
  String get merchandiseManagementTitle => 'Merchandise Management';

  @override
  String get merchandiseManagementSubtitle => 'Manage brand images and assets';

  @override
  String get newProduct => 'New Product';

  @override
  String get editProduct => 'Edit Product';

  @override
  String get deleteLabel => 'DELETE';

  @override
  String get nameLabel => 'Name';

  @override
  String get subtitleLabel => 'Subtitle (Optional)';

  @override
  String get categoryLabel => 'Category';

  @override
  String get priceLabel => 'Price (PTS)';

  @override
  String get imageUrlLabel => 'Image URL';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get stockLabel => 'Available Stock';

  @override
  String get sponsorSavedSuccessfully => 'Sponsor saved successfully';

  @override
  String get recommendedFormats => 'Recommended Formats';

  @override
  String get bannerGuideline => 'Banner: 1200x400px';

  @override
  String get logoGuideline => 'Logo: 512x512px';

  @override
  String get minigameAssetGuideline => 'Minigame Asset: PNG transparent';

  @override
  String get basicInformation => 'Basic Information';

  @override
  String get imagesAndAssets => 'Images and Assets';

  @override
  String get brandNameLabel => 'Brand Name';

  @override
  String get activeVisibleInGame => 'Active (visible in game)';

  @override
  String get inactiveLabel => 'Inactive';

  @override
  String get deleteSponsor => 'Delete Sponsor';

  @override
  String get sponsorDeletedSuccessfully => 'Sponsor deleted successfully';

  @override
  String get newSponsor => 'New Sponsor';

  @override
  String get manageSponsors => 'Manage Sponsors';

  @override
  String get noSponsorsRegistered => 'No sponsors registered';

  @override
  String get activeLabel => 'ACTIVE';

  @override
  String get auditTitle => 'Audit';

  @override
  String get errorLoadingLogs => 'Error loading logs';

  @override
  String get actionLabel => 'Action';

  @override
  String get allLabel => 'All';

  @override
  String get adminLabel => 'ADMINISTRATION';

  @override
  String get anyDateLabel => 'Any Date';

  @override
  String get noLogsFound => 'No logs found';

  @override
  String get registrationApproved => '✅ Registration approved';

  @override
  String get registrationRejected => '🚫 Registration rejected';

  @override
  String get droneCrashNoLives => 'Crash! Out of lives.';

  @override
  String get youLost => 'You lost';

  @override
  String get surviveLabel => 'SURVIVE';

  @override
  String get timerLabel => 'TIME';

  @override
  String get goalLabel => 'GOAL';

  @override
  String get trueFalseChallenge => 'TRUE OR FALSE CHALLENGE';

  @override
  String get aboutLabel => 'ABOUT:';

  @override
  String get realityLabel => 'THE REALITY:';

  @override
  String get timeOut => 'Time\'s up.';

  @override
  String get statementTrue => 'Correct! It is true.';

  @override
  String get statementFalse => 'Correct! It is false.';

  @override
  String get incorrectAnswerMsg => 'That answer was wrong.';

  @override
  String get tryAgainTitle => 'TRY AGAIN';

  @override
  String get deleteClueTitle => 'Delete Clue';

  @override
  String get deleteClueConfirm =>
      'Are you sure you want to delete this clue? This action cannot be undone.';

  @override
  String get clueDeleted => 'Clue deleted';

  @override
  String get titleRequired => 'Title is required';

  @override
  String get clueUpdated => 'Clue updated';

  @override
  String get clueAdded => 'Clue added';

  @override
  String get configTitle => 'CONFIGURATION';

  @override
  String get minigameType => 'Mission Type';

  @override
  String get clueTitle => 'Clue Title';

  @override
  String get playerInstruction => 'Player Instruction';

  @override
  String get secretAnswer => 'Secret Answer';

  @override
  String get xpReward => 'XP Reward';

  @override
  String get locationOptional => 'LOCATION (OPTIONAL)';

  @override
  String get visualReference => 'Visual Reference (e.g., Plant)';

  @override
  String get eventLocation => 'EVENT';

  @override
  String get myGps => 'MY GPS';

  @override
  String get createClue => 'CREATE CLUE';

  @override
  String get editClue => 'Edit Clue / Mission';

  @override
  String get newClue => 'New Clue';

  @override
  String get historicalEventUnknown => 'Unknown Event';

  @override
  String ancientLabel(String year) {
    return '$year B.C.';
  }

  @override
  String currentEraLabel(String year) {
    return '$year A.D.';
  }

  @override
  String get orderEventsTitle => 'ORDER THE EVENTS';

  @override
  String get orderEventsInstructions =>
      'Select two cards to swap their positions.\nThe oldest should be at the top.';

  @override
  String get checkOrderButton => 'VERIFY ORDER';

  @override
  String get correctOrderWas => 'The correct order was:';

  @override
  String get wrongOrder => 'Wrong Order';

  @override
  String get hangmanTitle => 'HANGMAN';

  @override
  String hintLabel(String hint) {
    return 'Hint: $hint';
  }

  @override
  String get youWereHanged => 'You have been hanged!';

  @override
  String get systemBlockedTitle => 'SYSTEM BLOCKED';

  @override
  String get outOfLivesMessage =>
      'You have run out of lives. You cannot continue in this mission.';

  @override
  String failedWithLivesLost(String reason) {
    return '$reason\nYou have lost 1 life.';
  }

  @override
  String get slidingPuzzleTitle => 'SLIDING PUZZLE';

  @override
  String get gaveUpReason => 'You gave up.';

  @override
  String get goalLabelShort => 'GOAL';

  @override
  String get nextLabel => 'NEXT';

  @override
  String get tetrisControlsInstructions => 'Swipe to move • Tap to rotate';

  @override
  String get stateLabel => 'STATE:';

  @override
  String get watchTheNumber => 'WATCH THE NUMBER!';

  @override
  String get enterTheNumber => 'ENTER THE NUMBER';

  @override
  String get preparingLabel => 'PREPARING...';

  @override
  String get fastCaptureLabel => 'FAST CAPTURE';

  @override
  String get wrongCodeLabel => 'WRONG CODE';

  @override
  String get attemptsExhaustedReason => 'Attempts exhausted.';

  @override
  String get surrenderReason => 'Surrender.';

  @override
  String get bombExplodedReason => 'A bomb exploded! 💥';

  @override
  String get lostReason => 'You lost';

  @override
  String get trueLabel => 'TRUE';

  @override
  String get falseLabel => 'FALSE';

  @override
  String get restartLevelTitle => 'RESTART LEVEL?';

  @override
  String get restartLevelCostMessage =>
      'Restarting the level will cost you 1 LIFE.\nDo you wish to continue?';

  @override
  String get restartLabel => 'RESTART';

  @override
  String get systemRestartedTitle => 'SYSTEM RESTARTED';

  @override
  String get lifeDeductedMessage => '1 ❤️ has been deducted from your account';

  @override
  String get blockFillInstructions =>
      'Swipe your finger to fill the entire path';

  @override
  String get waitingLabel => 'WAITING...';

  @override
  String get memorizeLabel => 'MEMORIZE...';

  @override
  String get observeLabel => 'OBSERVE';

  @override
  String get yourTurnLabel => 'YOUR TURN';

  @override
  String get goodJobLabel => 'GOOD!';

  @override
  String get wrongSequenceReason => 'Wrong Sequence.';

  @override
  String get levelLabelShort => 'LEVEL';

  @override
  String get ticTacToeTitle => 'TIC TAC TOE';

  @override
  String get aiWinReason => 'Tic Tac Toe has defeated you!';

  @override
  String get capitalOfThisFlag => 'The capital of this flag:';

  @override
  String get isLabel => 'is:';

  @override
  String get matchCocktailTitle => 'MATCH THE COCKTAIL';

  @override
  String get mixIngredientsHint => 'Mix ingredients to match the target color.';

  @override
  String get targetLabelShort => 'TARGET';

  @override
  String get yourMixLabel => 'YOUR MIX';

  @override
  String get colorErrorTitle => 'COLOR ERROR';

  @override
  String get theMovieFor => 'The movie for';

  @override
  String get anomalyMode => 'ANOMALY MODE';

  @override
  String get findDifferentIcon => 'FIND THE DIFFERENT ICON';

  @override
  String get tooManyErrors => 'Too many errors';

  @override
  String get systemMissingOperator => 'SYSTEM: MISSING OPERATOR';

  @override
  String get timeLabel => 'TIME';

  @override
  String timeLabelWithSeconds(String seconds) {
    return 'Time: $seconds';
  }

  @override
  String progressLabel(Object val) {
    return 'Progress: $val%';
  }

  @override
  String get objectiveLabel => 'Objective';

  @override
  String get wrongOperatorNoLives => 'Wrong operator! You have no lives left.';

  @override
  String get calculationErrorNoLives => 'No lives left to continue calculation';

  @override
  String get gameOverReason => 'The game has ended.';

  @override
  String get bagShuffleTitle => 'THE SHUFFLE: FOLLOW THE COLOR';

  @override
  String get memorizePosition => 'MEMORIZE THE POSITION';

  @override
  String get hereTheyGo => 'HERE THEY GO!';

  @override
  String get tapCorrectBag => 'TAP THE CORRECT BAG';

  @override
  String get lookFor => 'LOOK FOR: ';

  @override
  String get shuffling => 'SHUFFLING...';

  @override
  String get incorrectSelection => 'Incorrect selection';

  @override
  String get redColor => 'RED';

  @override
  String get greenColor => 'GREEN';

  @override
  String get blueColor => 'BLUE';

  @override
  String get systemLocked => 'SYSTEM LOCKED';

  @override
  String get targetLost => 'TARGET LOST';

  @override
  String get abandonReason => 'Abandonment.';

  @override
  String get powerActivatedLabel => 'POWER ACTIVATED!';

  @override
  String appliedToLabel(String name) {
    return 'Applied to: $name';
  }

  @override
  String get liveLabel => 'LIVE';

  @override
  String get gameOverTitle => 'GAME OVER';

  @override
  String outOfGlobalLivesWithReason(String reason) {
    return '$reason\nYou\'ve run out of global lives.';
  }

  @override
  String failedWithReason(String reason) {
    return '$reason\nYou have lost 1 life.';
  }

  @override
  String correctAnswers(int count, int total) {
    return 'Correct: $count / $total';
  }

  @override
  String get enterStore => 'Enter Store';

  @override
  String get scanToEnterHint => 'Scan to enter the event';

  @override
  String get devBypassQr => 'DEV: Enter without QR';

  @override
  String get scanQrButton => 'SCAN QR';

  @override
  String get incorrectQrCodeTitle => 'INCORRECT CODE';

  @override
  String get incorrectQrDetail =>
      'The scanned QR code does not belong to this store. Try again.';

  @override
  String get understoodButton => 'UNDERSTOOD';

  @override
  String get onlineStoreTitle => 'Online Store';

  @override
  String get alliedStoresTitle => 'Allied Stores';

  @override
  String get storeDirectoryTitle => 'Store Directory';

  @override
  String get searchSabotagesHint =>
      'Look for sabotages and lives in the allied stores.';

  @override
  String get loadingStores => 'Loading...';

  @override
  String get noStoresAvailableTitle => 'No stores available';

  @override
  String get noStoresAvailableDetail =>
      'No stores have been registered for this event yet.';

  @override
  String get merchandiseStoreTitle => 'STORE';

  @override
  String get merchandiseCategories => 'CATEGORIES';

  @override
  String get merchandiseAllCategory => 'All';

  @override
  String get premiumStoreTitle => 'PREMIUM STORE';

  @override
  String get redeemCloversHint => 'Redeem your Clovers';

  @override
  String get noProductsInCategory => 'There are no products in this category.';

  @override
  String get outOfStock => 'OUT OF STOCK';

  @override
  String get availableLabelStatus => 'AVAILABLE';

  @override
  String missingCloversCount(int count) {
    return 'MISSING $count';
  }

  @override
  String get redeemButton => 'REDEEM';

  @override
  String get lockedButton => 'LOCKED';

  @override
  String get confirmRedemptionTitle => 'Confirm Redemption';

  @override
  String confirmRedemptionDetail(String item) {
    return 'Do you want to redeem \'$item\'?';
  }

  @override
  String get costLabel => 'Cost:';

  @override
  String get yesRedeemButton => 'YES, REDEEM';

  @override
  String get redemptionSentMessage =>
      '⏳ Request sent. An administrator will review your redemption soon.';

  @override
  String get tf_q1 => 'The Sun is a star.';

  @override
  String get tf_q2 => 'The Great Wall of China is visible from the Moon.';

  @override
  String get tf_q2_c => 'It\'s a myth; it cannot be seen with the naked eye.';

  @override
  String get tf_q3 => 'Water boils at 90°C at sea level.';

  @override
  String get tf_q3_c => 'It boils at 100°C.';

  @override
  String get tf_q4 => 'Dolphins are mammals.';

  @override
  String get tf_q5 => 'The adult human body has 206 bones.';

  @override
  String get tf_q6 => 'Sound travels faster than light.';

  @override
  String get tf_q6_c => 'Light is 1 million times faster.';

  @override
  String get tf_q7 => 'Penguins can fly.';

  @override
  String get tf_q7_c => 'They are swimming birds, not flying ones.';

  @override
  String get tf_q8 => 'The chemical symbol for gold is Au.';

  @override
  String get tf_q9 => 'Jupiter is the largest planet in the Solar System.';

  @override
  String get tf_q10 => 'Clouds are made of cotton.';

  @override
  String get tf_q10_c => 'They are made of water vapor and droplets.';

  @override
  String get tf_q11 => 'Diamond is the hardest natural material.';

  @override
  String get tf_q12 => 'The blue whale is the largest animal in the world.';

  @override
  String get tf_q13 => 'Cats always land on their feet.';

  @override
  String get tf_q13_c => 'They have great balance, but not always.';

  @override
  String get tf_q14 => 'The atmosphere has more oxygen than nitrogen.';

  @override
  String get tf_q14_c => 'It has 78% nitrogen.';

  @override
  String get tf_q15 => 'Venus is the hottest planet in the Solar System.';

  @override
  String get selectPaymentMethod => 'Select Payment Method';

  @override
  String get creditDebitCard => 'Credit / Debit Card';

  @override
  String get internationalTransfer => 'International transfer';

  @override
  String get cardDescription => 'Visa, Mastercard, Amex — USD payment';

  @override
  String get noPaymentMethods => 'No payment methods available right now';

  @override
  String get soldOut => 'SOLD OUT';

  @override
  String get buyButton => 'BUY';

  @override
  String get adminControlPanelAccess => 'Control panel access';

  @override
  String get adminEmailLabel => 'Administrative Email';

  @override
  String get adminPleaseEnterEmail => 'Please enter your email';

  @override
  String get adminEnterPanelButton => 'ENTER THE PANEL';

  @override
  String get adminEnterAsPlayer => 'Enter as Player';

  @override
  String get closeLabel => 'Close';

  @override
  String get reloadLabel => 'Reload';

  @override
  String get retryLabel => 'Reintentar';

  @override
  String get editLabel => 'Editar';

  @override
  String get adminByLabel => 'Made by';

  @override
  String get adminSystemLabel => 'System';

  @override
  String get adminTableLabel => 'Board';

  @override
  String get adminPriceLabel => 'Price (USD)';

  @override
  String get adminCloversQuantityLabel => 'Number of Clovers';

  @override
  String get adminActivePlan => 'Active Plan';

  @override
  String get adminVisibleToUsers => 'Visible to users';

  @override
  String get adminHiddenFromUsers => 'Hidden from users';

  @override
  String get adminInvalidPrice => 'Invalid price';

  @override
  String get adminInvalidQuantity => 'Invalid quantity';

  @override
  String get adminPlansManagementTitle => 'Clover Plan Management';

  @override
  String get adminCloverPlansTitle => 'Available Plans';

  @override
  String get adminInactiveStatus => 'IDLE';

  @override
  String get adminSavePinFirst =>
      'You must save the PIN before starting the event';

  @override
  String get adminAccessQrTitle => 'Access QR';

  @override
  String get adminAccessQrHint => 'Scan to enter';

  @override
  String get adminManageCompetitionsTitle => 'Manage Competencies';

  @override
  String get adminStatusInProgress => 'In Progress';

  @override
  String get adminStatusUpcoming => 'Next';

  @override
  String get adminStatusFinished => 'Finished';

  @override
  String get adminFilterEventType => 'Event Type';

  @override
  String get adminFilterAll => 'All types';

  @override
  String get adminFilterOnline => 'On-line';

  @override
  String get adminFilterOnSite => 'In person';

  @override
  String get adminSearchHint => 'Search by title...';

  @override
  String get adminNoCompetitionsFound => 'No skills found';

  @override
  String get adminNoLocation => 'Location not specified';

  @override
  String get adminViewDetailsAndRequests => 'SEE DETAILS AND REQUESTS';

  @override
  String get adminLogoutConfirmTitle => 'Sign Out';

  @override
  String get adminLogoutConfirmDesc =>
      'Are you sure you want to exit the administration panel?';

  @override
  String get adminRoleAdmin => 'ADMINISTRATOR';

  @override
  String get adminRoleStaff => 'STAFF';

  @override
  String get adminPlayerModeTooltip => 'Go to Player Mode';

  @override
  String get adminLogoutTooltip => 'Sign Out';

  @override
  String get adminStatActiveUsers => 'Active Users';

  @override
  String get adminStatCreatedEvents => 'Created Events';

  @override
  String get adminStatTreasury => 'Treasury';

  @override
  String get adminStatTreasuryDesc => 'Funds accumulated on the platform.';

  @override
  String get adminStatGrossIncome => 'Gross Income';

  @override
  String get adminStatGrossIncomeDesc => 'Total collected by the platform.';

  @override
  String get adminStatPendingRequests => 'Pending Requests';

  @override
  String get adminMinigameMemoryTitle => 'Memory Sequence';

  @override
  String get adminMinigameMemorySubtitle => 'Pattern Repeat Challenge';

  @override
  String get adminMinigameCocktailTitle => 'Cocktail Mixer';

  @override
  String get adminMinigameCocktailSubtitle => 'Color mixing game';

  @override
  String get adminMinigamesTitle => 'Minigame Management';

  @override
  String get adminMinigamesSubtitle =>
      'Configure the parameters of the games included in the competitions.';

  @override
  String get adminCreateEventTitle => 'Create Event';

  @override
  String get adminCreateEventSubtitle =>
      'Set up the details of your new competition.';

  @override
  String get adminEventModality => 'Event Modality';

  @override
  String get adminEventOnSite => 'In person';

  @override
  String get adminEventOnline => 'On-line';

  @override
  String get adminBasicInfo => 'Basic Information';

  @override
  String get adminEventTitleLabel => 'Event Title';

  @override
  String get adminEventTitleHint => 'Ex. Great Race Asthoria';

  @override
  String get adminDescriptionLabel => 'Description';

  @override
  String get adminDescriptionHint => 'Explain what the event is about...';

  @override
  String get adminSponsorsLabel => 'Sponsors';

  @override
  String get adminSponsorsSubtitleEnabled => 'Enabled sponsors';

  @override
  String get adminSponsorsSubtitleDisabled => 'No sponsors';

  @override
  String get adminSelectiveSponsorsLabel => 'Manual Sponsor Selection';

  @override
  String get adminSelectiveSponsorsSubtitleEnabled =>
      'Manually selected sponsors';

  @override
  String get adminSelectiveSponsorsSubtitleDisabled =>
      'All active sponsors will be used';

  @override
  String get adminNoActiveSponsors => 'There are no active sponsors';

  @override
  String get adminDateTimeLabel => 'Start Date and Time';

  @override
  String get adminImageSelected => 'Selected image';

  @override
  String get adminSelectCoverImage => 'Select cover image';

  @override
  String get adminGameConfig => 'Game Settings';

  @override
  String get adminMaxParticipants => 'Maximum Participants';

  @override
  String get adminRequiredField => 'Required field';

  @override
  String get adminInvalidVal => 'Invalid value';

  @override
  String get adminBetPrice => 'Bet Price';

  @override
  String get adminEntryFee => 'Entry Price';

  @override
  String get adminFreeEntry => 'Leave empty for FREE';

  @override
  String get adminCreateEventSuccess => 'Event created successfully';

  @override
  String get adminClueType => 'Clue Type';

  @override
  String get adminMinigameType => 'Minigame Type';

  @override
  String get adminEventTitle => 'Event Title';

  @override
  String get adminSummaryTab => 'Summary';

  @override
  String get adminSettingsTab => 'Settings';

  @override
  String get adminLocationsTab => 'Locations';

  @override
  String get adminBasicInfoTab => 'Basic Info';

  @override
  String get adminWinnersCount => 'Number of Winners';

  @override
  String adminPlanUpdated(String name) {
    return 'Updated $name plan';
  }

  @override
  String adminEditCloverPlan(String name) {
    return 'Edit Plan: $name';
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
    return 'Minimum: $n';
  }

  @override
  String adminMaxVal(int n) {
    return 'Maximum: $n';
  }

  @override
  String adminCreateEventError(String msg) {
    return 'Error creating event: $msg';
  }

  @override
  String adminClueStep(String type, int current, int total) {
    return '$type $current of $total';
  }

  @override
  String adminPrizeLabel(int number) {
    return 'Award #$number';
  }

  @override
  String get adminPrizesConfig => 'Prize Settings';

  @override
  String get adminAccessPin => 'Access PIN';

  @override
  String get adminGenerateQR => 'Generate QR';

  @override
  String get adminInitialClue => 'Initial Track';

  @override
  String get adminMinigameGenerator => 'Minigame Generator';

  @override
  String get adminClueGenerator => 'Track Generator';

  @override
  String get adminGenerate => 'TRIGGER';

  @override
  String get adminChallengeType => 'Challenge Type';

  @override
  String get adminClueTitle => 'Track Title';

  @override
  String get adminHangmanClue => 'Hangman\'s Clue';

  @override
  String get adminClueInstruction => 'Track Instruction';

  @override
  String get adminXpReward => 'XP Reward';

  @override
  String get adminGeolocation => 'Geolocation';

  @override
  String get adminLocationHintLabel => 'Location Reference';

  @override
  String get adminLatitude => 'Latitude';

  @override
  String get adminLongitude => 'Length';

  @override
  String get adminUseEventLocation => 'Use Event Location';

  @override
  String get adminMyLocation => 'My Location';

  @override
  String get adminAlliedStores => 'Allied Stores';

  @override
  String get adminNoStoresAdded => 'No stores added';

  @override
  String get adminViewStoreQR => 'See Store QR';

  @override
  String get adminAddStore => 'Add Store';

  @override
  String get adminPlayerStorePrices => 'Player Store Prices';

  @override
  String get adminPlayerStoreSubtitle => 'Set the costs of powers for players';

  @override
  String get adminSpectatorPrices => 'Spectator Prices';

  @override
  String get adminSpectatorPricesSubtitle => 'Set costs for viewers';

  @override
  String get adminPublishButton => 'POST COMPETITION';

  @override
  String get adminSystemTitle => 'MANAGEMENT SYSTEM';

  @override
  String get adminSystemSubtitle => 'Control panel and global management';

  @override
  String get adminWelcomeTitle => 'Welcome to the Control Panel';

  @override
  String get adminWelcomeSubtitle =>
      'Manage events, users and the platform\'s economy';

  @override
  String get adminDashboard => 'Dashboard';

  @override
  String get adminCompetitions => 'Competencies';

  @override
  String get adminOnlineMode => 'Online Mode';

  @override
  String get adminUsers => 'Users';

  @override
  String get adminCloverPlans => 'Clubs Plans';

  @override
  String get adminWithdrawalPlans => 'Withdrawals';

  @override
  String get adminGameRequests => 'Requests';

  @override
  String get adminOutflow => 'Expenses';

  @override
  String get adminStripeOrders => 'Stripe Orders';

  @override
  String get adminMerchandise => 'Commodity';

  @override
  String get adminMetrics => 'Metrics';

  @override
  String get adminMinigames => 'Minigames';

  @override
  String get adminSponsors => 'Sponsors';

  @override
  String get adminAuditLogs => 'Audit';

  @override
  String get adminSettings => 'Settings';

  @override
  String adminWinnerRecommendation(int rec, int max) {
    return 'Recommended: $rec winners for $max participants';
  }

  @override
  String adminPinGenerated(String pin) {
    return 'Generated PIN: $pin';
  }

  @override
  String adminMinClueWarning(String type) {
    return 'At least one $type is required';
  }

  @override
  String adminProductsCount(int count) {
    return '$count products';
  }

  @override
  String adminDefaultPrice(int price) {
    return 'Base price: $price ☘️';
  }

  @override
  String adminUnsupportedFormat(String ext) {
    return 'Unsupported format: $ext';
  }

  @override
  String adminClueLabel(int index) {
    return 'Track $index';
  }

  @override
  String get adminStoreQrTitle => 'Store QR';

  @override
  String adminPdfGenerationError(String e) {
    return 'PDF generation error: $e';
  }

  @override
  String get adminEditBlockedNotPending =>
      'You cannot edit an event that is no longer pending';

  @override
  String get adminCompetitionUpdated => 'Updated competition';

  @override
  String get adminAcceptAllRequestsConfirm => 'Approve all?';

  @override
  String get adminAcceptAllRequestsDesc =>
      'All pending registration requests will be approved.';

  @override
  String get adminAcceptAllButton => 'Approve All';

  @override
  String adminRequestsApprovedCount(int successCount, String failedPart) {
    return '$successCount requests approved.$failedPart';
  }

  @override
  String adminRequestsFailedPart(int count) {
    return ' $count failed.';
  }

  @override
  String adminAccumulatedPot(int pot) {
    return 'Accumulated pot: $pot';
  }

  @override
  String get adminPrizeDistributionDesc =>
      'Distribute the accumulated jackpot among the winners.';

  @override
  String get adminActionIrreversibleWarning => 'This action is irreversible.';

  @override
  String get adminDistributePrizesButton => 'Distribute Prizes';

  @override
  String get adminPrizesDeliveredTitle => 'Prizes awarded';

  @override
  String adminTotalPotLabel(String amount) {
    return 'Total Jackpot: $amount';
  }

  @override
  String get adminFlowAnalysis => 'Flow Analysis';

  @override
  String get adminStartEventButton => 'Start Event';

  @override
  String get adminStartEventNowConfirm => 'Start now?';

  @override
  String get adminStartEventDesc =>
      'The event will begin immediately for all participants.';

  @override
  String get adminStartEventSuccess => 'Event started successfully';

  @override
  String get adminResetCompetitionTitle => 'Restart Competition';

  @override
  String get adminTabDetails => 'Details';

  @override
  String get adminTabParticipants => 'Participants';

  @override
  String get adminTabClues => 'Tracks';

  @override
  String get adminTabStores => 'Stores';

  @override
  String get adminTabFinancials => 'Finance';

  @override
  String get adminResetCompetitionDesc =>
      'All progress will be erased and returned to pending status.';

  @override
  String get adminResetSuccess => 'Competition restarted';

  @override
  String get adminResetNowButton => 'Reboot Now';

  @override
  String adminPricesUpdated(String type) {
    return 'Prices updated: $type';
  }

  @override
  String get adminGlobalPrices => 'Global Prices';

  @override
  String get adminStoreCreated => 'Store created';

  @override
  String get adminStoreUpdated => 'Updated store';

  @override
  String get adminConfirmDeleteStoreTitle => 'Delete Store';

  @override
  String adminConfirmDeleteStoreDesc(String name) {
    return 'Are you sure you want to delete store $name?';
  }

  @override
  String get adminStoreDeleted => 'Store removed';

  @override
  String get adminDeleteEventConfirmTitle => 'Delete Event';

  @override
  String adminDeleteEventConfirmDesc(String name) {
    return 'Are you sure you want to remove the $name event?';
  }

  @override
  String get adminDeleteEventSuccess => 'Deleted event';

  @override
  String adminDeleteEventError(String error) {
    return 'Error deleting event: $error';
  }

  @override
  String get adminTimeFilterToday => 'Today';

  @override
  String get adminTimeFilterWeek => 'Week';

  @override
  String get adminOnlineEventHistory => 'Online Event History';

  @override
  String adminEventsAtHour(int real, int avg) {
    return 'Real: $real | Avg: $avg';
  }

  @override
  String get adminClearFilter => 'Clean Filter';

  @override
  String get adminHourlyDistributionReal => 'Real Distribution';

  @override
  String get adminHourlyDistributionAvg => 'Daily Average';

  @override
  String get adminHourlyChartTapTooltip => 'Events';

  @override
  String get adminHourlyChartAvgTooltip => 'Average';

  @override
  String get adminParticipantsLabel => 'Participants';

  @override
  String get averageLabel => 'Promedio';

  @override
  String get adminEventMetricsTitle => 'Event Metrics';

  @override
  String get adminTotalEvents => 'Total Events';

  @override
  String get adminPeakHourVzla => 'Peak Hour (Vzla)';

  @override
  String get adminTimeFilterAll => 'All';

  @override
  String get adminNoEventsForFilter => 'There are no events for this filter';

  @override
  String get adminExchangeRateTitle => 'Exchange Rate';

  @override
  String get adminGatewayFeeTitle => 'Catwalk Commission';

  @override
  String get adminRechargeButtonTitle => 'Balance Top-Ups';

  @override
  String get adminMerchandiseStoreTitle => 'Merchandise Store';

  @override
  String get adminPaymentMethodsTitle => 'Payment Methods';

  @override
  String get adminPagoMovilTitle => 'Mobile Payment Data';

  @override
  String get adminVersionControlTitle => 'Version Control';

  @override
  String get adminPowerBasePricesTitle => 'Power Base Prices';

  @override
  String get adminMinigameTimingTitle => 'Minigame Times';

  @override
  String get adminPrivateMinigamesTitle => 'Private Competition Minigames';

  @override
  String get adminPaymentMethodsUpdated => 'Updated payment methods';

  @override
  String get adminPaymentMethodsUpdateError => 'Error updating payment methods';

  @override
  String get adminInvalidFormat => 'Invalid format';

  @override
  String get adminVersionConfigUpdated => 'Updated version settings';

  @override
  String get adminVersionConfigUpdateError => 'Error updating version settings';

  @override
  String get adminRechargeEnabled => 'Recharges enabled';

  @override
  String get adminRechargeDisabled => 'Recharges disabled';

  @override
  String get adminRechargeUpdateError => 'Error updating refills';

  @override
  String get adminStoreEnabled => 'Store enabled';

  @override
  String get adminStoreDisabled => 'Store disabled';

  @override
  String get adminStoreUpdateError => 'Error updating store';

  @override
  String get adminMinigameTimeInvalid => 'Invalid minigame times';

  @override
  String get adminConfigSavedSuccess => 'Saved Settings';

  @override
  String get adminConfigSavedError => 'Error saving configuration';

  @override
  String get adminGlobalConfigTitle => 'Global Settings';

  @override
  String get adminGlobalConfigSubtitle =>
      'System settings and general parameters';

  @override
  String get adminExpandAll => 'Expand all';

  @override
  String get adminCollapseAll => 'Collapse all';

  @override
  String get adminSearchSectionHint => 'Search section...';

  @override
  String get adminSaveConfig => 'Save Settings';

  @override
  String get adminExchangeRateDesc =>
      'Official exchange rate for Bs/USD conversions.';

  @override
  String get adminEnterValidValue => 'Please enter a valid value';

  @override
  String get adminGatewayFeeDesc =>
      'Commission percentage charged by the payment gateway.';

  @override
  String get adminGatewayFeeWarning =>
      'This value directly affects the final cost for the user.';

  @override
  String get adminRechargeAvailable => 'Refills Available';

  @override
  String get adminRechargeMaintenance => 'Maintenance Recharges';

  @override
  String get adminStoreVisible => 'Visible Store';

  @override
  String get adminStoreHidden => 'Hidden Store';

  @override
  String get adminStoreVisibilityControl =>
      'Controls whether users see the store tab.';

  @override
  String get adminEnableDisableMethods => 'Enable/Disable Methods';

  @override
  String get adminPurchaseFlow => 'Purchase Flow (Income)';

  @override
  String get adminWithdrawalFlow => 'Withdrawal Flow (Egress)';

  @override
  String get adminPagoMovilDataDesc => 'Data for users to make mobile payment.';

  @override
  String get adminBankCodeLabel => 'Bank Code';

  @override
  String get adminIdCardLabel => 'ID/RIF';

  @override
  String get adminPhoneLabel => 'Phone';

  @override
  String get adminVersionInfoDesc =>
      'Control of the minimum version required to play.';

  @override
  String get adminPublishedVersion => 'Published Version';

  @override
  String get adminPublishedVersionDesc => 'Latest version available in stores.';

  @override
  String get adminMinVersionRequired => 'Minimum Version';

  @override
  String get adminMinVersionDesc => 'Users below this version will be blocked.';

  @override
  String get adminApkUrlLabel => 'APK Download URL';

  @override
  String get adminOfficialStoreUrls => 'Official Store URLs';

  @override
  String get adminStoreUrlsDesc => 'Direct links to Play Store and App Store.';

  @override
  String get adminPlayStoreUrl => 'Play Store URL';

  @override
  String get adminAppStoreUrl => 'App Store URL';

  @override
  String get adminMaintenanceMode => 'Maintenance Mode';

  @override
  String get adminMaintenanceModeActive => 'Asset';

  @override
  String get adminMaintenanceModeInactive => 'Idle';

  @override
  String get adminSaveVersion => 'Save Version';

  @override
  String get adminPowerPricesDesc => 'Base cost in credits for each power.';

  @override
  String get adminSecondsHint => 'seconds';

  @override
  String get adminMinigameTimingDesc =>
      'Minimum waiting time to complete minigames by difficulty.';

  @override
  String get adminEnableMinTimings => 'Enable Time Validation';

  @override
  String get adminValidationActive => 'Activated';

  @override
  String get adminValidationInactive => 'Disabled';

  @override
  String get adminEasy => 'Easy';

  @override
  String get adminMedium => 'Half';

  @override
  String get adminHard => 'Difficult';

  @override
  String get adminApproveRegistrationTitle => 'Approve Registration';

  @override
  String get adminRejectRegistrationTitle => 'Reject Registration';

  @override
  String adminApproveRegistrationConfirm(String user) {
    return 'Do you want to approve the registration of $user?';
  }

  @override
  String adminRejectRegistrationConfirm(String user) {
    return 'Do you want to reject registration of $user?';
  }

  @override
  String get adminFilterChipPending => 'Earrings';

  @override
  String get adminFilterChipApproved => 'Approved';

  @override
  String get adminFilterChipPaid => 'Paid';

  @override
  String get adminFilterChipRejected => 'Rejected';

  @override
  String get adminFilterChipAll => 'All';

  @override
  String get adminNoRequestsWithFilter =>
      'There are no requests with this filter';

  @override
  String get adminSwipeDownToUpdate => 'Scroll down to refresh';

  @override
  String get noEmailLabel => 'No email';

  @override
  String get adminUnknownEvent => 'Unknown Event';

  @override
  String adminStockLabelCount(int count) {
    return 'Stock: $count';
  }

  @override
  String get adminUnknownUser => 'Unknown User';

  @override
  String get adminStatusPendingLower => 'earring';

  @override
  String get adminStatusApprovedLower => 'approved';

  @override
  String get adminStatusShippedLower => 'sent';

  @override
  String get adminStatusDeliveredLower => 'delivered';

  @override
  String get adminStatusRejectedLower => 'refused';

  @override
  String get adminStatusCancelledLower => 'canceled';

  @override
  String get adminConfigSaved => 'Saved Settings';

  @override
  String get adminErrorSaving => 'Error saving';

  @override
  String adminEventGenerated(String id) {
    return 'Event generated with ID: $id';
  }

  @override
  String get adminGenerationFailed => 'Generation failure';

  @override
  String get adminNetworkError => 'Network error';

  @override
  String get adminOnlineAutomationTitle => 'Online Automation';

  @override
  String get adminOnlineAutomationSubtitle => 'Scheduling automatic events';

  @override
  String get adminGenerateNow => 'Generate Now';

  @override
  String get adminAutomationActive => 'Active Automation';

  @override
  String get adminAutomationDisabled => 'Automation Disabled';

  @override
  String get adminAutomationDesc =>
      'If active, the system will generate events automatically.';

  @override
  String get adminCreationModeTitle => 'Creation Mode';

  @override
  String get adminCreationModeDesc => 'How new events should be created.';

  @override
  String get adminAutomaticLabel => 'Automatic';

  @override
  String get adminScheduledLabel => 'Programmed';

  @override
  String get adminScheduledHoursLabel => 'Scheduled Hours';

  @override
  String get adminNoSchedulesConfigured => 'There are no set schedules';

  @override
  String get adminSelectVenezuelaTime => 'Select time (Vzla)';

  @override
  String adminNextEventLabel(String time) {
    return 'Next event: $time';
  }

  @override
  String get adminGenerationParamsTitle => 'Generation Parameters';

  @override
  String get adminIntervalMinutesLabel => 'Interval (min)';

  @override
  String get adminMinCupPlayersLabel => 'Min Players';

  @override
  String get adminMaxCupPlayersLabel => 'Max Players';

  @override
  String get adminMinMinigamesLabel => 'Min Minigames';

  @override
  String get adminMaxMinigamesLabel => 'Max Minigames';

  @override
  String get adminMinEntryFeeLabel => 'Min Entry';

  @override
  String get adminMaxEntryFeeLabel => 'Max Entry';

  @override
  String get adminRandomFeeHint => 'Random cost between min and max';

  @override
  String get adminRoomStartTitle => 'Home of Room';

  @override
  String get adminWaitBeforeStartLabel => 'Wait (sec)';

  @override
  String get adminMinPlayersToStartLabel => 'Min to Start';

  @override
  String get adminMerchRedemptionsTab => 'Merchandise Exchanges';

  @override
  String get adminImageTooLarge => 'Image too large (max 2MB)';

  @override
  String adminImageSelectError(Object error) {
    return 'Error selecting image: $error';
  }

  @override
  String adminSaveSponsorError(Object error) {
    return 'Error saving sponsor: $error';
  }

  @override
  String get adminNewSponsorTitle => 'New Sponsor';

  @override
  String get adminEditSponsorTitle => 'Edit Sponsor';

  @override
  String get adminBrandNameHint => 'Enter brand name';

  @override
  String planLabel(Object plan) {
    return 'Plan: $plan';
  }

  @override
  String get adminBrandLogoLabel => 'Brand Logo';

  @override
  String get adminBrandLogoDesc => 'Logo displayed in menus';

  @override
  String get adminAdBannerLabel => 'Ad Banner';

  @override
  String get adminAdBannerDesc => 'Banner displayed in game';

  @override
  String get adminCriticalRequirement => 'CRITICAL REQUIREMENT';

  @override
  String get adminMinigamePngRequirement =>
      'Minigame assets MUST be transparent PNGs';

  @override
  String get adminMinigameAssetLabel => 'Minigame Asset';

  @override
  String get adminMinigameAssetDesc => 'Asset used in minigames';

  @override
  String get adminTapToUpload => 'Tap to upload';

  @override
  String get adminBannerPreviewTitle => 'Banner Preview';

  @override
  String get adminUploadBannerToPreview => 'Upload a banner to see the preview';

  @override
  String get adminErrorLoadingSponsors => 'Error loading sponsors';

  @override
  String adminDeleteSponsorConfirm(String name) {
    return 'Do you want to remove $name?';
  }

  @override
  String get adminErrorDeletingSponsor => 'Error removing sponsor';

  @override
  String get adminVerifyAndCredit => 'Verify and Credit';

  @override
  String get adminVerifyAndCreditDesc =>
      'Verify payment in Stripe and credit clovers';

  @override
  String get adminVerifyStripeWarning =>
      'Warning: Verify carefully in Stripe dashboard';

  @override
  String get adminVerifyingStripe => 'Verifying with Stripe...';

  @override
  String get adminStripeSuccess => 'Stripe payment verified';

  @override
  String get adminStripeFailed => 'Stripe verification failed';

  @override
  String adminStripeStatus(Object status) {
    return 'Stripe status: $status';
  }

  @override
  String adminCopied(Object label) {
    return 'Copied: $label';
  }

  @override
  String get adminLongPressCopy => 'Long press to copy';

  @override
  String get adminCloseLabel => 'Close';

  @override
  String get adminStatusSuccessful => 'Successful';

  @override
  String get adminStatusPending => 'Pending';

  @override
  String get adminStatusExpired => 'Expired';

  @override
  String get adminStatusError => 'Error';

  @override
  String get adminStatusCancelled => 'Cancelled';

  @override
  String get unknownLabel => 'Unknown';

  @override
  String get adminTotalLabel => 'Total';

  @override
  String get adminSuccessfulLabel => 'Successful';

  @override
  String get adminPendingLabel => 'Pending';

  @override
  String get adminExpiredLabel => 'Expired';

  @override
  String get adminErrorsLabel => 'Errors';

  @override
  String get adminRevenueLabel => 'Revenue';

  @override
  String get adminStateLabel => 'State';

  @override
  String get adminVerifyBeforeComplete => 'Verify payment before completing';

  @override
  String get adminCreditManually => 'Credit Manually';

  @override
  String get adminViewStripeInvoice => 'View Stripe Invoice';

  @override
  String get adminStatusAll => 'All';

  @override
  String get adminStripeOrdersTitle => 'Stripe Orders';

  @override
  String get adminUserManagementTitle => 'User Management';

  @override
  String get adminSearchUserHint => 'Search by name or email...';

  @override
  String get adminFilterStatusAll => 'All states';

  @override
  String get adminFilterStatusActive => 'Assets';

  @override
  String get adminFilterStatusBanned => 'Banned';

  @override
  String get adminNoUsersFound => 'No users found';

  @override
  String get adminUserNoName => 'Unnamed';

  @override
  String get adminUserStatusBanned => 'Banned';

  @override
  String get adminUserStatusActive => 'Asset';

  @override
  String get adminTooltipUnban => 'Unban';

  @override
  String get adminTooltipBan => 'Ban';

  @override
  String get adminTooltipChangeRole => 'Change Role';

  @override
  String get adminRoleUser => 'User';

  @override
  String get adminRoleStaffShort => 'Staff';

  @override
  String get adminRoleAdminShort => 'Admin';

  @override
  String get adminTooltipDeleteUser => 'Delete User';

  @override
  String get adminDeleteUserTitle => 'Delete User';

  @override
  String adminDeleteUserConfirm(String name) {
    return 'Are you sure to remove $name?';
  }

  @override
  String get adminDeleteUserSuccess => 'Deleted user';

  @override
  String get adminCreateEvent => 'Create Event';

  @override
  String get adminAddClue => 'Add Track';

  @override
  String get adminNoCluesFound => 'No tracks configured';

  @override
  String get adminEditClue => 'Edit Track';

  @override
  String get adminClueDeleted => 'Deleted track';

  @override
  String get adminClueUpdated => 'Updated track';

  @override
  String get adminClueCreated => 'Track created';

  @override
  String get adminAddSegment => 'Add Segment';

  @override
  String get adminEditSegment => 'Edit Segment';

  @override
  String get adminSegmentDeleted => 'Deleted segment';

  @override
  String get adminSegmentUpdated => 'Updated segment';

  @override
  String get adminSegmentCreated => 'Created segment';

  @override
  String get adminMixerPerfect => 'Perfect! You\'ve mastered the mix.';

  @override
  String get adminNeonMixologyTitle => 'Setup: Neon Mixology';

  @override
  String get adminMinigameSettings => 'Minigame Settings';

  @override
  String adminTimeLimitLabel(int seconds) {
    return 'Time limit: ${seconds}s';
  }

  @override
  String get adminTestMixerButton => 'Try Mixer';

  @override
  String get adminMixerDescription =>
      'In this minigame, players must mix basic colors to match the target cocktail.';

  @override
  String get adminSequenceConfigTitle => 'Settings: Sequence';

  @override
  String adminSequenceLengthLabel(int length) {
    return 'Sequence length: $length';
  }

  @override
  String get adminTestMiniguardButton => 'Try Miniguard';

  @override
  String get adminMinigameSuccess => 'Minigame completed!';

  @override
  String get adminBanUserTitle => 'Ban User';

  @override
  String adminBanUserConfirm(String action, String name) {
    return 'Are you sure you want to $action $name?';
  }

  @override
  String adminBanUserSuccess(String status) {
    return 'User $status successfully';
  }

  @override
  String get adminBanUserStatusUnbanned => 'Unbanned';

  @override
  String get adminBanUserStatusBanned => 'Banned';

  @override
  String get adminBanUserActionUnban => 'Unban';

  @override
  String get adminBanUserActionBan => 'Ban';

  @override
  String get adminChangeRoleTitle => 'Change Role';

  @override
  String adminChangeRoleConfirm(String name, String role) {
    return 'Change role of $name to $role?';
  }

  @override
  String adminChangeRoleSuccess(String role) {
    return 'Role changed to $role';
  }

  @override
  String get adminEnterValidRate => 'Enter a valid rate';

  @override
  String get adminRateUpdated => 'Rate updated';

  @override
  String get adminErrorUpdatingRate => 'Error updating rate';

  @override
  String get adminEditPlan => 'Edit Plan';

  @override
  String get adminCloversCost => 'Cost (Clovers)';

  @override
  String get adminAmountToReceive => 'Amount to receive';

  @override
  String get adminReceptionSimulation => 'Reception simulation';

  @override
  String get adminInvalidCloversCost => 'Invalid cost';

  @override
  String get adminInvalidUsdAmount => 'Invalid USD amount';

  @override
  String get adminWithdrawalPlansTitle => 'Withdrawal Plans';

  @override
  String get adminAvailablePlans => 'Available plans';

  @override
  String get adminBcvExchangeRate => 'BCV Rate';

  @override
  String get adminBcvRateDesc => 'Current exchange rate';

  @override
  String get adminOutdatedRateWarning => 'Rate may be outdated';

  @override
  String get adminNewRateLabel => 'New rate';

  @override
  String get adminUpdateRateButton => 'Update Rate';

  @override
  String get adminNewBcvRateLabel => 'New BCV Rate';

  @override
  String get adminConfirmWithdrawal => 'Confirm Withdrawal';

  @override
  String get adminRejectWithdrawal => 'Reject Withdrawal';

  @override
  String adminWithdrawalConfirmDesc(String action, String amount, String name) {
    return 'Confirm $action for $amount USD from $name';
  }

  @override
  String get adminActionConfirm => 'Confirm';

  @override
  String get adminActionReject => 'Reject';

  @override
  String get userLabel => 'User';

  @override
  String get adminConfirmLabel => 'Confirm';

  @override
  String get adminRejectLabel => 'Reject';

  @override
  String get adminPendingRequestsTab => 'Pending';

  @override
  String get adminCompletedRequestsTab => 'Completed';

  @override
  String get adminFailedRequestsTab => 'Failed';

  @override
  String get adminAllRequestsTab => 'All';

  @override
  String get adminNoRequests => 'No requests';

  @override
  String get adminMethodLabel => 'Method';

  @override
  String get adminDateLabel => 'Date';

  @override
  String get adminConfirmPayment => 'Confirm Payment';

  @override
  String get adminGameRequestApproved => 'Request approved';

  @override
  String get adminGameRequestRejected => 'Request rejected';

  @override
  String adminGameRequestApprovedDesc(String id) {
    return 'Request $id approved';
  }

  @override
  String adminGameRequestRejectedDesc(String id) {
    return 'Request $id rejected';
  }

  @override
  String get adminProcessedManuallyNote => 'Manually processed by admin';

  @override
  String get adminRejectedByAdminReason => 'Rejected by admin';

  @override
  String get adminSelectedLocation => 'Selected location';

  @override
  String get adminDefaultMaxParticipants => 'Default: 100';

  @override
  String get youHaveBeenBlinded => 'YOU HAVE BEEN BLINDED!';

  @override
  String get shieldActive => 'SHIELD ACTIVE';

  @override
  String get lifeStolenFromYou => 'STOLE A LIFE FROM YOU!';

  @override
  String get sabotageSuccessful => 'SABOTAGE SUCCESSFUL!';

  @override
  String get noLivesToSteal => 'No lives to steal!';

  @override
  String get shieldActiveSubtitle => 'The target had an active shield';

  @override
  String get reverse => 'REVERSE';

  @override
  String get returnFrom => 'RETURN FROM:';

  @override
  String get aRival => 'A RIVAL';

  @override
  String get youSufferYourPower => 'YOU SUFFER YOUR POWER!';

  @override
  String get reverseSuccessful => 'REVERSE SUCCESSFUL!';

  @override
  String returnedAttackTo(String power, String attacker) {
    return 'You returned $power to $attacker.';
  }

  @override
  String get keepPlaying => 'Keep playing!';

  @override
  String get cloversObtained => 'CLOVERS OBTAINED';

  @override
  String get invisibilityMode => 'INVISIBILITY MODE';

  @override
  String get returnActive => '🔄 Return active';

  @override
  String congratulationsWinner(String name) {
    return 'CONGRATULATIONS $name!';
  }

  @override
  String get allCloversCollected => 'Has collected ALL the clovers';

  @override
  String get rankingTitle => 'Ranking';

  @override
  String get moreCluesCompleted => 'Most clues completed';

  @override
  String get loadingRanking => 'Loading ranking...';

  @override
  String cluesCount(int count) {
    return '$count Clues';
  }

  @override
  String get errorSavingAvatar => 'Error saving avatar';

  @override
  String get validatePagoMovil => 'Validate Mobile Payment';

  @override
  String get amountLabel => 'Amount';

  @override
  String get recipientDataTitle => 'RECIPIENT DATA';

  @override
  String get bankLabel => 'Bank';

  @override
  String get cedulaLabel => 'ID / Cedula';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get copyData => 'Copy data';

  @override
  String get dataCopiedLabel => 'Copied';

  @override
  String get pagoMovilIssuer => 'ISSUING MOBILE PAYMENT';

  @override
  String get addNew => 'Add new';

  @override
  String get noPagoMovilRegistered => 'No mobile payment registered';

  @override
  String get aPlayer => 'a player';

  @override
  String get allRivals => 'all rivals';

  @override
  String get errorLoadingStore => 'Error loading store';

  @override
  String get unbanFromCompetition => 'Unban from Competition';

  @override
  String get banFromCompetition => 'Ban from Competition';

  @override
  String get unbanConfirmation =>
      'Allow this user access to this competition again?';

  @override
  String get banConfirmation =>
      'Are you sure? The user will be expelled from this competition.';

  @override
  String get userUnbannedMsg => 'User unbanned from competition';

  @override
  String get userBannedMsg => 'User banned from competition';

  @override
  String get unbanButtonLabel => 'UNBAN';

  @override
  String get banButtonLabel => 'BAN';

  @override
  String approvedAndCharged(String amount) {
    return '✅ Approved and charged: $amount ';
  }

  @override
  String get approvedFreeEvent => '✅ Approved (free event)';

  @override
  String get insufficientUserBalance => '❌ Insufficient user balance';

  @override
  String get tapToAddOne => 'Tap to add one';

  @override
  String get last4DigitsReference => 'Last 4 digits of the reference';

  @override
  String get enterLast4Digits => 'Enter the last 4 digits';

  @override
  String get mustEnter4Digits => 'You must enter 4 digits';

  @override
  String get validateWithCedula => 'Validate with ID';

  @override
  String get validatePayment => 'Validate Payment';

  @override
  String get paymentNotFound =>
      'Payment not found with those details. Verify reference and phone.';

  @override
  String get paymentFoundNotProcessed =>
      'Payment found but not yet processed. Try again in a few minutes.';

  @override
  String get paymentAlreadyProcessed =>
      'This payment was already processed previously. Use another reference.';

  @override
  String get amountLessThenRequired =>
      'The amount paid is less than required. Order not completed.';

  @override
  String get noCedulaInProfile =>
      'You don\'t have an ID registered in your profile.';

  @override
  String get selectAPagoMovil => 'Select a mobile payment';

  @override
  String get validationError => 'Error validating payment';

  @override
  String errorInPayment(String error) {
    return '❌ Payment error: $error';
  }

  @override
  String requestNotPending(String status) {
    return '⚠️ Request is no longer pending ($status)';
  }

  @override
  String get requestNotFound => '⚠️ Request not found';

  @override
  String get errorApproving => 'Error approving request';

  @override
  String adjustLabel(String label) {
    return 'Adjust $label';
  }

  @override
  String get coinsLabel => 'Coins';

  @override
  String get livesLabel => 'Lives';

  @override
  String get maxLivesNote => 'Maximum: 3 lives';

  @override
  String get affectPlayer => 'Affect Player';

  @override
  String powerAppliedTo(String power, String player) {
    return '⚡ $power applied to $player';
  }

  @override
  String get suspendedStatus => 'SUSPENDED';

  @override
  String get requestLabel => 'Request';

  @override
  String completedClues(int count) {
    return 'Completed clues: $count';
  }

  @override
  String get updateSuccessful => 'Update successful';

  @override
  String get searchAddressHint => 'Search address...';

  @override
  String get selectLocationWithinCountryError =>
      'Please select a location within the country';

  @override
  String get selectThisLocationButton => 'SELECT THIS LOCATION';

  @override
  String get liveBetsPotTitle => 'LIVE BETS POT';

  @override
  String get bettorsLabel => 'Bettors';

  @override
  String get ticketsLabel => 'Tickets';

  @override
  String get noBetsYet => 'No bets yet';

  @override
  String get betOnLabel => 'Bet on';

  @override
  String get racerLabel => 'Racer';

  @override
  String get prizeLabel => 'Prize';

  @override
  String get bettingCommissionLabel => 'Betting Commission';

  @override
  String get bettingBreakdownTitle => 'BETTING BREAKDOWN';

  @override
  String get noBetsInEvent => 'There were no bets in this event.';

  @override
  String get wonLabel => 'WON';

  @override
  String get lostLabel => 'LOST';

  @override
  String get distributionPendingDesc =>
      'Distribution is pending until race finishes';

  @override
  String get distributionInstructions => 'Instructions for distribution';

  @override
  String loadingResultsError(Object error) {
    return 'Error loading results: $error';
  }

  @override
  String get bettingPotTitle => 'BETTING POT';

  @override
  String get competitionPotTitle => 'COMPETITION POT';

  @override
  String get winnersPodiumTitle => 'WINNERS PODIUM';

  @override
  String positionLabel(Object rank) {
    return 'Position #$rank';
  }

  @override
  String get betAmountLabelShort => 'Bet';

  @override
  String get noParticipantsOrRequests => 'No participants or requests found.';

  @override
  String get searchByNameOrEmailHint => 'Search by name or email...';

  @override
  String get pendingRequestsTitle => 'Pending Requests';

  @override
  String get approveAllButton => 'APPROVE ALL';

  @override
  String get enrolledParticipantsRanking => 'Enrolled Participants (Ranking)';

  @override
  String get noEnrolledYet => 'No one enrolled yet.';

  @override
  String get noCluesConfigured => 'No clues configured for this event.';

  @override
  String get viewQR => 'View QR';

  @override
  String clueTypeLabel(Object label) {
    return 'Clue: $label';
  }

  @override
  String get viewEventQR => 'View Event QR';

  @override
  String get saveAllQRsPDF => 'Save All QRs (PDF)';

  @override
  String get prizesConfigTitle => 'Prizes Configuration';

  @override
  String get winnersCountLabel => 'Winners Count:';

  @override
  String get storeAndPricesTitle => 'Store & Prices';

  @override
  String get playerPricesLabel => 'Player Prices';

  @override
  String get spectatorPricesLabel => 'Spectator Prices';

  @override
  String get selectOnMapButton => 'Select on Map';

  @override
  String get qrStationTitle => 'QR Station (Tablets)';

  @override
  String get stationCodeLabel => 'Station Code';

  @override
  String get copyCodeButton => 'Copy code';

  @override
  String get codeCopiedMessage => 'Code copied';

  @override
  String get noStoresRegistered => 'No stores registered';

  @override
  String get onlineEventLabel => 'ONLINE EVENT';

  @override
  String get onSiteEventLabel => 'ON-SITE EVENT';

  @override
  String get automatedLabel => 'AUTOMATED';

  @override
  String get titleLabel => 'Title';

  @override
  String get sponsorsLabel => 'Sponsors';

  @override
  String get sponsorsActiveDesc => 'Active sponsors enabled in this event';

  @override
  String get noSponsorsDesc => 'No sponsors in this event';

  @override
  String get onlySpecificSponsors => 'Only specific sponsors';

  @override
  String get selectSponsorsManualDesc => 'Manually select sponsors';

  @override
  String get activateSponsorsFirstDesc => 'Activate sponsors first';

  @override
  String get noActiveSponsorsAvailable => 'No active sponsors available';

  @override
  String get pinLabel => 'PIN (6 digits)';

  @override
  String get mustBe6DigitsError => 'Must be 6 digits';

  @override
  String get entryFeeLabel => 'Entry Fee';

  @override
  String get zeroForFreeDesc => '0 for FREE';

  @override
  String get betPriceLabel => 'Bet Price';

  @override
  String get pricesOverrideDesc =>
      'These prices override the default values of the powers in this event.';

  @override
  String get victoryClueLabel => 'Victory / Final Clue';

  @override
  String get locationNameLabel => 'Location Name';

  @override
  String get storeQRLabel => 'Store QR';

  @override
  String get shareCodeWithOperatorsDesc =>
      'Share this code with the tablet operators.';

  @override
  String get generateCodeButton => 'Generate Code';

  @override
  String get regenerateCodeButton => 'Regenerate Code';

  @override
  String get saveChangesButton => 'Save Changes';

  @override
  String get eventNotEditableLabel => 'Event Not Editable';

  @override
  String get activeStatus => 'Active';

  @override
  String get completedStatus => 'Completed';

  @override
  String get blockedStatus => 'Blocked';

  @override
  String get mustBeInEventToBuy => 'You must be in an event to buy items.';

  @override
  String get notEnoughCoins => 'Not enough coins.';

  @override
  String get outOfLives => 'You\'re out of lives!';

  @override
  String get buyLivesToContinue => 'Buy lives in the shop to continue playing';

  @override
  String get buyCoinsButton => 'BUY COINS';

  @override
  String get buyLivesButton => 'BUY LIVES';

  @override
  String get exitButton => 'EXIT';

  @override
  String get accountBlockedMsg =>
      'Your account has been blocked for 5 minutes due to suspicious activity. You will not be able to participate in minigames during this time.';

  @override
  String get protectYourself => 'PROTECT YOURSELF';

  @override
  String get noDefensePowers => 'No defense powers';

  @override
  String get noAttackPowers => 'No attack powers';

  @override
  String get whoDoYouChoose => 'WHO DO YOU CHOOSE?';

  @override
  String get multiplePlayersSamePos => 'Multiple players in the same position';

  @override
  String get leaderLabel => 'LEADER';

  @override
  String get powerError => 'Error using power';

  @override
  String get eventFull => 'EVENT FULL!';

  @override
  String get eventFullSpectatorDesc =>
      'Don\'t worry, you can still experience it from spectator mode.';

  @override
  String get playerLabel => 'Player';

  @override
  String get calculatingBetOutcomeSmall => 'Calculating bet...';

  @override
  String get bettorLabel => 'Bettor';

  @override
  String get betLabel => 'Bet';

  @override
  String get earningsLabel => 'Earnings';

  @override
  String get you => 'You';

  @override
  String get visitShopToGetMore => 'Visit the shop to get more items';

  @override
  String get planTitle => 'Plan';

  @override
  String get cluesTab => 'Clues';

  @override
  String get participantsTab => 'Participants';

  @override
  String get storesTab => 'Stores';

  @override
  String get financialsTab => 'Financials';

  @override
  String get editEventLabel => 'Edit Event';

  @override
  String get prizesConfigLabel => 'Prizes Config';

  @override
  String get prizesConfigDesc => 'Configure prizes for the winners';

  @override
  String get totalPrizePoolLabel => 'Total Prize Pool';

  @override
  String get platformFeeLabel => 'Platform Fee';

  @override
  String get distributionLabel => 'Distribution';

  @override
  String get distributionDesc => 'How prizes are shared among winners';

  @override
  String get addStoreButton => 'ADD STORE';

  @override
  String get addClueButton => 'ADD CLUE';

  @override
  String get eventUpdatedSuccess => 'Event updated successfully';

  @override
  String get eventUpdateError => 'Error updating event';

  @override
  String get confirmDeleteStoreTitle => 'Delete Store?';

  @override
  String get confirmDeleteStoreMessage =>
      'Are you sure you want to delete this store?';

  @override
  String get deleteButton => 'DELETE';

  @override
  String get storeDeletedSuccess => 'Store deleted successfully';

  @override
  String get storeDeleteError => 'Error deleting store';

  @override
  String get allRequestsApprovedSuccess => 'All requests approved successfully';

  @override
  String get approveError => 'Error approving request';

  @override
  String get progressTitle => 'PROGRESS';

  @override
  String get myself => 'Myself';

  @override
  String get loadingRivalsError => 'loading rivals';

  @override
  String get debugInfo => 'Debug Info';

  @override
  String get okButton => 'OK';

  @override
  String get gatewayLabel => 'Gateway';

  @override
  String get cloversUnit => 'clovers';

  @override
  String get bsUnit => 'Bs';

  @override
  String get bankPrefix => 'Bank';

  @override
  String get emptyPaymentResponseError => 'Empty response from payment service';

  @override
  String get paymentServiceNotConfigured => 'Payment service not configured';

  @override
  String get spanish => 'Spanish';

  @override
  String get english => 'English';

  @override
  String get criticalErrorLabel => 'Critical Error';

  @override
  String get adminEntryFeeRequired =>
      'Paid events require an entry fee greater than 0 clovers';

  @override
  String get adminEntryFeeMax => 'Maximum entry fee is 1,000 clovers';

  @override
  String get adminAtLeastOneClue => 'You must add at least one minigame/clue';

  @override
  String get adminMissingFields => 'Some required fields are missing';

  @override
  String adminRegistrationFailed(String error) {
    return 'Could not register admin to perform this action: $error';
  }

  @override
  String get adminTargetPlayerNotFound =>
      'Target player not found or not enrolled in this event';

  @override
  String get safeResetTitle => 'Safe Reset';

  @override
  String get safeResetWillBeDeleted => 'WILL BE DELETED:';

  @override
  String get safeResetPlayerRegistrations => 'Player registrations';

  @override
  String get safeResetClueProgressAll => 'Clue progress for all users';

  @override
  String get safeResetPowersTxCombat => 'Powers, transactions and combat';

  @override
  String get safeResetBetsAwards => 'Bets and prize distributions';

  @override
  String get safeResetJoinRequests => 'Join requests';

  @override
  String get safeResetWillBePreserved => 'WILL BE PRESERVED:';

  @override
  String get safeResetAllClues => 'All clues and their locations';

  @override
  String get safeResetEventConfig => 'Event configuration';

  @override
  String get safeResetMallStores => 'Mall stores';

  @override
  String get safeResetTypeToConfirm => 'Type RESET to confirm:';

  @override
  String get safeResetConfirmWord => 'RESET';

  @override
  String get safeResetButton => 'RESET EVENT';

  @override
  String get safeResetTypePlaceholder => 'Type RESET...';

  @override
  String get resetCompletedTitle => 'Reset Completed';

  @override
  String resetCluesIntact(int count) {
    return '$count clues intact and verified';
  }

  @override
  String get resetCleanupDetails => 'CLEANUP DETAILS:';

  @override
  String get resetPlayersRemoved => 'Players removed';

  @override
  String get resetRequestsCleaned => 'Requests cleaned';

  @override
  String get resetClueProgress => 'Clue progress';

  @override
  String get resetPowersCleaned => 'Powers cleaned';

  @override
  String get resetTransactions => 'Transactions';

  @override
  String get resetCombatLogs => 'Combat logs';

  @override
  String get resetBets => 'Bets';

  @override
  String get resetPrizes => 'Prizes';

  @override
  String get storeGlobalPrices => 'Global Prices';

  @override
  String get storeNewStore => 'New Store';

  @override
  String get storeEditStore => 'Edit Store';

  @override
  String get storeImageLabel => 'Store Image';

  @override
  String get storeNameLabel => 'Store Name';

  @override
  String get storeEnterName => 'Please enter a name';

  @override
  String get storeDescriptionOptional => 'Description (Optional)';

  @override
  String get storeDefaultPrices => 'DEFAULT PRICES';

  @override
  String get storeAvailableProducts => 'AVAILABLE PRODUCTS';

  @override
  String get storeCostClovers => 'Cost (Clovers)';

  @override
  String get storeCostCoins => 'Cost (Coins)';

  @override
  String get storeSaveChanges => 'SAVE CHANGES';

  @override
  String storeCurrentPrice(Object current, Object base) {
    return 'Current: $current (Base: $base)';
  }

  @override
  String get locationSelectThisLocation => 'SELECT THIS LOCATION';

  @override
  String locationSelectedAddress(String address) {
    return 'Location: $address';
  }

  @override
  String get locationSelectLocation => 'SELECT LOCATION';

  @override
  String get participantLabel => 'Participant';

  @override
  String get defaultOnlineStoreName => 'Official Online Store';

  @override
  String get defaultOnlineStoreDescription =>
      'Official store for this online event. Get your powers here!';

  @override
  String get defaultOnlineClueText => 'Online Clue';

  @override
  String get validatorEnterValidValue => 'Enter a valid value (0 or more)';

  @override
  String get validatorPercentageMax => 'Percentage cannot exceed 100';

  @override
  String get pinMustBeSixDigits => '6 digits';

  @override
  String qrOf(String label) {
    return 'QR OF: $label';
  }

  @override
  String get qrClueLabel => 'Clue QR';

  @override
  String get adminWordToGuessLabel => 'Word to Guess';

  @override
  String get adminNoSpacesHelper => 'No spaces';

  @override
  String get shieldActiveTooltip => 'Active Shield: Will block the next attack';

  @override
  String emojiMoviePlaceholderOption(int number) {
    return 'Movie $number';
  }

  @override
  String get lcValidateTitleRequired => 'Give your competition a title.';

  @override
  String get lcValidateWinnersRange =>
      'The number of winners must be between 1 and 3.';

  @override
  String lcValidateWinnersVsParticipants(int winners, int participants) {
    return 'There must be at least one loser: the winners ($winners) cannot equal or exceed the maximum number of participants ($participants).';
  }

  @override
  String get lcValidateLocationRequired =>
      'Select the location for the on-site competition.';

  @override
  String get lcValidateAddOneClue => 'Add at least one clue.';

  @override
  String lcValidateWriteClueForMinigame(int index) {
    return 'Write the clue for minigame $index.';
  }

  @override
  String get lcValidateSelectMinigame =>
      'Select at least one allowed minigame.';

  @override
  String get lcValidateAtLeastOneClue => 'There must be at least 1 clue.';

  @override
  String get lcChangesSaved => 'Changes saved';

  @override
  String get lcErrorCouldNotCreate => 'The competition could not be created.';

  @override
  String lcErrorSaving(String error) {
    return 'Error saving: $error';
  }

  @override
  String lcErrorCreating(String error) {
    return 'Error creating: $error';
  }

  @override
  String get lcEditCompetitionTitle => 'EDIT COMPETITION';

  @override
  String get lcCreateCompetitionTitle => 'CREATE COMPETITION';

  @override
  String get lcTitleFieldLabel => 'Title *';

  @override
  String get lcDescriptionFieldLabel => 'Description (optional)';

  @override
  String get lcSectionCompetitionType => 'Competition type';

  @override
  String get lcSectionLocation => 'Location';

  @override
  String get lcSectionPowerStore => 'Power store';

  @override
  String get lcPowerStoreDescription =>
      'Choose how players will buy powers. Prices are the official game prices and cannot be changed.';

  @override
  String get lcStepperMaxParticipants => 'Max. participants';

  @override
  String get lcStepperWinnersCount => 'Number of winners';

  @override
  String get lcWinnersHint =>
      'There must always be at least one loser: the winners cannot equal or exceed the participants.';

  @override
  String lcStepperNumberOfClues(int max) {
    return 'Number of clues (max $max)';
  }

  @override
  String get lcSectionMinigames => 'Minigames';

  @override
  String get lcMinigamesDescription =>
      'Enable the ones allowed for your competition. Those marked with 🔒 are not available in private mode.';

  @override
  String get lcMinigamesRandomTitle => 'Random minigames';

  @override
  String get lcMinigamesRandomHint =>
      'Each clue gets a random minigame from all available ones.';

  @override
  String get lcMinigamesRandomAllNote =>
      '🎲 All available minigames will be used at random. You don\'t need to pick any.';

  @override
  String lcMinigamesSelectedCount(int selected, int total) {
    return 'Selected: $selected/$total';
  }

  @override
  String lcMinigamesCapReached(int count) {
    return 'You can only pick $count (the number of clues). Unselect one or turn on random.';
  }

  @override
  String get lcSectionClues => 'Clues';

  @override
  String get lcCluesDescription =>
      'Each clue leads to a minigame. Write the clue players will see to find it.';

  @override
  String get lcAddClueButton => 'Add clue';

  @override
  String lcMaxCluesButton(int max) {
    return 'Maximum $max clues';
  }

  @override
  String get lcClueTileLabel => 'Clue';

  @override
  String get lcRemoveClueTooltip => 'Remove clue';

  @override
  String get lcClueForPlayersLabel => 'Clue for players';

  @override
  String get lcTypeOnline => 'Online';

  @override
  String get lcTypeOnSite => 'On-site';

  @override
  String get lcStoreModeOnline => 'Online';

  @override
  String get lcStoreModeOnlineHint => 'Direct purchase in the app';

  @override
  String get lcStoreModeOnSite => 'On-site';

  @override
  String get lcStoreModeOnSiteHint => 'By scanning the store QR';

  @override
  String get lcSubmitSaving => 'Saving...';

  @override
  String get lcSubmitCreating => 'Creating...';

  @override
  String get lcSubmitSaveChanges => 'Save changes';

  @override
  String get lcSubmitCreate => 'Create competition';

  @override
  String get lcCompetitionNoLongerAvailable =>
      'This competition is no longer available.';

  @override
  String get lcCanOnlyEditPending =>
      'You can only edit a competition that has not started yet.';

  @override
  String lcCouldNotOpenEdit(String error) {
    return 'Could not open editing: $error';
  }

  @override
  String get lcThisCompetitionFallback => 'this competition';

  @override
  String get lcDeleteCompetitionTitle => 'Delete competition?';

  @override
  String lcDeleteCompetitionContent(String title) {
    return '\"$title\" will be permanently deleted, along with its participants and results. This action cannot be undone.';
  }

  @override
  String get lcCancel => 'Cancel';

  @override
  String get lcDelete => 'Delete';

  @override
  String get lcCompetitionDeleted => 'Competition deleted';

  @override
  String get lcMyCompetitionsTitle => 'MY COMPETITIONS';

  @override
  String get lcEmptyStateTitle => 'You\'re not in any competition';

  @override
  String get lcEmptyStateSubtitle =>
      'Create a private competition or join with a PIN to see it here.';

  @override
  String get lcCompetitionFallback => 'Competition';

  @override
  String get lcStatusActive => 'IN PROGRESS';

  @override
  String get lcStatusCompleted => 'FINISHED';

  @override
  String get lcStatusPending => 'WAITING';

  @override
  String lcWinnerLabel(String name) {
    return '🏆 Winner: $name';
  }

  @override
  String get lcSeeResults => '🏆 View results';

  @override
  String get lcWillBeDeletedSoon =>
      'It will be deleted soon (1 h after finishing).';

  @override
  String lcParticipantsCount(int count) {
    return '$count participants';
  }

  @override
  String get lcEditCompetitionTooltip => 'Edit competition';

  @override
  String get lcDeleteCompetitionTooltip => 'Delete competition';

  @override
  String get lcJoinErrorEmptyPin => 'Enter a PIN or scan a QR code.';

  @override
  String get lcJoinErrorNotFound =>
      'No private competition was found with that code.';

  @override
  String get lcJoinTitle => 'JOIN COMPETITION';

  @override
  String get lcJoinSubtitle =>
      'Ask the organizer for the code or scan the competition QR.';

  @override
  String get lcJoinEnterPinLabel => 'ENTER THE ACCESS PIN';

  @override
  String get lcJoinButton => 'Join';

  @override
  String get lcJoinOrDivider => 'or';

  @override
  String get lcJoinScanQr => 'Scan QR';

  @override
  String get lcHubTitle => 'LOCAL MODE';

  @override
  String get lcHubSubtitle => 'Private competitions to play with friends.';

  @override
  String get lcHubCreateTitle => 'CREATE COMPETITION';

  @override
  String get lcHubCreateDescription =>
      'Set up a private tournament: clues, allowed minigames and access code (PIN/QR).';

  @override
  String get lcHubJoinTitle => 'JOIN COMPETITION';

  @override
  String get lcHubJoinDescription =>
      'Enter the PIN or scan the QR shared by the organizer.';

  @override
  String get lcHubMineTitle => 'MY COMPETITIONS';

  @override
  String get lcHubMineDescription =>
      'Return to active competitions or see the winner of finished ones.';

  @override
  String get wltUnknownError => 'Unknown error';

  @override
  String get wltNotDefined => 'Not defined';

  @override
  String get wltToLinkedStripeAccount => 'To: Your linked Stripe account';

  @override
  String wltToStripe(String email) {
    return 'To: Stripe ($email)';
  }

  @override
  String wltToPaypal(String email) {
    return 'To: PayPal ($email)';
  }

  @override
  String wltToBank(String bankCode, String phone) {
    return 'To: $bankCode - $phone';
  }

  @override
  String get svcEventFull =>
      'The competition has already reached its maximum capacity.';

  @override
  String get svcEventCompleted => 'This competition has already ended.';

  @override
  String get svcEventNotFound => 'The competition was not found.';

  @override
  String get svcAuthRequiredJoin => 'You must sign in to join.';

  @override
  String get svcCouldNotJoin => 'Could not join the competition.';

  @override
  String svcNotEnoughParticipants(int participants, int minNeeded) {
    return 'You need more participants to start: there are $participants enrolled and you need at least $minNeeded participants. At least one loser must remain. Share the PIN so more can join.';
  }

  @override
  String get svcOnlyOwnerStart =>
      'Only the creator can start this competition.';

  @override
  String get svcAuthRequiredStart =>
      'You must sign in to start the competition.';

  @override
  String get svcNotEligibleStart =>
      'The competition cannot be started in its current state.';

  @override
  String get svcCouldNotStart => 'Could not start the competition.';

  @override
  String get svcOnlyOwnerDelete =>
      'Only the creator can delete this competition.';

  @override
  String get svcCannotDeleteEvent => 'This competition cannot be deleted.';

  @override
  String get svcAuthRequiredDelete =>
      'You must sign in to delete the competition.';

  @override
  String get svcCouldNotDelete => 'Could not delete the competition.';

  @override
  String get svcShieldBroken => 'Shield broken';

  @override
  String get svcNoPlayer => 'No player';

  @override
  String get svcEverythingAtMax => 'Everything is already at maximum!';

  @override
  String svcNotEnoughCoins(int cost, int coins) {
    return 'Not enough coins. Cost: $cost, You have: $coins';
  }

  @override
  String svcBulkPurchaseComplete(int count, int cost) {
    return 'Bulk purchase complete. Items bought: $count for $cost coins.';
  }

  @override
  String svcBulkPurchaseError(String error) {
    return 'Error during bulk purchase: $error';
  }

  @override
  String get svcARival => 'A rival';

  @override
  String get svcUnknownExecutionError => 'Unknown error after execution';

  @override
  String get svcBannedByAdmin => 'You have been banned by an administrator.';

  @override
  String get svcSessionOnAnotherDevice =>
      'Your session was started on another device.';

  @override
  String svcConnectionError(String error) {
    return 'Connection error: $error';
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
    return 'Exception: $error';
  }

  @override
  String svcErrorStatus(String status) {
    return 'Error $status';
  }

  @override
  String svcNetworkError(String error) {
    return 'Network error: $error';
  }

  @override
  String get svcSessionExpired => 'Session expired. Please sign in again.';

  @override
  String svcFailedToStartGame(String status) {
    return 'Failed to start game: $status';
  }

  @override
  String get svcUserNotAuthenticated => 'User not authenticated';

  @override
  String get svcUnknownResetError => 'Unknown error while resetting the event';

  @override
  String get svcEventNotFoundStream => 'Event not found';

  @override
  String get svcRpcReturnedFalse =>
      'The RPC function returned false (record not found or failed)';

  @override
  String get svcUnknownUser => 'Unknown User';

  @override
  String get svcDistributionCompleted => 'Distribution completed';

  @override
  String get svcUnknownError => 'Unknown error';

  @override
  String svcConnectionOrRpcError(String error) {
    return 'Connection or RPC error: $error';
  }

  @override
  String get svcPlayerNotFoundInEvent => 'Player not found in the event';

  @override
  String get svcNoAuthenticatedAdmin => 'No authenticated admin user';

  @override
  String svcPowerNotFoundInDb(String powerSlug) {
    return 'Power \"$powerSlug\" not found in the database.';
  }

  @override
  String get svcUser => 'User';

  @override
  String get svcPlayerFallback => 'Player';

  @override
  String get svcBettor => 'Bettor';

  @override
  String get svcWinner => 'Winner';

  @override
  String svcInvalidWinnersCount(int received) {
    return 'configuredWinners must be 1, 2 or 3 (received: $received).';
  }

  @override
  String svcWinnersMustBeLessThanMax(int winners, int maxParticipants) {
    return 'In private competitions the number of winners ($winners) must be less than the maximum number of participants ($maxParticipants).';
  }

  @override
  String get svcAccountNotActive =>
      'Your account is not yet active. Please verify your email address.';

  @override
  String svcCommunicationError(String message) {
    return 'Communication error: The server sent a response with invalid format. ($message)';
  }

  @override
  String get svcIncorrectEmailOrPassword =>
      'Incorrect email or password. Please check your credentials and try again.';

  @override
  String get svcIncorrectPassword =>
      'Incorrect password. Please check and try again.';

  @override
  String get svcIdAlreadyRegistered =>
      'This ID is already registered. Please try a different one.';

  @override
  String get svcPhoneAlreadyRegistered =>
      'This phone number is already registered. Please try a different one.';

  @override
  String get svcInvalidIdFormat =>
      'Invalid ID format. Use V12345678 or E12345678.';

  @override
  String get svcInvalidPhoneFormat =>
      'Invalid phone format. Use international (+584121234567) or local (04121234567) format.';

  @override
  String get svcEmailAlreadyRegistered =>
      'This email is already registered. Please sign in.';

  @override
  String get svcRegistrationCouldNotComplete =>
      'Registration could not be completed. The ID or phone number is already in use by another account.';

  @override
  String get svcNoAccountWithEmail =>
      'No account found with this email address.';

  @override
  String get svcPasswordMinLength => 'Password must be at least 6 characters.';

  @override
  String get svcConnectionErrorRetry =>
      'Connection error. Please check your internet and try again.';

  @override
  String get svcMustConfirmEmail =>
      'You must confirm your email address before signing in.';

  @override
  String get svcTooManyAttempts =>
      'Too many attempts. Please wait a few minutes before trying again.';

  @override
  String get svcNewPasswordMustDiffer =>
      'The new password must be different from the previous one.';

  @override
  String get svcAccountSuspended =>
      'Your account has been permanently suspended.';

  @override
  String gmPdfAccessPin(String pin) {
    return 'Access PIN: $pin';
  }

  @override
  String get gmPowersStore => 'Powers store';

  @override
  String get gmStoreQrHint =>
      'Place this QR at the point of sale to enter the store.';

  @override
  String gmClueNumber(String number) {
    return 'Clue $number';
  }

  @override
  String gmPdfGenerationError(String error) {
    return 'Could not generate the PDF: $error';
  }

  @override
  String get gmConfirmStartAloneBody =>
      'You are about to start the competition on your own. Nobody else has joined yet.\n\nDo you want to start anyway?';

  @override
  String gmConfirmStartWithOthersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'players',
      one: 'player',
    );
    return '$count $_temp0 will join besides you.\n\nOnce started, the game will begin for everyone. Are you sure you want to start?';
  }

  @override
  String get gmStartCompetitionQuestion => 'Start competition?';

  @override
  String get gmYesStart => 'Yes, start';

  @override
  String get gmNotEnoughParticipantsTitle => 'Not enough participants';

  @override
  String gmNotEnoughParticipantsBody(
      int participants, int winners, int needed) {
    String _temp0 = intl.Intl.pluralLogic(
      participants,
      locale: localeName,
      other: 'are $participants participants',
      one: 'is $participants participant',
    );
    String _temp1 = intl.Intl.pluralLogic(
      winners,
      locale: localeName,
      other: 'winners',
      one: 'winner',
    );
    return 'There $_temp0 and you set $winners $_temp1.\n\nThere must always be at least one loser, so you need at least $needed participants to start. Share the PIN or QR so more players can join.';
  }

  @override
  String gmCouldNotStart(String error) {
    return 'Could not start: $error';
  }

  @override
  String get gmAccessCode => 'ACCESS CODE';

  @override
  String get gmPinCopied => 'PIN copied';

  @override
  String get gmCopyPin => 'Copy PIN';

  @override
  String get gmShareCodeHint =>
      'Share this code or QR so participants can join.';

  @override
  String gmEnrolledCount(String count) {
    return 'ENROLLED ($count)';
  }

  @override
  String get gmNobodyJoinedYet =>
      'Nobody has joined yet. You can start even if you\'re alone.';

  @override
  String gmMoreCount(String count) {
    return '+$count more';
  }

  @override
  String get gmGeneratingPdf => 'Generating PDF...';

  @override
  String get gmDownloadAccessPdf => 'Download access PDF';

  @override
  String get gmDownloadCluePdf => 'Download clue QRs (PDF)';

  @override
  String gmEnrolledLabel(String count) {
    return 'ENROLLED: $count';
  }

  @override
  String get gmStayTunedHint => 'Stay tuned, the game is about to begin.';

  @override
  String get gmStarting => 'STARTING...';

  @override
  String get gmStartCompetition => 'START COMPETITION';

  @override
  String get gmDevSkipWait => 'DEV: Skip Wait';

  @override
  String get gmBuyAllDev => 'Buy All (DEV)';

  @override
  String get admMaxCluesInvalid =>
      'Invalid maximum number of clues (minimum 1)';

  @override
  String get admSelectAtLeastOneMinigame =>
      'Select at least one minigame for private competitions';

  @override
  String admErrorWithMessage(String message) {
    return 'Error: $message';
  }

  @override
  String get admExchangeRateHint => 'e.g. 56.50';

  @override
  String get admPerOneUsd => 'per 1 USD';

  @override
  String get admGatewayFeeHint => 'e.g. 3.0';

  @override
  String get admBankCodeHint => 'e.g. 0134';

  @override
  String get admIdCardHint => 'e.g. 12345678';

  @override
  String get admPhoneHint => 'e.g. 04121234567';

  @override
  String get admPrivateMinigamesDesc =>
      'Define which minigames will be available to users who create private competitions. Unselected ones will appear locked (🔒).';

  @override
  String get admMaxCluesLabel => 'Maximum clues per competition';

  @override
  String get admMinimumOne => 'Minimum 1';

  @override
  String get admAvailableMinigames => 'Available minigames';

  @override
  String admSelectedCount(int count) {
    return '($count selected)';
  }

  @override
  String admCloversAmount(String amount) {
    return 'Clovers: $amount';
  }

  @override
  String get admNoOrders => 'No orders';

  @override
  String admNoOrdersWithStatus(String status) {
    return 'No orders with status \"$status\"';
  }

  @override
  String admQrHintLabel(String hint) {
    return 'Hint: $hint';
  }

  @override
  String get admQrScanToAccess => 'Scan this code to access';

  @override
  String get admPrintButton => 'PRINT';

  @override
  String get admSaveButton => 'SAVE';

  @override
  String get admDoneButton => 'DONE';

  @override
  String get authxResend => 'RESEND';

  @override
  String authxErrorWithDetail(String detail) {
    return 'Error: $detail';
  }

  @override
  String get hubmyLoginButton => 'SIGN IN WITH HUBMY';

  @override
  String get hubmyManagedEmail => 'Managed by Hubmy';

  @override
  String get hubmyDeletePrompt => 'Type ELIMINAR to confirm:';

  @override
  String get hubmyDeleteConfirmError => 'Type ELIMINAR to confirm';

  @override
  String get hubmyProfileCompletionDescription =>
      'You signed in with Hubmy. To play and claim prizes we need to complete your profile with these details.';

  @override
  String get hubmyIdDigitsRange => 'Must be 6 to 9 digits';

  @override
  String get hubmyConnectedBadge => 'Hubmy account connected';

  @override
  String get hubmyProfileDocumentSection => 'Identity document';

  @override
  String get hubmyProfilePhoneSection => 'Contact phone';

  @override
  String get phoneRequired => 'Enter your phone number';

  @override
  String phoneMinDigits(int count) {
    return 'Minimum $count digits';
  }

  @override
  String get hubmyErrorUnavailable => 'Login with Hubmy is not available.';

  @override
  String get hubmyErrorInvalidResponse =>
      'Invalid response from Hubmy. Please try again.';

  @override
  String get hubmyErrorStateMismatch =>
      'The Hubmy response does not match this login attempt. Please try again.';

  @override
  String get hubmyErrorMissingSession =>
      'Hubmy did not return a valid session.';

  @override
  String get hubmyErrorAccessExpired =>
      'The Hubmy access expired or was already used. Please try again.';

  @override
  String get hubmyErrorSignInFailed => 'Could not sign in with Hubmy.';

  @override
  String get hubmyErrorNotBetaTester =>
      'MapHunter is under review on Hubmy and your account is not enabled as a beta tester.';

  @override
  String get hubmyErrorSessionInvalid =>
      'The Hubmy session expired or is not valid. Please try again.';

  @override
  String get hubmyErrorEmailMissing =>
      'Your Hubmy account has no email associated.';

  @override
  String get hubmyErrorEmailNotVerified =>
      'Verify your email on Hubmy to sign in to MapHunter.';

  @override
  String get hubmyErrorAccountLinkedElsewhere =>
      'This email is already linked to another Hubmy account.';

  @override
  String get hubmyErrorBanned => 'Your account has been permanently suspended.';

  @override
  String hubmyErrorUnknown(String code) {
    return 'Could not sign in with Hubmy ($code). Please try again.';
  }

  @override
  String svcNotEnoughCloversDetail(String available, String required) {
    return 'Not enough clovers (you have: $available, you need: $required)';
  }

  @override
  String get svcNoServerResponse => 'No response received from the server';

  @override
  String get svcInvalidServerJson => 'Invalid server response: expected JSON';

  @override
  String get svcMissingRefreshToken =>
      'The session does not contain a valid refresh token';

  @override
  String get svcNoUserInfo => 'No user information received';

  @override
  String get svcNoValidSession => 'No valid session received';

  @override
  String get svcAccessDeniedInsufficientPermissions =>
      'Access denied: Insufficient permissions.';

  @override
  String reasonWithNoLivesLeft(String reason) {
    return '$reason - No lives left.';
  }

  @override
  String get minigameLockedTitle => 'Minigame locked';

  @override
  String get minigameNotEnabledInPrivateCompetition =>
      'This minigame is not enabled in this private competition.';

  @override
  String get understoodSentenceCase => 'Got it';
}
