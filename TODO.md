# Community Outreach
- New installer
  - StreamFX, Move, Websockets, Spectralizer and Shaderfilter
  - separate one for all plugins + Live
  - regular OBS path
  - regular OBS versioning
- Merging atomic-effects
    - upgrading ps, vs and glsl versions can be a problem
    - should there be a fallback option for supporting older gfx hardware without UAV?

-------------------------------------

# Bugs and concerns
- srgb stuff not fully understood
- change scene collection -> dialog may shut down without save (cannot reproduce)
- tabs are still pain in the butt
- UAV does not work on Intel HD 4400 + Nvidia 720M; should there be a fallback??
- "dragging" entries gets whacky

## Extra features
- elaborate match actions
    - multiple match actions
    - match and no-match targets for each entry
- additional match actions
    - start/stop recording
    - execute OBS script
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
