import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/views/error.dart';
import 'package:wiremit_app/core/views/loading.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wm_ui/wm_ui.dart';


class Wallet extends ConsumerStatefulWidget {
  const Wallet({super.key});

  // final WalletPlatform platform;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _WalletState();
}

class _WalletState extends ConsumerState<Wallet> {
  final platform = switch (Platform.operatingSystem) {
    'android' => 'Google',
    'ios' => 'Apple',
    _ => 'Google',
  };
  bool termsAccepted = false;
  final int seconds = 60;
  final codecontroller =  TextEditingController();
  String code = '';

  @override
  Widget build(BuildContext context) {
    final dataprovider = ref.watch(dataProvider);
    final colors =  context.wmColors;
    return Scaffold(
      appBar: AppBar(title: Text('Add to $platform Wallet')),
      body: dataprovider.when(
        error: (_, _) => ErrorView(),
        loading: () => LoadingView(),
        data: (data) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.all(WmSpacing.screen),
              child: Column(
                spacing: WmSpacing.md,
                crossAxisAlignment: .start,
                children: [
                  CardTile(
                    title: '${data.card.name} ${data.card.shortLastFour()}',
                    subTitle:
                        '${data.firstName} ${data.lastName} • Expires ${data.card.expiry}',
                    leading: BlankCard(),
                  ),
              
                  Text('Confirm it\'s you', style: WmTypography.title),
                  Text(
                    'We sent a 6-digit code to ${data.mobileNumber.replaceRange(6, 9, ' *** ')}',
                    style: WmTypography.caption,
                  ),
                  SizedBox(height: WmSpacing.sm),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: WmSpacing.xl,
                    ),
                    child: CodeInput(
                      controller: codecontroller,
                      onChanged: (value){
                        setState(() {
                          print(value);
                          code = value;
                        });
                      },
                    ),
                  ),
                  Center(
                    child: StreamBuilder(
                      stream: Stream.periodic(
                        const Duration(seconds: 1),
                        (count) {
                       return   seconds - count;
                        }).take(seconds),
                        initialData: seconds,
                      builder: (context, asyncSnapshot) {
                        return Text(
                          'Resend code in 0:${asyncSnapshot.data}',
                          style: WmTypography.caption,
                        );
                      },
                    ),
                  ),
                  SizedBox(height: WmSpacing.sm),
              
                  WmCheckbox(
                    value: termsAccepted,
                    onChanged: (state) {
                      setState(() {
                        termsAccepted = state;
                      });
                    },
                    label: 'I agree to the ',
                    linkLabel: 'card terms for digital wallets',
                    onLinkTap: () {},
                  ),
              
                 Spacer(),
                 WmButton('Verify and add card',
                 active: code.length == 6 && termsAccepted == true
                 , onPressed: (){
                  
                 }),
            
                  SizedBox(height: WmSpacing.sm),
                   Center(
                     child: WmPressable(
                                 onTap: (){
                                  Navigator.pop(context);
                                 },
                                 builder: (_) => Text(
                                   'Cancel',
                                   style: WmTypography.button.copyWith(
                                     color: colors.textPrimary,
                                     fontWeight: FontWeight.w700,
                                     decoration: TextDecoration.underline,
                                     decorationColor: colors.textPrimary,
                                   ),
                                 ),
                               ),
                   ),
                 
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
