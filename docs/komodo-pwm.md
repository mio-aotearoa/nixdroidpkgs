# Pixel 9 Pro XL (komodo): Pixel 8 Pro-style PWM & DPP matrix experiment

## Background & why we switched back from the 1-byte experiment

- Commit `3320ffac` originally ported the Pixel 8 Pro (HK3) style 4-byte `freq_cmd` (`{mode, 0x43, 0x43, 0x03}` + `0x21` prefix) and `ea_panel_calc_backlight()` / `linear_matrix_application_threshold` DPP linear matrix scaling to CM4/KM4 (`kernel/pixel9pro-stock-0x01.patch`).
- Commit `2d0c67b6` replaced that with a minimal 1-byte `pwm_mode` experiment on register `0xBD` (without `43 43 03`, `0x21`, or DPP matrix compensation). On-device testing showed that all modes looked identical to stock and had no visible effect.
- The previous experiment restored the `3320ffac` kernel patch (4-byte `freq_cmd` + DPP linear matrix override) so we can evaluate its behavior towards a working high-PWM hack on Pixel 9 Pro XL, while keeping the safer non-persistent boot-reset mechanism from `2d0c67b6`.

## Safe boot-reset behavior (always starts stock)

Every reboot is guaranteed to start in stock behavior:

1. **Kernel defaults are stock:**
   - `freq_cmd` defaults to `{0x00, 0x00, 0x00, 0x00}` in `panel-gs-km4.c` and `panel-gs-cm4.c`. Because `freq_cmd[1] == 0 && freq_cmd[2] == 0`, the driver takes the stock `0xB0 0x00 0x01 0xBD` / `0xBD val` path.
   - `linear_matrix_application_threshold` defaults to `1` in `exynos_drm_crtc.c` (disabled for all normal brightness levels).
2. **RAM-only Android property:**
   - Settings writes `sys.komodo_high_emission_frequency_mode` (non-persistent `sys.*` property, not `persist.sys.*`), so no selection can survive a reboot.
3. **Explicit `early-boot` reset & `boot_completed` guard:**
   - `init.komodo.pwm.rc` resets `freq_cmd` to `0x00,0x00,0x00,0x00`, `bd_write_mode` and `bd_wrap_unlock` to `0`, and `linear_matrix_application_threshold` to `1` on `early-boot`.
   - The `setprop sys.komodo_high_emission_frequency_mode off` on `early-boot` cannot succeed: `vendor_init` is denied `set` on `exported_system_prop`. The property still reads empty after a reboot, and every mode trigger requires `property:sys.boot_completed=1`, so the reset does not depend on it. Expect the corresponding `avc: denied` line in `dmesg`.
   - All mode triggers (`off`, `zero`..`seven`) require `property:sys.boot_completed=1`.

## What each mode sets

Each mode sets the write form, the payload and the compensation threshold independently. `bd_write_mode` is `0` for the stock single byte, `1` for a one-byte operation set taken from `freq_cmd[0]` (locked with `bd_wrap_unlock`), `2` for the Pixel 8 Pro four-byte payload behind the `0x21` sub-command and `3` for both writes at once (what the first experiment sent).

| UI selection | `bd_write_mode` | `bd_wrap_unlock` | `freq_cmd` (`panel_gs_km4` / `panel_gs_cm4`) | `linear_matrix_application_threshold` (`exynos_drm`) |
| --- | --- | --- | --- | --- |
| `Off (stock; default each boot)` | `0` | `0` | `0x00,0x00,0x00,0x00` (stock path) | `1` (disabled) |
| `Mode 0` (brightness compensation only) | `0` | `0` | `0x00,0x00,0x00,0x00` (stock path) | `600` |
| `Mode 1` | `1` | `1` | `0x03,0x00,0x00,0x00` | `600` |
| `Mode 2` | `1` | `1` | `0x07,0x00,0x00,0x00` | `600` |
| `Mode 3` | `2` | `0` | `0x01,0x43,0x43,0x03` | `600` |
| `Mode 4` | `2` | `1` | `0x07,0x43,0x43,0x03` | `600` |
| `Mode 5` | `1` | `1` | `0x07,0x00,0x00,0x00` | `1` (disabled) |
| `Mode 6` | `1` | `1` | `0x00,0x00,0x00,0x00` | `600` |
| `Mode 7` | `3` | `0` | `0x01,0x43,0x43,0x03` | `600` |

## Komodo observations, 2026-11-29

With the previous Mode 0 (four-byte override and threshold 600), lock/wake changed the banding seen on a Samsung camera at 1/4000 s. PWM frequency was not measured. Scrolling sometimes briefly blacked out the screen, with immediate recovery. Later runs also showed brief blackouts while idle. At higher slider settings the screen turned yellow and sometimes flashed. Lowering brightness restored normal color in the most recent run. An earlier run still showed symptoms after selecting Off. Rebooting to Off restored normal appearance throughout the tested brightness range. The raw brightness at onset and the active refresh rate were not recorded.

## Komodo observations, 2026-12-02 (GrapheneOS `2026112700`)

- **Revised Mode 0 (brightness compensation only):** After selecting the mode, locking, and unlocking, the display appeared unchanged.
- **Mode 1 (experimental panel commands and brightness compensation):** After selecting the mode, locking, and unlocking, PWM appeared higher through a Samsung phone camera. The display darkened while scrolling and then recovered. At higher brightness it turned yellow. PWM frequency, camera exposure, active refresh rate, and raw brightness at onset were not recorded for this run.

