@CODEX_INSTRUCTIONS.md

Follow these project instructions.

Before writing code, briefly restate the key rules you will follow.

TASK: Prompt 2A — Core Data Model + State Engine

Build the core data model and state management system for a single burst session. This should be fully functional and testable without relying on UI interactions.

Requirements:

1. PhotoItem Model
- Create a struct or class called PhotoItem
- Properties:
  - id: String (use PHAsset.localIdentifier as the stable id)
  - asset: PHAsset
  - state: enum with values:
    - unprocessed
    - candidate (on bench)
    - rejected
- Conform to Identifiable

2. BurstSessionViewModel
- Create an ObservableObject called BurstSessionViewModel
- This is the single source of truth
- It should manage:
  - stack: [PhotoItem] (remaining unprocessed items)
  - bench: [PhotoItem] (ordered list of candidates)
  - rejected: [PhotoItem]

- Derived property:
  - champion: PhotoItem? (last item in bench, or nil if empty)

3. Initialization
- Initialize the ViewModel with a list of PHAsset objects
- Convert them into PhotoItem objects
- Populate the stack in order (first element = next challenger)
- Start with:
  - bench = empty
  - rejected = empty
  - all PhotoItems initially have state = .unprocessed

4. State Transition Functions

Define the following methods. In all cases, the “next challenger” is stack.first.

A. rejectChallenger()
- Remove the first item from stack (stack.removeFirst())
- Update its state to .rejected
- Append it to rejected

B. promoteChallenger()
- Remove the first item from stack
- If a champion exists:
  - remove the current champion from bench
  - update its state to .rejected
  - append it to rejected
- Update challenger state to .candidate
- Append challenger to bench (it becomes the new champion)

C. keepBoth()
- Remove the first item from stack
- If a champion exists:
  - leave it in bench (no change)
- Update challenger state to .candidate
- Append challenger to bench (it becomes the new champion)

Important:
- Do NOT implement any limit or overflow behavior for bench yet
- Bench may grow without restriction in this prompt

5. Helper Functions

- nextChallenger(): PhotoItem? → returns stack.first without removing it
- hasMoreItems(): Bool → returns !stack.isEmpty

6. State Consistency

- Whenever a PhotoItem moves between arrays (stack → bench, stack → rejected, bench → rejected), update its state accordingly
- Ensure that no PhotoItem exists in more than one array at a time

7. Debugging / Logging

After each transition (reject, promote, keepBoth), print:

- action name
- champion id (after the transition, if it exists)
- stack count
- bench count
- rejected count

Optional:
- Add a debugDescription() function that prints the full state

8. Constraints

- Do NOT implement any UI changes in this prompt
- Do NOT implement gestures
- Do NOT implement layout logic
- Do NOT implement bench overflow
- Do NOT perform any PhotoKit write operations

Goal:

We should have a clean, deterministic state engine that can:
- simulate the comparison loop
- correctly maintain champion behavior
- correctly track stack, bench, and rejected items

Deliver clean, minimal, working Swift code that compiles.