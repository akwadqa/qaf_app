import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qaf/presentation/bloc/cuurencies/currencies_cubit.dart';
import 'package:qaf/presentation/bloc/events/events_cubit.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:auto_route/auto_route.dart';



class CurrenciesCustomScrollView extends StatelessWidget {
  const CurrenciesCustomScrollView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppCustomScrollView(
      title: AppLocalizations.of(context)!
          .selectACurrency,
      body: BlocBuilder<CurrenciesCubit, CurrenciesState>(
        builder: (context, state) {
          if (state is CurrenciesLoadInProgress) {
            return const SliverToBoxAdapter(
                child: Center(
                    child:
                    CircularProgressIndicator()));
          }
          if (state is CurrenciesLoadFailure) {
            return SliverToBoxAdapter(
                child: ErrorViewer(
                    errorText: state.error,
                    onRetryClicked: context
                        .read<CurrenciesCubit>()
                        .getCurrencies));
          }
          if (state is CurrenciesLoadEmpty) {
            return const SliverToBoxAdapter(
                child: NoElementsWidget());
          }
          return SliverList(
            delegate: SliverChildBuilderDelegate(
                    (context, index) => Column(
                  children: [
                    ListTile(
                      title: Text((state
                      as CurrenciesLoadSuccess)
                          .currencies[index]
                          .currencyId),
                      subtitle: state
                          .currencies[index]
                          .symbol != null ? Text(state
                          .currencies[index]
                          .symbol!) : null,
                      onTap: () =>
                          context.popRoute(state
                              .currencies[index]),
                    ),
                    if (index !=
                        state.currencies.length - 1)
                      const Divider(),
                  ],
                ),
                childCount:
                (state as CurrenciesLoadSuccess)
                    .currencies
                    .length),
          );
        },
      ),
    );
  }
}
