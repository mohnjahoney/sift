Include basic instructions from
@CODEX_INSTRUCTIONS.md

Follow these project instructions.

Before writing code, briefly restate the key rules you will follow.

TASK: Prompt 1 — App Skeleton + Photo Access

Build a minimal macOS SwiftUI app that can access the user’s Photos library, fetch photo assets, group them into bursts, and display a simple list for verification.

Requirements:

1. App Structure
- Create a macOS SwiftUI app using modern SwiftUI patterns
- Use an ObservableObject ViewModel as the single source of truth
- Do not embed business logic inside Views

2. Photo Permissions
- Request authorization using PHPhotoLibrary.requestAuthorization
- Handle all authorization states (authorized, limited, denied, etc.)
- Display a simple message if access is denied

3. Fetch Assets
- Fetch all image-type PHAsset objects
- Group assets by burstIdentifier
- Ignore assets without a burstIdentifier
- Create a simple Burst model:
  - id (String)
  - assets: [PHAsset]

4. ViewModel
- Create a ViewModel that:
  - requests permission
  - fetches assets
  - groups bursts
  - exposes an array of Burst objects

5. UI
- Display a simple list of bursts:
  - each row shows:
    - burst identifier (shortened if needed)
    - number of photos in the burst
- Add a simple loading state
- Add a simple empty state (no bursts found)

6. Verification
- Ensure we can:
  - see a list of bursts
  - confirm counts are correct
  - confirm data loads without blocking UI

7. Constraints
- Do NOT implement any comparison UI yet
- Do NOT implement gestures
- Do NOT implement bench / champion logic yet
- Keep everything simple and debuggable

8. Debugging
- Add basic console logs:
  - number of assets fetched
  - number of bursts found

Deliver clean, minimal, working Swift code that compiles and runs.