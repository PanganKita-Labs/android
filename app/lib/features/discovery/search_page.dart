import 'package:flutter/material.dart';
import 'package:pangankita/app/app_routes.dart';
import 'package:pangankita/app/pangan_kita_theme.dart';
import 'package:pangankita/i18n/i18n.dart';
import 'package:pangankita/shared/demo_session.dart';
import 'package:pangankita/shared/models/demo_food.dart';
import 'package:pangankita/shared/paired_actions.dart';

const _matchPhotoWidth = 66.0;

const _pageInset = 18.0;
const _cardPhotoWidth = 106.0;
const _cardPhotoHeight = 128.0;
const _resultGap = 11.0;
const _chipGap = 8.0;
const _sheetTopInset = 8.0;
const _topInset = 12.0;
const _bottomInset = 24.0;
const _badgeInset = 5.0;
const _badgeTopInset = 6.0;
const _favoriteIconSize = 20.0;

const _priceGap = 4.0;
const _recommendationCount = 2;
const _recommendationImageSize = 48.0;

/// Search and filter preview over local listing examples.
class SearchPage extends StatefulWidget {
  /// Initializes a fixture search with [initialQuery].
  ///
  /// Leading and trailing whitespace is removed at screen initialization.
  const new({this.initialQuery = '', super.key});

  /// Initial local query; no remote search is performed.
  final String initialQuery;

  @override
  State<SearchPage> createState() => _SearchPageState();
}

