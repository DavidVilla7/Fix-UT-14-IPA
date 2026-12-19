# Handoff 009

Goal is local offline UT on iOS 10.3.3, jailbroken iPhone SE. Repo https://github.com/DavidVilla7/Fix-UT-14-IPA

User reports v0.9.7 still shows Origin unavailable. PC reference DavidVilla7/FIFA-14-Local-FUT uses authenticated user data and NAV transition into Icebreaker. Its Windows server is not directly compatible with iOS.

v0.9.8 changes the iOS IcebreakerLogin APT constant reference from IBOpenOrigin to StartFUT. Archive parses locally. Device behavior unverified. Original asset backup required for upgrades from prior patches. No respring commands. Local user/club data, market, persistence remain unimplemented.

Scripts in local workspace work/patch-icebreaker.js and work/build-deb.py. Next inspect native StartFUT and PrepareFutEnter dispatch and implement local data responses. Record a new numbered handoff each attempt.
