import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qaf/dependency_injection.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/bloc/events/select_event/select_event_cubit.dart';
import 'package:qaf/presentation/router/app_router.gr.dart';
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
                          builder: (context) => const EventsCustomScrollView());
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
