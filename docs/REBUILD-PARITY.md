# Independent SynapseOS rebuild — 0.13.0 beta 1

## Scope and provenance

The COMSPEC screenshot, archive and local PBOs are functional references. No COMSPEC SQF, textures, logos, models or DLLs are copied into SynapseOS. The archive's restricted reuse licence was inspected; runtime code here is independently authored. The hosted Athena site could not be fetched through the web lookup tool and no Athena account, backend or extension was connected.

This is the first integrated TOC/phone rebuild candidate, not full parity with every application in the complete COMSPEC archive and not a public-release acceptance claim.

## Integrated functions

| Area | This candidate |
| --- | --- |
| Landscape phone | Dark grouped six-column app drawer, slim status/header bars, SynapseOS wallpaper and persistent left navigation rail. Built-in tiles route to implemented workflows. Trusted additional SynapseOS apps appear on additional drawer pages. |
| TOC manager | Dedicated OS app lists same-side rooms and per-display modes; controls enable near the room's workstation. Maps, standby, UAV, helmet and fixed-camera source selection reuse server-validated actions. |
| Mission setup | Existing named-slot TOC Setup retained. Synced Equipment Setup binds a workstation and up to four screens without object variable names. |
| Projection | Projection Link binds one projector to up to four retexturable surfaces. Surfaces are independent map/ISR/standby views; no physical light beam is simulated. |
| Fixed cameras | Named, side-filtered IP-camera sources with configurable FOV and lens height. Sources stay within Arma; no external IP/video connection is made. |
| In-game deployment | ATLAS IP Camera Kit in Arsenal Tools. ACE self-action or scroll action deploys a camera; its deploying operator can pack it again. Server checks actor ownership, inventory, policy, source count and proximity. |
| Placeable models | Six original prototype MLOD models: desk monitor, tripod display, projection screen, workstation, projector and IP camera. Editable deterministic generator, model.cfg, collision geometry and screen selection data are included. |
| Existing systems | ATLAS messaging, reports, NATO markers, profile, moving-map overlay and TOC map control retained. Settings layout presets no longer depend on the parked Operations launcher entry. |

## Eden setup

1. Objects → SynapseOS → TOC Workstations: place Command Workstation.
2. Objects → SynapseOS → TOC Screens & Projection: place up to four screens.
3. Modules → SynapseOS / Command Element Setup → TOC / Synced Equipment Setup: F5-sync the workstation and screens. Set the side. SynapseOS screen texture selection is 0.
4. Open SynapseOS → TOC Manager near the workstation. Select the room, then a screen's map, source or standby control.
5. For projection use a SynapseOS Projector and Projection Link instead of a workstation and Synced Equipment Setup.
6. Place IP Camera from SynapseOS → IP Cameras; set its side/name in SynapseOS object attributes. Its forward direction is the lens direction. Alternatively sync a prop to ISR / IP Camera, or use the module alone as an invisible fixed lens.
7. For field deployment equip ATLAS IP Camera Kit; use Deploy ATLAS IP camera. Stand within 3m to pack your own camera. PiP must be enabled for video feeds.

Original model auto-registration waits for mission runtime; it does not initialize editor notification loops. Module-specific assignments take precedence over standalone screen registration.

## Validation and remaining work

- HEMTT format parser accepts all six generated models as visual + Geometry LODs. Screen selections are present on all display models and output hashes are reproducible.
- Build/config and SQF compilation are checked for the candidate. Dedicated/client test scripts include new fixed-camera cases, but those new cases have not been executed.
- No Arma client or desktop interaction is used for this rebuild, following the owner's instruction.
- Required next acceptance: actual model visibility/UV/collision, camera lens placement, phone text/rail reflow and all app transitions, inventory deployment with two clients, source switching, side isolation and late joining.
- Remaining reference parity includes multi-zone/video-wall variants, richer projection controls, arbitrary screen configuration/presets, PTZ camera controls and the archive's unrelated application suite. Hosted Athena account/service parity is not implemented.
- Existing Workshop Access Denied remains an external publishing blocker; no Workshop publication was performed.

## Reproduction

Run tools/create-toc-models.ps1 to regenerate geometry, tools/verify-toc-models.ps1 to parse and validate it, HEMTT to compile, then the signed packaging workflow. Keep one current upload folder and one previous-package backup.
