# Komodo PWM trial sheet

Fill one row per observation. Write "n/a" when you could not measure a value.
Do not write a value from memory. Numbers only from this session.

## Before the first trial

1. **Build check.** The M100/M5 modes and the page select are not in any built image yet. Build `.#gos.komodo.releaseScript` from the current tree and flash it first. The kernel tag stays `2026122600`, so the build number cannot tell the new image from the old one; step 2 is the real check.
2. **Mode list check.** Settings → Accessibility → *Experimental PWM mode (resets after restart)* must show 11 entries: Off, M100, M5, F1, F2, F3, F4, P1, P2, P3, P4. If it shows M50, the phone runs the old build; do not select M50 on that build (it crashes Settings). If it shows 5 entries (Off, Mode 0–3), it is much older; stop and flash the new build.
3. **Refresh rate visible.** Developer options → *Show refresh rate*: ON. Write the number in the corner for every trial.
4. **Fixed brightness.** Auto-brightness OFF. Slider at 30 %. Do not touch it during a trial.
5. **Camera (optional).** Same phone model as the earlier runs. Pro mode, ISO 100, shutter 1/4000 s, fixed focus, fixed distance. Show one fixed white image at full screen. Without a camera, use the eye-only section below.
6. **Force the brightness update.** After every mode selection, turn the screen off and on. The new floor and scale are read only when the panel brightness is set, so a selection alone may change nothing.
7. **Confirm the mode reached the kernel** after every selection:

```sh
adb shell cat /sys/module/panel_gs_km4/parameters/pwm_trial
adb shell cat /sys/module/exynos_drm/parameters/linear_matrix_application_threshold
adb shell cat /sys/module/exynos_drm/parameters/linear_matrix_force_scale
adb shell getprop sys.komodo_high_emission_frequency_mode
```

   On 2026-12-29 the three `cat` commands returned `Permission denied` to `adb shell`
   on a GrapheneOS user build. Use `adb bugreport` instead. It runs as root, so it
   includes the kernel log:

```sh
adb bugreport /tmp/komodo-br.zip
cd /tmp && unzip -o komodo-br.zip -d komodo-br >/dev/null
grep -a -r -e "ea_panel" -e "PWM trial" -e "komodo_high_emission" komodo-br | head -60
```

   The `ea_panel: req_bl=… floor=… force_scale=… out_bl=… matrix=…` line shows the
   values the kernel really uses. The `getprop` value alone does not prove that the
   init write landed or that the mode reached the panel.

8. **Kernel log.** Try `adb shell dmesg | grep -e ea_panel -e "PWM trial"`. On a GrapheneOS user build this may be denied to `adb shell`. If it is denied, use the `adb bugreport` commands above.

## Baseline: Off, fresh boot

| Field | Value |
| --- | --- |
| Build number | |
| Kernel version | |
| Refresh rate shown | |
| Slider position | 30 % |
| Camera band count | |
| Camera exposure | 1/4000 s, ISO 100 |
| Flicker onset slider position | |
| Tint at high brightness | |
| Blackouts | |

## Phase 0: chain proof (M100, M5, F4)

One boot is enough. Slider at 30 %. After each selection, turn the screen off and on.

| Mode | Floor | Forced scale | Expected result | Observed |
| --- | --- | --- | --- | --- |
| M100 | 3000 | 100 | Much brighter than Off | |
| M5 | 3000 | 5 | Much dimmer than Off | |
| F4 | 3000 | auto (~27 % at slider 30 %) | About the same as Off | same as Off (2026-12-29) |

**Why this replaced M50.** M50 was the old 50 percent proof. Its label contained `%`
and crashed Settings on the old build (`UnknownFormatConversionException` from
`ListPreference.getSummary`). The controller now escapes `%`, and the new labels contain
no `%`, so the new build cannot crash on them. The 2026-12-29 M50 run showed no dimming,
most likely because the panel brightness was not set again after the selection.

**Decision.** M100 brighter and M5 dimmer → the panel floor and the DPP scale both work; run Phase 1.
M100 not brighter → the floor or the init trigger is dead; fix that before Phase 1.
M100 brighter but M5 normal → the DPP scale is dead; Phase 1 cannot work.
Record the `ea_panel` line for each mode from `adb bugreport`.

## Phase 1: floor sweep at slider 30 %

One boot is enough. Select a mode, wait 10 s, photograph, record, then select the next.

| Trial | Floor | Refresh rate | Band count | Screen brightness vs Off | Tint | Blackout | `dmesg` line |
| --- | --- | --- | --- | --- | --- | --- | --- |
| F1 | 600 | | | | | | |
| F2 | 1200 | | | | | | |
| F3 | 2047 | | | | | | |
| F4 | 3000 | | | no visible change (2026-12-29) | none | none | `req_bl=826 floor=3000 force_scale=0 out_bl=3000 matrix=on coef=2255/8191` |

