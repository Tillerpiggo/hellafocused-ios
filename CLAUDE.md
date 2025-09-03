# Claude Code Guidelines for HellaFocused iOS

## No Redundant Comments

**Bad:**
```swift
// Child references - just pointers, not copies
@Published var subtasks: [Task] = []
```

**Better:**
```swift
@Published var subtasks: [Task] = []
```

Only comment non-obvious decisions (like `weak` references for retain cycles).

## Key Files to Check

Web app ground truth:
- `/hellafocused/lib/types.ts` - Data models
- `/hellafocused/store/app-store.ts` - App logic
- `/hellafocused/store/focus-store.ts` - Focus mode

## Current MVP Status

- In-memory data only
- No persistence, priority, or animations
- Basic hierarchy and focus mode

Update FEATURES.md as you implement.