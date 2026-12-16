import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wm_ui/wm_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:wiremit_app/features/dashboard/views/debug_fail_switch.dart';
import 'package:wiremit_app/core/views/theme_switcher.dart';

enum DocumentType { passport, nationalId, licence }

class Gallery extends StatefulWidget {
  const Gallery({super.key});

  @override
  State<Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<Gallery> {
  DocumentType selectedDocumentType = DocumentType.passport;
  bool termsAccepted = false;
  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Profile'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: .center,
            spacing: WmSpacing.lg,
            children: [
              const ThemeSwitcher(),
              if (kDebugMode) const DebugFailSwitch(),
              WmButton('Transfer', onPressed: () {}),
              WmButton.secondary('Secondary', onPressed: () {}),
              WmButton.text('Text button', onPressed: () {}),
              const WmButton('Disabled', onPressed: null),
              WmButton(
                'Verify',
                loading: true,
                loadingLabel: 'Verifying…',
                onPressed: () {},
              ),
              const AmountDisplay('USD 1,240.50'),
              StatusChip('Error', status: WmStatus.error),
              StatusChip('Neutral', status: WmStatus.neutral),
              StatusChip('Success', status: WmStatus.success),
              StatusChip('Warning', status: WmStatus.warning),
              StatusChip(
                'Look straight',
                status: WmStatus.success,
                icon: CupertinoIcons.check_mark,
              ),
              AmountDisplay('20', hidden: true),
              ListRow(
                leading: const Avatar('TM'),
                title: 'Tariro M.',
                subtitle: 'Today, 08:12',
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    AmountDisplay('USD 100.00', size: AmountSize.small),
                    SizedBox(height: WmSpacing.xs),
                    StatusChip('Pending', status: WmStatus.warning),
                  ],
                ),
              ),
              Skeleton(
                semanticLabel: 'Loading recent activity',
                child: Padding(
                  padding: WmSpacing.screenInsets,
                  child: Row(
                    children: const [
                      SkeletonBox.circle(40),
                      SizedBox(width: WmSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SkeletonBox(width: 120, height: 14),
                            SizedBox(height: WmSpacing.xs),
                            SkeletonBox(width: 80, height: 12),
                          ],
                        ),
                      ),
                      SkeletonBox(width: 72, height: 14),
                    ],
                  ),
                ),
              ),
              WmBanner(
                icon: CupertinoIcons.person_crop_circle_badge_checkmark,
                message: 'Verify your identity to unlock your card',
                actionLabel: 'Start',
                onTap: () {},
              ),
              const SizedBox(height: WmSpacing.xl),
              SectionHeader(
                'Your card',
                actionLabel: 'Manage',
                onAction: () {},
              ),
              CardTile(
                title: 'Wiremit Visa',
                subTitle: '•••• 4417',
                leading: BlankCard(),
                trailing: StatusChip(
                  'Not in wallet',
                  status: WmStatus.neutral,
                  withBorder: true,
                  withIcon: false,
                ),
                onTap: () {},
              ),

              // Masked (default)
              const PaymentCard(
                lastFour: '4417',
                holderName: 'Rudo Moyo',
                expiry: '08/29',
              ),

              // Revealed (only after biometrics; test values, never real card data)
              const PaymentCard(
                lastFour: '4417',
                holderName: 'Rudo Moyo',
                expiry: '08/29',
                fullNumber: '4000 1234 5678 4417',
                cvv: '123',
              ),

              // Frozen
              const PaymentCard(
                lastFour: '4417',
                holderName: 'Rudo Moyo',
                expiry: '08/29',
                frozen: true,
              ),
              Image.asset(
                'assets/brand/Wiremit-logo.png',
                // package: 'wm_ui',
                height: 80,
                color: colors
                    .cardFace, // tints the one-colour wordmark to onCardFace
                semanticLabel: 'Wiremit',
              ),
              CodeInput(
                autofocus: false,
                controller: TextEditingController(),
                enabled: true,
                onCompleted: (code) => {},
              ),
              CodeInput(
                autofocus: false,
                controller: TextEditingController(),
                enabled: false,
                onCompleted: (code) => {},
              ),
              CodeInput(
                autofocus: false,
                controller: TextEditingController(),
                errorText: 'That code didn\'t match. 2 tries left.',
                enabled: true,
                onCompleted: (code) => {},
              ),
              StepIndicator(current: 1, total: 3, label: 'Identity document'),

              PillSwitcher<DocumentType>(
                segments: const {
                  DocumentType.passport: 'Passport',
                  DocumentType.nationalId: 'National ID',
                  DocumentType.licence: 'Licence',
                },
                selected: selectedDocumentType,
                onChanged: (DocumentType doctype) {
                  setState(() {
                    selectedDocumentType = doctype;
                  });
                },
              ),
              // Document screen (simulator: no preview → placeholder)
              CameraFrame.document(
                preview: null,
                aspectRatio: selectedDocumentType == DocumentType.passport
                    ? 125 / 88
                    : 85.6 / 53.98,
                status: CameraFrameStatus.success,
              ),
              CameraFrame.document(
                preview: null,
                aspectRatio: selectedDocumentType == DocumentType.passport
                    ? 125 / 88
                    : 85.6 / 53.98,
                status: CameraFrameStatus.idle,
              ),
              // Liveness screen
              CameraFrame.face(
                preview: null,
                progress: 0.6,
                status: CameraFrameStatus.idle,
              ),
              CameraFrame.face(
                preview: null,
                progress: 1,
                status: CameraFrameStatus.error,
              ),
              CameraFrame.document(
                preview: null,
                status: CameraFrameStatus.error,
              ),
              CameraFrame.face(
                preview: null,
                progress: 1,
                status: CameraFrameStatus.success,
              ),
              WalletButton(onPressed: () {}),
              WalletButton(platform: .google, onPressed: () {}),
              Text(
                'Adds this card to Apple Wallet on this iPhone',
                style: WmTypography.caption.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: WmSpacing.sm),
              WalletButton(onPressed: () {}, platform: WalletPlatform.google),
              Text(
                'Adds this card to Google Wallet on this phone',
                style: WmTypography.caption.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              WmCheckbox(
                value: termsAccepted,
                onChanged: (state) {
                  setState(() {
                    termsAccepted = state;
                  });
                },
                label: 'I agree to the card terms for digital wallets',
                linkLabel: 'Read the card terms',
                onLinkTap: () {},
              ),

              WmCheckbox(
                value: termsAccepted,
                onChanged: (state) {
                  setState(() {
                    termsAccepted = state;
                  });
                },
                label: 'I agree to the card terms for digital wallets',
                linkLabel: 'Read the card terms',
                onLinkTap: () {},
                errorText: 'Agree to the terms to continue',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
