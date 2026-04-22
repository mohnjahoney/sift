=== DO NOT USE
This was too long for Cursor so we split it up and refined.

@CODEX_INSTRUCTIONS.md

Follow these project instructions.

Before writing code, briefly restate the key rules you will follow.

TASK: Prompt 2 — Core Data Model + State Engine

Build the core data model and state management system for a single burst session. This should be fully functional and testable without relying on UI interactions yet.

Requirements:

1. PhotoItem Model
- Create a struct or class called PhotoItem
- Properties:
  - id (UUID or derived from PHAsset.localIdentifier)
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
- Populate the stack in order
- Start with:
  - bench = empty
  - rejected = empty

4. State Transition Functions

Implement the following explicit methods:

A. rejectChallenger()
- Removes the next item from stack
- Marks it as rejected
- Appends to rejected array

B. promoteChallenger()
- Removes next item from stack
- If a champion exists:
  - remove the current champion from bench
  - mark it as rejected
  - append to rejected array
- Add challenger to bench as new champion (append to bench)

C. keepBoth()
- Removes next item from stack
- If a champion exists:
  - keep champion in bench (no change)
- Add challenger to bench (append to bench)
- Challenger becomes new champion

Important:
- Do not exceed 3 visible bench items yet (overflow will be handled later)
- Do not implement overflow logic in this prompt

5. Helper Functions

- nextChallenger(): returns the next item in stack (without removing it)
- hasMoreItems(): Bool

6. Debugging / Logging

Add print statements for each transition:
- action name
- current champion id
- bench count
- stack count
- rejected count

Optional:
- Add a debugDescription() function that prints full state

7. Constraints

- Do NOT implement gestures
- Do NOT modify UI significantly
- Do NOT implement layout logic
- Do NOT implement bench overflow yet
- Do NOT perform any PhotoKit write operations

8. Testing Hook

- In ContentView (or a temporary test view):
  - initialize BurstSessionViewModel with one burst
  - add simple buttons:
    - "Reject"
    - "Promote"
    - "Keep Both"
  - pressing buttons should call corresponding functions

- Display simple debug text:
  - stack count
  - bench count
  - rejected count
  - current champion id (if exists)

Goal:

We should be able to:
- simulate the full comparison loop manually
- verify correct state transitions
- confirm Champion behavior is correct
- confirm no implicit deletions occur

Deliver clean, minimal, working Swift code that compiles and runs.