/// Owns local search text and filters.
///
/// Creates and disposes its text controller and search focus node.
/// Results are derived from [DemoFood] fixtures, without remote search;
/// favorites are shared with the active profile.
class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  final _favorites = <String>{};
  final _searchFocus = FocusNode();
  String _query = '';
  String _category = 'Semua';
  int? _minimum;
  int? _maximum;
  String _sort = 'Terdekat';
  bool _openOnly = false;
  int? _radius;

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery.trim();
    _controller.text = _query;
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  List<DemoFood> get _foods =>
      DemoSession.maybeOf(context)?.catalog ??
      [DemoFood.garlicBread, ...DemoFood.examples];

  List<DemoFood> get _results => _matches(_foods, (
    query: _query,
    category: _category,
    minimum: _minimum,
    maximum: _maximum,
    openOnly: _openOnly,
    radius: _radius,
    sort: _sort,
  ));

  /// Opens a filter page with a temporary copy of the active filters.
  void _openFilters() {
    _searchFocus.unfocus();
    final foods = _foods;
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (context) => _SearchFilters(
          query: _query,
          foods: foods,
          category: _category,
          minimum: _minimum,
          maximum: _maximum,
          sort: _sort,
          openOnly: _openOnly,
          radius: _radius,
          onApply: _applyFilters,
        ),
      ),
    );
  }

  /// Applies the validated [filters] record to page-local search state.
  ///
  /// Nullable price bounds are inclusive; the sorting flag affects only
  /// local ordering. The filter sheet is then dismissed without persistence.
  void _applyFilters(
    ({
      String category,
      int? minimum,
      int? maximum,
      String sort,
      bool openOnly,
      int? radius,
    })
    filters,
  ) {
    setState(() {
      _category = filters.category;
      _minimum = filters.minimum;
      _maximum = filters.maximum;
      _sort = filters.sort;
      _openOnly = filters.openOnly;
      _radius = filters.radius;
    });
    Navigator.pop(context);
  }

  bool get _hasFilters =>
      _category != 'Semua' ||
      _minimum != null ||
      _maximum != null ||
      _sort != 'Terdekat' ||
      _openOnly ||
      _radius != null;

  /// Restores the default category, price bounds, and sort order.
  void _resetFilters() => setState(() {
    _category = 'Semua';
    _minimum = null;
    _maximum = null;
    _sort = 'Terdekat';
    _openOnly = false;
    _radius = null;
  });

  /// Copies a suggested query into the text field and updates local results.
  void _acceptSuggestion(String query) {
    _searchFocus.unfocus();
    _controller.text = query;
    setState(() => _query = query);
  }

  void _editSearch() => _searchFocus.requestFocus();

  void _toggleFavorite(DemoFood food) {
    final owner = DemoSession.read(context);
    if (owner != null) {
      owner.account.toggleFavorite(food);
      return;
    }
    final id = food.id;
    setState(
      () =>
          _favorites.contains(id) ? _favorites.remove(id) : _favorites.add(id),
    );
  }

  bool _isFavorite(DemoFood food) =>
      DemoSession.maybeOf(context)?.account.isFavorite(food) ??
      _favorites.contains(food.id);

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Scaffold(
      backgroundColor: PanganKitaColors.surfaceWarm,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: _pageInset)
              .copyWith(top: _topInset, bottom: _bottomInset),
          children: [
            _SearchControls(
              controller: _controller,
              searchFocus: _searchFocus,
              onChanged: (value) => setState(() => _query = value.trim()),
              filters: _openFilters,
              category: _category,
              selectCategory: (value) => setState(() => _category = value),
            ),
            if (_query.isEmpty)
              _PopularSearches(onSuggestion: _acceptSuggestion),
            if (results.isEmpty && _radius != null)
              _DistanceBadge(label: _distances[_radius]!),
            if (results.isEmpty)
              _EmptySearch(
                onEditSearch: _editSearch,
                onResetFilters: _hasFilters ? _resetFilters : null,
                onSuggestion: _acceptSuggestion,
              )
            else ...[
              _ResultHeading(
                query: _query,
                count: results.length,
                onSort: _openFilters,
              ),
              for (final food in results) ...[
                _SearchResultCard(
                  food: food,
                  favorite: _isFavorite(food),
                  onFavorite: () => _toggleFavorite(food),
                ),
                const SizedBox(height: _resultGap),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _DistanceBadge extends StatelessWidget {
  const new({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: DecoratedBox(
      decoration: const ShapeDecoration(
        color: PanganKitaColors.savingsSurface,
        shape: StadiumBorder(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: I18nText('Jarak ≤ $label'),
      ),
    ),
  );
}

/// Shows the fixed illustrative area used by the search preview.
class _SearchLocation extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Icon(
        Icons.location_on_outlined,
        color: PanganKitaColors.brandPrimary,
        size: 18,
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          DemoSession.maybeOf(context)?.area ?? 'Mandala by Pass, Medan',
        ),
      ),
    ],
  );
}

class _ResultHeading extends StatelessWidget {
  const new({required this.query, required this.count, required this.onSort});
  final String query;
  final int count;
  final VoidCallback onSort;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (query.isNotEmpty)
        I18nText(
          'Hasil untuk “$query”',
          style: Theme.of(context).textTheme.titleSmall,
        ),
      Row(
        children: [
          Expanded(
            child: I18nText(
              query.isEmpty ? 'Di dekatmu' : '$count penawaran',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          TextButton(onPressed: onSort, child: const I18nText('Urutkan')),
        ],
      ),
    ],
  );
}

/// Shows the result title and toggles a session-only favorite.
class _SearchTitle extends StatelessWidget {
  const new({
    required this.food,
    required this.favorite,
    required this.onFavorite,
  });

  final DemoFood food;
  final bool favorite;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: I18nText(
          food.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      IconButton(
        tooltip: translateDisplayText(
          context,
          favorite ? 'Hapus favorit' : 'Favoritkan',
        ),
        onPressed: onFavorite,
        visualDensity: VisualDensity.compact,
        icon: Icon(
          favorite ? Icons.favorite : Icons.favorite_border,
          size: _favoriteIconSize,
          color: favorite
              ? PanganKitaColors.danger
              : PanganKitaColors.textPrimary,
        ),
      ),
    ],
  );
}

/// Shows merchant information from the local search result.
class _SearchMerchant extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Icon(
        Icons.storefront_outlined,
        size: 14,
        color: PanganKitaColors.brandPrimaryStrong,
      ),
      const SizedBox(width: 3),
      Expanded(
        child: I18nText(
          food.merchant,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    ],
  );
}

/// Provides the illustration for a query with no fixture matches.
class _EmptySearchIcon extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const Center(
    child: CircleAvatar(
      radius: 55,
      backgroundColor: PanganKitaColors.savingsSurface,
      child: Icon(
        Icons.search,
        size: 60,
        color: PanganKitaColors.brandPrimaryStrong,
      ),
    ),
  );
}

/// Lets the user edit the query or clear local search filters.
class _EmptySearchButtons extends StatelessWidget {
  const new({required this.onEdit, required this.onReset});

