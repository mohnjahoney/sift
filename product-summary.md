PROJECT SUMMARY: Burst Triage App (macOS / iOS-possible)

---------------------------------------------------------------------
CORE GOAL
---------------------------------------------------------------------

Build a fast, intuitive, low-friction tool for reviewing and cleaning up photo bursts that transforms a traditionally overwhelming task into a smooth, confident, and even satisfying experience.

This is not a general photo manager.
This is a decision accelerator.

Primary objectives:
- Reduce cognitive load
- Reduce fear of making mistakes
- Increase decision speed
- Build user confidence over time
- Make progress feel tangible and rewarding

Secondary objective:
- Turn “cleanup” into “curation”

---------------------------------------------------------------------
PRODUCT PHILOSOPHY
---------------------------------------------------------------------

1. SPEED OVER COMPLEXITY
   The app should feel fluid and responsive at all times.
   No lag, no blocking, no heavy UI.

2. REVERSIBILITY BUILDS CONFIDENCE
   Nothing destructive happens during the session.
   All actions are undoable.
   Final deletion happens only at confirmation.

3. EXTERNALIZE MEMORY
   The UI should hold state so the user doesn’t have to.
   Timeline marks, highlights, and counts reduce mental load.

4. REDUCE DECISION PRESSURE
   Users should feel safe making imperfect decisions.
   The app should normalize “good enough.”

5. ADAPT TO USER INTENT
   The app should shift behavior based on user actions,
   rather than forcing explicit mode switches.

6. QUIET SUPPORT, NOT AUTHORITY
   AI and system suggestions should guide, not decide.

---------------------------------------------------------------------
LOOK, FEEL, AND TONE
---------------------------------------------------------------------

Tone:
- Calm
- Supportive
- Non-judgmental
- Quietly confident

Avoid:
- gamification
- pressure
- loud feedback
- authoritative AI language

Use:
- subtle visual confirmations
- soft nudges (“Either one is good”)
- minimal text

Emotional goals:
- reduce anxiety
- create momentum
- reinforce progress
- enable letting go

---------------------------------------------------------------------
CORE USER EXPERIENCE FLOW
---------------------------------------------------------------------

The app supports a fluid progression through three cognitive phases:

---------------------------------------------------------------------
1. DISCOVERY PHASE
---------------------------------------------------------------------

Purpose:
- Understand the burst
- Let decision criteria emerge naturally

Behavior:
- Fast scrubbing or stack navigation
- No pressure to decide
- Optional light marking:
  - mark good (+)
  - mark bad (-)
  - leave neutral

UI:
- timeline showing all images
- subtle markers for user annotations
- optional AI hints (very light)

Key principle:
User is exploring, not deciding.

---------------------------------------------------------------------
2. NARROWING / FOCUS PHASE
---------------------------------------------------------------------

Triggered by:
- marking highlights
- pausing on images
- revisiting areas
- mild hesitation

Purpose:
- identify strong candidates
- reduce the set

Interactions:
- pull images out as highlights
- mark multiple candidates
- timeline shows clusters of interest

System response:
- begins surfacing selected images
- may introduce comparison affordances

Key principle:
User begins forming preferences.

---------------------------------------------------------------------
3. DECISION / SELECTION PHASE
---------------------------------------------------------------------

Purpose:
- finalize selections
- remove weaker images

Modes may emerge naturally:
- comparison
- refined filtering
- final selection

System supports:
- confidence
- speed
- reversibility

---------------------------------------------------------------------
DECISION-MAKING MODES (COEXISTING OPTIONS)
---------------------------------------------------------------------

These are not rigid modes but interaction patterns that emerge.

---------------------------------------------------------------------
A. SWIPE / BINARY FILTERING
---------------------------------------------------------------------

Best for:
- clear feature presence/absence
- obvious rejects

Examples:
- eyes closed vs open
- action captured vs missed

Interaction:
- left/right swipe or keyboard equivalent

Strength:
- fast, low cognitive load

Weakness:
- poor for subtle distinctions

---------------------------------------------------------------------
B. DISCOVERY PASS (NON-DESTRUCTIVE)
---------------------------------------------------------------------

Best for:
- unknown criteria
- initial orientation

Interaction:
- rapid browsing
- light marking only

Outcome:
- mental model of burst
- anchors for next phase

