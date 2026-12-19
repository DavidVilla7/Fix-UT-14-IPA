# Handoff 012

Goal remains fully offline FIFA 14 iOS UT on iOS 10.3.3, jailbroken iPhone SE. Previous patches restored. No respring commands.

Added offline-ut/ native tweak registering NSURLProtocol for the exact cdn.content.easports.com GET path ending /fut/packs/icebreaker/ios/icebreaker.dat. It serves the app bundle's icebreaker.dat. Evidence is the supplied calls.log 503 and bundled file. No EA files are redistributed. This only works if the game's request uses the NSURLProtocol stack. Origin login, club initialization, market and persistence integration remain unresolved. No device verification. Build workflow offline-cdn.yml publishes experimental v0.9.9-cdn if successful.

Next inspect actual networking stack and Origin initialization, map user/club endpoints and integrate FUTLocalStore. Keep numbered handoffs for each attempt. Remove the experiment to revert.
