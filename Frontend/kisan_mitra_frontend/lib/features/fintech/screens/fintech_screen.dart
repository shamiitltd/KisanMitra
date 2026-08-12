import 'package:flutter/material.dart';
import 'package:kisan_mitra_frontend/core/theme/theme.dart';
import 'package:kisan_mitra_frontend/core/network/api_service.dart';

class FintechScreen extends StatefulWidget {
  const FintechScreen({super.key});

  @override
  State<FintechScreen> createState() => _FintechScreenState();
}

class _FintechScreenState extends State<FintechScreen> {
  List<dynamic> schemes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadSchemes();
  }

  Future<void> loadSchemes() async {
    final data = await ApiService.fetchFintechSchemes();
    if (mounted) {
      setState(() {
        schemes = data;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgColor,
      appBar: AppBar(
        title: const Text('Fintech & Subsidies', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.bgColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // KCC Card Banner
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF2D1F00), Color(0xFF111111)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.primary),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Kisan Credit Card (KCC)', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold, fontSize: 16)),
                      Icon(Icons.credit_card, color: AppTheme.primary),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('Pre-Approved Credit Limit', style: TextStyle(color: AppTheme.textMuted, fontSize: 11)),
                  const Text('₹ 1,50,000', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Interest Rate: 4% p.a.', style: TextStyle(color: AppTheme.accent, fontSize: 11, fontWeight: FontWeight.bold)),
                      Text('Valid thru: 12/28', style: TextStyle(color: Colors.white70, fontSize: 11)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('Government Schemes & Subsidies', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            isLoading
                ? const Center(child: CircularProgressIndicator(color: AppTheme.primary))
                : Column(
                    children: schemes.map((sch) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppTheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.surfaceBorder),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    sch['title'],
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primary.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    sch['category'],
                                    style: const TextStyle(color: AppTheme.primary, fontSize: 10, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text('Benefit: ${sch['benefit']}', style: const TextStyle(color: AppTheme.accent, fontSize: 12, fontWeight: FontWeight.w600)),
                            const SizedBox(height: 4),
                            Text('Eligibility: ${sch['eligibility']}', style: const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
                            const SizedBox(height: 8),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.arrow_forward, size: 14, color: AppTheme.primary),
                                label: const Text('Apply Now', style: TextStyle(color: AppTheme.primary, fontSize: 11, fontWeight: FontWeight.bold)),
                              ),
                            )
                          ],
                        ),
                      );
                    }).toList(),
                  ),
          ],
        ),
      ),
    );
  }
}
