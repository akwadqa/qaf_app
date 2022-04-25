import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/domain/entities/app_data.dart';
import 'package:qaf/domain/entities/currency.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/bloc/utilities/utilities_cubit.dart';
import 'package:qaf/presentation/router/app_router.gr.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:auto_route/auto_route.dart';

class MyAccountScreen extends StatelessWidget {
  const MyAccountScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<UtilitiesCubit>(),
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            SvgPicture.asset(AppConstants.pinkCurvedStyle, fit: BoxFit.fill),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Text(AppLocalizations.of(context)!.myAccount,
                      style: const TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary)),
                ),
                const SizedBox(height: 20.0),
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(20.0),
                  child: BlocBuilder<UtilitiesCubit, UtilitiesState>(
                    builder: (context, utilitiesState) {
                      if (utilitiesState is UtilitiesLoadInProgress) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (utilitiesState is UtilitiesLoadFailure) {
                        return ErrorViewer(
                            errorText: utilitiesState.error,
                            onRetryClicked:
                                context.read<UtilitiesCubit>().getUtilities);
                      }
                      return Column(
                        children: [
                          IntrinsicHeight(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                BlocBuilder<AppDataCubit, AppData>(
                                  builder: (context, state) {
                                    return AmountWidget(
                                        text: AppLocalizations.of(context)!
                                            .totalAdvance,
                                        value:
                                            '${state.currency} ${(utilitiesState as UtilitiesLoadSuccess).utilities.totalAdvance}');
                                  },
                                ),
                                const VerticalDivider(),
                                BlocBuilder<AppDataCubit, AppData>(
                                  builder: (context, state) {
                                    return AmountWidget(
                                        text: AppLocalizations.of(context)!
                                            .expenses,
                                        value:
                                            '${state.currency} ${(utilitiesState as UtilitiesLoadSuccess).utilities.totalExpense}');
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            width: double.infinity,
                            decoration: const BoxDecoration(
                                color: AppColors.lightGray,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(5.0))),
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                BlocBuilder<AppDataCubit, AppData>(
                                  builder: (context, state) {
                                    return Text(
                                        '${(utilitiesState as UtilitiesLoadSuccess).utilities.availableBalance} ${state.currency}',
                                        style: const TextStyle(
                                            fontSize: 20.0,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600));
                                  },
                                ),
                                Text(
                                    AppLocalizations.of(context)!
                                        .remainingAdvance,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.gray,
                                        fontSize: 12.0))
                              ],
                            ),
                          )
                        ],
                      );
                    },
                  ),
                ),
                const SizedBox(height: 30.0),
                Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(start: 20.0),
                      child: Text(AppLocalizations.of(context)!.settings,
                          style: const TextStyle(
                              color: AppColors.darkGray,
                              fontSize: 18.0,
                              fontWeight: FontWeight.w600)),
                    )),
                const SizedBox(height: 8.0),
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.account_circle_outlined),
                        title: Text(context
                            .read<AppDataCubit>()
                            .state
                            .employee!
                            .fullName),
                        subtitle: Text(context
                            .read<AppDataCubit>()
                            .state
                            .employee!
                            .userName),
                      ),
                      const Divider(),
                      BlocConsumer<AppDataCubit, AppData>(
                        listener: (previousState, currentState){
                          if(currentState == const AppData()){
                            context.router.replace(const LoginScreen());
                          }
                        },
                        builder: (context, state) {
                          return Column(
                            children: [
                              ListTile(
                                leading: const Icon(Icons.edit_note),
                                title:
                                    Text(AppLocalizations.of(context)!.event),
                                subtitle: Text(state.event!),
                                trailing:
                                    const Icon(Icons.keyboard_arrow_down_sharp),
                                onTap: () async {
                                  Event? event = await showModalBottomSheet(
                                      context: context,
                                      builder: (context) =>
                                          const EventsCustomScrollView());
                                  if (event != null) {
                                    context
                                        .read<AppDataCubit>()
                                        .editEvent(event.subject);
                                  }
                                },
                              ),
                              const Divider(),
                              ListTile(
                                leading: const Icon(
                                    Icons.currency_exchange_outlined),
                                title: Text(
                                    AppLocalizations.of(context)!.currency),
                                subtitle: Text(state.currency!),
                                trailing:
                                    const Icon(Icons.keyboard_arrow_down_sharp),
                                onTap: () async {
                                  Currency? currency = await showModalBottomSheet(
                                      context: context,
                                      builder: (context) =>
                                      const CurrenciesCustomScrollView());
                                  if (currency != null) {
                                    context
                                        .read<AppDataCubit>()
                                        .editCurrency(currency.currencyId);
                                  }
                                },
                              ),
                            ],
                          );
                        },
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.exit_to_app_rounded),
                        title: Text(AppLocalizations.of(context)!.logout),
                        onTap: context.read<AppDataCubit>().logout,
                      ),
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class AmountWidget extends StatelessWidget {
  const AmountWidget({Key? key, required this.text, required this.value})
      : super(key: key);
  final String text;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(text,
            style: const TextStyle(
                fontWeight: FontWeight.w600, color: AppColors.gray)),
        const SizedBox(height: 8.0),
        Text(value,
            style: const TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
                color: AppColors.secondary))
      ],
    );
  }
}
