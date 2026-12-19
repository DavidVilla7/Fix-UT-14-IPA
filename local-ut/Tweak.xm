#import <Foundation/Foundation.h>
extern void FUTRegisterIcebreakerProtocol(void);
%ctor { @autoreleasepool { FUTRegisterIcebreakerProtocol(); } }

