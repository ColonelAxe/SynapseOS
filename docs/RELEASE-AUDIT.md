# Release audit — 26 November 2026

Public release is not yet accepted.

## Changes prepared

- Eden no longer initializes the SynapseOS mission runtime. Notifications and queued audio explicitly reject Eden.
- TOC map controls show server-confirmed, local-preview, sending and unconfirmed states; out-of-terrain views provide recovery guidance.
- Removed duplicate TOC Map click handlers; dead-master access is rejected.
- Clear old grid captions on denied briefing screens. Close TOC dialogs on session reset.
- Recheck current unit side before presenting track entries; stop TOC camera rendering immediately on side-access changes and rebuild invalid cameras safely.
- Avoid scanning all ISR sources in missions with no TOC displays.
- Updated test expectations for the parked Operations app and the configured addon version. The retained Operations backend is exposed only inside the test harness.

## Evidence

- 33 dedicated-server cases passed in .hemttout/public-release-audit/server-profile, including opposing-side, malformed-coordinate and invalid-zoom rejection.
- An isolated client started the VR test mission with SynapseOS and CBA. Workflow tests progressed through live tracking, unit inspection and native UAV pilot control. The first run reported four outdated harness expectations (Operations registration/workspace and hard-coded beta version); these expectations have been corrected in source but have not yet been rerun.
- The test client was stopped at the owner's request. No further client launch or desktop interaction is authorized by this audit workflow.

## Remaining acceptance

- Rerun corrected client suites and review actual TOC/phone/tablet/MFD geometry and text at supported UI scales.
- Verify Eden remains silent and mission preview still initializes normally.
- Two separate authenticated clients must verify messaging, reports, permissions, respawn, JIP and TOC view replication.
- Steam rejected the latest update with Access Denied. The existing Workshop page still exposes older metadata and carries a Content Review tag; causation has not been established.
- Optional Hatchet adapter is source-only and not included in the base upload package; cockpit acceptance is outstanding.

Keep one upload folder at dist/workshop/SynapseOS and one previous-package backup at dist/backup/SynapseOS. Prepared for owner testing does not mean public-release acceptance.
