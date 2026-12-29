#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

static NSString * const kResForcePrefsPath = @"/var/jb/Library/Preferences/com.resforce.tweak.plist";
static NSString * const kResForcePrefsFallbackPath = @"/Library/Preferences/com.resforce.tweak.plist";

static NSDictionary *ResForcePrefs(void) {
    NSDictionary *prefs = [NSDictionary dictionaryWithContentsOfFile:kResForcePrefsPath];
    if (!prefs) {
        prefs = [NSDictionary dictionaryWithContentsOfFile:kResForcePrefsFallbackPath];
    }
    return prefs ?: @{};
}

static BOOL ResForceEnabled(void) {
    NSDictionary *prefs = ResForcePrefs();
    NSNumber *enabled = prefs[@"enabled"];
    return enabled ? enabled.boolValue : NO;
}

static CGSize ResForcePresetSize(NSString *preset, BOOL landscape) {
    CGSize size = CGSizeZero;
    if ([preset isEqualToString:@"480p"]) {
        size = CGSizeMake(854, 480);
    } else if ([preset isEqualToString:@"720p"]) {
        size = CGSizeMake(1280, 720);
    } else if ([preset isEqualToString:@"1080p"]) {
        size = CGSizeMake(1920, 1080);
    } else if ([preset isEqualToString:@"1440p"]) {
        size = CGSizeMake(2560, 1440);
    } else if ([preset isEqualToString:@"2k"]) {
        size = CGSizeMake(2560, 1440);
    } else {
        size = CGSizeMake(1920, 1080);
    }

    if (!landscape) {
        return CGSizeMake(size.height, size.width);
    }
    return size;
}

static CGSize ResForceClampedSize(CGSize original) {
    if (!ResForceEnabled()) {
        return original;
    }
    if (original.width <= 0 || original.height <= 0) {
        return original;
    }

    NSDictionary *prefs = ResForcePrefs();
    NSString *preset = prefs[@"resolution"] ?: @"1080p";
    BOOL landscape = original.width >= original.height;
    CGSize target = ResForcePresetSize(preset, landscape);

    // Only downscale. Never upscale a smaller drawable.
    if (original.width <= target.width && original.height <= target.height) {
        return original;
    }

    CGFloat scale = MIN(target.width / original.width, target.height / original.height);
    CGSize clamped = CGSizeMake(floor(original.width * scale), floor(original.height * scale));
    if (clamped.width < 2) clamped.width = 2;
    if (clamped.height < 2) clamped.height = 2;
    return clamped;
}

%hook CAMetalLayer

- (void)setDrawableSize:(CGSize)newSize {
    %orig(ResForceClampedSize(newSize));
}

- (CGSize)drawableSize {
    return ResForceClampedSize(%orig);
}

%end

%hook UIScreen

- (CGFloat)nativeScale {
    // Keep UI scale unchanged; only Metal drawable size is clamped above.
    return %orig;
}

%end
