import 'package:apex_flutter/components/homescreencomponents/appbarcomponent.dart';
import 'package:apex_flutter/components/homescreencomponents/balancedisplay.dart';
import 'package:apex_flutter/components/homescreencomponents/infocardwidget.dart';
import 'package:apex_flutter/components/homescreencomponents/paywithmpesabutton.dart';
import 'package:apex_flutter/components/homescreencomponents/propertycomponent.dart';
import 'package:apex_flutter/components/homescreencomponents/sectionheader.dart';
import 'package:apex_flutter/components/homescreencomponents/transactionitem.dart';
import 'package:apex_flutter/constants/appcolors.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final bool _smsRemindersActive = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // Get theme-aware colors
    final textSecondary = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor, // Uses theme
      body: CustomScrollView(
        slivers: [
          const AppTopBar(title: 'APEX', avatarImageUrl: 'https://...'),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              20,
              24,
              20,
              20,
            ), // Removed bottom padding for nav
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const BalanceDisplay(
                  label: 'CURRENT BALANCE',
                  amount: '84,200',
                  currency: 'KES',
                  decimalPart: '.00',
                ),
                const SizedBox(height: 20),

                Row(
                  children: [
                    const Expanded(
                      child: InfoCard(
                        label: 'NEXT DUE DATE',
                        value: 'Oct 05, 2023',
                        badge: Row(
                          children: [
                            Icon(
                              Icons.warning_rounded,
                              color: AppColors.brandGreenLight,
                              size: 14,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '5 DAYS REMAINING',
                              style: TextStyle(
                                color: AppColors.brandGreenLight,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        backgroundIcon: Icons.event_available_outlined,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: PropertyCard(
                        unitName: 'Unit 402, Highcrest',
                        location: 'Riverwood Estate, Nairobi',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),

                GradientButton(
                  text: 'Pay via M-Pesa',
                  icon: Icons.payments_rounded,
                  gradientColors: const [
                    AppColors.brandGreen,
                    Color(0xFF2E9962),
                  ],
                  onTap: () {},
                ),
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    'INITIATES INSTANT STK PUSH TO REGISTERED NUMBER',
                    style: TextStyle(
                      color: textSecondary, // Uses theme
                      fontSize: 9,
                      letterSpacing: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 28),

                // Row(
                //   children: [
                //     const Expanded(
                //       child: ActionCard(
                //         icon: Icons.sms_outlined,
                //         iconColor: AppColors.brandGreen,
                //         title: 'Automated SMS Reminders',
                //         subtitle: 'Toggle weekly notifications for rent and utility billing.',
                //         trailingWidget: CustomToggle(
                //           value: true, // Will be connected to state
                //           onChanged: null,
                //         ),
                //       ),
                //     ),
                //     const SizedBox(width: 12),
                //     const Expanded(
                //       child: ActionCard(
                //         icon: Icons.description_outlined,
                //         iconColor: AppColors.brandGreenLight,
                //         title: 'Compliance Documents',
                //         subtitle: 'View your KRA-verified lease and DPA 2019 certifications.',
                //         trailingText: '3 FILES',
                //       ),
                //     ),
                //   ],
                // ),
                const SizedBox(height: 32),

                const SectionHeader(
                  title: 'Activity',
                  actionText: 'VIEW HISTORY',
                ),
                const SizedBox(height: 16),

                TransactionItem(
                  icon: Icons.check_circle_outline,
                  iconColor: AppColors.brandGreen,
                  title: 'Rent Payment - September',
                  subtitle: 'M-Pesa Ref: RKL892JKS2',
                  amount: 'KES 84,200',
                  date: 'Sep 01',
                ),
                const SizedBox(height: 10),

                TransactionItem(
                  icon: Icons.bolt,
                  iconColor: AppColors.brandGreenLight,
                  title: 'Utilities (Water/Elec)',
                  subtitle: 'Pending Processing',
                  amount: 'KES 4,150',
                  status: 'Pending',
                  statusColor: AppColors.brandGreenLight,
                ),
                const SizedBox(height: 28),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
