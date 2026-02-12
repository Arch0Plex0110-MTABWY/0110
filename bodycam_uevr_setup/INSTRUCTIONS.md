# UEVR + Bodycam + Quest 3s Setup Guide

This toolkit provides configurations and scripts to automate a stable, smooth PCVR pipeline for **Bodycam (UE5)** using **UEVR**, optimized for **Meta Quest 3s** with **hand controllers** (6DoF).

## 1. Installation

Copy the configuration files to your UEVR per-game config folder.

**Source:** `bodycam_uevr_setup/Configs/`
**Destination:** `C:\Users\Arch0\AppData\Roaming\UnrealVRMod\Bodycam-Win64-Shipping\`

Files to copy:
- `config.txt`
- `user_script.txt`

If the folder does not exist, run the game once with UEVR to generate it, or create it manually.

## 2. Automation Scripts

Scripts are located in `bodycam_uevr_setup/Scripts/`. Run them with PowerShell.

*   `open-bodycam-config.ps1`: Opens the config folder and files for quick editing.
*   `set-vd-stable.ps1`: Enforces stable settings for Virtual Desktop (RenderingMethod=1, Depth=True). Run this if settings get messed up.
*   `set-depth-off.ps1`: Disables depth pass. Use this if you see a green glitch or black screen.
*   `tail-uevr-log.ps1`: Shows the last 80 lines of the UEVR log for troubleshooting crashes.
*   `streamer-guardrail.ps1`: Checks if you are accidentally running both Virtual Desktop and Steam Link.

## 3. 6DoF Weapon Control (UObjectHook)

To get full motion controller aiming (Weapon Mesh attachment):

1.  **Inject UEVR** and wait for the game to load.
2.  Open the **UEVR Menu** (press L3 + R3 on controllers, or Insert on keyboard).
3.  Go to the **UObjectHook** tab.
4.  Under **Common Objects**, select **Acknowledged Pawn**.
5.  In the **Components** list, look for the weapon mesh. It is often named `FP_Gun`, `WeaponMesh`, or similar.
    *   **Technique to identify the correct mesh:** Check the box next to a component to toggle its **Visibility**. If the gun disappears, you found it! Uncheck it to make it visible again.
6.  Right-click the correct mesh component and select **Attach to Right Hand** (or Left).
7.  Click **Adjust** to fine-tune the position and rotation so the virtual gun aligns with your real controller.
8.  **Save** your configuration in the UEVR menu so it remembers next time.

## 4. Runtime & Streaming Modes

**Mode A: Virtual Desktop + VDXR (Recommended)**
1.  **Virtual Desktop Streamer (PC):** Set OpenXR Runtime to **VDXR**. Codec: **H.264**.
2.  **Headset:** Open Virtual Desktop -> Connect to PC.
3.  **Launch SteamVR** from *inside* Virtual Desktop menu.
4.  **Launch Bodycam** from Steam.
5.  **Inject UEVR** (Select Bodycam -> OpenXR).

**Mode B: Steam Link**
1.  Close Virtual Desktop completely.
2.  Open **Steam Link** on Headset -> Connect.
3.  Launch Bodycam.
4.  Inject UEVR (Select Bodycam -> OpenVR/OpenXR).

## 5. Troubleshooting Playbook

*   **"Headset not detected" in SteamVR:**
    *   Cause: Launched SteamVR outside VD or mixed streamers.
    *   Fix: Close everything. Run `streamer-guardrail.ps1`. Start SteamVR *from inside* VD.

*   **Black screen on headset (tracking works on PC):**
    *   Cause: Runtime conflict or HEVC codec issues.
    *   Fix: Switch to **H.264** codec in VD. Ensure you aren't mixing VD and Steam Link.

*   **Green glitch render:**
    *   Cause: Depth buffer issues.
    *   Fix: Run `set-depth-off.ps1`. Ensure Codec is H.264.

*   **Controller input not working:**
    *   Fix: In Steam -> Bodycam Properties -> Controller -> **Disable Steam Input**.

---
**Note:** The scripts are configured for user `Arch0`. If your username is different, edit the `$configPath` variable in the `.ps1` files.
