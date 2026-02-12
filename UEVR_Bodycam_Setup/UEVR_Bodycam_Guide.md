# UEVR Setup Guide for Bodycam on Quest 3s

This guide will help you set up UEVR for **Bodycam** on your **Meta Quest 3s** with full 6DoF motion controls (Aim and Shoot with controllers) and optimal performance settings.

## 1. Prerequisites

*   **UEVR (Universal Unreal Engine VR Mod)**: Ensure you have the latest version installed.
*   **Bodycam**: Installed and updated.
*   **Meta Quest 3s**: Connected via Air Link, Link Cable, or Virtual Desktop.
*   **OpenXR Runtime**:
    *   If using **Virtual Desktop**: Ensure "Vdxr" or "SteamVR OpenXR" is selected in Virtual Desktop streamer settings (Vdxr is usually better for performance).
    *   If using **Oculus Link/Air Link**: Ensure the Oculus PC app is set as the OpenXR runtime (Settings -> General -> OpenXR Runtime).

## 2. Using the Configuration Files

I have provided two configuration files in this folder to get you started with "top of the line" settings:

1.  **`config.txt`**: Contains the main UEVR settings.
    *   **How to use**: Place this file inside the specific game configuration folder created by UEVR.
        *   Launch UEVR.
        *   Select "Bodycam" from the process list.
        *   Click "Open Global Dir".
        *   Navigate to the folder corresponding to Bodycam (it will be named after the game's executable, e.g., `BodyCam-Win64-Shipping`).
        *   Copy `config.txt` into this folder, replacing any existing one (backup the old one if needed).

2.  **`user_script.txt`**: Contains console commands to disable motion blur and improve clarity.
    *   **How to use**: Place this file in the same folder as `config.txt`.

## 3. UEVR Settings Overview

The provided `config.txt` enables:
*   **Native Stereo Rendering**: For the best visual quality and 3D effect.
*   **OpenXR**: Essential for smooth performance on Quest 3s.
*   **Depth Buffer Integration**: Reduces latency and improves stability on Oculus headsets.
*   **Decoupled Pitch**: Prevents the camera from tilting up/down with your head, reducing motion sickness.

**Note on Rendering Method**:
If you experience crashes or severe graphical glitches with **Native Stereo**, switch the `Rendering Method` in UEVR frontend or in-game menu to **Synchronized Sequential**. It is slightly more demanding but often more compatible with complex UE5 games like Bodycam.

## 4. Setting Up "Aim and Shoot" (6DoF Motion Controls)

To aim and shoot with your right and left controllers, you need to attach the in-game weapon to your motion controllers using **UObjectHook**. This is the most critical step for the "full VR" feel.

### Step-by-Step Instructions:

1.  **Launch the Game in VR**: Inject UEVR and put on your headset.
2.  **Open the UEVR Menu**: Press `Insert` on your keyboard or click both thumbsticks (`L3` + `R3`) on your controllers.
3.  **Enable Advanced Options**: If not already visible, look for an "Advanced" or "Show Advanced" checkbox in the UEVR menu and enable it.
4.  **Navigate to UObjectHook**:
    *   Click on the **UObjectHook** tab on the left sidebar.
    *   **Important**: Ensure "Enabled at Startup" is checked in the UObjectHook settings so your changes save for next time.
5.  **Find the Player Object**:
    *   Go to the **Common Objects** tab within UObjectHook.
    *   Look for **Acknowledged Pawn** (this represents your character).
    *   Click on it to select it.
6.  **Find the Weapon/Mesh**:
    *   With `Acknowledged Pawn` selected, click on **Components**.
    *   You will see a list of components. Look for something named `SkeletalMeshComponent` that corresponds to the weapon or arms. It might be named `Mesh1P`, `WeaponMesh`, `BP_Rifle`, or similar.
    *   *Tip*: You can toggle the "Visible" checkbox next to a component to see if the weapon disappears in-game. If it does, you found the right one!
7.  **Attach to Controller**:
    *   Once you've identified the weapon component, right-click it or look for the **Attach to** options.
    *   Select **Attach to Right Hand** (or Left Hand if you are left-handed).
    *   Click **Adjust** to fine-tune the position.
        *   Move your real controller to match the virtual weapon's position.
        *   Use the position/rotation sliders if needed to align the sights perfectly.
    *   **Permanent Change**: Check the "Permanent Change" box if available/stable. This ensures bullets fire from the actual gun barrel position.
8.  **Hide the Body (Optional)**:
    *   If the character's body blocks your view, find the body mesh (often `Mesh` or `SkeletalMeshComponent` without the weapon) and uncheck "Visible".

### Aiming
*   Once attached, the weapon should move 1:1 with your controller.
*   You can now physically aim down sights!

## 5. Troubleshooting

*   **Game is too dark**: UE5 games can be dark in VR.
    *   Open UEVR Menu -> **CVars**.
    *   Search for `r.Tonemapper.Gamma` and try increasing it slightly (e.g., to `2.2` or higher).
*   **Performance is low / Stuttering**:
    *   Ensure **OpenXR** is being used.
    *   Lower the **Resolution Scale** in UEVR settings (e.g., to `0.75` or `0.8`).
    *   Disable **ASW (Asynchronous Spacewarp)** in Oculus Debug Tool if using Link, as it can cause artifacts.
*   **Crash on Startup**:
    *   Try switching `VR_RenderingMethod` to `1` (Synced Sequential) in `config.txt` before injecting.
    *   Disable any overlay software (Discord, NVIDIA Overlay).

## 6. Quest 3s Specific Tips

*   **Refresh Rate**: For the smoothest motion, set your Quest 3s to **90Hz** or **120Hz** in the Oculus App / Virtual Desktop settings.
*   **Bitrate**: If using Air Link / Virtual Desktop, ensure your bitrate is high enough (e.g., 150Mbps+ dynamic) to avoid compression artifacts in complex scenes.

Enjoy your full VR experience in Bodycam!
