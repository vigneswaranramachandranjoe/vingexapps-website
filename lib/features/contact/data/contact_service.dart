import '../models/contact_inquiry_model.dart';

class ContactInquiryResult {
  final bool isSuccess;
  final String message;
  final bool isBackendConfigured;

  const ContactInquiryResult({
    required this.isSuccess,
    required this.message,
    this.isBackendConfigured = false,
  });
}

/// Abstract contact service interface and client implementation.
/// Handles contact inquiry submissions with clean backend decoupling.
class ContactService {
  /// Toggle to true when backend API / email endpoint is connected
  static const bool isBackendConnected = false;

  Future<ContactInquiryResult> submitInquiry(ContactInquiryModel inquiry) async {
    // Simulate brief network delay for smooth UX transition
    await Future.delayed(const Duration(milliseconds: 1200));

    if (isBackendConnected) {
      // Future API Call implementation (e.g. REST API, Supabase, Firebase)
      return const ContactInquiryResult(
        isSuccess: true,
        message: 'Thank you! Your project inquiry has been successfully sent.',
        isBackendConfigured: true,
      );
    } else {
      // Client-side simulation mode before live API keys are provided
      return const ContactInquiryResult(
        isSuccess: true,
        message: 'Your inquiry details have been processed. (Note: Live API endpoint pending backend configuration).',
        isBackendConfigured: false,
      );
    }
  }
}