**Brightness stays the same on purpose.** In F1–F4 the kernel raises the panel
brightness to the floor and scales the image down by the same ratio through the DPP
matrix. So the eye sees about the same brightness as Off. The result to compare is the
camera band count, not the brightness. At floor 3000, slider 30 %, the kernel log shows
`req_bl=826` became `out_bl=3000` with `matrix=on coef=2255/8191` — a 27.5 % scale.
Without the matrix, the screen would be about 3.6 times brighter than Off. It is not,
so the matrix override does reach the display pipeline. The 2026-12-29 bugreport also
shows `ea_panel: crtc linear_matrix override on coef=… out_c0=… (base=default)`.

**Decision.** Band count falls as the floor rises → digital dimming works; stop here, Phase 2 is not needed.
Band count does not change → the panel rate does not follow brightness; go to Phase 2.

## Eye-only trials (no camera)

Use this when no camera is available. It is qualitative: record what you see, not a
number. Do it in a dim room. Use a full white screen (a blank browser page works).
Keep auto-brightness OFF.

**A. Chain proof at slider 30 %.** Select Off and note the white screen. Select M100:
it must look much brighter. Select M5: it must look much dimmer. Select F4: it must look
about the same as Off. Turn the screen off and on after each selection. This replaces
the old M50 test.

**B. Flicker at the lowest slider.** White screen, slider at minimum. Look straight at
the screen, then just to the side of it (side vision sees flicker better), then dart your
eyes quickly across it. A low PWM rate shows a dashed trail of dots. Do Off, then F4.
Fewer dots or a shorter trail means a higher rate.

**C. Stroboscopic hand wave and flicker onset.** Slider at 30 %, white screen. Move a
hand or a finger quickly side to side in front of the screen, about 10–20 cm away. A low
rate shows two or more ghost edges. Do Off, F1, F2, F3, F4. Fewer ghosts means a higher
rate. Then find the lowest slider position where the ghost edges disappear for each
mode: move the slider down in small steps until they appear. Write that position. A
higher floor should move it down.

**D. Refresh rate.** Developer options → *Show refresh rate*: ON. Note the number for
each mode. A rate change alone changes the flicker.

| Trial | Brighter/dimmer vs Off (A) | Dots/trail (B) | Hand ghosts (C) | Flicker onset slider (C) | Rate shown (D) | Banding at low brightness |
| --- | --- | --- | --- | --- | --- | --- |
| Off | n/a | | | | | |
| M100 | much brighter (expected) | n/a | | n/a | | |
| M5 | much dimmer (expected) | n/a | | n/a | | |
| F1 | about the same | | | | | |
| F2 | about the same | | | | | |
| F3 | about the same | | | | | |
| F4 | about the same | | | | | |

**Decision.** M100 brighter and M5 dimmer (A) → the whole chain works. Fewer dots or
ghosts, or a lower flicker onset, as the floor rises (B, C) → digital dimming works; stop,
Phase 2 is not needed. No change even at 1 percent slider → the panel rate does not
follow brightness, so Phase 2 is needed.

**Caution.** At the lowest slider, F2–F4 may show coarse steps or noise in dark areas,
because the matrix divides the image by a large factor. Write it down if you see it.
Do not select P1–P4 without a reboot between them.

## Phase 2: four-byte payload (one payload per boot)

Select one mode, wait 10 s, check the image, photograph, record, then reboot.
Stop Phase 2 at the first artifact. Reboot after any artifact.

| Trial | Payload sent | Refresh rate | Band count | Same rate as Off? | Tint | Blackout | `dmesg` line |
| --- | --- | --- | --- | --- | --- | --- | --- |
| P1 | `BD 21 01 83 03 03` | | | | | | |
| P2 | `BD 21 01 43 43 03` | | | | | | |
| P3 | `BD 21 01 83 43 03` | | | | | | |
| P4 | `BD 21 01 83 03 43` | | | | | | |

**Gate.** P1 must be clean. If P1 breaks the image, KM4 does not accept this payload and the family is closed.

**Page select.** The new build sends `B0 00 01 BD` before the four-byte payload, as stock does. The 2026-12-29 build did not, so its P payloads could land on the wrong page. Only the new build can test P2 as a positive control.

## Recovery if the screen goes black

1. Press power once. Wait 5 s. Press power again.
2. Note whether `adb shell` still answers and whether the phone still vibrates.
3. If the display stays black, hold power + volume down for about 10 s to reboot.
4. After the reboot, confirm Off: `adb shell getprop sys.komodo_high_emission_frequency_mode` is empty.

## Notes
