Prompt Plan (High-Level Build Outline)

Prompt 1 — App Skeleton + Photo Access

* Create macOS SwiftUI app structure
* Request PhotoKit permissions
* Fetch PHAssets and group by burstIdentifier
* Display a simple list of bursts or load the first burst
* Verify you can access and iterate photos

⸻

Prompt 2 — Core Data Model + State Engine

* Define PhotoItem (id, asset reference, state)
* Define BurstSessionViewModel (stack, bench, rejected)
* Implement Champion = last item in bench rule
* Add explicit state transition functions (reject, promote, keepBoth)
* Include debug state printing or logging

⸻

Prompt 3 — Basic Comparison Layout (No Interaction)

* Build layout:
    * bench (top, 3 slots)
    * comparison area (center)
* Implement dynamic layout selection:
    * side-by-side vs top-bottom based on max image area
* Show Champion + Challenger in correct positions
* Add debug overlays (index, state)

⸻

Prompt 4 — Image Loading + Performance Foundation

* Use PHCachingImageManager
* Load thumbnails for comparison images
* Ensure non-blocking UI updates
* Preload next image in stack
* Handle iCloud-backed assets safely

⸻

Prompt 5 — Core Gesture System (MVP Loop)

* Add gestures to challenger only:
    * swipe left → reject
    * swipe right → promote
    * swipe up → keep both
* Wire gestures to ViewModel transitions
* Animate basic card movement (optional minimal)
* Ensure loop:
    * challenger cleared → next rises

⸻

Prompt 6 — Bench Behavior + Overflow Bucket

* Implement 3 visible bench slots
* Add overflow bucket in leftmost slot when >3 items
* Display count (e.g. “+4”)
* Maintain Champion = rightmost bench item
* Tap bench item → promote to Champion

⸻

Prompt 7 — End-of-Stack Handling

* Detect when stack is empty
* Transition UI to “refinement state”
* Hide challenger slot when no more items
* Allow:
    * exit burst
    * continue comparing within bench
* Handle “delete last photo” confirmation

⸻

Prompt 8 — Overlay Mode (Precision Comparison)

* Add ⇄ toggle button
* Implement overlay (stacked images)
* Tap/press to toggle A/B
* Keep same Champion/Challenger logic
* Ensure identical gesture behavior

⸻

Prompt 9 — Session Controls (Exit + Revert)

* Add “Revert” button (clear metadata for burst)
* Add “Back / Next Burst” navigation
* Ensure exit preserves metadata automatically
* Add lightweight confirmation for revert
* Maintain session continuity

⸻

Prompt 10 — Mode Switching (Quick / Best / Clean)

* Add bottom mode bar (3 icons)
* Implement switching between modes
* Define “remaining = not rejected” rule
* Feed remaining items into next mode as stack
* Keep transitions seamless (no reset)

⸻

Prompt 11 — Visual Polish + Clarity

* Subtle Champion indicator (checkmark)
* Clean bench visuals (rounded squares + count)
* Refine spacing and hierarchy
* Ensure images have equal visual weight
* Improve readability of debug vs production UI

⸻

Prompt 12 — Animation Pass (Optional but Valuable)

* Add:
    * card transitions (rise, replace, dismiss)
    * bench miniaturization animation
    * bench shifting animation
* Keep animations subtle and fast
* Ensure logic works without animation first

⸻

Prompt 13 — Edge Cases + Stability

* Handle:
    * very small bursts (1–2 images)
    * very large bursts (40+ images)
* Ensure no crashes on rapid gestures
* Confirm state consistency across transitions
* Clean up any logic duplication

⸻

Prompt 14 — Performance + Memory Optimization

* Optimize image caching strategy
* Ensure smooth scrolling/interaction
* Avoid unnecessary re-renders
* Profile basic performance

⸻

Prompt 15 — Final Integration + Cleanup

* Remove debug overlays (or gate behind flag)
* Clean up ViewModel API
* Ensure code readability and modularity
* Validate full user flow end-to-end
* Prepare for GitHub / distribution