# FIFA 14 iOS local UT handoff

## Goal
Local Ultimate Team on iOS 10.3.3, jailbroken iPhone SE running 32-bit FIFA 14. Eventually persistent local squad, all cards available and generous coins. No external server or respring commands in packages.

## Repository
https://github.com/DavidVilla7/Fix-UT-14-IPA

## Observations
v0.8 log showed Nimble state changes and empty Origin authentications; no login callback. v0.9.2–0.9.5 modified data/gui/components/controls/IcebreakerLogin.big. User reports login and Explore Other Modes unresponsive, animations continue. Uninstall and recovery did not visibly change behavior. Age prompt appeared after v0.9.4. No device log confirms current file hashes or overlay state.

## Changes and risks
v0.9.2 redirected a branch in the APT button handler. v0.9.3 fixed missing dpkg directories. v0.9.4 removed awk. v0.9.5 bypassed OpenOverlay in a branch and calls SetIBStep and UseDebugLogin. APT parsing succeeded on PC. Native action behavior and entry into UT remain unverified. Earlier scripts modified the app bundle, and uninstall restoration depends on matching hashes and backup. Older Nimble tweak can suppress Origin loading. A transparent overlay is a hypothesis, not confirmed.

## Local files
Workspace C:/Users/Guaje/Documents/Codex/2026-11-18/h. work/patch-icebreaker.js builds the asset patch, work/build-deb.py builds package, work/IcebreakerLogin-v095.big is the latest asset. work/recovery.py builds recovery package. Original app supplied under D:/Tools/FIFA 14 UT iOS/B407B77F-B0F5-42DC-8F6D-E46A2DBD5D8E/FIFA14.app. Original SHA256 fbd07775d0869e0a875d13b80819ad5b312e26ce9fb637ef4dcd8ba5ab44e895. Decoded APT and disassembly in work/decoded and work/login-actions.txt. APT inspector in work/apttools.

## Next investigation
Determine which binary asset is actually loaded on device and whether the old substrate tweak remains active. Capture device logs and touch/overlay state. Identify native implementations of CallGameFunc, SetIBStep, UseDebugLogin and CloseOverlay before changing more actions. A direct jump does not ensure native FUT data is initialized. Local market and persistence remain unimplemented.

