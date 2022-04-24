import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/bloc/event/events_cubit.dart';
import 'package:qaf/presentation/bloc/event/select_event/select_event_cubit.dart';
import 'package:qaf/presentation/router/app_router.gr.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import 'package:qaf/presentation/views/components/components.dart';

class SelectEventScreen extends StatelessWidget implements AutoRouteWrapper {
  const SelectEventScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(flex: 2, child: SvgPicture.asset(AppConstants.buildings)),
          BlocBuilder<SelectEventCubit, Event?>(
            builder: (context, state) {
              return Column(
                children: [
                  ListTile(
                    title: Text(AppLocalizations.of(context)!.selectEvent),
                    subtitle: state != null ? Text(state.subject) : null,
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () async {
                      Event? event = await showModalBottomSheet(
                          context: context,
                          builder: (context) => CustomScrollView(
                                slivers: [
                                  SliverToBoxAdapter(
                                      child: Column(
                                    children: [
                                      const SizedBox(height: 40),
                                      Text(
                                          AppLocalizations.of(context)!
                                              .selectEvent,
                                          style: const TextStyle(
                                              fontSize: 22.0,
                                              color: AppColors.primary,
                                              fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 20),
                                    ],
                                  )),
                                  BlocBuilder<EventsCubit, EventsState>(
                                    builder: (context, state) {
                                      if (state is EventsLoadInProgress) {
                                        return const SliverToBoxAdapter(
                                            child: Center(
                                                child:
                                                    CircularProgressIndicator()));
                                      }
                                      if (state is EventsLoadFailure) {
                                        return SliverToBoxAdapter(
                                            child: ErrorViewer(
                                                errorText: state.error,
                                                onRetryClicked: context
                                                    .read<EventsCubit>()
                                                    .getEvents));
                                      }
                                      if (state is EventsLoadEmpty) {
                                        return const SliverToBoxAdapter(
                                            child: NoElementsWidget());
                                      }
                                      return SliverList(
                                        delegate: SliverChildBuilderDelegate(
                                            (context, index) => Column(
                                                  children: [
                                                    ListTile(
                                                      title: Text((state
                                                              as EventsLoadSuccess)
                                                          .events[index]
                                                          .subject),
                                                      onTap: () =>
                                                          context.popRoute(state
                                                              .events[index]),
                                                    ),
                                                    if (index !=
                                                        state.events.length - 1)
                                                      const Divider(),
                                                  ],
                                                ),
                                            childCount:
                                                (state as EventsLoadSuccess)
                                                    .events
                                                    .length),
                                      );
                                    },
                                  ),
                                ],
                              ));
                      if (event != null) {
                        context.read<SelectEventCubit>().setEvent(event);
                      }
                    },
                  ),
                  const Divider(),
                  ListTile(
                    title: Text(AppLocalizations.of(context)!.currency),
                    subtitle: state != null ? Text(state.currency) : null,
                  ),
                  const Divider(),
                  ListTile(
                    title: Text(AppLocalizations.of(context)!.country),
                    subtitle: state != null ? Text(state.country) : null,
                  ),
                ],
              );
            },
          ),
          Expanded(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                  onPressed: () async {
                    await context.read<SelectEventCubit>().saveData();
                    context.replaceRoute(const HomeScreen());
                  },
                  child: Text(AppLocalizations.of(context)!.save)),
              const SizedBox(height: 40.0),
            ],
          ))
        ],
      ),
    );
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SelectEventCubit>(),
      child: this,
    );
  }
}
