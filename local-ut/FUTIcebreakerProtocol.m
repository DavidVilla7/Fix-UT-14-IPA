#import <Foundation/Foundation.h>
@interface FUTIcebreakerProtocol : NSURLProtocol
@end
@implementation FUTIcebreakerProtocol
+ (BOOL)canInitWithRequest:(NSURLRequest *)request {
    NSURL *url = [request URL];
    return [[[url host] lowercaseString] isEqualToString:@"cdn.content.easports.com"] &&
        [[[url path] lowercaseString] hasSuffix:@"/fut/packs/icebreaker/ios/icebreaker.dat"] &&
        (![[request HTTPMethod] length] || [[[request HTTPMethod] uppercaseString] isEqualToString:@"GET"]);
}
+ (NSURLRequest *)canonicalRequestForRequest:(NSURLRequest *)request { return request; }
- (void)startLoading {
    NSString *path = [[NSBundle mainBundle] pathForResource:@"icebreaker" ofType:@"dat"];
    NSData *data = path ? [NSData dataWithContentsOfFile:path] : nil;
    if (!data) {
        NSError *error = [NSError errorWithDomain:NSURLErrorDomain code:NSURLErrorFileDoesNotExist userInfo:nil];
        [[self client] URLProtocol:self didFailWithError:error];
        return;
    }
    NSHTTPURLResponse *response = [[[NSHTTPURLResponse alloc] initWithURL:[[self request] URL] statusCode:200 HTTPVersion:@"HTTP/1.1" headerFields:@{@"Content-Type": @"application/octet-stream", @"Content-Length": [NSString stringWithFormat:@"%lu", (unsigned long)[data length]]}] autorelease];
    [[self client] URLProtocol:self didReceiveResponse:response cacheStoragePolicy:NSURLCacheStorageNotAllowed];
    [[self client] URLProtocol:self didLoadData:data];
    [[self client] URLProtocolDidFinishLoading:self];
}
- (void)stopLoading {}
@end
void FUTRegisterIcebreakerProtocol(void) { [NSURLProtocol registerClass:[FUTIcebreakerProtocol class]]; }

