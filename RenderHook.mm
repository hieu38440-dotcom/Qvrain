//
// RenderHook.mm
// Deliberately safe placeholder.
//
// No undocumented D3D11/WinMetal functions are hooked here. The exact
// renderer ABI, swap-chain implementation, and windshield draw/material
// path must be identified from the target game build before implementing
// a hook. Hooking guessed symbols can crash the game.
#import "RenderHook.h"

@implementation RenderHook

+ (void)install {
    NSLog(@"[QuantVRainDrops] RenderHook placeholder: no hooks installed");
}

+ (void)uninstall {
    NSLog(@"[QuantVRainDrops] RenderHook uninstall: nothing to remove");
}

@end
