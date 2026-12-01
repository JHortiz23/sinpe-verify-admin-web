import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sinpe_verify_admin_web/application/theme/theme.dart';

/// Buscador de 40 px de alto: lupa, texto y botón para limpiar cuando hay
/// texto escrito. Fondo gris claro y borde; el borde se pone verde con foco.
class AppSearchField extends StatefulWidget {
  const AppSearchField({
    super.key,
    required this.hintText,
    required this.semanticLabel,
    required this.clearTooltip,
    this.controller,
    this.onChanged,
    this.onSubmitted,
  });

  final String hintText;

  /// Nombre del campo para lectores de pantalla (ej. "Buscar compañías").
  final String semanticLabel;

  /// Texto del botón para limpiar (ej. "Limpiar búsqueda").
  final String clearTooltip;

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  TextEditingController? _ownController;
  final _focusNode = FocusNode();

  TextEditingController get _controller =>
      widget.controller ?? (_ownController ??= TextEditingController());

  @override
  void initState() {
    super.initState();
    _controller.addListener(_refresh);
    _focusNode.addListener(_refresh);
  }

  @override
  void didUpdateWidget(covariant AppSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      (oldWidget.controller ?? _ownController)?.removeListener(_refresh);
      _controller.addListener(_refresh);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_refresh);
    _ownController?.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  void _clear() {
    _controller.clear();
    widget.onChanged?.call('');
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final hasText = _controller.text.isNotEmpty;
    final hasFocus = _focusNode.hasFocus;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      height: 40,
      padding: const EdgeInsets.only(left: 12, right: 4),
      decoration: BoxDecoration(
        color: AppTheme.bg,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: Border.all(
          color: hasFocus ? AppTheme.primary : AppTheme.border,
        ),
      ),
      child: Row(
        children: [
          const Icon(
            LucideIcons.search,
            size: 16,
            color: AppTheme.menuSectionText,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Semantics(
              label: widget.semanticLabel,
              textField: true,
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                textInputAction: TextInputAction.search,
                style: AppText.body2.copyWith(color: AppTheme.text),
                cursorColor: AppTheme.primary,
                decoration: InputDecoration(
                  isCollapsed: true,
                  filled: false,
                  hintText: widget.hintText,
                  hintMaxLines: 1,
                  hintStyle: AppText.body2.copyWith(color: AppTheme.textMuted),
                  // Se anulan todos los bordes del tema: el borde lo pinta el contenedor.
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ),
          if (hasText)
            IconButton(
              onPressed: _clear,
              tooltip: widget.clearTooltip,
              icon: const Icon(LucideIcons.x, size: 16),
              color: AppTheme.menuSectionText,
              hoverColor: AppTheme.menuHover,
              highlightColor: AppTheme.border,
              visualDensity: VisualDensity.compact,
              constraints: const BoxConstraints.tightFor(width: 32, height: 32),
              padding: EdgeInsets.zero,
            )
          else
            const SizedBox(width: 8),
        ],
      ),
    );
  }
}
