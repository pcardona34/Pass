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
### Implementation: PassTask.m
####################################################
*/

#import "PassTask.h"

@implementation PassTask: NSObject

- (instancetype) init 
{
    if ((self = [super init])) 
      {
      	// Pass Window to perform task
        NSRect frame = NSMakeRect(0, 0, 600, 300);
        passWindow = [[NSWindow alloc] initWithContentRect:frame
           styleMask:(NSTitledWindowMask | NSClosableWindowMask)
           backing:NSBackingStoreBuffered
           defer:NO];
        [passWindow center];
      	 content = [passWindow contentView];
      }
return self;
}

/* ******************************************* */
- (void) passTaskWithAction: (NSString *) action andKey: (NSString *) key
{
if ( [self checkHelpers] ){
	
	NSString *title;
	if ( [action length] == 0 ) {
		NSLog(@"Action is  undefined");
		return;
	}

	if ( [action isEqualToString: @"edit"] ) {
		title = [NSString stringWithFormat: _(@"Edit password for key %@"), key];
		}
	else {
		title = [NSString stringWithFormat: _(@"Show password for key %@"), key];
	}
	[passWindow setTitle: title];
	[passWindow makeKeyAndOrderFront: nil];
	[content becomeFirstResponder];
	
	// Ask the backend window for its native X11 window.
  void *ref = [passWindow windowRef];
  NSString *parentXID = [NSString stringWithFormat:@"%p", ref];
  NSLog(@"Parent XID: %@", parentXID);
  
  bridge = [[NSTask alloc] init];
    [bridge setLaunchPath:@"/usr/local/bin/pass_socket"];
    [bridge setArguments:[NSArray arrayWithObjects:
      parentXID, @"0", @"0", @"600", @"300", action, key, nil]];
      
      NSMutableDictionary *env = [NSMutableDictionary dictionaryWithDictionary:
        [[NSProcessInfo processInfo] environment]];
    [bridge setEnvironment:env];
      
   @try {
    [bridge launch];
      NSLog(@"Socket helper launched");
      
      /* Monitor the task in the background */
        [self performSelectorInBackground:@selector(waitForHelperAndClose) 
                               withObject:nil];
                               
  	} @catch (NSException *exception) {
    NSLog(@"Could not launch task: %@ — %@",
          [exception name], [exception reason]);
	}
 } // end of if
}

/* **************************************************** */
- (void) passTaskWithAction: (NSString *) action 
         andOption: (NSString *) option 
         andKey: (NSString *) key
{
	if ( [self checkHelpers] ){
	
	NSString *title;
	if ( [action length] == 0 ) {
		NSLog(@"Action is  undefined");
		return;
	}

	if ( [action isEqualToString: @"insert"] ) {
		title = [NSString stringWithFormat: _(@"Create password for key %@"), key];
		}
	else {
		title = [NSString stringWithFormat: _(@"Unknown action for key %@"), key];
	}
	[passWindow setTitle: title];
	[passWindow makeKeyAndOrderFront: nil];
	
	// Ask the backend window for its native X11 window.
  void *ref = [passWindow windowRef];
  NSString *parentXID = [NSString stringWithFormat:@"%p", ref];
  NSLog(@"Parent XID: %@", parentXID);
  
  bridge = [[NSTask alloc] init];
    [bridge setLaunchPath:@"/usr/local/bin/new_pass_socket"];
    [bridge setArguments:[NSArray arrayWithObjects:
      parentXID, @"0", @"0", @"600", @"300", action, option, key, nil]];
      
      NSMutableDictionary *env = [NSMutableDictionary dictionaryWithDictionary:
        [[NSProcessInfo processInfo] environment]];
    [bridge setEnvironment:env];
      
   @try {
    [bridge launch];
      NSLog(@"Socket helper launched");
      
      /* Monitor the task in the background */
        [self performSelectorInBackground:@selector(waitForHelperAndClose) 
                               withObject:nil];
                               
  	} @catch (NSException *exception) {
    NSLog(@"Could not launch task: %@ — %@",
          [exception name], [exception reason]);
	}
 } // end of if
}


/* ******************************************* */
- (BOOL) checkHelpers 
{
  NSString *passHelper = @"/usr/local/bin/pass_socket";
  NSString *newPassHelper = @"/usr/local/bin/new_pass_socket";
  
  NSFileManager *manager = [NSFileManager defaultManager];  
  BOOL exists = [manager fileExistsAtPath: passHelper];
  BOOL existsNew = [manager fileExistsAtPath: newPassHelper];  
  
  if (exists && existsNew) {  
    return YES;  
  } else {  
    NSAlert *alert = [[[NSAlert alloc] init] autorelease];
    [alert setMessageText: _(@"A Helper is missing")];
    [alert setInformativeText: _(@"The expected helpers were not not found.")];
    [alert runModal];
    [NSApp terminate:nil];
    return NO; // this will never be executed  
  } 
}

/* **************************************** */
- (void) waitForHelperAndClose
{
    [bridge waitUntilExit];
    NSLog(@"Helper exited with status %d", [bridge terminationStatus]);
    
    [self performSelectorOnMainThread:@selector(closePassWindow) 
                            withObject:nil 
                         waitUntilDone:NO];
}

/* *************************************** */
- (void) closePassWindow
{
    [passWindow orderOut: nil];
}        	

@end
