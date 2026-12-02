/* 
####################################################
### A G N o S t e p  -  Desktop - by Patrick Cardona
### (c) 2026 - pcardona34 @ Github
### Author: Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This application is free software.
### Read complete License in the root directory.
####################################################

####################################################
### Pass.app
### Interface: Pass.h
####################################################
*/

#import <AppKit/AppKit.h>

@interface PassTask : NSObject

{    
   IBOutlet NSWindow *passWindow;
	IBOutlet NSView *content;
	NSTask *bridge;
}

- (void) passTaskWithAction: (NSString *) action andKey: (NSString *) key;
- (void) passTaskWithAction: (NSString *) action 
         andOption: (NSString *) option 
         andKey: (NSString *) key;
- (void) waitForHelperAndClose;
- (void) closePassWindow;
- (BOOL) checkHelpers;

@end
