#import <Foundation/Foundation.h>
#import <Metal/Metal.h>

@interface RainDrops : NSObject

@property(nonatomic, assign, getter=isEnabled) BOOL enabled;
@property(nonatomic, assign) float rainIntensity;

+ (instancetype)shared;
- (void)initialize;
- (void)updateRain:(float)value;
- (void)shutdown;

@end
