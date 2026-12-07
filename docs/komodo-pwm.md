# Pixel 9 Pro XL (Komodo) PWM experiments

## Experiment history

| Commit | Change and recorded result |
| --- | --- |
| `eafeff39`, `3b5a3d7a`, `c8407462` | The September Pixel 9 Pro family port added the shared display patch. Follow-up commits fixed patch formatting and a duplicate-state compilation error. |
| `e8d1ed35`, `41d7ed9b` | Added Komodo's Settings control and fixed how selections reached the kernel parameters. |
| `3320ffac` | Ported the Pixel 8 Pro HK3 four-byte `0xBD` commands and DPP brightness compensation to KM4 and CM4, with stock kernel defaults. |
| `2d0c67b6` | Replaced the port with a one-byte override on the stock write path. The low bits could vary while the stock `0x80` bit was preserved. The notes report no visible difference from stock. This version had no added unlock/update/lock wrapper or DPP compensation and introduced the RAM-only setting. |
| `1442778e` | Restored the four-byte commands and DPP compensation, retaining the RAM-only reset. |
| `59106ec4`, `a7ed46f5` | Made Mode 0 compensation-only, then made Mode 2 use the same four-byte commands as Mode 1 with compensation disabled. |
| `a68b7639` | Remapped Modes 1–7 to vary the write form, payload, wrapper and compensation. The commit records a kernel build with the new KM4 module parameters. |

## Safe boot-reset behavior (always starts stock)

Every reboot is guaranteed to start in stock behavior:

1. **Kernel defaults are stock.** `pwm_trial=0` uses the original one-byte command and `linear_matrix_application_threshold=1` disables compensation for normal brightness levels.
2. **The selection is RAM-only.** Settings writes `sys.komodo_high_emission_frequency_mode`. It reads empty after a reboot and Settings treats the empty value as Off.
3. **Init restores the module parameters at early boot.** Mode triggers require `sys.boot_completed=1`.

## Next firmware mode mapping

These modes supersede the `a68b7639` mapping used to interpret the earlier tests.

| UI selection | `pwm_trial` | Payload | Added wrapper | Compensation threshold |
| --- | --- | --- | --- | --- |
| Off | 0 | Native `0x01` / `0x81` | No | 1 |
| Mode 0 | 0 | Native `0x01` / `0x81` | No | 600 |
| Mode 1 | 1 | Native `0x01` / `0x81` | No | 1 |
| Mode 2 | 2 | Native `0x01` / `0x81` | F0 unlock / F7 update / F0 lock | 1 |
| Mode 3 | 3 | Candidate `0x03` / `0x83` | No | 1 |

Mode 1 sends the stock commands and identifies the trial in dynamic debug output when enabled. Mode 2 reproduces the wrapper in its previous position around the operation-set write. The stock feature-update caller already unlocks the panel before that write and locks it after the remaining feature and frequency commands. The added wrapper can therefore issue an early update and relock the panel before those later commands.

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
- Black frames were reported during scrolling or other animations at any slider position.

These observations refer to the pre-`a68b7639` mapping. Modes 0 and 1 shared the same compensation setting, and the artifacts appeared with the experimental panel commands in Mode 1. Mode 2 used the same four-byte commands as Mode 1 with compensation disabled and still went yellow. Motion-triggered refresh changes could explain why the panel commands were resent during animation. The trial did not record refresh transitions.

### Why the next build uses one-byte writes

`panel-gs-km4.c` uses `0xB0 0x00 <page> 0xBD` to select a page and then writes parameters to `0xBD`. Every stock use of the `0x21` sub-command takes exactly one payload byte (`GS_DCS_BUF_ADD_CMD(dev, 0xBD, 0x21, (te_freq == 240) ? 0x41 : 0x01)` for gating TE), and `0xBD 0x21` with no payload is the trigger the driver sends before writing `0x60` and `0xF7 0x0F`. The Pixel 8 Pro form sends four payload bytes behind `0x21`. The stock KM4 driver gives no example of that longer payload, and the display artifacts make it a poor control for the next experiment. The driver also already provides `unlock_cmd_f0`, `freq_update` and `lock_cmd_f0`, so the wrapping sequence the Pixel 8 Pro port relies on exists here natively.

The stock one-byte value is `0x01` in early exit and `0x81` otherwise, and `0x41` selects 240 Hz gating for TE, so the low bits of that byte are a plausible mode field. The new candidate mode tests that field while retaining the stock command order.

## Komodo observations, 2026-12-08 (GrapheneOS `2026120400`)

| Selected mode | On-device result |
| --- | --- |
| Mode 0 | Display looked normal after screen off/on. |
| Mode 2 | After rebooting and selecting Mode 2, two power-button presses cycled the display. It stayed black, but the phone still vibrated on a long power-button press. A reboot was needed to recover. |
| Mode 5 | The display stayed black after screen off/on. A reboot was needed to recover. |

