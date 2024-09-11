import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qaf/domain/entities/app_data.dart';
import 'package:qaf/domain/entities/event.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/router/app_router.dart';
import 'package:qaf/presentation/views/components/components.dart';

@RoutePage()
class SelectEventScreen extends StatelessWidget {
  const SelectEventScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Event? event;
    return Scaffold(
      body: BlocConsumer<AppDataCubit, AppData>(
          listener: (previousState, currentState) {
        if (currentState == const AppData()) {
          context.router.replace(const LoginRoute());
        }
      }, builder: (context, state) {
        return Column(
          children: [
            Expanded(flex: 2, child: SvgPicture.asset(AppConstants.buildings)),
            Column(
              children: [
                ListTile(
                  title: const Text('Select Event'),
                  subtitle:
                      state.event != null ? Text(state.event!.eventId) : null,
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () async {
                    setEvent(Event event) =>
                        context.read<AppDataCubit>().setEvent(event);
                    event = await showModalBottomSheet(
                        context: context,
                        builder: (context) => const EventsCustomScrollView());
                    if (event != null) {
                      setEvent(event!);
                    }
                  },
                ),
                const Divider(),
                ListTile(
                  title: const Text('Currency'),
                  subtitle:
                      state.event != null ? Text(state.event!.currency) : null,
                ),
                const Divider(),
                ListTile(
                  title: const Text('Country'),
                  subtitle:
                      state.event != null ? Text(state.event!.country) : null,
                ),
                const Divider(),
                ListTile(
                  title: const Text('Logout'),
                  onTap: context.read<AppDataCubit>().logout,
                ),
              ],
            ),
            Expanded(
                child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                    onPressed: state.event != null
                        ? () async {
                            final replaceRoute =
                                context.replaceRoute(const HomeRoute());
                            await context
                                .read<AppDataCubit>()
                                .saveEvent(event!);
                            replaceRoute;
                          }
                        : null,
                    child: const Text('Save')),
                const SizedBox(height: 40.0),
              ],
            ))
          ],
        );
      }),
    );
  }
}
