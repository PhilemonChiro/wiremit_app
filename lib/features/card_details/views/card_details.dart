import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wiremit_app/core/views/error.dart';
import 'package:wiremit_app/core/views/loading.dart';
import 'package:wiremit_app/features/dashboard/controllers/dashboard_controller.dart';
import 'package:wm_ui/wm_ui.dart';

class CardDetails extends ConsumerStatefulWidget {
  const CardDetails({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CardDetailsState();
}

class _CardDetailsState extends ConsumerState<CardDetails> {
  @override
  Widget build(BuildContext context) {
    final dataprovider = ref.watch(dataProvider);
    final colors = context.wmColors;
    return Scaffold(
      appBar: AppBar(title: Text('Your card', style: WmTypography.title)),
      body: dataprovider.when(
        error: (_, _) => ErrorView(),
        loading: () => LoadingView(),
        data: (data) {
         return Padding(
           padding: EdgeInsets.symmetric(horizontal: WmSpacing.screen),
           child: SingleChildScrollView(
              child: Column(
                spacing: WmSpacing.md,
                children: [
                  PaymentCard(
                    lastFour: data.card.lastFour,
                    holderName: data.card.holderName,
                    expiry: data.card.expiry,
                  ),
                  Row(
                    children: [
                     WmRoundedButton('Freeze')
                    ],
                  )
                ],
              ),
            ),
         );
        },
      ),
    );
  }
}
