import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/item.dart';
import '../cubit/create_item_cubit.dart';
import '../cubit/create_item_state.dart';
import '../cubit/items_cubit.dart';
import '../widgets/photo_picker_field.dart';

// ============================================
// SCREEN: CreateItemScreen
// Formulario para crear un nuevo elemento de tu dominio — valida con
// FormBuilder y envía con CreateItemCubit. Mismo patrón de semana 7-9.
// ============================================
//
// NOTA PARA EL APRENDIZ:
// Este archivo ya está completo — no necesitas modificarlo.
class CreateItemScreen extends StatefulWidget {
  const CreateItemScreen({super.key});

  @override
  State<CreateItemScreen> createState() => _CreateItemScreenState();
}

class _CreateItemScreenState extends State<CreateItemScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  String? _photoPath;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.createItem)),
      body: BlocConsumer<CreateItemCubit, CreateItemState>(
        listener: (context, state) {
          if (state is CreateItemFailure) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.createError)));
          }
          if (state is CreateItemSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.itemCreated)),
            );
            context.read<ItemsCubit>().fetchItems();
            Navigator.of(context).pop();
          }
        },
        builder: (context, state) {
          final isLoading = state is CreateItemSubmitting;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: FormBuilder(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  PhotoPickerField(
                    onTakePhoto: context.read<CreateItemCubit>().takePhoto,
                    onPickFromGallery: context.read<CreateItemCubit>().pickFromGallery,
                    onChanged: (path) => _photoPath = path,
                  ),
                  const SizedBox(height: 12),
                  FormBuilderTextField(
                    name: 'name',
                    decoration: InputDecoration(labelText: l10n.name),
                    enabled: !isLoading,
                    validator:
                        FormBuilderValidators.required(errorText: l10n.nameRequired),
                  ),
                  const SizedBox(height: 12),
                  FormBuilderTextField(
                    name: 'description',
                    decoration: InputDecoration(labelText: l10n.description),
                    enabled: !isLoading,
                    maxLines: 3,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(errorText: l10n.descriptionRequired),
                      FormBuilderValidators.minLength(10, errorText: l10n.minLength(10)),
                    ]),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () {
                            if (_formKey.currentState!.saveAndValidate()) {
                              final values = _formKey.currentState!.value;
                              final item = Item(
                                id: '',
                                name: values['name'] as String,
                                description: values['description'] as String,
                                photoPath: _photoPath,
                              );
                              context.read<CreateItemCubit>().submit(item);
                            }
                          },
                    child: isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.create),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
