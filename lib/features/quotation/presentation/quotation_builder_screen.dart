import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'pdf_preview_screen.dart';
import '../bloc/quotation_bloc.dart';
import '../bloc/quotation_event.dart';
import '../bloc/quotation_state.dart';

class QuotationBuilderScreen extends StatelessWidget {
  const QuotationBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          QuotationBloc()..add(const QuotationLoadRequested('new')),
      child: const _QuotationBuilderView(),
    );
  }
}

class _QuotationBuilderView extends StatefulWidget {
  const _QuotationBuilderView();

  @override
  State<_QuotationBuilderView> createState() => _QuotationBuilderViewState();
}

class _QuotationBuilderViewState extends State<_QuotationBuilderView> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.of(context).size.width >= 1024;

    return BlocBuilder<QuotationBloc, QuotationState>(
      builder: (context, state) {
        if (state is QuotationLoading || state is QuotationInitial) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is QuotationError) {
          return Center(child: Text('Error: ${state.message}'));
        }

        final data = state as QuotationLoaded;

        final formContent = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Event Details',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            isDesktop
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'Event Title',
                          'e.g., Summer Incentive',
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildTextField(
                          'Client Name',
                          'Select Partner...',
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField('Event Title', 'e.g., Summer Incentive'),
                      const SizedBox(height: 16),
                      _buildTextField('Client Name', 'Select Partner...'),
                    ],
                  ),
            const SizedBox(height: 16),
            isDesktop
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'Destination',
                          'e.g., Chiang Mai',
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: _buildTextField('Start Date', 'DD/MM/YY'),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildTextField('End Date', 'DD/MM/YY'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField('Destination', 'e.g., Chiang Mai'),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField('Start Date', 'DD/MM/YY'),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildTextField('End Date', 'DD/MM/YY'),
                          ),
                        ],
                      ),
                    ],
                  ),
            const SizedBox(height: 16),
            isDesktop
                ? Row(
                    children: [
                      Expanded(child: _buildTextField('Number of Pax', '0')),
                      const SizedBox(width: 16),
                      Expanded(child: _buildPackageDropdown(theme)),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField('Number of Pax', '0'),
                      const SizedBox(height: 16),
                      _buildPackageDropdown(theme),
                    ],
                  ),
            const SizedBox(height: 48),
            Text(
              'Cost Items (Builder)',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            ...data.components.map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Expanded(flex: 2, child: Text(c['description'])),
                    Expanded(
                      child: Text(
                        '${c['netCost']} ${c['currency']}',
                        textAlign: TextAlign.right,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.grey,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 80,
              decoration: BoxDecoration(
                border: Border.all(
                  color: theme.colorScheme.primary.withValues(alpha: 0.2),
                  style: BorderStyle.none,
                ),
                borderRadius: BorderRadius.circular(16),
                color: theme.colorScheme.primary.withValues(alpha: 0.05),
              ),
              alignment: Alignment.center,
              child: TextButton.icon(
                onPressed: () {
                  _showAddComponentDialog(context);
                },
                icon: const Icon(Icons.add_circle_outline),
                label: const Text('Add Component (Hotel, Guide, Meals)'),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 60,
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.read<QuotationBloc>().add(
                    const QuotationCalculateRequested(
                      eventType: 'Corporate Incentive',
                      pax: 25,
                      nights: 4,
                      packageTier: 'Premium',
                      destinations: ['Seoul'],
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Calculating pricing via Backend API...'),
                    ),
                  );
                },
                icon: const Icon(Icons.cloud_sync_rounded),
                label: const Text('CALCULATE PRICING (API)'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.secondary,
                  foregroundColor: theme.colorScheme.onSecondary,
                ),
              ),
            ),
          ],
        );

        final leftPanel = Container(
          padding: EdgeInsets.all(isDesktop ? 32 : 16),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
          ),
          child: Form(
            key: _formKey,
            child: isDesktop
                ? SingleChildScrollView(child: formContent)
                : formContent,
          ),
        );

        final rightPanel = Column(
          children: [
            Container(
              padding: EdgeInsets.all(isDesktop ? 32 : 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary,
                    theme.colorScheme.primary.withValues(alpha: 0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'FINANCIAL SUMMARY',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: Colors.white70,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildSummaryRow(
                    'Base Exchange (KRW/THB)',
                    data.baseExchangeRate.toStringAsFixed(2),
                    isWhite: true,
                  ),
                  const Divider(color: Colors.white24, height: 32),
                  _buildSummaryRow(
                    'Total Net Cost',
                    '₩${data.totalNetCostkrw.toStringAsFixed(0)}',
                    isWhite: true,
                  ),
                  _buildSummaryRow(
                    'Suggested Margin',
                    '${data.marginPercentage}%',
                    isWhite: true,
                  ),
                  const Divider(color: Colors.white24, height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'GROSS TOTAL',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '₩${data.grossTotal.toStringAsFixed(0)}',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // -- AI MATCHING SECTION --
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.auto_awesome,
                                  size: 20,
                                  color: Colors.amber,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'AI Proposal Summary',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    color: Colors.amber,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.refresh,
                                size: 18,
                                color: Colors.amber,
                              ),
                              onPressed: () {
                                context.read<QuotationBloc>().add(
                                  const QuotationGenerateAiSummaryRequested(
                                    'Suggest a short summary for a premium corporate travel itinerary to Seoul.',
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          data.aiSummary ??
                              'Click refresh to generate an AI summary for this trip.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onPrimary.withValues(
                              alpha: 0.8,
                            ),
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (isDesktop) const Spacer() else const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 64,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: context.read<QuotationBloc>(),
                        child: const PdfPreviewScreen(),
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text('GENERATE PROPOSAL PDF'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.secondary,
                  foregroundColor: theme.colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 64,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                ),
                child: const Text('SAVE AS DRAFT'),
              ),
            ),
          ],
        );

        return Container(
          padding: EdgeInsets.all(isDesktop ? 40 : 16),
          color: Colors.transparent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'GENERATE QUOTATION',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w900,
                  fontSize: isDesktop ? null : 24,
                ),
              ),
              SizedBox(height: isDesktop ? 40 : 20),
              Expanded(
                child: isDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 3, child: leftPanel),
                          const SizedBox(width: 32),
                          Expanded(flex: 2, child: rightPanel),
                        ],
                      )
                    : SingleChildScrollView(
                        child: Column(
                          children: [
                            leftPanel,
                            const SizedBox(height: 32),
                            rightPanel,
                          ],
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPackageDropdown(ThemeData theme) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: 'Package Type',
        filled: true,
        fillColor: theme.colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
      items: [
        'Save',
        'Standard',
        'Premium',
        'Incentive',
        'Golf',
      ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: (val) {},
    );
  }

  void _showAddComponentDialog(BuildContext context) {
    final descController = TextEditingController();
    final costController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Add Component'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: descController,
                decoration: const InputDecoration(
                  labelText: 'Description (e.g. Hotel 3 nights)',
                ),
              ),
              TextField(
                controller: costController,
                decoration: const InputDecoration(labelText: 'Net Cost (THB)'),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final net = double.tryParse(costController.text) ?? 0;
                context.read<QuotationBloc>().add(
                  QuotationAddComponent(
                    description: descController.text,
                    netCost: net,
                    currency: 'THB',
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTextField(String label, String hint) {
    final theme = Theme.of(context);
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: theme.colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isWhite = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isWhite ? Colors.white70 : Colors.black54,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: isWhite ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
