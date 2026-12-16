import 'package:campus_pulse_client/campus_pulse_client.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/pulse_theme.dart';

/// Card displaying a live flash signal with Boost and RSVP actions.
class SignalCard extends StatelessWidget {
  final CampusSignal signal;
  final bool isBoosted;
  final bool isRsvped;
  final bool canResolve;
  final VoidCallback onToggleBoost;
  final VoidCallback onToggleRsvp;
  final VoidCallback? onResolve;

  const SignalCard({
    super.key,
    required this.signal,
    required this.isBoosted,
    required this.isRsvped,
    required this.canResolve,
    required this.onToggleBoost,
    required this.onToggleRsvp,
    this.onResolve,
  });

  @override
  Widget build(BuildContext context) {
    final meta = SignalCategoryMeta.of(signal.category);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: PulseColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isRsvped
              ? meta.color.withValues(alpha: 0.7)
              : PulseColors.border,
          width: isRsvped ? 1.4 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: meta.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: meta.color.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(meta.icon, size: 13, color: meta.color),
                    const SizedBox(width: 5),
                    Text(
                      meta.shortTag,
                      style: PulseTheme.mono(
                        10,
                        color: meta.color,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: PulseColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    signal.zoneName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: PulseColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                formatTimeRemaining(signal.expiresAt),
                style: PulseTheme.mono(
                  11,
                  color: PulseColors.amber,
                ),
              ),
              if (canResolve && onResolve != null) ...[
                const SizedBox(width: 4),
                IconButton(
                  tooltip: 'End Signal',
                  onPressed: onResolve,
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(
                    Icons.close_rounded,
                    size: 16,
                    color: PulseColors.textMuted,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 11),
          Text(
            signal.title,
            style: PulseTheme.display(17, weight: FontWeight.w700),
          ),
          const SizedBox(height: 5),
          Text(
            signal.description,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.4,
              color: PulseColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              CircleAvatar(
                radius: 11,
                backgroundColor: meta.color.withValues(alpha: 0.2),
                child: Text(
                  signal.authorName.isNotEmpty
                      ? signal.authorName[0].toUpperCase()
                      : 'C',
                  style: PulseTheme.mono(11, color: meta.color),
                ),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  '${signal.authorName} · ${formatRelativeTime(signal.createdAt)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: PulseColors.textMuted,
                  ),
                ),
              ),
              if (signal.spotsLeft != null) ...[
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: PulseColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    signal.spotsLeft == 0
                        ? 'FULL'
                        : '${signal.spotsLeft} spots',
                    style: PulseTheme.mono(
                      11,
                      color: signal.spotsLeft == 0
                          ? PulseColors.coral
                          : PulseColors.emerald,
                    ),
                  ),
                ),
              ],
              _ActionPill(
                icon: Icons.arrow_upward_rounded,
                label: '${signal.boostCount}',
                active: isBoosted,
                activeColor: PulseColors.lime,
                onTap: onToggleBoost,
              ),
              const SizedBox(width: 8),
              _ActionPill(
                icon: isRsvped
                    ? Icons.check_circle_rounded
                    : Icons.directions_run_rounded,
                label: isRsvped
                    ? 'Going (${signal.rsvpCount})'
                    : 'Join (${signal.rsvpCount})',
                active: isRsvped,
                activeColor: meta.color,
                onTap: onToggleRsvp,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final Color activeColor;
  final VoidCallback onTap;

  const _ActionPill({
    required this.icon,
    required this.label,
    required this.active,
    required this.activeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: active
              ? activeColor.withValues(alpha: 0.18)
              : PulseColors.surfaceElevated,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: active
                ? activeColor.withValues(alpha: 0.75)
                : PulseColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14,
              color: active ? activeColor : PulseColors.textSecondary,
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: PulseTheme.mono(
                11,
                color: active ? activeColor : PulseColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
