import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qaf/domain/entities/app_data.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/router/app_router.gr.dart';
import 'package:qaf/presentation/views/components/components.dart';

class SelectEventScreen extends StatelessWidget {
  const SelectEventScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Event? event;
    return Scaffold(
      body: Column(
        children: [
          Expanded(flex: 2, child: SvgPicture.asset(AppConstants.buildings)),
          BlocBuilder<AppDataCubit, AppData>(
            builder: (context, state) {
              return Column(
                children: [
                  ListTile(
                    title: Text(AppLocalizations.of(context)!.selectEvent),
                    subtitle: state.event != null ? Text(state.event!.eventId) : null,
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () async {
                      event = await showModalBottomSheet(
                          context: context,
                          builder: (context) => const EventsCustomScrollView());
                      if (event != null) {
                        context.read<AppDataCubit>().setEvent(event!);
                      }
                    },
                  ),
                  const Divider(),
                  ListTile(
                    title: Text(AppLocalizations.of(context)!.currency),
                    subtitle: state.event != null ? Text(state.event!.currency) : null,
                  ),
                  const Divider(),
                  ListTile(
                    title: Text(AppLocalizations.of(context)!.country),
                    subtitle: state.event != null ? Text(state.event!.country) : null,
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
                    if (event != null) {
                      await context.read<AppDataCubit>().saveEvent(event!);
                    }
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
}
