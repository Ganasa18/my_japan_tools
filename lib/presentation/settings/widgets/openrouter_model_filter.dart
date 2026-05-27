import 'package:my_japan_tools/domain/models/ai/openrouter_model.dart';

class OpenRouterModelFilter {
  /// Equivalent: openRouterFilteredModels useMemo
  /// 1) Filter by provider (id starts with "{provider}/")
  /// 2) Then apply text search across id, name, canonical_slug
  static List<OpenRouterModel> apply({
    required List<OpenRouterModel> all,
    String? selectedProvider,
    String searchQuery = '',
  }) {
    var filtered = all;

    if (selectedProvider != null && selectedProvider.isNotEmpty) {
      filtered = filtered
          .where((m) => m.id.startsWith('$selectedProvider/'))
          .toList();
    }

    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return filtered;

    return filtered.where((m) {
      final id = m.id.toLowerCase();
      final name = (m.name ?? '').toLowerCase();
      final slug = (m.canonicalSlug ?? '').toLowerCase();
      return id.contains(query) ||
          name.contains(query) ||
          slug.contains(query);
    }).toList();
  }

  /// Extract provider list from "{provider}/{model}" id
  static List<String> extractProviders(List<OpenRouterModel> models) {
    final set = <String>{};
    for (final m in models) {
      final idx = m.id.indexOf('/');
      if (idx > 0) set.add(m.id.substring(0, idx));
    }
    return set.toList()..sort();
  }
}
