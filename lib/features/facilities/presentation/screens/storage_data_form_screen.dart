import 'package:flutter/material.dart';
import '../../../../shared/models/facility_model.dart';
import '../widgets/facility_status_card.dart';
import '../../../wells/presentation/widgets/form_input_field.dart';
import '../../../../app/theme/app_colors.dart';

class StorageDataFormScreen extends StatefulWidget {
  final FacilityModel facility;

  const StorageDataFormScreen({
    Key? key,
    required this.facility,
  }) : super(key: key);

  @override
  State<StorageDataFormScreen> createState() => _StorageDataFormScreenState();
}

class _StorageDataFormScreenState extends State<StorageDataFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _tankLevelController = TextEditingController();
  final TextEditingController _capacityController = TextEditingController();
  final TextEditingController _vaporPressureController = TextEditingController();

  @override
  void dispose() {
    _tankLevelController.dispose();
    _capacityController.dispose();
    _vaporPressureController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      // TODO: Save form data to API
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Storage data submitted successfully'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWithinRange = widget.facility.distance <= 100;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Storage Data',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.black,
              AppColors.backgroundDark,
              AppColors.backgroundColor,
            ],
            stops: const [0.0, 0.4, 1.0],
          ),
        ),
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FacilityStatusCard(
                          facility: widget.facility,
                          isWithinRange: isWithinRange,
                        ),
                        const SizedBox(height: 32),
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: AppColors.cardColor.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: AppColors.textSecondary.withOpacity(0.1),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Tank Inventory',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 24),
                              FormInputField(
                                label: 'Tank Level (%)',
                                icon: Icons.percent,
                                controller: _tankLevelController,
                                keyboardType: TextInputType.number,
                              ),
                              const SizedBox(height: 20),
                              FormInputField(
                                label: 'Capacity (bbl)',
                                icon: Icons.inventory_2,
                                controller: _capacityController,
                                keyboardType: TextInputType.number,
                              ),
                              const SizedBox(height: 20),
                              FormInputField(
                                label: 'Vapor Pressure (psi)',
                                icon: Icons.compress,
                                controller: _vaporPressureController,
                                keyboardType: TextInputType.number,
                              ),
                              const SizedBox(height: 32),
                              SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: _submitForm,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primaryBlue,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: const Text(
                                    'Submit Storage Data',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
