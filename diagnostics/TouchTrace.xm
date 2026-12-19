#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#include <stdio.h>
static void record(NSString *s) {
 @autoreleasepool {
  NSString *p=[NSHomeDirectory() stringByAppendingPathComponent:@"Documents/FIFA14TouchTrace.log"];
  FILE *f=fopen([p fileSystemRepresentation],"a"); if(!f) return;
  fprintf(f,"%.3f %s\n",[NSDate timeIntervalSinceReferenceDate],[s UTF8String]); fclose(f);
 }
}
%hook UIApplication
- (void)sendEvent:(UIEvent *)event {
 if ([event type]==UIEventTypeTouches) {
  for(UITouch *touch in [event allTouches]) {
   if ([touch phase]==UITouchPhaseBegan) {
    UIView *v=[touch view];
    record([NSString stringWithFormat:@"touch began view=%@ frame=%@", NSStringFromClass([v class]), NSStringFromCGRect([v frame])]);
    for(int i=0;v && i<10;i++,v=[v superview]) record([NSString stringWithFormat:@" parent %@ hidden=%d interaction=%d alpha=%.2f",NSStringFromClass([v class]),[v isHidden],[v isUserInteractionEnabled],[v alpha]]);
   }
  }
 }
 %orig(event);
}
%end
%ctor { %init; record(@"Touch trace loaded"); }

