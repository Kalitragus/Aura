import '../../i18n/domain_it.dart';

/// Etichetta da mostrare per un descrittore.
///
/// Deprecato per le schermate: usare `context.domain.descriptorLabel`, che
/// segue la lingua dell'app. Questa versione è sempre in italiano.
String descriptorLabel(String key, {bool witness = false}) =>
    const DomainStringsIt().descriptorLabel(key, witness: witness);

/// Etichetta da mostrare per un fattore di contesto.
///
/// Deprecato per le schermate: usare `context.domain.contextLabel`.
String contextLabel(String key, {bool witness = false}) =>
    const DomainStringsIt().contextLabel(key, witness: witness);
