import 'package:flutter/material.dart';

class QuotationListScreen extends StatelessWidget {
  const QuotationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Mock Data
    final mockQuotations = [
      {
        'id': 1,
        'name': 'Kim Travel Co.',
        'date': '10 JUL 2024',
        'amount': '₩4,482,000',
        'status': 'Pending',
      },
      {
        'id': 2,
        'name': 'Lee Group',
        'date': '08 JUL 2024',
        'amount': '฿117,450',
        'status': 'Approved',
      },
      {
        'id': 3,
        'name': 'Nguyen Co',
        'date': '05 JUL 2024',
        'amount': '₫45,000,000',
        'status': 'Rejected',
      },
      {
        'id': 4,
        'name': 'Park Adventures',
        'date': '02 JUL 2024',
        'amount': '\$3,200',
        'status': 'Sent',
      },
    ];

    return Container(
      padding: const EdgeInsets.all(40),
      color: Colors.transparent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'ACTIVE QUOTATIONS',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w900,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text('CREATE QUOTE'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),

          Expanded(
            child: Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.3),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Table Header
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: _TableHeaderCell('CLIENT PARTNER'),
                      ),
                      Expanded(flex: 2, child: _TableHeaderCell('DATE')),
                      Expanded(flex: 2, child: _TableHeaderCell('VALUATION')),
                      Expanded(flex: 2, child: _TableHeaderCell('STATUS')),
                      Expanded(
                        flex: 1,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TableHeaderCell('ACTION'),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 32),

                  // Table Body
                  Expanded(
                    child: ListView.separated(
                      itemCount: mockQuotations.length,
                      separatorBuilder: (_, __) => Divider(
                        height: 24,
                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      ),
                      itemBuilder: (context, index) {
                        final q = mockQuotations[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: Text(
                                  q['name'] as String,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  q['date'] as String,
                                  style: TextStyle(
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.5),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  q['amount'] as String,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontWeight: FontWeight.w900,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: _StatusBadge(
                                    status: q['status'] as String,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      icon: Icon(
                                        Icons.visibility_outlined,
                                        color: theme.colorScheme.primary,
                                      ),
                                      onPressed: () {},
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.send_outlined,
                                        color: theme.colorScheme.primary,
                                      ),
                                      onPressed: () {},
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TableHeaderCell extends StatelessWidget {
  final String text;
  const _TableHeaderCell(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w900,
        letterSpacing: 2,
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.5),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'approved':
        bgColor = const Color(0xFFD1FAE5); // Emerald 100
        textColor = const Color(0xFF059669); // Emerald 600
        break;
      case 'rejected':
        bgColor = const Color(0xFFFFE4E6); // Rose 100
        textColor = const Color(0xFFE11D48); // Rose 600
        break;
      case 'sent':
        bgColor = const Color(0xFFDBEAFE); // Blue 100
        textColor = const Color(0xFF2563EB); // Blue 600
        break;
      case 'pending':
      default:
        bgColor = const Color(0xFFFEF3C7); // Amber 100
        textColor = const Color(0xFFD97706); // Amber 600
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: textColor.withValues(alpha: 0.2)),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}
