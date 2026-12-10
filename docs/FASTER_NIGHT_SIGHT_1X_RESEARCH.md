# Faster Night Sight at 1×

Research updated 10 December 2026.

## Current result

Pixel 8 Pro has an opt-in experimental build hook. The recorded comparison has
no demonstrated speed gain. Support for other devices remains untested.

| Same-build capture | Original budget, seconds | Experimental switch enabled, seconds |
| --- | --- | --- |
| 1 | 5.30 | 5.29 |
| 2 | 5.08 | 5.57 |
| 3 | 5.20 | 5.27 |
| Median | 5.20 | 5.29 |

These measurements cover shutter injection through first observed JPEG larger
than 100 KB. They include ADB overhead and do not establish preview recovery
time or final completion of all metadata writes.

All six JPEGs decoded at 3072 × 4080 with a reported focal length of 6.9 mm.
Exposure was 0.272716 seconds for five shots. Experimental shot 2 reported
0.098482 seconds and ISO 2774. A changed exposure alone does not establish
that the budget hook ran. The saved run lacks activation logs.

Downsampled grayscale comparisons gave median mean brightness of 80.89 for
baseline and 80.69 for experimental captures. These coarse measurements
provide a consistency check. They do not establish image quality parity.

Raw captures and benchmark scripts from this session are in
`/private/tmp/fast-night-sight.Te9wFL`. This temporary directory may be removed
by the operating system.

## Implementation and limits

`build_113_patch.py --fast-night-sight-experiment` adds
`applyFastNightSightBudget` before `mtm.a()` builds the native burst options.
It supplies an optional 1200 ms total capture budget using the existing
`mtm.p` input.

The experiment requires Pixel 8 Pro (`husky`), dedicated Night Sight,
standard resolution, automatic shutter and gain, metadata reporting 1× and
the 6.9 mm main lens, and a supported handheld branch. It skips tripod
capture and several specialized Night Sight branches. Preview exposure
multiplied by ISO must be at most 50,000,000,000 ns × ISO.

This threshold is an experimental heuristic awaiting controlled low-light
validation. Missing metadata also skips the experiment. An existing positive
budget of 1200 ms or less is retained.

The build flag defaults off. Included experimental builds additionally require
`adb shell setprop log.tag.FastNightSight DEBUG` to activate the hook.
`adb shell setprop log.tag.FastNightSight INFO` disables it. These shell
switches are research controls.

Offline continuation added debug reasons for the tripod, specialized-capture
and dark-scene exclusions. Those changes need a new APK and device validation.
The previous experimental APK remains installed on the test phone from the
9 December session. Its switch state should be checked before further use.

## Next device verification

1. Capture the eligibility and application logs for every shot. Require an
   application log before treating a shot as an active experimental sample.
2. Use handheld moderate-low-light captures for the eligible case. A propped
   phone may enter the tripod branch and intentionally skip the experiment.
3. Alternate enabled and disabled captures on the same build and scene.
4. Measure preview recovery and stable final JPEG completion separately.
5. Compare detailed crops, shadow noise, motion blur and HDR output.
6. Verify tripod, very dark, 0.5×, 2×, telephoto, front-camera, high-resolution
   and manual-exposure exclusions before expanding the device list.

Until eligible captures show a repeatable speed improvement with acceptable
image quality, the implementation remains experimental.
