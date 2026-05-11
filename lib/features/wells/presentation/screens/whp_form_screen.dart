import 'package:flutter/material.dart';
import '../../../../shared/models/well_model.dart';
import '../widgets/well_status_card.dart';
import '../widgets/form_input_field.dart';
import '../../../../app/theme/app_colors.dart';

class WhpFormScreen extends StatefulWidget {
  final WellModel well;

  const WhpFormScreen({
    Key? key,
    required this.well,
  }) : super(key: key);

  @override
  State<WhpFormScreen> createState() => _WhpFormScreenState();
}

class _WhpFormScreenState extends State<WhpFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _tubingPressureController = TextEditingController();
  final TextEditingController _casingPressureController = TextEditingController();
  final TextEditingController _chokeSizeController = TextEditingController();
  final TextEditingController _flowRateController = TextEditingController();
  final TextEditingController _waterCutController = TextEditingController();

  int _completionPercentage = 0;

  @override
  void dispose() {
    _tubingPressureController.dispose();
    _casingPressureController.dispose();
    _chokeSizeController.dispose();
    _flowRateController.dispose();
    _waterCutController.dispose();
    super.dispose();
  }

  void _updateCompletionPercentage() {
    int filledFields = 0;
    const totalFields = 5;

    if (_tubingPressureController.text.isNotEmpty) filledFields++;
    if (_casingPressureController.text.isNotEmpty) filledFields++;
    if (_chokeSizeController.text.isNotEmpty) filledFields++;
    if (_flowRateController.text.isNotEmpty) filledFields++;
    if (_waterCutController.text.isNotEmpty) filledFields++;

    setState(() {
      _completionPercentage = ((filledFields / totalFields) * 100).round();
    });
  }

  void _onFieldChanged(String value) {
    _updateCompletionPercentage();
  }

  Future<void> _saveForm() async {
    if (_formKey.currentState!.validate()) {
      // TODO: Save form data to API
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Form saved successfully'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWithinRange = widget.well.distance <= 100;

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
          'WHP Recording',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '$_completionPercentage%',
                style: const TextStyle(
                  color: AppColors.primaryBlue,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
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
                        WellStatusCard(
                          well: widget.well,
                          isWithinRange: isWithinRange,
                        ),
                        const SizedBox(height: 32),
                        FormInputField(
                          label: 'Tubing Pressure (PSI)',
                          icon: Icons.speed,
                          controller: _tubingPressureController,
                          keyboardType: TextInputType.number,
                          hasCamera: true,
                          onChanged: _onFieldChanged,
                        ),
                        const SizedBox(height: 20),
                        FormInputField(
                          label: 'Casing Pressure (PSI)',
                          icon: Icons.speed,
                          controller: _casingPressureController,
                          keyboardType: TextInputType.number,
                          hasCamera: true,
                          onChanged: _onFieldChanged,
                        ),
                        const SizedBox(height: 20),
                        FormInputField(
                          label: 'Choke Size (1/64")',
                          icon: Icons.settings,
                          controller: _chokeSizeController,
                          keyboardType: TextInputType.number,
                          onChanged: _onFieldChanged,
                        ),
                        const SizedBox(height: 20),
                        FormInputField(
                          label: 'Flow Rate (BOPD)',
                          icon: Icons.trending_up,
                          controller: _flowRateController,
                          keyboardType: TextInputType.number,
                          onChanged: _onFieldChanged,
                        ),
                        const SizedBox(height: 20),
                        FormInputField(
                          label: 'Water Cut (%)',
                          icon: Icons.water_drop,
                          controller: _waterCutController,
                          keyboardType: TextInputType.number,
                          onChanged: _onFieldChanged,
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _saveForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Save Recording',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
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