---------------------------------------------------------------------
C. PAIRWISE COMPARISON (TOURNAMENT STYLE)
---------------------------------------------------------------------

Best for:
- subtle quality differences
- ranking best images

Interaction:
- choose between A vs B
- loser eliminated
- winner continues

Enhancement:
- seeded with AI best
- optionally track top 2–3

---------------------------------------------------------------------
D. OVERLAY / TAP-TO-TOGGLE COMPARISON
---------------------------------------------------------------------

Best for:
- micro differences (eyes, sharpness, expression)

Interaction:
- two images aligned
- tap or press to toggle A/B

Strength:
- highlights subtle differences

Risk:
- can increase over-analysis

---------------------------------------------------------------------
E. MULTI-KEEP / CATEGORY SELECTION
---------------------------------------------------------------------

Best for:
- capturing different “types” of moments

Example:
- before / during / after action

Interaction:
- allow multiple “keeps”
- optional grouping or labeling

---------------------------------------------------------------------
F. AI-ASSISTED DECISION ANCHORING
---------------------------------------------------------------------

AI roles:
- suggest best candidate
- highlight potential issues
- estimate similar-quality cluster

Examples:
- “Suggested”
- “Several similar-quality shots”

Key constraint:
AI is suggestive, never authoritative.

---------------------------------------------------------------------
AI / ML SIGNALS (SUBTLE ONLY)
---------------------------------------------------------------------

Possible detections:
- eyes closed / blinking
- blur / lack of sharpness
- face visibility issues

Presentation:
- small indicators (dots, light tint)
- never overwhelming
- often only visible on focus

Guiding principle:
“Quiet nudge, not loud warning”

---------------------------------------------------------------------
HANDLING INDECISION (CRITICAL UX MOMENT)
---------------------------------------------------------------------

Detection:
- repeated toggling (e.g. 6–8 times)
- hesitation / dwell time

Response options:
1. Soft message:
   - “These look very similar”
   - “Either one is good”

2. Gentle suggestion:
   - highlight one as “Suggested”

3. Behavioral nudge:
   - slight forward motion
   - pre-selection with easy override

4. Escape hatch:
   - allow “keep both”

Goal:
Reduce overthinking and restore flow.

---------------------------------------------------------------------
CONFIDENCE & PROGRESS FEEDBACK
---------------------------------------------------------------------

Timeline:
- shows all images in burst
- markers for:
  - good
  - bad
  - neutral

Benefits:
- externalizes memory
- reduces fear of missing something

Session-level feedback:
- bursts reviewed
- photos removed
- space saved

Framing:
- emphasize progress and curation
- avoid overwhelm

Example:
“You found 12 great photos today”

---------------------------------------------------------------------
EMOTIONAL DESIGN
---------------------------------------------------------------------

Primary emotional shifts:
- overwhelm → manageable chunks
- fear → safety
- hesitation → momentum
- doubt → confidence

Key tools:
- reversibility
- small wins
- non-judgmental language
- local scope (“this burst”)

---------------------------------------------------------------------
ADAPTIVE BEHAVIOR (NO EXPLICIT MODES)
---------------------------------------------------------------------

The system responds to:
- speed of interaction
- marking behavior
- hesitation

Examples:
- fast swiping → stay in filter mode
- marking highlights → surface comparison
- toggling repeatedly → introduce nudges

Goal:
Flow feels natural, not controlled.

---------------------------------------------------------------------
TECH STACK (BRIEF)
---------------------------------------------------------------------

- Swift + SwiftUI (primary UI)
- PhotoKit (PHAsset, burstIdentifier, PHCachingImageManager)
- Local, on-device processing (privacy-first)
- Use Apple burst metadata (autoPick) for initial “AI” suggestion
- Optional Vision framework (faces, eyes, blur heuristics)
- Asynchronous thumbnail loading (non-blocking UI)
- Batched deletion via PHPhotoLibrary.performChanges
- State managed via ObservableObject view models
- Preload adjacent bursts for performance

---------------------------------------------------------------------
END STATE VISION
---------------------------------------------------------------------

A tool that makes photo cleanup feel:
- fast
- safe
- controlled
- even enjoyable

Where users:
- move quickly without fear
- trust their decisions
- and gradually become more confident decision-makers

Not just deleting photos—
but curating their memories with ease.
