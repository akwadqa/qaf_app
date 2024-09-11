import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qaf/domain/entities/app_data.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/bloc/utilities/utilities_cubit.dart';
import 'package:qaf/presentation/router/app_router.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:auto_route/auto_route.dart';
import '../../../../global/util.dart';

@RoutePage()
class MyAccountScreen extends StatelessWidget {
  const MyAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          SvgPicture.asset(AppConstants.pinkCurvedStyle, fit: BoxFit.fill),
          Positioned.fill(
            child: RefreshIndicator.adaptive(
              onRefresh: context.read<UtilitiesCubit>().getUtilities,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height / 6),
                    const Text('My Account',
                        style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary)),
                    const SizedBox(height: 20.0),
                    Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(20.0),
                      child: BlocBuilder<UtilitiesCubit, UtilitiesState>(
                        builder: (context, state) {
                          if (state is UtilitiesLoadInProgress) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }
                          if (state is UtilitiesLoadFailure) {
                            return ErrorViewer(
                                errorText: state.error,
                                onRetryClicked: context
                                    .read<UtilitiesCubit>()
                                    .getUtilities);
                          }
                          return Column(
                            children: [
                              IntrinsicHeight(
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    AmountWidget(
                                        text: 'Total Advance',
                                        value:
                                            '${(state as UtilitiesLoadSuccess).utilities.baseCurrency} ${Util().addCommonToNumber(state.utilities.totalAdvance)}'),
                                    const VerticalDivider(),
                                    AmountWidget(
                                        text: 'Expenses',
                                        value:
                                            '${state.utilities.baseCurrency} ${Util().addCommonToNumber(state.utilities.totalExpense)}'),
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
                                    Text(
                                        '${state.utilities.baseCurrency} ${Util().addCommonToNumber(state.utilities.availableBalance)}',
                                        style: const TextStyle(
                                            fontSize: 20.0,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600)),
                                    const Text('Remaining Advance',
                                        style: TextStyle(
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
                    const Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(start: 20.0),
                          child: Text('Settings',
                              style: TextStyle(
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
                            listener: (previousState, currentState) {
                              if (currentState == const AppData()) {
                                context.router.replace(const LoginRoute());
                              }
                            },
                            builder: (context, state) {
                              return Column(
                                children: [
                                  ListTile(
                                    leading: const Icon(Icons.edit_note),
                                    title: const Text('Event'),
                                    subtitle: Text(state.event!.eventId),
                                    trailing: const Icon(
                                        Icons.keyboard_arrow_down_sharp),
                                    onTap: () async {
                                      updateEvent(Event event) async =>
                                          await context
                                              .read<AppDataCubit>()
                                              .updateEvent(event);
                                      Event? event = await showModalBottomSheet(
                                          context: context,
                                          builder: (context) =>
                                              const EventsCustomScrollView());
                                      if (event != null) {
                                        await updateEvent(event);
                                      }
                                    },
                                  ),
                                  const Divider(),
                                  ListTile(
                                    leading: const Icon(
                                        Icons.currency_exchange_outlined),
                                    title: const Text('Currency'),
                                    subtitle: Text(state.event!.currency),
                                  ),
                                ],
                              );
                            },
                          ),
                          const Divider(),
                          ListTile(
                            leading: const Icon(Icons.no_accounts),
                            title: const Text('Delete My Account'),
                            onTap: () => _showDeleteConfirmationDialog(context),
                          ),
                          const Divider(),
                          ListTile(
                            leading: const Icon(Icons.exit_to_app_rounded),
                            title: const Text('Logout'),
                            onTap: context.read<AppDataCubit>().logout,
                          ),
                          const SizedBox(height: 100.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  void _showDeleteConfirmationDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Are you sure?'),
            actions: [
              TextButton(
                  onPressed: () {
                    context.maybePop();
                    context.read<AppDataCubit>().logout();
                  },
                  child: const Text('Yes',
                      style: TextStyle(fontWeight: FontWeight.bold))),
              TextButton(
                  onPressed: context.maybePop,
                  child: const Text('No',
                      style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold)))
            ],
          );
        });
  }
}

class AmountWidget extends StatelessWidget {
  const AmountWidget({super.key, required this.text, required this.value});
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
