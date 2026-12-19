#import "FUTLocalStore.h"

@implementation FUTLocalStore
- (NSString *)statePath {
    NSString *dir = [NSHomeDirectory() stringByAppendingPathComponent:@"Library/FIFA14LocalUT"];
    return [dir stringByAppendingPathComponent:@"club.plist"];
}
- (NSDictionary *)readState {
    @synchronized(self) {
        NSDictionary *state = [NSDictionary dictionaryWithContentsOfFile:[self statePath]];
        if (state) return state;
        return @{ @"version": @1, @"coins": @200000000, @"clubName": @"Local FC", @"items": @[], @"squad": @[] };
    }
}
- (BOOL)saveState:(NSDictionary *)state error:(NSError **)error {
    @synchronized(self) {
        if (![NSPropertyListSerialization propertyList:state isValidForFormat:NSPropertyListBinaryFormat_v1_0]) return NO;
        NSString *path = [self statePath];
        if (![[NSFileManager defaultManager] createDirectoryAtPath:[path stringByDeletingLastPathComponent] withIntermediateDirectories:YES attributes:nil error:error]) return NO;
        NSData *data = [NSPropertyListSerialization dataWithPropertyList:state format:NSPropertyListBinaryFormat_v1_0 options:0 error:error];
        return data && [data writeToFile:path options:NSDataWritingAtomic error:error];
    }
}
@end

