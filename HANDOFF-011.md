# Handoff 011

Goal: FIFA 14 iOS local UT on jailbroken iOS 10.3.3, iPhone SE. No external server or respring commands. Repo https://github.com/DavidVilla7/Fix-UT-14-IPA

User restored original assets and removed patches. Login shows Origin unavailable. Previous v0.9.8 crashed on screen load; v0.9.8 changed an APT action reference with different argument counts. Recovery 1.1 restored known assets. Do not reuse that patch.

Research: https://github.com/Ryan288451/UltimateTeamOffline describes an Android mobile server with source in ZIP. Protocol compatibility and code not yet verified. https://www.reddit.com/r/FUTMobile/comments/1x3xhza/fifa_16_mobile_ut_offline_restoration/ describes a separate iOS FIFA 16 restoration with local squads and market. https://github.com/DavidVilla7/FIFA-14-Local-FUT is the PC reference and relies on authenticated user data and PC NAV.

Added local-ut/FUTLocalStore.h and .m for atomic local club state persistence with 200 million initial coins. Added experimental/local_fut_service.py as a desktop prototype of a loopback data API. These are source components only, not linked to the game or packaged. The Python prototype is not an on-device runtime. No new installable fix or UT entry has been verified.

Next inspect the mobile server source and determine actual iOS FUT request URLs, response structures and initialization sequence. Map real responses to local state, then integrate a native on-device implementation. Avoid changing APT call argument counts. Obtain crash report if a new crash occurs. Maintain numbered handoffs.

