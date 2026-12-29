#import <Preferences/PSListController.h>
#import <Preferences/PSSpecifier.h>

@interface ResForcePrefsListController : PSListController
@end

@implementation ResForcePrefsListController

- (NSArray *)specifiers {
    if (!_specifiers) {
        _specifiers = [self loadSpecifiersFromPlistName:@"Root" target:self];
    }
    return _specifiers;
}

@end
