//
// RainDrops.mm
// Bootstrap and rain-state storage for QuantVRainDrops.
//
// This file does not render droplets yet. A game-specific windshield
// material/render-pass integration and verified renderer hooks are required.
//

#import "RainDrops.h"
#import <math.h>

@implementation RainDrops {
    id<MTLDevice> _device;
    BOOL _initialized;
    float _rainIntensity;
}

+ (instancetype)shared {
    static RainDrops *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[RainDrops alloc] init];
    });
    return instance;
}

- (void)initialize {
    @synchronized (self) {
        if (_initialized) return;

        _device = MTLCreateSystemDefaultDevice();
        if (!_device) {
            self.enabled = NO;
            NSLog(@"[QuantVRainDrops] Metal device unavailable");
            return;
        }

        self.enabled = YES;
        _rainIntensity = 0.0f;
        _initialized = YES;

        NSLog(@"[QuantVRainDrops] Metal bootstrap ready: %@",
              _device.name ?: @"unknown");
        NSLog(@"[QuantVRainDrops] Renderer integration is not installed");
    }
}

- (float)rainIntensity {
    @synchronized (self) {
        return _rainIntensity;
    }
}

- (void)setRainIntensity:(float)value {
    float clamped = fminf(1.0f, fmaxf(0.0f, value));
    @synchronized (self) {
        _rainIntensity = clamped;
    }
}

- (void)updateRain:(float)value {
    [self setRainIntensity:value];
}

- (void)shutdown {
    @synchronized (self) {
        self.enabled = NO;
        _rainIntensity = 0.0f;
        _device = nil;
        _initialized = NO;
    }
    NSLog(@"[QuantVRainDrops] Shutdown");
}

@end
