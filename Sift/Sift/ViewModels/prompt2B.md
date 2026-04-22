@CODEX_INSTRUCTIONS.md

Follow these project instructions.

Before writing code, briefly restate the key rules you will follow.

TASK: Prompt 2B — Manual State Testing UI

Create a temporary, minimal UI to manually test the BurstSessionViewModel state engine built in Prompt 2A.

This is a testing harness only. Keep it simple and isolated.

Requirements:

1. ViewModel Wiring

- In ContentView (or a small dedicated test view), create a BurstSessionViewModel instance
- Use one burst from the existing PhotoKit fetch (e.g., first available burst with >1 asset)
- Initialize the ViewModel with that burst’s PHAssets

2. Basic Controls

Add three buttons:

- "Reject"
  - calls viewModel.rejectChallenger()

- "Promote"
  - calls viewModel.promoteChallenger()

- "Keep Both"
  - calls viewModel.keepBoth()

Buttons should be clearly visible and stacked vertically or horizontally.

3. Debug Display

Show simple text that updates live:

- Stack count
- Bench count
- Rejected count
- Current champion id (or “None”)

Optional but helpful:
- Next challenger id

4. Safety Handling

- Disable buttons when viewModel.hasMoreItems() is false
- Do not crash if stack is empty
- Guard all button actions appropriately

5. Minimal Structure

- Do NOT redesign the app UI
- Do NOT add gestures
- Do NOT implement layout or comparison views yet
- Do NOT introduce animation
- Keep everything in one simple SwiftUI view if possible

6. Debugging

- Ensure that pressing buttons triggers the logging from the ViewModel
- State changes should be visible both in UI text and console logs

7. Goal

We should be able to:

- Step through a burst manually
- Observe stack shrinking
- Observe bench growing
- Observe rejected items accumulating
- Verify that champion updates correctly
- Confirm no implicit deletions or inconsistent state

Deliver clean, minimal SwiftUI code that compiles and runs.