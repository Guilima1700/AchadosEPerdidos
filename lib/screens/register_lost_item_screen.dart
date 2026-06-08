import 'package:flutter/material.dart';
import 'package:me_pdm/app_state.dart';
import 'package:me_pdm/models/lost_found_item.dart';

class RegisterLostItemScreen extends StatefulWidget {
  const RegisterLostItemScreen({super.key});

  @override
  State<RegisterLostItemScreen> createState() => _RegisterLostItemScreenState();
}

class _RegisterLostItemScreenState extends State<RegisterLostItemScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final locationController = TextEditingController();
  final dateController = TextEditingController();
  final categoryController = TextEditingController();

  String selectedPriority = 'Média';

  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    locationController.dispose();
    dateController.dispose();
    categoryController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final appState = AppStateScope.of(context);

      final item = LostFoundItem(
        name: nameController.text.trim(),
        description: descriptionController.text.trim(),
        location: locationController.text.trim(),
        date: dateController.text.trim(),
        status: 'Perdido',
        category: categoryController.text.trim(),
        imageUrl: 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800',
        registeredBy: appState.currentUser.name,
        priority: selectedPriority,
        isFavorite: false,
        isResolved: false,
      );

      appState.addItem(item);
      appState.addCategory(item.category);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Objeto perdido cadastrado com sucesso!')),
      );

      Navigator.pop(context, item);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastrar objeto perdido'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFEFFCF8),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFD1FAE5)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Registrar item perdido',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Preencha as informações principais para ajudar outros usuários a identificar o objeto.',
                    style: TextStyle(color: Color(0xFF64748B)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: nameController,
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Informe o nome do objeto' : null,
                    decoration: const InputDecoration(
                      labelText: 'Nome do objeto',
                      prefixIcon: Icon(Icons.inventory_2_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: descriptionController,
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Informe a descrição' : null,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Descrição',
                      prefixIcon: Icon(Icons.description_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: locationController,
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Informe o local aproximado' : null,
                    decoration: const InputDecoration(
                      labelText: 'Local aproximado',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: dateController,
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Informe a data aproximada' : null,
                    decoration: const InputDecoration(
                      labelText: 'Data aproximada',
                      prefixIcon: Icon(Icons.calendar_today_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: appState.categories.contains(categoryController.text) &&
                            categoryController.text.isNotEmpty
                        ? categoryController.text
                        : null,
                    items: appState.categories
                        .map(
                          (category) => DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      categoryController.text = value ?? '';
                    },
                    decoration: const InputDecoration(
                      labelText: 'Categoria',
                      prefixIcon: Icon(Icons.category_outlined),
                    ),
                    validator: (_) => categoryController.text.trim().isEmpty
                        ? 'Informe a categoria'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: categoryController,
                    decoration: const InputDecoration(
                      labelText: 'Ou digite uma nova categoria',
                      prefixIcon: Icon(Icons.edit_note_rounded),
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: selectedPriority,
                    items: const [
                      DropdownMenuItem(value: 'Alta', child: Text('Alta')),
                      DropdownMenuItem(value: 'Média', child: Text('Média')),
                      DropdownMenuItem(value: 'Baixa', child: Text('Baixa')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedPriority = value ?? 'Média';
                      });
                    },
                    decoration: const InputDecoration(
                      labelText: 'Prioridade',
                      prefixIcon: Icon(Icons.flag_outlined),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Salvar cadastro'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}