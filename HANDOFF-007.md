# Handoff 007

The supplied v0.9.6 log shows touches on BlankViewWithTouch and EAGLView. The user reports login shows the Origin error and Explore Other Modes works again. Touch locations were not logged, so individual actions cannot be correlated. This supports removing forced authentication hooks; a persistent overlay has not been established.

Repository https://github.com/DavidVilla7/Fix-UT-14-IPA

Goal remains local UT on iOS 10.3.3, iPhone SE, 32-bit app. Earlier asset patches modified IcebreakerLogin.big and could leave changes after uninstall. v0.9.6 removed forced auth hooks. Original asset backup suffix is .localut-original. Previous handoff contains hashes and paths.

Next step is to trace the native Origin completion and game CallGameFunc dispatch. EAGLView receives input for game UI. Avoid disabling BlankViewWithTouch globally, since it may be a normal transition view. Local squad, market and persistence remain unfinished. No device validation of UT entry yet.