  final VoidCallback onEdit;
  final VoidCallback? onReset;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      if (onReset != null) ...[
        Expanded(
          child: OutlinedButton(
            onPressed: onReset,
            child: const I18nText('Reset Filter', textAlign: TextAlign.center),
          ),
        ),
        const SizedBox(width: 8),
      ],
      Expanded(
        child: FilledButton(
          onPressed: onEdit,
          child: const I18nText('Ubah Pencarian', textAlign: TextAlign.center),
        ),
      ),
    ],
  );
}

/// Displays the filter sheet heading and its reset control.
class _FilterError extends StatelessWidget {
  const new({required this.error});

  final String error;

  @override
  Widget build(BuildContext context) =>
      I18nText(error, style: const TextStyle(color: PanganKitaColors.danger));
}

/// Invokes the filter sheet's validated apply callback.
class _SearchBar extends StatelessWidget {
  const new({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onFilter,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback onFilter;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      IconButton.filledTonal(
        tooltip: translateDisplayText(context, 'Kembali'),
        onPressed: () => Navigator.pop(context),
        style: IconButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: PanganKitaColors.textPrimary,
        ),
        icon: const Icon(Icons.arrow_back),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: TextField(
          controller: controller,
          autofocus: controller.text.isEmpty,
          focusNode: focusNode,
          onChanged: onChanged,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: translateDisplayText(context, 'Cari makanan...'),
            prefixIcon: const Icon(Icons.search),
            suffixIcon: IconButton(
              tooltip: translateDisplayText(context, 'Hapus pencarian'),
              onPressed: () {
                controller.clear();
                focusNode.requestFocus();
                onChanged('');
              },
              icon: const Icon(Icons.close),
            ),
          ),
        ),
      ),
      const SizedBox(width: 8),
      IconButton.filledTonal(
        tooltip: translateDisplayText(context, 'Filter pencarian'),
        onPressed: onFilter,
        style: IconButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: PanganKitaColors.textPrimary,
        ),
        icon: const Icon(Icons.tune),
      ),
    ],
  );
}

/// Shows predefined filters for the local result set.
class _QuickFilters extends StatelessWidget {
  const new({required this.selected, required this.onSelected});

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: _chipGap,
    children: [
      for (final category in ['Semua', 'Roti & Pastry'])
        ChoiceChip(
          shape: const StadiumBorder(),
          label: I18nText(category),
          selected: selected == category,
          showCheckmark: false,
          selectedColor: PanganKitaColors.brandPrimaryStrong,
          backgroundColor: Colors.white,
          side: const BorderSide(color: PanganKitaColors.borderNeutral),
          labelStyle: TextStyle(
            color: selected == category
                ? Colors.white
                : PanganKitaColors.textPrimary,
          ),
          onSelected: (_) => onSelected(category),
        ),
    ],
  );
}

/// Displays one fixture search result and its navigation action.
class _SearchResultCard extends StatelessWidget {
  const new({
    required this.food,
    required this.favorite,
    required this.onFavorite,
  });

  final DemoFood food;
  final bool favorite;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: InkWell(
      onTap: () =>
          Navigator.pushNamed(context, AppRoutes.product(food.id)).ignore(),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            _SearchResultPhoto(food: food),
            const SizedBox(width: 10),
            Expanded(
              child: _SearchResultInfo(
                food: food,
                favorite: favorite,
                onFavorite: onFavorite,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Renders the product image for a fixture search result.
class _SearchResultPhoto extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        child: Image.asset(
          food.image,
          width: _cardPhotoWidth,
          height: _cardPhotoHeight,
          fit: BoxFit.cover,
        ),
      ),
      if (food.flash)
        const Positioned(
          left: _badgeInset,
          bottom: _badgeTopInset,
          child: _FlashLabel(),
        ),
      Positioned(
        left: _badgeInset,
        top: _badgeTopInset,
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Color(0xFFA84700),
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            child: I18nText(
              food.saving,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: Colors.white),
            ),
          ),
        ),
      ),
    ],
  );
}

/// Groups a local result's title, merchant, and price metadata.
class _SearchResultInfo extends StatelessWidget {
  const new({
    required this.food,
    required this.favorite,
    required this.onFavorite,
  });

  final DemoFood food;
  final bool favorite;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _SearchTitle(food: food, favorite: favorite, onFavorite: onFavorite),
      const SizedBox(height: 8),
      _SearchMerchant(food: food),
      const SizedBox(height: 8),
      Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: _priceGap,
        children: [
          I18nText(
            food.price,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: PanganKitaColors.brandPrimaryStrong),
          ),
          I18nText(
            food.original,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(decoration: TextDecoration.lineThrough),
          ),
        ],
      ),
      const SizedBox(height: 8),
      _SearchPickupMeta(food: food),
    ],
  );
}

