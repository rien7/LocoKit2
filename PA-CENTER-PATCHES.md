# pa-center patches on LocoKit2

Branch `pa-center` of this fork. Base: https://github.com/sobri909/LocoKit2 at
`d34ce096de099e766196622274a61592079041df`. Each change is marked `PA-CENTER PATCH` in the code
and is one commit.

1. **Stationary sleep-cycle cap.** `Sources/LocoKit2/Managers/TimelineRecorder.swift`:
   `updateSleepCycleDurationFallback()` reaches `TimelineRecorder.stationarySleepCycleCap`
   (default 30 s, which is upstream's behaviour) after 30 stationary minutes:
   - 6 s for the first 2 minutes;
   - 6 → 30 s over minutes 2–10;
   - 30 s → cap over minutes 10–30.

   A host that assigns no LocoKit places only ever takes this path. A 30 s GPS probe all day was
   its largest stationary drain. The host sets the cap (pa-center: 120 s).
2. **No `Bundle.module`.** `Sources/LocoKit2/Extensions/Bundle+LocoKit2.swift`: the package's
   strings are read from `Bundle.locoKit2`. That is the resource bundle
   `LocoKit2_LocoKit2.bundle` when the app carries it, else the main bundle: the English keys.
   - SwiftPM's `Bundle.module` stops the app (`fatalError`) without that bundle, and an app
     packaged without Xcode (nsh) has none.
   - With no bundle, `MovingState`/`RecordingState.stringValue` are always the English values that
     their `init?(stringValue:)` reads back.

Tests: `Tests/LocoKit2Tests/PaCenterPatchTests.swift`.

To follow upstream: rebase this branch on its newer `main` and keep each patch.
