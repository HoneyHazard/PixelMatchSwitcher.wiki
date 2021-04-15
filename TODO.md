# NOW
- matching cooldown would expand plugin use
- elaborate match actions
    - multiple match actions
    - match and no-match targets for each entry
    - start/stop recording (research)
    - execute OBS script (research)
    - write to file? (research)
    - simulate hotkey (research)
- script interface?
    - progression mode on/off
    - set progression index
    - enable entry on/off
    - enable matching and switching on/off
    - text source (!research!)
- how would speedrunning setup work?
    - match entry needs to be enabled/disabled
        - a scripted interface to turn on/off?
        - a conditional match based on a variable? (research)
    - how will progression work?
        - how will this be tied in into enable/disable system?
        - will there be a current index for progression?
- mention all the bundled plugins and developers in an About box and README
    - modify OBS's About?

-------------------------------------

# Bugs and concerns
- srgb stuff not fully understood
- change scene collection -> dialog may shut down without save (cannot reproduce)
- tabs are still pain in the butt
- UAV does not work on Intel HD 4400 + Nvidia 720M; should there be a fallback??
- "dragging" entries gets whacky

## Extra features
- advanced matching conditions
    - and, or
    - if?
- toggle scanning for specific types of elements: scenes vs filters vs scene items
- more capture interaction
  - external editor button
  - interactive match image editor
    - eraser tool
    - zoom in, out
- debug OSD

## Match anywhere in the frame?
- how?
  - systematic/lexicographical searching
  - gradient searching
  - random searching
  - simulated anneling searching
- anchor scene item:
- obs_sceneitem_set_pos
- 9 anchor points

# Preset Retriever Optimizations
- relative image filenames
- nested xml downloads?
- how to check if image is used by a preset in different scene collection?

---------------------------------------------

# UI vanity tasks:
- show activated targets in bold?
- save dialog position and size?
- is there an elegant fix for widget focus issues?
- transition choices can be updated without restarting UI
- preset selector
  - order alphabetically?
  - advanced table view with more details?

---------------------------------------------

# Documentation

## User manual
- elaborate use of move value filter
- walkthrough: filter alternative option to concealment scene
- break down into smaller, embeddable documents?

## Build instructions
- shared pre-requisite pages
- windows build:
  - windows in-tree
  - SDK version upped

## Developer Documentation
- update atomic effects wiki with conditional shader version switching
- signal/slot diagrams in Pixel Match Switcher

---------------------------------------------

# Cleanup

## Runtime warnings
- Dialog geometry warning in output
- Cannot use mipmaps with a non-power-of-two texture.  Disabling mipmaps for this texture.

## Linux issues and cleanup
- 1 memory leak under normal operation
- all kinds of warnings
- debian 10: build with more features

## Optimization:
- use one atomic counter buffer instead of multiple for OpenGL implementation?
- don't reload match images everytime display state changes
- move up/down is slow (related to above)
- possible to optimize filter attachment to be event-driven; without timer scans?
- better mapping of retrieved images

## Formatting and boilerplate:
- copyright notices in header and source files of the plugin
- attributions for every icon and every image!
- less locking when in slot handlers of the same class, same thread
- WET code in some buttons init
- better grouping of members in header and source files
- Formatting