/// Shows static pickup and stock captions for a fixture.
class _SearchPickupMeta extends StatelessWidget {
  const new({required this.food});

  final DemoFood food;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: _priceGap,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      const Icon(
        Icons.location_on_outlined,
        size: 14,
        color: PanganKitaColors.brandPrimary,
      ),
      Text('${food.metres} m ·', style: Theme.of(context).textTheme.bodySmall),
      const Icon(Icons.schedule, size: 14),
      I18nText(
        'Ambil ${food.pickupTime}',
        style: Theme.of(context).textTheme.bodySmall,
      ),
    ],
  );
}

class _EmptySearch extends StatelessWidget {
  const new({
    required this.onSuggestion,
    required this.onEditSearch,
    required this.onResetFilters,
  });

  final ValueChanged<String> onSuggestion;
  final VoidCallback onEditSearch;
  final VoidCallback? onResetFilters;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const SizedBox(height: 35),
      const _EmptySearchIcon(),
      const SizedBox(height: 16),
      I18nText(
        'Belum ketemu makananmu',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const I18nText(
        'Coba kata kunci lain dari makanan yang tersedia.',
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 16),
      PairedActions(
        child: _EmptySearchButtons(
          onEdit: onEditSearch,
          onReset: onResetFilters,
        ),
      ),
      const SizedBox(height: 18),
      I18nText(
        'Mungkin Kamu Suka',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      for (final food in DemoFood.examples.take(_recommendationCount))
        _Recommendation(food: food, onSuggestion: onSuggestion),
    ],
  );
}

/// Collects temporary search filters before notifying its parent.
typedef _Options = ({
  String query,
  String category,
  int? minimum,
  int? maximum,
  bool openOnly,
  int? radius,
  String sort,
});

bool _includes(DemoFood food, _Options options) {
  if (!food.matches(options.query, options.category)) return false;
  if (options.openOnly && !food.openNow) return false;
  if (options.radius case final int radius when food.metres > radius) {
    return false;
  }
  if (options.minimum case final int min when food.priceRupiah < min) {
    return false;
  }
  if (options.maximum case final int max when food.priceRupiah > max) {
    return false;
  }
  return true;
}

List<DemoFood> _matches(List<DemoFood> catalog, _Options options) {
  final results = catalog.where((food) => _includes(food, options)).toList();
  return results..sort(
    (a, b) => switch (options.sort) {
      'Harga terendah' => a.priceRupiah.compareTo(b.priceRupiah),
      'Rating' => b.rating.compareTo(a.rating),
      _ => a.metres.compareTo(b.metres),
    },
  );
}

class _SearchFilters extends StatefulWidget {
  const new({
    required this.category,
    required this.query,
    required this.foods,
    required this.minimum,
    required this.maximum,
    required this.sort,
    required this.openOnly,
    required this.radius,
    required this.onApply,
  });

  final String query;
  final List<DemoFood> foods;
  final String category;
  final int? minimum;
  final int? maximum;
  final String sort;
  final bool openOnly;
  final int? radius;
  final ValueChanged<
    ({
      String category,
      int? minimum,
      int? maximum,
      String sort,
      bool openOnly,
      int? radius,
    })
  >
  onApply;

  @override
  State<_SearchFilters> createState() => _SearchFiltersState();
}

// Empty bounds are unbounded. Whitespace-only and malformed bounds are
// invalid, matching the original search-filter behavior.
/// Parses optional whole-rupiah bounds from the filter text fields.
///
/// Returns `null` for malformed, negative, or reversed ranges; absent bounds
/// remain unbounded. Whitespace-only nonempty input is invalid.
({int? minimum, int? maximum})? _parseSearchPriceRange(
  String minimumInput,
  String maximumInput,
) {
  final minimum = int.tryParse(minimumInput.trim());
  final maximum = int.tryParse(maximumInput.trim());
  if (!_isValidPriceBound(minimumInput, minimum) ||
      !_isValidPriceBound(maximumInput, maximum)) {
    return null;
  }
  if (minimum != null && maximum != null && minimum > maximum) {
    return null;
  }
  return (minimum: minimum, maximum: maximum);
}

