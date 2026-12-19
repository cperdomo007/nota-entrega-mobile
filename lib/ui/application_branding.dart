import 'package:flutter/material.dart';

import '../domain/company_logo.dart';

/// Identidad de Nota Entrega junto a la marca de Sumisistemas.
class ApplicationBranding extends StatelessWidget {
  const ApplicationBranding({
    super.key,
    this.compact = false,
    this.logoDataUrl,
  });

  final bool compact;
  final Object? logoDataUrl;

  @override
  Widget build(BuildContext context) {
    final logo = companyLogoBytes(logoDataUrl);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.receipt_long, size: compact ? 28 : 64),
        SizedBox(width: compact ? 8 : 16),
        if (compact) ...[
          Expanded(
            child: Text(
              'Nota Entrega',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          const SizedBox(width: 8),
        ],
        if (!compact || logo != null)
          Flexible(
            flex: compact ? 0 : 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: ColoredBox(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: logo == null
                      ? Image.asset(
                          'assets/branding/sumisistemas.jpg',
                          width: compact ? 96 : 280,
                          height: compact ? 44 : 124,
                          fit: BoxFit.contain,
                          semanticLabel: 'Sumisistemas, C.A.',
                        )
                      : Image.memory(
                          logo,
                          width: 96,
                          height: 44,
                          fit: BoxFit.contain,
                          semanticLabel: 'Logo de la empresa',
                          errorBuilder: (_, _, _) => const SizedBox.shrink(),
                        ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
