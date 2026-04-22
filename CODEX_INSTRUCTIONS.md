PROJECT: Sift (Burst Photo Triage App - macOS, SwiftUI)

GENERAL PRINCIPLES
- Build iteratively. Only implement what is explicitly requested in the current prompt.
- Do not anticipate future features or over-engineer.
- Keep code simple, readable, and debuggable.
- Prefer clarity over cleverness.

STATE MANAGEMENT
- All app behavior must be driven by a single source of truth state model.
- Do not embed business logic inside SwiftUI Views.
- Use a ViewModel (ObservableObject) to manage state.
- All mutations must go through explicit functions.

CORE DOMAIN RULES
- Photos are never deleted during interaction, only marked with metadata.
- Each photo has a state:
  - unprocessed (in stack)
  - candidate (on bench)
  - rejected
- Champion is always the last item in the bench array.
- Bench has a maximum of 3 visible slots plus an overflow bucket.
- Overflow bucket stores additional candidates without removing them.

INTERACTION RULES
- Gestures only apply to the challenger (left or bottom image).
- Gesture meanings:
  - Swipe left: reject challenger
  - Swipe right: challenger replaces champion
  - Swipe up: keep both (challenger becomes champion, previous champion goes to bench)
- Do not attach gestures to the champion image.
- Do not use drag interactions for bench items; bench items are tap-only.

LAYOUT RULES
- Layout is determined once per burst and does not change.
- Choose layout by maximizing image display area:
  - side-by-side OR top-bottom
- Images must preserve aspect ratio (no cropping).
- Comparison images should have equal visual weight.
- Champion is indicated only by a subtle marker (e.g., small checkmark).

BENCH RULES
- Bench is displayed as 3 slots at the top.
- When more than 3 candidates exist, leftmost slot becomes an overflow bucket.
- Overflow bucket displays a count (e.g., "+4").
- No candidate is ever removed implicitly.

OVERLAY MODE
- Overlay mode is a visual alternative to side-by-side.
- It uses the same Champion and Challenger.
- Toggle is explicit (button), not automatic.
- Behavior must remain identical to comparison mode.

DEBUGGING
- Include optional debug overlays:
  - photo index
  - state (stack / bench / rejected)
  - champion ID
- Avoid animations until behavior is correct.

IMPLEMENTATION STYLE
- Use SwiftUI idioms (VStack, HStack, ZStack).
- Keep components modular and small.
- Prefer explicit state transitions over implicit behavior.

IMPORTANT
- If something is ambiguous, choose the simplest interpretation consistent with these rules.
- Do not introduce new interaction patterns unless explicitly asked.

Before writing code, briefly restate the rules you are following.