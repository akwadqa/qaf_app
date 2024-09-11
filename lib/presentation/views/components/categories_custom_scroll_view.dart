import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qaf/presentation/bloc/expenses/categories/categories_cubit.dart';
import 'package:qaf/presentation/views/components/components.dart';

class CategoriesCustomScrollView extends StatelessWidget {
  const CategoriesCustomScrollView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCustomScrollView(
      title: 'Categories',
      body: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, state) {
          if (state is CategoriesLoadInProgress) {
            return const SliverToBoxAdapter(
                child: Center(child: CircularProgressIndicator()));
          }
          if (state is CategoriesLoadFailure) {
            return SliverToBoxAdapter(
                child: ErrorViewer(
                    errorText: state.error,
                    onRetryClicked:
                        context.read<CategoriesCubit>().getCategories));
          }
          if (state is CategoriesLoadEmpty) {
            return const SliverToBoxAdapter(child: NoElementsWidget());
          }
          return SliverList(
            delegate: SliverChildBuilderDelegate(
                (context, index) => Column(
                      children: [
                        ListTile(
                          title: Text(
                              (state).categories[index].expenseClaimTypeId),
                          onTap: () =>
                              context.maybePop(state.categories[index]),
                        ),
                        if (index != state.categories.length - 1)
                          const Divider(),
                      ],
                    ),
                childCount: (state as CategoriesLoadSuccess).categories.length),
          );
        },
      ),
    );
  }
}
