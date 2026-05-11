import 'package:flutter/material.dart';
import '../../../../shared/models/facility_model.dart';
import '../../../../shared/models/facility_form_model.dart';
import '../widgets/facility_status_card.dart';
import '../widgets/facility_form_list_item.dart';
import 'storage_data_form_screen.dart';
import '../../../../app/theme/app_colors.dart';

class FacilityDetailScreen extends StatefulWidget {
  final FacilityModel facility;

  const FacilityDetailScreen({
    Key? key,
    required this.facility,
  }) : super(key: key);

  @override
  State<FacilityDetailScreen> createState() => _FacilityDetailScreenState();
}

class _FacilityDetailScreenState extends State<FacilityDetailScreen> {
  late List<FacilityFormModel> _forms;
  late bool _isWithinRange;

  @override
  void initState() {
    super.initState();
    _forms = FacilityFormModel.mockList();
    _isWithinRange = widget.facility.distance <= 100; // Within 100 meters
  }

  void _onFormTap(FacilityFormModel form) {
    if (!_isWithinRange) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You must be within range to access forms'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    // Navigate to specific facility form based on form ID
    if (form.id == '2') {
      // Storage Data form
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => StorageDataFormScreen(facility: widget.facility),
        ),
      );
    } else {
      // TODO: Add other facility form screens
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${form.name} form coming soon')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.facility.name,
          style: const TextStyle(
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: FacilityStatusCard(
                  facility: widget.facility,
                  isWithinRange: _isWithinRange,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Available Forms',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _forms.length,
                  itemBuilder: (context, index) {
                    return FacilityFormListItem(
                      form: _forms[index],
                      isLocked: !_isWithinRange,
                      onTap: () => _onFormTap(_forms[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
