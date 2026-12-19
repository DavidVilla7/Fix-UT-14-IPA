# Handoff 010

User reports v0.9.8 crashes entering UT before login screen appears. Career and matches work. Prior v0.9.7 still showed Origin error.

The 0.9.8 constant substitution changed IBOpenOrigin (three arguments) to StartFUT without changing the stack arguments. This is a plausible cause, unconfirmed without a crash report. APT parsing alone cannot validate runtime action semantics.

Recovery 1.1 restores the verified original IcebreakerLogin.big from .localut-original for known patched hashes including 0.9.8. No respring commands. Disable/remove the asset patch before recovery so it cannot reapply. Verify original asset hash fbd07775d0869e0a875d13b80819ad5b312e26ce9fb637ef4dcd8ba5ab44e895. Unknown files are left untouched.

Next obtain the iOS crash report and inspect native CallGameFunc dispatch and argument contracts. PC reference DavidVilla7/FIFA-14-Local-FUT requires user data before routing. Implement local initialization and persistence before attempting entry. Local workspace work/recovery.py builds recovery. UT entry and local market remain incomplete. Record a new handoff each attempt.