Both modes use threshold `600`. The symptoms appeared with Mode 1 in this run, which points toward the experimental panel commands or their interaction with brightness compensation. The camera observation is qualitative, and the apparent lack of change in Mode 0 leaves actual matrix application unverified.

## Komodo observations, 2026-12-06 (GrapheneOS `2026113000`)

- **Mode 0:** normal at every brightness.
- **Mode 1:** black frames while scrolling, yellow at high brightness.
- **Mode 2:** yellow at high brightness, scrolling not reported.
- **Mode 3:** black frames while scrolling, yellow at high brightness.
- The black frames are tied to animation, not to a brightness level: the screen drops frames while a scroll or other animation is being drawn, at any slider position. That matches the refresh-rate switches an LTPO panel makes during motion, each of which re-runs `km4_set_panel_feat_early_exit()` and so re-sends the panel write.

Mode 0 and Mode 1 share the same compensation and differ only in the panel write, and Mode 0 is clean, so the compensation path itself is not producing either symptom. Mode 2 has the panel write with compensation disabled and still goes yellow, which puts the yellow on the panel register alone.

### Why the four-byte payload cannot work on KM4

`panel-gs-km4.c` uses `0xB0 0x00 <page> 0xBD` to select a page and then writes parameters to `0xBD`. Every stock use of the `0x21` sub-command takes exactly one payload byte (`GS_DCS_BUF_ADD_CMD(dev, 0xBD, 0x21, (te_freq == 240) ? 0x41 : 0x01)` for gating TE), and `0xBD 0x21` with no payload is the trigger the driver sends before writing `0x60` and `0xF7 0x0F`. The Pixel 8 Pro form sends four payload bytes behind `0x21`; on KM4 the last three have nowhere to go and spill into the neighbouring page parameters. The driver also already provides `unlock_cmd_f0`, `freq_update` and `lock_cmd_f0`, so the wrapping sequence the Pixel 8 Pro port relies on exists here natively.

The stock one-byte value is `0x01` in early exit and `0x81` otherwise, and `0x41` selects 240 Hz gating for TE, so the low bits of that byte are a plausible mode field. Modes 1, 2, 5 and 6 test that field with a legal one-byte write.

## Controlled comparison

Reboot between trials, check Off first, select the trial mode, then lock and unlock. Use the same brightness, ambient light, refresh settings, camera exposure and scrolling page. Record camera banding, black frames during a fling, and tint separately, with the slider position at onset. Stop the sweep if flashing returns.

The modes are chosen so each comparison isolates one question:

- **Mode 1 / Mode 2 / Mode 6** — low three bits of the one-byte operation set (`0x03`, `0x07`, `0x00`) with a legal write and compensation on. This is the main question: does that byte select an emission mode on KM4 at all?
- **Mode 1 versus Mode 5** — the same write with and without compensation, so a tint or darkening that only appears with compensation cannot be confused with a panel effect.
- **Mode 3 versus Mode 7** — the four-byte payload alone versus the first experiment's two writes. If the yellow and black frames persist in Mode 3, the un-prefixed write was never the cause; if they disappear, it was.
- **Mode 3 versus Mode 4** — payload `0x01` versus `0x07`, and with versus without the `F0` unlock / `F7 0F` update / `F0` lock wrapper the stock driver uses around frequency changes.

Judge banding on a camera, not by eye: a correct frequency change is invisible on a still screen, and a tint is not evidence that the frequency moved.

## Testing & observation checklist

1. **Baseline (`Off`):** Verify stock behavior, then select the mode under test in *Settings → Accessibility → Experimental PWM mode (resets after restart)*.
2. **Cycle screen off/on:** `km4_set_panel_feat_early_exit` / `cm4_set_panel_feat_early_exit` only sends `0xBD` commands on panel feature updates (e.g., screen off/on or refresh rate change).
3. **Observe brightness & DPP matrix scaling:**
   - When `linear_matrix_application_threshold` is `600` and requested brightness is `< 600`, `ea_panel_calc_backlight()` clamps panel hardware brightness to `600` and sets `linear_matrix_override` to scale down via DQE/DPP.
   - Note that `exynos_drm_crtc_get_linear_matrix()` is hooked in `exynos_drm_crtc_atomic_enable()`, so if the screen jumps bright on low brightness, test whether a screen off/on cycle or display commit engages the DPP matrix, or whether the DQE linear matrix scale/offset behavior differs on Pixel 9 (`caimito`/`zumapro`).
4. **Measure PWM:** Compare Modes 1 and 2 against the Off baseline. In separate trials, compare modes `1`–`7` at fixed brightness (< 600 and >= 600) and refresh rates (60/80/120 Hz), plus AOD and fingerprint unlock.
5. **Verify reboot safety:** Reboot after selecting a non-Off mode and confirm `getprop sys.komodo_high_emission_frequency_mode` is `off`, `freq_cmd` is `0,0,0,0`, and `linear_matrix_application_threshold` is `1`.

## References

- [Original Pixel 8 Pro PWM/pixel-on-ratio change (updateing)](https://github.com/updateing/android_kernel_google_zuma/commit/759e096a6ba39687e0ebe20cf5845ecf69632868)
- [Kernel patch](file:///home/dev/Documents/repo2/kernel/pixel9pro-stock-0x01.patch)
- [Init RC patch](file:///home/dev/Documents/repo2/gos/komodo-high-emission-frequency-adevtool.patch)
- [Settings patch](file:///home/dev/Documents/repo2/gos/komodo-high-emission-frequency-settings.patch)
- [Sepolicy patch](file:///home/dev/Documents/repo2/gos/komodo-high-emission-frequency-sepolicy.patch)
