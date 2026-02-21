import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/bike_provider.dart';
import '../../domain/entities/bike.dart';

class AddBikeScreen extends ConsumerStatefulWidget {
  const AddBikeScreen({super.key});

  @override
  ConsumerState<AddBikeScreen> createState() => _AddBikeScreenState();
}

class _AddBikeScreenState extends ConsumerState<AddBikeScreen> {
  final _formKey = GlobalKey<FormState>();

  final _brandCtrl = TextEditingController();
  final _modelCtrl = TextEditingController();
  final _yearCtrl = TextEditingController(text: DateTime.now().year.toString());
  final _colorCtrl = TextEditingController();
  final _regNoCtrl = TextEditingController();
  final _engineNoCtrl = TextEditingController();
  final _chassisNoCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  DateTime _purchaseDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Bike (Purchase)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _brandCtrl,
                decoration: const InputDecoration(labelText: 'Brand *'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                 controller: _modelCtrl,
                 decoration: const InputDecoration(labelText: 'Model *'),
                 validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                       controller: _yearCtrl,
                       decoration: const InputDecoration(labelText: 'Year *'),
                       keyboardType: TextInputType.number,
                       validator: (v) => v!.isEmpty ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                       controller: _colorCtrl,
                       decoration: const InputDecoration(labelText: 'Color'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                 controller: _regNoCtrl,
                 decoration: const InputDecoration(labelText: 'Registration No *'),
                 validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                       controller: _engineNoCtrl,
                       decoration: const InputDecoration(labelText: 'Engine No'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                       controller: _chassisNoCtrl,
                       decoration: const InputDecoration(labelText: 'Chassis No'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                 controller: _priceCtrl,
                 decoration: const InputDecoration(labelText: 'Purchase Price *'),
                 keyboardType: TextInputType.number,
                 validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              ListTile(
                 contentPadding: EdgeInsets.zero,
                 title: Text('Purchase Date: ${_purchaseDate.toLocal().toString().split(' ')[0]}'),
                 trailing: const Icon(Icons.calendar_today),
                 onTap: () async {
                   final dt = await showDatePicker(
                     context: context,
                     initialDate: _purchaseDate,
                     firstDate: DateTime(2000),
                     lastDate: DateTime.now(),
                   );
                   if (dt != null) {
                     setState(() => _purchaseDate = dt);
                   }
                 },
              ),
              const SizedBox(height: 16),
              TextFormField(
                 controller: _notesCtrl,
                 decoration: const InputDecoration(labelText: 'Initial Condition Notes'),
                 maxLines: 3,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final newBike = Bike(
                        brand: _brandCtrl.text,
                        model: _modelCtrl.text,
                        year: int.parse(_yearCtrl.text),
                        color: _colorCtrl.text,
                        registrationNo: _regNoCtrl.text,
                        engineNo: _engineNoCtrl.text,
                        chassisNo: _chassisNoCtrl.text,
                        purchasePrice: double.parse(_priceCtrl.text),
                        purchaseDate: _purchaseDate,
                        initialConditionNotes: _notesCtrl.text,
                        status: 'Available',
                      );
                      ref.read(bikesProvider.notifier).addBike(newBike);
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Save Purchase'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