/// Whether a raw bound is empty or parses as a nonnegative integer.
bool _isValidPriceBound(String raw, int? parsed) {
  if (raw.isNotEmpty && parsed == null) return false;
  return parsed == null || parsed >= 0;
}

/// Manages filter-sheet inputs and local validation errors.
///
/// Invalid price ranges are not submitted to the owning search page.
class _SearchFiltersState extends State<_SearchFilters> {
  String _category = 'Semua';
  String _sort = 'Terdekat';
  bool _openOnly = false;
  int? _radius;
  final TextEditingController _minimum = TextEditingController();
  final TextEditingController _maximum = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    _category = widget.category;
    _sort = widget.sort;
    _openOnly = widget.openOnly;
    _radius = widget.radius;
    _minimum.text = widget.minimum?.toString() ?? '';
    _maximum.text = widget.maximum?.toString() ?? '';
    _minimum.addListener(_priceChanged);
    _maximum.addListener(_priceChanged);
  }

  @override
  void dispose() {
    _minimum.dispose();
    _maximum.dispose();
    super.dispose();
  }

  /// Validates the current price range before notifying the search page.
  void _apply() {
    final range = _parseSearchPriceRange(_minimum.text, _maximum.text);
    if (range == null) {
      setState(() => _error = 'Masukkan rentang harga yang valid.');
      return;
    }
    widget.onApply((
      category: _category,
      minimum: range.minimum,
      maximum: range.maximum,
      sort: _sort,
      openOnly: _openOnly,
      radius: _radius,
    ));
  }

  /// Clears all temporary filter values and their validation message.
  void _reset() {
    setState(() {
      _category = 'Semua';
      _sort = 'Terdekat';
      _openOnly = false;
      _radius = null;
      _minimum.clear();
      _maximum.clear();
      _error = null;
    });
  }

  void _priceChanged() => setState(() => _error = null);

  List<DemoFood> get _matching => _matches(widget.foods, (
    query: widget.query,
    category: _category,
    radius: _radius,
    sort: _sort,
    openOnly: _openOnly,
    minimum: int.tryParse(_minimum.text),
    maximum: int.tryParse(_maximum.text),
  ));

  @override
  Widget build(BuildContext context) {
    final results = _matching;
    final title = Theme.of(context).textTheme.titleLarge;
    return Scaffold(
      appBar: AppBar(title: const I18nText('Filter')),
      body: ListView(
        padding: const EdgeInsets.all(_pageInset),
        children: [
          _RadiusOptions(
            radius: _radius,
            onSelect: (value) => setState(() => _radius = value),
          ),
          _SortOptions(
            sort: _sort,
            openOnly: _openOnly,
            select: (value) => setState(() => _sort = value),
            toggle: (value) => setState(() => _openOnly = value),
          ),
          I18nText('Hasil yang sesuai', style: title),
          if (results.isNotEmpty)
            _FilterMatch(food: results.first)
          else
            const I18nText('Belum ketemu makananmu'),
          const SizedBox(height: _chipGap),
          _PriceAndCategory(
            minimum: _minimum,
            maximum: _maximum,
            category: _category,
            onSelected: (value) => setState(() => _category = value),
          ),
          if (_error case final String error) _FilterError(error: error),
        ],
      ),
      bottomNavigationBar: _ApplyFilters(
        count: results.length,
        apply: _apply,
        reset: _reset,
      ),
    );
  }
}

class _PriceAndCategory extends StatelessWidget {
  const new({
    required this.minimum,
    required this.maximum,
    required this.category,
    required this.onSelected,
  });

  final TextEditingController minimum;
  final TextEditingController maximum;
  final String category;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final title = Theme.of(context).textTheme.titleLarge;
    return ExpansionTile(
      shape: const Border(),
      tilePadding: EdgeInsets.zero,
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      title: I18nText('Rentang harga (Rp)', style: title),
      initiallyExpanded: minimum.text.isNotEmpty || maximum.text.isNotEmpty,
      children: [
        _SearchPriceFields(minimum: minimum, maximum: maximum),
        const SizedBox(height: PanganKitaSpacing.md),
        I18nText('Kategori', style: title),
        _SearchCategoryChoices(selected: category, onSelected: onSelected),
      ],
    );
  }
}

