import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

/// Names a control after its tooltip when it has no label, as on Windows.
///
/// Flutter's macOS embedder drops [SemanticsProperties.tooltip], so VoiceOver
/// reads an icon button whose only text is its tooltip as a bare "button".
/// The Windows embedder already names such a control after its tooltip, which
/// is also the fallback the ARIA name rules use for a title attribute.
class TooltipLabelBinding extends WidgetsFlutterBinding {
  @override
  ui.SemanticsUpdateBuilder createSemanticsUpdateBuilder() =>
      _TooltipLabelSemanticsUpdateBuilder(super.createSemanticsUpdateBuilder());
}

class _TooltipLabelSemanticsUpdateBuilder implements ui.SemanticsUpdateBuilder {
  _TooltipLabelSemanticsUpdateBuilder(this._builder);

  final ui.SemanticsUpdateBuilder _builder;

  @override
  ui.SemanticsUpdate build() => _builder.build();

  // The parameters of updateNode differ between the Flutter versions the
  // macOS builds use (3.24 on x64, 3.44 on arm64), so the calls are forwarded
  // instead of restating its signature here.
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #updateNode) {
      return Function.apply(_builder.updateNode, invocation.positionalArguments,
          tooltipAsLabel(invocation.namedArguments));
    }
    if (invocation.memberName == #updateCustomAction) {
      return Function.apply(_builder.updateCustomAction,
          invocation.positionalArguments, invocation.namedArguments);
    }
    return super.noSuchMethod(invocation);
  }
}

@visibleForTesting
Map<Symbol, dynamic> tooltipAsLabel(Map<Symbol, dynamic> args) {
  final tooltip = args[#tooltip];
  if (args[#label] == '' && tooltip is String && tooltip.isNotEmpty) {
    return {...args, #label: tooltip};
  }
  return args;
}
