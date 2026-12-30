import 'package:material_ui/material_ui.dart';

import '../../data/app_state.dart';
import '../../data/models.dart';
import '../../navigation.dart';
import '../../widgets/app_sheet.dart';
import '../account/login_screen.dart';
import '../account/mobile_number_screen.dart';
import '../account/sign_up_screen.dart';
import '../stores/store_details_screen.dart';
import 'claim_guest_sheet.dart';
import 'confirm_reward_sheet.dart';
import 'my_rewards_screen.dart';
import 'reward_qr_screen.dart';
import 'unused_rewards_sheet.dart';

abstract final class ClaimFlow {
  static Future<void> start(BuildContext context, Store store, Reward reward) async {
    final state = AppStateScope.read(context);

    if (!state.isLoggedIn) {
      final choice = await showAppSheet<GuestChoice>(
        context,
        ClaimGuestSheet(store: store, reward: reward),
      );
      if (choice == null || !context.mounted) return;
      state.holdClaim(store, reward);
      await openPage<void>(context, switch (choice) {
        GuestChoice.signUp => const SignUpScreen(),
        GuestChoice.logIn => const LoginScreen(),
      });
      return;
    }

    if (!_canClaim(state, store, reward)) return;

    if (state.hasTooManyUnusedRewards) {
      final seesRewards = await showAppSheet<bool>(context, const UnusedRewardsSheet());
      if (seesRewards != true || !context.mounted) return;
      await openPage<void>(context, const MyRewardsScreen());
      return;
    }

    if (reward is! Promo) {
      final isConfirmed = await showAppSheet<bool>(
        context,
        ConfirmRewardSheet(store: store, reward: reward),
      );
      if (isConfirmed != true || !context.mounted) return;
    }

    if (state.isNumberVerified) {
      finish(context, store, reward);
    } else {
      await openPage<void>(context, MobileNumberScreen(claim: (store: store, reward: reward)));
    }
  }

  static bool _canClaim(AppState state, Store store, Reward reward) {
    return reward is Promo
        ? state.promoStatusOf(store, reward) == PromoStatus.ready
        : state.availabilityOf(store, reward) == RewardAvailability.ready;
  }

  static bool resume(BuildContext context) {
    final claim = AppStateScope.read(context).takePendingClaim();
    if (claim == null) return false;
    openPageFromHome(context, StoreDetailsScreen(store: claim.store, claimOnOpen: claim.reward));
    return true;
  }

  static void finish(BuildContext context, Store store, Reward reward) {
    final navigator = Navigator.of(context);
    final claimed = AppStateScope.read(context).claim(store, reward);
    openPageFromHome(context, StoreDetailsScreen(store: store));
    navigator.push(MaterialPageRoute<void>(builder: (_) => RewardQrScreen(claimed: claimed)));
  }
}
