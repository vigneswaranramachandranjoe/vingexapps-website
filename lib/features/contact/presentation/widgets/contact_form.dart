import 'package:flutter/material.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../data/contact_service.dart';
import '../../models/contact_inquiry_model.dart';

class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _companyController = TextEditingController();
  final _messageController = TextEditingController();

  String _selectedProjectType = 'Mobile Application';
  String _selectedBudgetRange = 'Not decided yet';
  String _selectedTimeline = 'Within 1 month';

  bool _isSubmitting = false;
  ContactInquiryResult? _submissionResult;

  final ContactService _contactService = ContactService();

  static const List<String> projectTypes = [
    'Mobile Application',
    'Web Application',
    'Custom Software',
    'AI / Machine Learning',
    'UI/UX Design',
    'Business Automation',
    'API Integration',
    'Other',
  ];

  static const List<String> budgetRanges = [
    'Not decided yet',
    'Under ₹25,000',
    '₹25,000 – ₹50,000',
    '₹50,000 – ₹1,00,000',
    '₹1,00,000 – ₹3,00,000',
    '₹3,00,000+',
    'Other',
  ];

  static const List<String> projectTimelines = [
    'ASAP',
    'Within 1 month',
    '1–3 months',
    '3–6 months',
    'Flexible',
  ];

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _companyController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
      _submissionResult = null;
    });

    final inquiry = ContactInquiryModel(
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      companyName: _companyController.text.trim().isEmpty ? null : _companyController.text.trim(),
      projectType: _selectedProjectType,
      budgetRange: _selectedBudgetRange,
      projectTimeline: _selectedTimeline,
      message: _messageController.text.trim(),
    );

    final result = await _contactService.submitInquiry(inquiry);

    if (mounted) {
      setState(() {
        _isSubmitting = false;
        _submissionResult = result;
      });

      if (result.isSuccess) {
        _formKey.currentState!.reset();
        _fullNameController.clear();
        _emailController.clear();
        _companyController.clear();
        _messageController.clear();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.03),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PROJECT INQUIRY FORM',
              style: AppTypography.eyebrow.copyWith(
                color: AppColors.accent,
              ),
            ),
            AppSpacing.vLg,

            // Full Name & Email Row
            if (isMobile) ...[
              _buildTextField(
                label: 'Full Name *',
                controller: _fullNameController,
                hintText: 'John Doe',
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Please enter your full name.';
                  }
                  return null;
                },
              ),
              AppSpacing.vLg,
              _buildTextField(
                label: 'Email Address *',
                controller: _emailController,
                hintText: 'john@example.com',
                keyboardType: TextInputType.emailAddress,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Please enter your email address.';
                  }
                  final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
                  if (!emailRegex.hasMatch(val.trim())) {
                    return 'Please enter a valid email address.';
                  }
                  return null;
                },
              ),
            ] else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildTextField(
                      label: 'Full Name *',
                      controller: _fullNameController,
                      hintText: 'John Doe',
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return 'Please enter your full name.';
                        }
                        return null;
                      },
                    ),
                  ),
                  AppSpacing.hLg,
                  Expanded(
                    child: _buildTextField(
                      label: 'Email Address *',
                      controller: _emailController,
                      hintText: 'john@example.com',
                      keyboardType: TextInputType.emailAddress,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return 'Please enter your email address.';
                        }
                        final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
                        if (!emailRegex.hasMatch(val.trim())) {
                          return 'Please enter a valid email address.';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ],
            AppSpacing.vLg,

            // Company Name & Project Type Dropdown
            if (isMobile) ...[
              _buildTextField(
                label: 'Company Name (Optional)',
                controller: _companyController,
                hintText: 'Acme Corporation',
              ),
              AppSpacing.vLg,
              _buildDropdownField(
                label: 'Project Type',
                value: _selectedProjectType,
                items: projectTypes,
                onChanged: (val) {
                  if (val != null) setState(() => _selectedProjectType = val);
                },
              ),
            ] else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildTextField(
                      label: 'Company Name (Optional)',
                      controller: _companyController,
                      hintText: 'Acme Corporation',
                    ),
                  ),
                  AppSpacing.hLg,
                  Expanded(
                    child: _buildDropdownField(
                      label: 'Project Type',
                      value: _selectedProjectType,
                      items: projectTypes,
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedProjectType = val);
                      },
                    ),
                  ),
                ],
              ),
            ],
            AppSpacing.vLg,

            // Budget Range & Project Timeline
            if (isMobile) ...[
              _buildDropdownField(
                label: 'Budget Range (Optional)',
                value: _selectedBudgetRange,
                items: budgetRanges,
                onChanged: (val) {
                  if (val != null) setState(() => _selectedBudgetRange = val);
                },
              ),
              AppSpacing.vLg,
              _buildDropdownField(
                label: 'Project Timeline',
                value: _selectedTimeline,
                items: projectTimelines,
                onChanged: (val) {
                  if (val != null) setState(() => _selectedTimeline = val);
                },
              ),
            ] else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildDropdownField(
                      label: 'Budget Range (Optional)',
                      value: _selectedBudgetRange,
                      items: budgetRanges,
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedBudgetRange = val);
                      },
                    ),
                  ),
                  AppSpacing.hLg,
                  Expanded(
                    child: _buildDropdownField(
                      label: 'Project Timeline',
                      value: _selectedTimeline,
                      items: projectTimelines,
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedTimeline = val);
                      },
                    ),
                  ),
                ],
              ),
            ],
            AppSpacing.vLg,

            // Message Field
            _buildTextField(
              label: 'Message *',
              controller: _messageController,
              hintText: 'Tell us about your project, goals, requirements, or ideas...',
              maxLines: 5,
              validator: (val) {
                if (val == null || val.trim().isEmpty) {
                  return 'Please tell us about your project requirements.';
                }
                return null;
              },
            ),
            AppSpacing.vXxl,

            // Submission Result Banner Feedback
            if (_submissionResult != null) ...[
              _buildResultBanner(_submissionResult!),
              AppSpacing.vLg,
            ],

            // Submit Button
            PrimaryButton(
              text: 'Send Inquiry',
              trailingIcon: AppIcons.arrowRight,
              size: AppButtonSize.large,
              isLoading: _isSubmitting,
              fullWidth: isMobile,
              onPressed: _isSubmitting ? null : _handleSubmit,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hintText,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.bodySmall.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryText,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.primaryText),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTypography.bodySmall.copyWith(color: AppColors.mutedText),
            filled: true,
            fillColor: AppColors.background,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: AppColors.border, width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: AppColors.border, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.bodySmall.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryText,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          onChanged: onChanged,
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: AppTypography.bodySmall.copyWith(color: AppColors.primaryText),
              ),
            );
          }).toList(),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.background,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: AppColors.border, width: 1),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: AppColors.border, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultBanner(ContactInquiryResult result) {
    final bgColor = result.isSuccess ? AppColors.accentLight : const Color(0xFFFEE2E2);
    final borderColor = result.isSuccess ? AppColors.accent : Colors.redAccent;
    final textColor = result.isSuccess ? AppColors.accentDark : Colors.red;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        children: [
          Icon(
            result.isSuccess ? Icons.check_circle_outline : Icons.error_outline,
            color: borderColor,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              result.message,
              style: AppTypography.bodySmall.copyWith(
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
