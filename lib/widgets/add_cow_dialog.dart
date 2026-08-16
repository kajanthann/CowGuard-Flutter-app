import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/constants.dart';

class AddCowDialog extends StatefulWidget {
  const AddCowDialog({super.key});

  @override
  State<AddCowDialog> createState() => _AddCowDialogState();
}

class _AddCowDialogState extends State<AddCowDialog> {
  final _formKey = GlobalKey<FormState>();
  final _cowIdCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _breedCtrl = TextEditingController();
  final _deviceIdCtrl = TextEditingController();

  bool _loading = false;

  @override
  void dispose() {
    _cowIdCtrl.dispose();
    _nameCtrl.dispose();
    _breedCtrl.dispose();
    _deviceIdCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    final provider = Provider.of<AppProvider>(context, listen: false);
    final success = await provider.addCow(
      cowId: _cowIdCtrl.text.trim(),
      name: _nameCtrl.text.trim(),
      breed: _breedCtrl.text.trim(),
      deviceId: _deviceIdCtrl.text.trim(),
    );

    if (!mounted) return;
    setState(() => _loading = false);

    if (success) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('🐄 Cow added successfully!'),
          backgroundColor: AppColors.primary,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Add New Cow',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              /// Cow ID
              TextFormField(
                controller: _cowIdCtrl,
                decoration: InputDecoration(
                  labelText: 'Cow ID (e.g. COW06)',
                  prefixIcon: const Icon(Icons.tag, size: 18),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter Cow ID' : null,
              ),
              const SizedBox(height: 12),

              /// Name
              TextFormField(
                controller: _nameCtrl,
                decoration: InputDecoration(
                  labelText: 'Cow Name',
                  prefixIcon: const Icon(Icons.pets, size: 18),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter Cow Name' : null,
              ),
              const SizedBox(height: 12),

              /// Breed
              TextFormField(
                controller: _breedCtrl,
                decoration: InputDecoration(
                  labelText: 'Breed (e.g. Jersey, Holstein)',
                  prefixIcon: const Icon(Icons.category_outlined, size: 18),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
              ),
              const SizedBox(height: 12),

              /// Device ID
              TextFormField(
                controller: _deviceIdCtrl,
                decoration: InputDecoration(
                  labelText: 'Device ID (e.g. COW06)',
                  prefixIcon: const Icon(Icons.sensors, size: 18),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter Device ID' : null,
              ),
              const SizedBox(height: 20),

              /// Submit button
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: _loading ? null : _submit,
                  child: _loading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                      : const Text(
                          'Add Cow',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
