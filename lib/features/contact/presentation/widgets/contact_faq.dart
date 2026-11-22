import 'package:flutter/material.dart';
import '../../../../core/animations/animation_widgets.dart';
import '../../../../core/animations/app_animations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/section_container.dart';
import '../../../../shared/widgets/section_heading.dart';

class FaqItemData {
  final String question;
  final String answer;

  const FaqItemData({
    required this.question,
    required this.answer,
  });
}

/// Contact Page Minimal FAQ Accordion Section.
class ContactFaqSection extends StatelessWidget {
  const ContactFaqSection({super.key});

  static const List<FaqItemData> faqs = [
    FaqItemData(
      question: 'What types of projects do you work on?',
      answer: 'We develop mobile applications, web platforms, custom enterprise software, AI integrations, UI/UX product designs, and automated business workflows.',
    ),
    FaqItemData(
      question: 'Do you develop mobile applications for Android and iOS?',
      answer: 'Yes, we build modern cross-platform mobile applications using Flutter and Dart that run natively on both Android and iOS with high performance.',
    ),
    FaqItemData(
      question: 'Can you build custom software for my business?',
      answer: 'Yes, we build custom business tools, internal management software, operational dashboards, and backend platforms tailored specifically to your workflows.',
    ),
    FaqItemData(
      question: 'Do you work with startups and small businesses?',
      answer: 'Yes, we partner with companies of all sizes—from early-stage startups and growing businesses to established enterprises seeking custom software.',
    ),
    FaqItemData(
      question: 'How does the development process work?',
      answer: 'We follow a transparent 5-step process: Discovery, Planning & Design, Development, Delivery, and Continuous Improvement.',
    ),
    FaqItemData(
      question: 'How can I get a project estimate?',
      answer: 'Fill out our project inquiry form above or reach out via email. We will review your goals and schedule an introductory conversation to discuss scope and details.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      backgroundColor: AppColors.surface,
      child: SlideIn(
        direction: SlideDirection.up,
        distance: 24,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeading(
              eyebrow: 'FREQUENTLY ASKED QUESTIONS',
              title: 'Common Questions',
              description: 'Answers to common questions about our technical capabilities and working process.',
            ),
            AppSpacing.vXxl,
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
              child: Column(
                children: List.generate(faqs.length, (index) {
                  return _FaqAccordionTile(item: faqs[index]);
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FaqAccordionTile extends StatefulWidget {
  final FaqItemData item;

  const _FaqAccordionTile({required this.item});

  @override
  State<_FaqAccordionTile> createState() => _FaqAccordionTileState();
}

class _FaqAccordionTileState extends State<_FaqAccordionTile> {
  bool _isExpanded = false;
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => setState(() => _isExpanded = !_isExpanded),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.border, width: 1),
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      widget.item.question,
                      style: AppTypography.h3.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: _isHovered || _isExpanded ? AppColors.accent : AppColors.primaryText,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.25 : 0.0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.chevron_right,
                      size: 22,
                      color: _isHovered || _isExpanded ? AppColors.accent : AppColors.secondaryText,
                    ),
                  ),
                ],
              ),
              AnimatedCrossFade(
                firstChild: const SizedBox(width: double.infinity),
                secondChild: Padding(
                  padding: const EdgeInsets.only(top: 14, right: 24),
                  child: Text(
                    widget.item.answer,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.secondaryText,
                      height: 1.6,
                    ),
                  ),
                ),
                crossFadeState: _isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 200),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