class _ApplyFilters extends StatelessWidget {
  const new({required this.count, required this.apply, required this.reset});
  final int count;
  final VoidCallback apply;
  final VoidCallback reset;
  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: _pageInset,
        vertical: _sheetTopInset,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilledButton(
            onPressed: apply,
            style: FilledButton.styleFrom(shape: const StadiumBorder()),
            child: I18nText('Tampilkan $count penawaran'),
          ),
          TextButton(onPressed: reset, child: const I18nText('Atur ulang')),
        ],
      ),
    ),
  );
}

const _distances = <int?, String>{
  250: '250 m',
  500: '500 m',
  1000: '1 km',
  null: 'Semua',
};

const _matchPrice = TextStyle(
  color: PanganKitaColors.brandPrimary,
  fontWeight: FontWeight.bold,
);

class _FilterMatch extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;
  @override
  Widget build(BuildContext context) => Card(
    child: Column(
      children: [
        ListTile(
          leading: Image.asset(
            food.image,
            width: _matchPhotoWidth,
            fit: BoxFit.cover,
          ),
          title: Text(
            '${food.merchant} · ${food.metres} m',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              I18nText(
                food.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(food.price, style: _matchPrice),
            ],
          ),
        ),
        const Divider(),
        _FilterStock(food: food),
      ],
    ),
  );
}

// Keep the two columns aligned, stacking at larger text sizes.
class _FilterGrid extends StatelessWidget {
  const new({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      const minimumWidth = 132.0;
      const labelSize = 16.0;
      final half = (constraints.maxWidth - _chipGap) / 2;
      final scale =
          MediaQuery.textScalerOf(context).scale(labelSize) / labelSize;
      final stack = half < minimumWidth * scale;
      return Wrap(
        spacing: _chipGap,
        runSpacing: PanganKitaSpacing.sm,
        children: [
          for (final child in children)
            SizedBox(width: stack ? constraints.maxWidth : half, child: child),
        ],
      );
    },
  );
}

class _SearchCategoryChoices extends StatelessWidget {
  const new({required this.selected, required this.onSelected});

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => _FilterGrid(
    children: [
      for (final category in DemoFood.categories)
        ChoiceChip(
          shape: const StadiumBorder(),
          label: Center(child: I18nText(category, textAlign: TextAlign.center)),
          selected: selected == category,
          showCheckmark: false,
          selectedColor: PanganKitaColors.brandPrimaryStrong,
          backgroundColor: Colors.white,
          side: const BorderSide(color: PanganKitaColors.borderNeutral),
          labelStyle: TextStyle(
            color: selected == category
                ? Colors.white
                : PanganKitaColors.textPrimary,
          ),
          onSelected: (_) => onSelected(category),
        ),
    ],
  );
}

/// Collects optional whole-rupiah minimum and maximum bounds.
class _SearchPriceFields extends StatelessWidget {
  const new({required this.minimum, required this.maximum});

  final TextEditingController minimum;
  final TextEditingController maximum;

  @override
  Widget build(BuildContext context) => _FilterGrid(
    children: [
      for (final field in [
        (controller: minimum, label: translateDisplayText(context, 'Minimum')),
        (controller: maximum, label: translateDisplayText(context, 'Maksimum')),
      ])
        TextField(
          controller: field.controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: field.label,
            enabledBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(PanganKitaRadii.control),
              ),
              borderSide: BorderSide(color: PanganKitaColors.borderNeutral),
            ),
          ),
        ),
    ],
  );
}

class _SearchControls extends StatelessWidget {
  const new({
    required this.controller,
    required this.searchFocus,
    required this.onChanged,
    required this.filters,
    required this.category,
    required this.selectCategory,
  });
  final TextEditingController controller;
  final FocusNode searchFocus;
  final ValueChanged<String> onChanged;
  final VoidCallback filters;
  final String category;
  final ValueChanged<String> selectCategory;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _SearchBar(
        controller: controller,
        focusNode: searchFocus,
        onChanged: onChanged,
        onFilter: filters,
      ),
      const SizedBox(height: 12),
      const _SearchLocation(),
      const SizedBox(height: 12),
      _QuickFilters(selected: category, onSelected: selectCategory),
      const SizedBox(height: 12),
    ],
  );
}

