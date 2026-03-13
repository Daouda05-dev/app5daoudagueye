import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:app5_mvvm/core/app_state/app_state.dart';
import 'package:app5_mvvm/main.dart';
import 'package:app5_mvvm/repositories/user_repository.dart';
import 'package:app5_mvvm/view_models/user_view_models.dart';

void main() {
  testWidgets('MonAppli loads and displays home page', (WidgetTester tester) async {
    // Create test instances
    final appState = AppState();
    // use concrete implementation for testing
    final userRepository = AppUserRepository();

    // Build the app with required providers
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AppState>.value(value: appState),
          ChangeNotifierProvider<UserViewModel>(
            create: (context) => UserViewModel(userRepository),
          ),
        ],
        builder: (context, child) {
          return const MonAppli();
        },
      ),
    );

    // Wait for the app to stabilize
    await tester.pumpAndSettle();

    // Verify that the home page is displayed
    expect(find.text('contenu de la page'), findsOneWidget);
    
    // Verify that the balance is shown in the AppBar
    expect(find.text('Solde : 2000 F'), findsOneWidget);
  });
}
