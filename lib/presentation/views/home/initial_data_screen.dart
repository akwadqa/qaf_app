import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/theme/app_colors.dart';

class InitialDataScreen extends StatelessWidget {
  const InitialDataScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 2,
              child: SvgPicture.asset(AppConstants.buildings)
          ),
          ListTile(
            title: Text(AppLocalizations.of(context)!.selectEvent),
            subtitle: const Text('Dimond League Qatar'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: (){
              showModalBottomSheet(
                  context: context,
                  builder: (context) => CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                          child: Column(
                            children: [
                              const SizedBox(height: 40),
                              Text(
                                  AppLocalizations.of(context)!.selectEvent,
                                  style: const TextStyle(fontSize: 22.0, color: AppColors.primary, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 20),
                            ],
                          )),
                      SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => Column(
                            children: [
                              ListTile(title: Text(index.toString())),
                              if(index != 10 - 1) const Divider(),
                            ],
                          ),
                          childCount: 10
                        ),
                      ),
                    ],
                  )
              );
            },
          ),
          const Divider(),
          ListTile(
            title: Text(AppLocalizations.of(context)!.currency),
            subtitle: const Text('Qatari Riyal'),
          ),
          const Divider(),
          ListTile(
            title: Text(AppLocalizations.of(context)!.country),
            subtitle: const Text('Qatar'),
          ),
          Expanded(child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                  onPressed: (){},
                  child: Text(AppLocalizations.of(context)!.save)
              ),
              const SizedBox(height: 40.0),
            ],
          ))
        ],
      ),
    );
  }
}
