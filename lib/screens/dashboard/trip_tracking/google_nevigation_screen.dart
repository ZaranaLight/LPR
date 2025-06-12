import 'package:lpr_driver/lpr_driver.dart';

class TurnByTurnPage extends StatefulWidget {
  const TurnByTurnPage({super.key});

  @override
  State<TurnByTurnPage> createState() => _TurnByTurnPageState();
}

class _TurnByTurnPageState extends State<TurnByTurnPage> {
  bool _navigationRunning = false;
  late final GoogleNavigationViewController _navigationViewController;
  StreamSubscription<NavInfoEvent>? _navInfoSubscription;

  NavInfo? _navInfo;

  // ignore: use_setters_to_change_properties
  Future<void> _onViewCreated(GoogleNavigationViewController controller) async {
    _navigationViewController = controller;
    setState(() {});
  }

  Future<void> _startNavigation() async {
    _showMessage('Starting navigation.');
    if (!await GoogleMapsNavigator.areTermsAccepted()) {
      await GoogleMapsNavigator.showTermsAndConditionsDialog(
        'test_title',
        'test_company_name',
      );
    }

    await GoogleMapsNavigator.initializeNavigationSession();
    await _setupListeners();

    /// Simulate location.
    await GoogleMapsNavigator.simulator.setUserLocation(
      const LatLng(latitude: 37.528560, longitude: -122.361996),
    );

    final Destinations msg = Destinations(
      waypoints: <NavigationWaypoint>[
        NavigationWaypoint.withLatLngTarget(
          title: 'Grace Cathedral',
          target: const LatLng(latitude: 37.791957, longitude: -122.412529),
        ),
      ],
      displayOptions: NavigationDisplayOptions(showDestinationMarkers: false),
    );

    final NavigationRouteStatus status =
        await GoogleMapsNavigator.setDestinations(msg);

    if (status == NavigationRouteStatus.statusOk) {
      await GoogleMapsNavigator.startGuidance();
      await GoogleMapsNavigator.simulator.simulateLocationsAlongExistingRoute();
      await _navigationViewController.followMyLocation(
        CameraPerspective.tilted,
      );

      _hideMessage();
      setState(() {
        _navigationRunning = true;
      });
    } else {
      _showMessage('Starting navigation failed.');
      setState(() {});
    }
  }

  Future<void> _setupListeners() async {
    // Clear old listeners to make sure we subscribe to each event only once.
    _clearListeners();

    // Initialize the Turn-by-turn nav info listener with max number of steps
    // to preview.
    _navInfoSubscription = GoogleMapsNavigator.setNavInfoListener(
      _onNavInfoEvent,
      numNextStepsToPreview: 100,
    );
  }

  void _clearListeners() {
    _navInfoSubscription?.cancel();
    _navInfoSubscription = null;
  }

  void _onNavInfoEvent(NavInfoEvent event) {
    if (!mounted) {
      return;
    }
    setState(() {
      _navInfo = event.navInfo;
    });
  }

  Future<void> _stopNavigation() async {
    _clearListeners();
    _navInfo = null;
    if (_navigationRunning) {
      await GoogleMapsNavigator.cleanup();

      setState(() {
        _navigationRunning = false;
      });
    }
  }

  @override
  void dispose() {
    _clearListeners();
    if (_navigationRunning) {
      GoogleMapsNavigator.cleanup();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: <Widget>[
          Expanded(
            child: GoogleMapsNavigationView(
              onViewCreated: _onViewCreated,
              initialNavigationUIEnabledPreference:
                  NavigationUIEnabledPreference.disabled,
            ),
          ),
          10.ph.spaceVertical,
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            children: <Widget>[
              Container(
                margin: EdgeInsets.symmetric(horizontal: 10.pw),
                child: SubmitButton(
                  onTap: _navigationRunning
                      ? () => _stopNavigation()
                      : () => _startNavigation(),
                  title: _navigationRunning
                      ? 'Stop navigation'
                      : 'Start navigation',
                ),
              ),
              // ElevatedButton(
              //   onPressed: _navigationRunning
              //       ? () async {
              //           await _navigationViewController
              //               .setNavigationHeaderEnabled(
              //                 !(await _navigationViewController
              //                     .isNavigationHeaderEnabled()),
              //               );
              //           await _navigationViewController
              //               .setNavigationFooterEnabled(
              //                 !(await _navigationViewController
              //                     .isNavigationFooterEnabled()),
              //               );
              //         }
              //       : null,
              //   child: const Text('Toggle header/footer'),
              // ),
            ],
          ),
          // if (_navInfo != null) _getNavInfoWidgets(context, _navInfo!),
          // if (_navInfo != null)
          //   ElevatedButton(
          //     onPressed: () => _showSteps(context, _navInfo!),
          //     child: const Text('Show all remaining steps'),
          //   ),
        ],
      ),
    );
  }

  void _showMessage(String message) {
    _hideMessage();
    // if (isOverlayVisible) {
    //   showOverlaySnackBar(message);
    // } else {
    //   final SnackBar snackBar = SnackBar(content: Text(message));
    //   ScaffoldMessenger.of(context).showSnackBar(snackBar);
    // }
  }

  void _hideMessage() {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
  }

  /// Builds a widget that displays information about the current navigation.
  ///
  /// Note: This method does not display all available navigation information.
  /// Look at the [NavInfo] documentation for more information.

  /// Builds a card that displays information  about the given step.
  ///
  /// Note: This method does not display all available step information.
  /// Look at the [NavInfo] documentation for more information.
}
