import 'package:flutter/material.dart';
import '../models/recipe.dart';

class RecipeFormPage extends StatefulWidget {
  final Recipe? recipe;
  final Function(Recipe) onSave;

  const RecipeFormPage({super.key, this.recipe, required this.onSave});

  @override
  State<RecipeFormPage> createState() => _RecipeFormPageState();
}

class _RecipeFormPageState extends State<RecipeFormPage> {
  final _formKey = GlobalKey<FormState>();
  late String _title;
  late String _description;
  late int _calories;

  @override
  void initState() {
    super.initState();
    _title = widget.recipe?.title ?? '';
    _description = widget.recipe?.description ?? '';
    _calories = widget.recipe?.calories ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.recipe == null ? 'Add Recipe' : 'Edit Recipe'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _title,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter title' : null,
                onSaved: (value) => _title = value!,
              ),
              const SizedBox(height: 10),
              TextFormField(
                initialValue: _description,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter description' : null,
                onSaved: (value) => _description = value!,
              ),
              const SizedBox(height: 10),
              TextFormField(
                initialValue: _calories.toString(),
                decoration: const InputDecoration(labelText: 'Calories'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                value == null || value.isEmpty ? 'Enter calories' : null,
                onSaved: (value) => _calories = int.parse(value!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    Recipe newRecipe = Recipe(
                      id: widget.recipe?.id ?? 0,
                      title: _title,
                      description: _description,
                      calories: _calories,
                    );
                    widget.onSave(newRecipe);
                    Navigator.pop(context);
                  }
                },
                child: Text(widget.recipe == null ? 'Add' : 'Update'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
