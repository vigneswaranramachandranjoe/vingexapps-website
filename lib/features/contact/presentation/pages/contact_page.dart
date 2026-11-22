import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/responsive/responsive_helpers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/layouts/main_layout.dart';
import '../../../../shared/widgets/section_container.dart';
import '../widgets/contact_conversation_section.dart';
import '../widgets/contact_cta.dart';
import '../widgets/contact_faq.dart';
import '../widgets/contact_form.dart';
import '../widgets/contact_hero.dart';
import '../widgets/contact_information.dart';

/// Complete, premium Contact Page for VingnxApps.
class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final GlobalKey _formKey = GlobalKey();

  void _scrollToForm() {
    if (_formKey.currentContext != null) {
      Scrollable.ensureVisible(
        _formKey.currentContext!,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final isTablet = context.isTablet;

    return MainLayout(
      transparentHeader: false,
      child: Column(
        children: [
          const ContactHero(),
          SectionContainer(
            backgroundColor: AppColors.surface,
            child: SlideIn(
              direction: SlideDirection.up,
              distance: 24,
              child: isMobile || isTablet
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const ContactInformation(),
                        AppSpacing.vXxl,
                        Container(
                          key: _formKey,
                          child: const ContactForm(),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(
                          flex: 5,
                          child: ContactInformation(),
                        ),
                        AppSpacing.hXxl,
                        Expanded(
                          flex: 6,
                          child: Container(
                            key: _formKey,
                            child: const ContactForm(),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          const ContactConversationSection(),
          const ContactFaqSection(),
          ContactCta(
            onStartConversation: _scrollToForm,
          ),
        ],
      ),
    );
  }
}
