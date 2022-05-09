import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qaf/presentation/bloc/events/events_cubit.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:auto_route/auto_route.dart';



class EventsCustomScrollView extends StatelessWidget {
  const EventsCustomScrollView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppCustomScrollView(
      title: AppLocalizations.of(context)!
          .selectEvent,
      body: BlocBuilder<EventsCubit, EventsState>(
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
                          .eventId),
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
    );
  }
}
