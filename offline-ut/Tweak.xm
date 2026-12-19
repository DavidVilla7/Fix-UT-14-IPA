#import <Foundation/Foundation.h>
extern "C" void FUTRegisterIcebreakerProtocol(void);
%ctor { @autoreleasepool { FUTRegisterIcebreakerProtocol(); } }

