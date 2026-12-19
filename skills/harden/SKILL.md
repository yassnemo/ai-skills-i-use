---
name: harden
description: Stress-test and fix UI edge cases including error states, loading states, long text overflow, keyboard flows, and i18n resilience.
---

# Harden

Make a working UI survive real messy data, flaky networks, and non-happy-path interaction.

## What to test and fix

1. **Text and data extremes**: Test 0 items, 1 item, 100+ items, 80-character unbroken strings, missing optional fields, and multi-line translations (30% longer text for i18n). Fix truncation (`min-width: 0`, `overflow-wrap`, intentional ellipsis with tooltip or wrap) so layouts never blow out.
2. **Async states**: Handle slow responses, double clicks on submit buttons, failed requests with clear retry actions, and stale in-flight requests when filters or routes change.
3. **Form and input resilience**: Validate clearly inline, preserve user input on failed submits, disable destructive triggers cleanly while pending, and confirm irreversible actions.
4. **Input and focus edge cases**: Test full keyboard-only navigation, browser zoom up to 200%, Escape to close overlays, and focus restoration after closing dialogs.
5. **Locale and RTL sanity**: Use locale-aware date/number formatting and logical CSS properties (`margin-inline`, `padding-inline`) where applicable.

Verify each hardened case in the running app and report what broke and what you fixed.
