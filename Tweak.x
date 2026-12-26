#import <Foundation/Foundation.h>
#import "RainDrops.h"
#import "RenderHook.h"

%ctor {
    @autoreleasepool {
        NSLog(@"[QuantVRainDrops] Loaded");
        [[RainDrops shared] initialize];
        [RenderHook install];
    }
}
