import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';
import 'package:qaf/domain/entities/currency.dart';
import 'package:qaf/presentation/bloc/app_data/app_data_cubit.dart';
import 'package:qaf/presentation/views/components/components.dart';
import 'package:queen_validators/queen_validators.dart';
import 'package:qaf/global/extensions.dart';

part 'add_expense_state.dart';

class AddExpenseCubit extends Cubit<AddExpenseState> {
  AddExpenseCubit(this._appDataCubit) : super(AddExpenseInitial()){
    _eventName = _appDataCubit.state.event!.subject;
    _currencyController.text = _appDataCubit.state.event!.currency;
    _currencyExchangeController.text = _appDataCubit.state.event!.currencyExchange.toString();
    _expenseDateController.text = DateTime.now().formattedDate;
  }

  final AppDataCubit _appDataCubit;

  final GlobalKey<FormState> _formKey = GlobalKey();
  GlobalKey get formKey => _formKey;

  late String _eventName;
  String get eventName => _eventName;
  XFile? _image;

  String? Function(String?)? validator(BuildContext context) => qValidator([IsRequired(AppLocalizations.of(context)!.required)]);

  String? Function(XFile?)? imageValidator(BuildContext context) => (XFile? image){
    if(image == null){
      return AppLocalizations.of(context)!.required;
    }
  };

  void onSavedImage(value) => _image = value;

  final TextEditingController _expenseDateController = TextEditingController();
  final TextEditingController _currencyController = TextEditingController();
  final TextEditingController _currencyExchangeController = TextEditingController();

  TextEditingController get expenseDateController => _expenseDateController;
  TextEditingController get currencyController => _currencyController;
  TextEditingController get currencyExchangeController => _currencyExchangeController;

  Future<void> onExpenseDateTapped(BuildContext context) async {
    DateTime? date = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(DateTime.now().year - 10), lastDate: DateTime(DateTime.now().year + 10));
    if(date != null){
      _expenseDateController.text = date.formattedDate;
    }
  }

  Future<void> onCurrencyTapped(BuildContext context) async {
    Currency? currency = await showModalBottomSheet(
        context: context,
        builder: (context) =>
        const CurrenciesCustomScrollView());
    if (currency != null) {
      _currencyController.text = currency.currencyId;
      _currencyExchangeController.text = currency.exchangeRate!.toString();
    }
  }
}
