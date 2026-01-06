import 'package:flutter/material.dart';

class ExpandableCourseItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final String shortDescription;
  final String longDescription;
  final List<String> topics;
  final Widget? chevronPage; // page to navigate when chevron tapped
  final VoidCallback? onLearnMoreTap;
  final ColorScheme colorScheme;

  const ExpandableCourseItem({
    super.key,
    required this.icon,
    required this.title,
    required this.shortDescription,
    required this.longDescription,
    required this.topics,
    this.chevronPage,
    this.onLearnMoreTap,
    required this.colorScheme,
  });

  @override
  State<ExpandableCourseItem> createState() => _ExpandableCourseItemState();
}

class _ExpandableCourseItemState extends State<ExpandableCourseItem> {
  bool _expanded = false;

  void _toggle() => setState(() => _expanded = !_expanded);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        color: widget.colorScheme.tertiary,
        child: Column(
          children: [
            /// ───── TOP AREA ─────
            InkWell(
              onTap: _toggle,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Title + description
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _expanded
                                ? '${widget.shortDescription} ${widget.longDescription}'
                                : widget.shortDescription,
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              fontSize: 13,
                              color: widget.colorScheme.primary
                                  .withOpacity(0.65),
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// ── CHEVRON COLUMN ──
                    SizedBox(
                      width: 25, // fixed width column for icon
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: _expanded && widget.chevronPage != null
                            ? () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                      builder: (_) => widget.chevronPage!),
                                )
                            : _toggle, // expand if collapsed
                        child: Icon(
                          _expanded
                              ? Icons.chevron_right
                              : Icons.keyboard_arrow_down,
                          size: 26,
                          color: widget.colorScheme.primary.withOpacity(0.6),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// ───── EXPANDED CONTENT ─────
            if (_expanded)
  Padding(
    padding: const EdgeInsets.fromLTRB(22, 0, 22, 24), // 24 at bottom for spacing
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        const Text(
          'Topics Covered',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            _TopicsColumn(
              topics: widget.topics.sublist(
                  0, (widget.topics.length / 2).ceil()),
              theme: theme,
            ),
            const SizedBox(width: 24),
            _TopicsColumn(
              topics: widget.topics.sublist(
                  (widget.topics.length / 2).ceil()),
              theme: theme,
            ),
          ],
        ),

        const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: 320, // desired width
                        child: Divider(
                          thickness: 2,
                          color: widget.colorScheme.primary.withOpacity(0.15),
                        ),
                      ),
                    ),

        // Learn More + Practice row
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: widget.onLearnMoreTap,
                child: Text(
                  'Learn More',
                  style: TextStyle(
                  
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.blueAccent,
                  ),
                ),
              ),
              TextButton(
                onPressed:() => Navigator.of(context).push(
                                  MaterialPageRoute(
                                      builder: (_) => widget.chevronPage!),
                                ),
                style: TextButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  backgroundColor:
                      widget.colorScheme.primary.withOpacity(0.1),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: Text(
                  'Practice',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: widget.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: 320, // desired width
                        child: Divider(
                          thickness: 2,
                          color: widget.colorScheme.primary.withOpacity(0.15),
                        ),
                      ),
                    ),

        const SizedBox(height: 12), // extra space at bottom
      ],
    ),
  ),

          ],
        ),
      ),
    );
  }
}

class _TopicsColumn extends StatelessWidget {
  final List<String> topics;
  final ThemeData theme;

  const _TopicsColumn({
    required this.topics,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: topics
            .map(
              (t) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  '• $t',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