These trials recorded visible behavior. The active panel parameters, refresh rate, brightness and PWM frequency were unrecorded. Confirm the deployed mapping before assigning a cause from the build number alone. Under the `a68b7639` mapping, Modes 2 and 5 both send one-byte `0x07` or `0x87` depending on early exit, with the added F0 unlock / F7 update / F0 lock sequence. Mode 5 uses threshold `1`. If this mapping was active, the wake failure occurred with compensation disabled. The test leaves the payload, wrapper and surrounding command order as possible causes.

The historical [mode table at `a68b7639`](https://github.com/mio-19/repo/blob/a68b763934cd2e56cb56aee384cf7bae9c2b6cdd/docs/komodo-pwm.md#what-each-mode-sets) records the full mapping for that patch revision.

## Next test session

### Verify the installed build and collect a baseline

1. Start from a fresh reboot in Off. Record the build number, fingerprint and kernel version. If the panel sysfs parameters are readable, capture `pwm_trial` and `linear_matrix_application_threshold` on the new firmware. For build `2026120400`, capture the older `freq_cmd`, `bd_write_mode` and `bd_wrap_unlock` parameters if present. Otherwise verify the mapping against the init RC and kernel artifacts used for the build. The RAM-only property may be empty after reboot.
2. Use *Settings → Accessibility → Experimental PWM mode (resets after restart)*. Confirm that Off wakes normally and capture a second baseline in Mode 0 if needed. Build `2026120400` already reproduced the black-screen failure in two modes, so leave its Modes 2 and 5 out of this session. Leave the four-byte modes out of the next firmware test too, given the earlier display artifacts and the difference from the stock KM4 command format.
3. If ADB is available, connect and authorize it while the display works. Start host-side log capture before the trial. Record the wake attempt time and, if the display goes black while ADB still responds, collect display state and available panel/kernel logs before rebooting. ADB responsiveness and vibration are separate observations from display recovery.

### Compare one change at a time on the next experimental firmware

Keep brightness compensation disabled throughout these comparisons. Preserve the driver's native early-exit decision and surrounding commands so the stock payload remains `0x01` or `0x81` as appropriate. The new firmware starts in Off and uses the RAM-only boot reset.

| Order | Trial | Question |
| --- | --- | --- |
| 1 | Off. Ordinary stock driver path, native byte | Does this firmware wake and scroll normally at the chosen settings? |
| 2 | Mode 1. Native byte and stock command order | Does the native-byte control reproduce the stock baseline? |
| 3 | Mode 2. Same as trial 2, wrapper enabled | Can the wrapper alone cause a wake failure, black frames or tint with the native byte? |
| 4 | Mode 3. Same as trial 2, payload changed to `0x03`/`0x83` | Can the candidate byte work on the stock sequence without the added wrapper? |

Run each trial from a fresh boot. Keep brightness, display settings and ambient light fixed. Check the first wake before scrolling or increasing brightness. If it passes, repeat the wake a few times and check for black frames during a fling and tint at higher brightness. End that trial and reboot if the display stays black or flashes. If trial 2 fails, inspect its command trace against trial 1 before testing either the wrapper or a changed byte. If only trial 3 fails, focus on wrapper placement and command order. If only trial 4 fails, the byte change is sufficient to reproduce a failure on that sequence. Leave `0x07` out of this first set because it already failed with the wrapper on the reported mapping.

For trials that pass the display checks, compare camera banding on the same still image with fixed exposure and brightness. Record the active refresh rate when available. Measure optical modulation with a photodiode and oscilloscope or a suitable flicker meter before assigning a PWM rate. Compare any surviving candidate with compensation enabled only after it passes these checks with compensation disabled.

Mode 0 remains available to check DPP scaling independently. For a nonzero raw brightness below `600`, `ea_panel_calc_backlight()` raises hardware brightness to `600` and requests a linear matrix scale-down. If the display gets visibly brighter, record whether cycling the screen changes it. The CRTC reads the matrix override during atomic enable, so selecting Mode 0 by itself gives limited evidence that the matrix was applied.

## References

- [Original Pixel 8 Pro PWM/pixel-on-ratio change (updateing)](https://github.com/updateing/android_kernel_google_zuma/commit/759e096a6ba39687e0ebe20cf5845ecf69632868)
- [Kernel patch](file:///home/dev/Documents/repo2/kernel/pixel9pro-stock-0x01.patch)
- [Init RC patch](file:///home/dev/Documents/repo2/gos/komodo-high-emission-frequency-adevtool.patch)
- [Settings patch](file:///home/dev/Documents/repo2/gos/komodo-high-emission-frequency-settings.patch)
- [Sepolicy patch](file:///home/dev/Documents/repo2/gos/komodo-high-emission-frequency-sepolicy.patch)