class _PopularSearches extends StatelessWidget {
  const new({required this.onSuggestion});
  final ValueChanged<String> onSuggestion;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      I18nText(
        'Pencarian populer',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      Wrap(
        spacing: _chipGap,
        children: [
          for (final word in const ['Ayam', 'Roti', 'Soto'])
            ActionChip(
              label: I18nText(word),
              onPressed: () => onSuggestion(word),
            ),
        ],
      ),
      const SizedBox(height: 12),
    ],
  );
}

class _Recommendation extends StatelessWidget {
  const new({required this.food, required this.onSuggestion});
  final DemoFood food;
  final ValueChanged<String> onSuggestion;
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: SizedBox.square(
      dimension: _recommendationImageSize,
      child: Image.asset(food.image, fit: BoxFit.cover),
    ),
    title: I18nText(food.title, maxLines: 2, overflow: TextOverflow.ellipsis),
    subtitle: Wrap(
      spacing: _badgeInset,
      children: [
        Text(food.price),
        Text(
          food.original,
          style: const TextStyle(decoration: TextDecoration.lineThrough),
        ),
        I18nText(
          food.saving,
          style: const TextStyle(color: PanganKitaColors.brandPrimary),
        ),
        if (food.flash)
          const I18nText(
            'Flash Sale',
            style: TextStyle(color: Color(0xFFA84700)),
          ),
      ],
    ),
    onTap: () => onSuggestion(food.title),
  );
}

class _FlashLabel extends StatelessWidget {
  const new();
  @override
  Widget build(BuildContext context) => const DecoratedBox(
    decoration: BoxDecoration(
      color: PanganKitaColors.urgencySurface,
      borderRadius: BorderRadius.all(Radius.circular(8)),
    ),
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      child: I18nText(
        'Flash Sale',
        style: TextStyle(
          color: Color(0xFFA84700),
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    ),
  );
}

class _RadiusOptions extends StatelessWidget {
  const new({required this.radius, required this.onSelect});
  final int? radius;
  final ValueChanged<int?> onSelect;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(
            child: I18nText(
              'Jarak maksimal',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          I18nText(_distances[radius]!),
        ],
      ),
      Wrap(
        spacing: _chipGap,
        children: [
          for (final option in _distances.entries)
            ChoiceChip(
              label: I18nText(option.value),
              selected: radius == option.key,
              labelStyle: TextStyle(
                color: radius == option.key
                    ? Colors.white
                    : PanganKitaColors.textPrimary,
              ),
              backgroundColor: Colors.white,
              selectedColor: PanganKitaColors.brandPrimaryStrong,
              shape: const StadiumBorder(),
              side: const BorderSide(color: PanganKitaColors.borderNeutral),
              showCheckmark: false,
              onSelected: (_) => onSelect(option.key),
            ),
        ],
      ),
      const Divider(),
    ],
  );
}

class _SortOptions extends StatelessWidget {
  const new({
    required this.sort,
    required this.openOnly,
    required this.select,
    required this.toggle,
  });
  final String sort;
  final bool openOnly;
  final ValueChanged<String> select;
  final ValueChanged<bool> toggle;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: const I18nText('Buka sekarang'),
        value: openOnly,
        onChanged: toggle,
      ),
      const Divider(),
      I18nText(
        'Urutkan berdasarkan',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      Wrap(
        spacing: _chipGap,
        children: [
          for (final sort in const ['Terdekat', 'Harga terendah', 'Rating'])
            ChoiceChip(
              label: I18nText(sort),
              selected: this.sort == sort,
              labelStyle: TextStyle(
                color: this.sort == sort
                    ? Colors.white
                    : PanganKitaColors.textPrimary,
              ),
              backgroundColor: Colors.white,
              selectedColor: PanganKitaColors.brandPrimaryStrong,
              shape: const StadiumBorder(),
              side: const BorderSide(color: PanganKitaColors.borderNeutral),
              showCheckmark: false,
              onSelected: (_) => select(sort),
            ),
        ],
      ),
      const Divider(),
    ],
  );
}

class _FilterStock extends StatelessWidget {
  const new({required this.food});
  final DemoFood food;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(12),
    child: Row(
      children: [
        const Icon(Icons.schedule, size: 16),
        const SizedBox(width: 4),
        Expanded(child: I18nText('Ambil hingga ${food.pickupTime}')),
        Flexible(
          child: I18nText(
            DemoSession.maybeOf(context)?.stockLabel(food) ?? food.stock,
            style: const TextStyle(color: PanganKitaColors.brandPrimary),
          ),
        ),
      ],
    ),
  );
}
