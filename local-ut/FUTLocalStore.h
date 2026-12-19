#import <Foundation/Foundation.h>

// Local persistence only. Callers must map the game's actual FUT response schema.
@interface FUTLocalStore : NSObject
- (NSDictionary *)readState;
- (BOOL)saveState:(NSDictionary *)state error:(NSError **)error;
@end

