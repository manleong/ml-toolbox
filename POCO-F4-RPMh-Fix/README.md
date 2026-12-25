# 📱 POCO F4 RPMh Panic Fix (KernelSU module)

A workaround for random restarts on the **POCO F4 (munch)** running a custom ROM.

> **Status: still being tested.** It works around the crash. It does not repair the kernel bug, and it is not yet proven to stop the restarts.

---

## 🐞 The Problem

The phone restarts by itself, at random. A panic record in the `oops` partition showed:

```
kernel BUG at drivers/soc/qcom/rpmh-rsc.c:773!
Workqueue: devfreq_wq devfreq_monitor
```

```
devfreq (changes memory bus speed)
 -> asks RPMh (the chip's power manager)
 -> RPMh does not answer
 -> kernel panic
 -> restart
```

Only one restart left this record. Later restarts left no log, so their cause is unknown.

## 🔧 What the Fix Does

It sets the CPU / cache / RAM bus governors (`/sys/class/devfreq/soc:qcom,cpu*`) to `performance`. These 8 speeds stay at maximum, so devfreq sends far fewer requests to RPMh.

| | Before | After |
|---|---|---|
| Memory bus speed | Goes up and down | Stays at maximum |
| Requests to RPMh | Many | Fewer |
| Battery drain and heat | Normal | A bit higher |

## ✅ Tested On

| Item | Value |
|---|---|
| Device | POCO F4 (`munch`) |
| ROM | `lineage-24.0-20261113-quick-munch` |
| Kernel | `4.19.246-N0kernel` |
| Firmware | `OS1.0.9.0.ULMMIXM` |
| Root | KernelSU 3.2.2 (legacy) |

## 📁 Files

| File | Purpose |
|---|---|
| `module.prop` | Module name and description |
| `action.sh` | Applies the fix (the **Action** button) |
| `service.sh` | Applies the fix at boot, if KernelSU runs boot scripts |
| `.gitattributes` | Keeps Linux line endings on Windows |

## 📥 Install

1. Zip the **files inside** this folder (not the folder itself).
2. Copy the zip to the phone.
3. Open **KernelSU** > **Modules** > **Install**, then pick the zip.

## ▶️ Use

1. Open **KernelSU** > **Modules**.
2. Tap **Action** on *RPMh panic fix*.
3. Check for `Status: ON (8/8)`, then press **Back**.

On the tested phone, KernelSU does not run boot scripts, so **tap Action after every restart**.

Run log: `/data/adb/rpmh-fix.log`

## ↩️ Undo

Restart the phone and do not tap **Action**. If your KernelSU runs boot scripts, disable the module first, then restart.

## ⚠️ Warning

This needs root. Use it at your own risk.
