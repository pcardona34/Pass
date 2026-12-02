# Pass

AGNoStep  Applications  
(c) 2026 Patrick Cardona  
Thanks for the GNUstep Developers Community.  
This is Free and Open Source software.  
Read License in the root directory.

## What is Pass.app?

It is a GNUstep gui for the Unix Cli Password Manager.

It provides:

- A *Search* Panel to get or edit then the password tied to the key search;
- A *New* Panel to add a key/password pair to the password store.

## Help

Read it from menu item `Info/Help...` to get namely help on the way to create and initiate your **passwords-store**. 
 
## How to install

### With Agnostep Apps Manager

1. Run [agnostep-apps-manager](../../../agnostep-apps-manager)
2. Select the category: *agnostep-applications*
3. Select the application: *Pass*
4. Read info.
5. Confirm installation.

### By yourself

#### 1. Dependencies

- pass: Unix Cli Password Manager
- GNUstep System like [Agnostep](../../../agnostep)
- xserver-xorg because Pass uses Xembed

#### 2. Install the Helpers

- Look in Helpers subfolders

#### 3. Build and install main project

```console
make
sudo -E make  install
```