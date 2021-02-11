# Table of Contents
- [Getting Started](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#getting-started)
- [Pixel Match Filter](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#pixel-match-filter)
- [UI Elements Overview](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#ui-elements-overview)
- [Basic Concepts](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#basic-concepts)
- [Image Capture Walkthrough](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#image-capture-walkthrough)
- [UI Details](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#ui-details)

---

# Getting Started
[Pixel Match Switcher Dialog](#UI-Elements-Overview) is how you interact with the plugin. You can bring it up by going to the "Tools" menu of OBS and selecting *Pixel Match Switcher*:

![Enter Plugin](images/enter_plugin.png)

When you try the plugin for the very first time, you will see a notification like this:

![Enable Matching Notification](images/enable_matching_notification.png)

You turn on the **Enable Checkbox** of [Global Plugin Controls](#Plugin-Activity-Toggles):

![Enable Matching Checkbox](images/enable_matching_checkbox.png)

And you will probably see a notification like this:

![No Filter Notification](images/no_filter_notification.png)

This is because Pixel Match Switcher requires *Pixel Match Filter* to be installed on at least one of your video sources.

---

# Pixel Match Filter
Unlike typical video filters available in OBS, the *Pixel Match Filter* does not (directly) alter the video that goes through it. Instead, the *Pixel Match Filter* serves as a point for interception of video content, so the video pixels become accessible to the plugin for image matching.

You install *Pixel Match Filter* like you would install any other video filter in OBS:

Begin by locating your video source in the *Sources* list. *Right click* your source name and select *Filters* to enter the Filters view.

![Enter Filters Menu](images/enter_filters_menu.png)

In the *Filters* dialog that shows, click on the *Plus* icon in the *Effect Filters* area (bottom left). In the menu that shows, select *Pixel Match Filter* to finish adding the filter.

![Add Pixel Match Filter](images/add_pixel_match_filter.png)

The newly added filter should now be in the list of *Effect Filters*:

![Pixel Match Filter Added](images/pixel_match_filter_added.png)

This is pretty much it! You can open the [Pixel Match Switcher dialog](#UI-Elements-Overview) by selecting the newly added filter and clicking the *Open Settings* button. You should see the same video that enters the filter we have installed.

In the future you can access the [Pixel Match Switcher dialog](#UI-Elements-Overview) by going into OBS *Tools* menu and selecting *Pixel Match Switcher*. (Make sure the scene with the source we just modified is selected)

### Recommendation for Use with Multiple Effects
In the event you need to have other, regular effect filters attached to the same video source, it is recommended to have *Pixel Match Filter* **be the first** in the order of effect filters. This way, the pixel content to be matched will be more consistent. Remember, *Pixel Match Filter* does not alter the video, so consecutive effect filters will be oblivious the activity of *Pixel Match Filter*.

![Filter Order Bad](images/filter_order_bad.png) ![Filter Order Good](images/filter_order_good.png)

### Recommendation for Video Source Reuse
As long as **the same** video source is being reused in all scenes, you need to install *Pixel Match Filter* only once. An easy way to reuse a source in multiple scenes is to choose the "Add Existing" option in *Create/Select Source* dialog.

![Reuse Source](images/reuse_source.png)

Choosing "Duplicate" after right-clicking a scene is another easy alternative. It will, similarly, give you a new scene containing a reused source + filter:

![Duplicate Scene](images/duplicate_scene.png)

### Get ready!

You should now be good to go to start playing with the plugin. If you want to skip ahead and try to learn by example, jump to [Image Capture Walkthrough](#Image-Capture-Walkthrough), which will walk through a typical use case of the plugin.

---

# UI Elements Overview

![UI Elements](images/ui_sections.png)

| Item | Description |
| - | - |
| <img alt="1" src="images/one.png" width="16" /> [**Presets Controls**](#Presets-Controls) | Save/load/manage persistent matching [presets](#Preset) |
| <img alt="2" src="images/two.png" width="16"/> [**Match List**](#Match-List-Table) | Add, remove, label, prioritize, select [match entries](#match-entry) and control switching behavior |
| <img alt="3" src="images/three.png" width="16"/> [**Match Entry Config**](#Match-Entry-Configuration) | Configure [match image](#match-image) and [match parameters](#match-parameters) for the selected [match entry](#match-entry) |
| <img alt="4" src="images/four.png" width="16"/> [**Match Entry Result**](#Match-Entry-Result) | Displays detailed match [result](#match-result) status for the selected [match entry](#match-entry) |
| <img alt="5" src="images/five.png" width="16"/> [**Plugin Activity Toggles**](#Plugin-Activity-Toggles) | Top-level on/off switches of plugin's main activities |
| <img alt="6" src="images/six.png" width="16"/> [**Preview Mode Selector**](#Preview-Mode-Selector) | Control what is being shown in the [Preview Area](#Preview-Area) |
| <img alt="7" src="images/seven.png" width="16"/> **Help Area** | Show information about the plugin, activate debugging tools and (eventually) show user help |
| <img alt="8" src="images/eight.png" width="16"/> [**Preview Area**](#Preview-Area) | Can show [match image](#match-image) or state of the matching in the video, and allows selection of a region for [capturing a match image](#Match-Image-Capture) |

---

# Basic Concepts
+ [Match Entry](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-entry)
+ [Match Image](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-image)
+ [Match Image Mask](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-image-mask)
+ [Match Parameters](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-parameters)
  - [Mask Mode](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#mask-mode)
  - [X and Y location](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#x-and-y-location)
  - [Allowed Pixel Error](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#allowed-pixel-error)
  - [Match Threshold](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-threshold)
+ [Match Image Capture](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-image-capture)
  - [Snapshot Image Capture](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#snapshot-image-capture)
  - [Automask Image Capture](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#automask-image-capture)
+ [Match Result](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-result)
+ [Target Scene](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#target-scene)
+ [Match List](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-list)
+ [No-match Target](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#no-match-target)
+ [Linger Delay](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#linger-delay)
+ [Preset](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#preset)

### Match Entry
Describes how individual elements in video are being identified and reacted to. Each match entry:
- compares pixels based on its [match image](#match-image) and [match parameters](#match-parameters)
- will produce a [match result](#match-result) when comparing video on every frame
- when matched, will try to make (and keep) its [target scene](#target-scene) current

A match entry can be **selected** by user for editing of its parameters, changing its match image, visualizing its matching activity, checking result, and more. Only one is selected at a time.

### Match Image
A **match image** is like a template for scanning a specific region in video for a pattern of interest. The pixels of the match image are being compared to the pixels of the video to determine a match.

Operations on match images are activated by the [Image Operation Buttons](#Image-Operation-Buttons) of [Match Entry Configuration UI](#Match-Entry-Configration). Images can be loaded from any file available to user. More conveniently, match image can be extracted from video by the process of [Match Image Capture](#Match-Image-Capture).

### Match Image Mask
A match image will typically have a **background/masked-out** region. The pixels in the background area are not participating in matching comparisons. This masked-out region can be defined by a designated color, or by having the [alpha channel](#https://en.wikipedia.org/wiki/Alpha_compositing#Description) values of the image being set to 0 to indicate transparency. See [mask mode](#mask-mode).

### Match Parameters
The match parameters describe how the [match image](#match-image) is being used to perform matching.

The parameters are configured by the [Match Parameters Controls](#Match-Parameters-Controls) of [Match Entry Configuration UI](#Match-Entry-Configuration). The visualization options provided by the [Preview Area](#Preview-Area), and the [Match Entry Result](#Match-Entry-Result) viewer are useful to finding optimal parameters.

#### Mask Mode
Describes how the [background/masked-out](#match-image-mask) areas of the [match image](#match-image) are indicated. Mask value/condition has to match exactly for pixel to be considered *masked out*.

| **Mask Mode** | Alpha | Green | Magenta | Black | Custom |
| - | - | - | - | - | - |
| **Mask-Out Value** | alpha = 0 | 0x00FF00 | 0xFF00FF | 0x000000 | Custom |
| **Match Image Example** | ![Alpha Example](images/alpha_mask.png) | ![Green Example](images/green_mask.png) | ![Magenta Example](images/magenta_mask.png) | ![Black Example](images/black_mask.png) | ![Custom Example](images/custom_mask.png) |

#### X and Y location
This is the X and Y location, in pixels, where the top left of the [match image](#match-image) will be placed in video, for matching.

#### Allowed Pixel Error
This is a percentage rating of how close an individual pixel value of a [match image](#match-image) has to be to a pixel of video - in order to be considered matched.
- **0%** would mean pixel color value has to match exactly for the pixel to be considered "matched". Any difference in pixel value, no matter how small, will result in "no match".
- **100%** would mean any difference is tolerated, which will be useful only in limited cases.
- **5-20%** can provide adequate levels of pixel error tolerance in many scenarios.

| **Allowed Pixel Error** | 1.0% | 3.0% | 5.0% | 10.0% |
| - | - | - | - | - |
| [**Region Preview**](#Preview-Area-Region-Mode) | ![Region Preview 1%](images/allowed_pixel_error_1.png) | ![Region Preview 3%](images/allowed_pixel_error_3.png) | ![Region Preview 5%](images/allowed_pixel_error_5.png) | ![Region Preview 10%](images/allowed_pixel_error_10.png) |
| **% Comparisons Matched** | 7.6% | 49.9% | 80.5% | 98.0% |

#### Match Threshold
This is a percentage rating of how many of the compared [match image](#match-image) pixels (that are not part of the [match image mask](#match-image-mask)), have to match, so that the [match entry](#match-entry) is considered ["matched"](#match-entry-result).
- **0%** would mean any comparison of pixels, no matter how few, will always make the entry "match", which will not be useful at all.
- **100%** would mean every pixel comparison **has to match** for the entry to be "matched", which will be useful only in limited cases.
- **70-95%** can be a good place to start in many cases.
- The right value for *match threshold* is affected by specifics of the [match image](#match-image), [match image mask](#match-image-mask), and user's choice for [allowed pixel error](#allowed-pixel-error).

#### Invert Result
This will invert the normal matching logic. The *match result* will be considered [matched](#match-result) when the match percentage is **below** the [match threshold](#match-threshold), not above it.

### Match Image Capture
This refers to the process of extracting [match image](#match-image) data from a user-defined region in the video frame. Upon completion of capture the extracted image is saved to a file. The filename, and the [XY location](#X-and-Y-location) of where the image aligns become assigned to the currently selected [match entry](#Match-Entry).

#### Snapshot Image Capture
*Snapshot capture* instantaneously grabs pixels from a region. The resulting image has **NO** [mask](#match-image-mask).

#### Automask Image Capture
*Automask capture* is a dynamic process where a user-defined region is monitored for a duration of time. When finished, elements of the region where graphics have been changing become [masked out](#match-image-mask) areas of captured match image.

The image capture functionality is crucial to making the plugin user friendly. *Automask*, specifically, is to be extremely useful in isolating persisting [overlay/HUD](https://en.wikipedia.org/wiki/Heads-up_display_(video_games)) elements in game graphics.

Both modes of image capture are triggered by the [Capture Image Controls](#Capture-Images-Controls). We describe image capture in further detail in [Image Capture Walkthrough](#Image-Capture-Walkthrough), where all steps for example captures are described.

### Match Result
For each active [match entry](#Match-Entry) the software presents **percentage of pixels that have matched**. If this percentage is greater than (or equal to) the [match threshold](#match-threshold) - the result is considered **MATCHED**. Otherwise, the result is **NOT MATCHED**.

To elaborate, when the plugin is [active](#Plugin-Activity-Toggles), every enabled [match entry](Match-Entry) with a valid [match image](#match-image) will perform matching of the image at its assigned [XY location](#X-and-Y-Location) in the video, at every frame of plugin operation. Some number of pixels will be *compared* (as determined by [image mask](#match-image-mask), or absence thereof). Some pixels will match and some will fail the comparison with pixels in the video's region, as per [allowed pixel error](#allowed-pixel-error) criteria. Ratio of *matched pixels* to *total compared pixels* gives you the percentage from which *MATCH* vs *NO MATCH* is determined.

Together with [Match Result Display](#Match-Entry-Result), the [Video](#Preview-Area-Video-Mode) and [Region](#Preview-Area-Region-Mode) modes of the [Preview Area](#Preview-Area) reveal *details* of how the result is computed for the *selected* match entry. Additionally, the [Match List Table](#Match-List-Table) shows the match result in brief for *all* match entries.

### Target

*Targets* for switching behavior specify what happens when a [match entry](#match-netry) is [matched](#match-result).

[Match List Table](#Entries-List) lets you configure a *target* and *target action* for each entry.

#### Target Scene
*Target Scene* will be made (and keep current) while a [match entry](#match-entry) is [matched](#match-result).

It is possible to specify which of the *scene transitions* (*Cut*, *Fade*, or other) will be used at the moment of activating the [target scene](#target-scene).

See [OBS Scenes and Sources Overview](#https://obsproject.com/wiki/Sources-Guide#scenes-and-sources-overview).

> Note: As mentioned before, [Pixel Match Filter](#Pixel-Match-Filter) must be present on at least one source in the current scene for the plugin to be operational. If you want an automated setup with minimum user interaction, make sure all target scenes contain at least one source with the filter attached, so you don't stuck in a scene that the plugin cannot automatically switch out of. The easier way to do so is reuse the same source in all scenes, as described earlier.

#### Target Scene Item
*Target Scene Item* can be *shown* or *hidden* while a [match entry](#match-entry) is [matched](#match-result). When *unmatched* the opposite action will be taken.

See [OBS Scenes and Sources Overview](#https://obsproject.com/wiki/Sources-Guide#scenes-and-sources-overview).

#### Target Filter

*Target Filter* can be *shown* or *hidden* while a [match entry](#match-entry) is [matched](#match-result). When *unmatched* the opposite action will be taken.

See [OBS Filter Guide](#https://github.com/obsproject/obs-studio/wiki/Filters-Guide).

### Match List
*Match list* is an *collection of [match entries](#match-entry)*.

When using [target scenes](#target-scene) the higher priority entries should be in the beginning of the list, and the lower priority entries in the back of the list. This **switching priority for scenes** just means that, at every frame of operation, any *target scene* entry that matched *earlier* in the list is *higher priority*, and will take precedence over any *target scene entry* that matched *later* in the list, which would have *lower priority*. Thus, *the first target scene entry in the list that [matches](#match-result)* will decide which scene will be made (or kept) current.

For [target scene items](#target-scene-item) or [target filters](#target-filter) the order does not matter, as each entry functions independently.

Match list is shown and managed by the [Match List Table](#Match-List-Table). The entries can be labeled so they are easier to identify.

![Match List Example](images/match_list_example.png)

In summary, the **match list of entries** allows users to have multiple, distinct regions of video frames be identified by multiple [match entries](#match-entry). Each individual entry scans its own region of video with its own [match image](#match-image) and its own [match parameters](#match-parameters) for comparing that image with the video region and determining the entry's [match result](#match-result). When matched, each entry can toggle its [target scene items](#target-scene-item) or [target filters](#target-filter) on or off, or switch to its [target scene](#target-scene) (must be *first target scene* entry that matches). The higher priority match entries are expected in the beginning of the list. So, users could, for example, make sure that the most sensitive element in their stream gets the highest priority to trigger a scene that will obscure it immediately.

> Note: To reduce confusion in some mixed-use cases, the plugin enforces the entries with [target scenes](#target-scene) to appear after entries with [target scene items](#target-scene-item) or [target filters](#target-filter). The latter act independently from each other and from the *target scene items*, so we can pretend they are higher priority in the list.

### No-match Target
When configured, a *no-match target scene* is made current, and kept current, for as long as *none of the [match entries](#match-entry) in the [match list](#match-list) have [matched](#match-result)*.

No-match target and transition can be configured by the [No-Match Selector](#No-Match-Selector) of the [Match List Table](#Match-List-Table).

> Note: As mentioned before, [Pixel Match Filter](#Pixel-Match-Filter) must be present on at least one source in the current scene for the plugin to be operations. If you want an automated setup with minimum user interaction, make sure the no-match target contains at least one source with the filter attached, so you don't stuck in a scene that the plugin cannot automatically switch out of. The easier way to do so is reuse the same source in all scenes, as described earlier.

### Linger Delay
When a matching entry [goes from matched to unmatched](#match-result), a specified *linger delay* causes an entry's [target scene](#target-scene) to remain current for some time after the entry is no longer matched.

This is useful because fades and other transient in-game effects can disrupt matching and, consequently, hiding of sensitive in-game content by target scenes. For example, a lobby screen of a game contains sensitive in-game content that is being concealed by Pixel Match Switcher. As players exits the lobby and enters the game world, the fading of pixels disrupts matching of the sensitive content. The concealing target scene is deactivated, and the content is made visible briefly until fade completes. This can be long enough to be observed by stream viewers and put the streaming player at a disadvantage. Linger delay combats this problem by making the concealment scene stick around; long enough to not be defeated by the fade.

[Match List Table](#Entries-List) can be used to configure milliseconds of linger delay.

### Preset
A *preset* is basically a [Match List](#Match-List), together with [no-match configuration](#No-match-Target), that is persistent and saved under a preset name.

This unburdens you from rewriting your carefully constructed matching and switching recipes every time OBS is restarted, and you can quickly switch between several presets that target different games or different presentations of content.

[Preset Controls](#Preset-Controls) let you save, load, switch between presets, and more. Additional functionality is being [planned](https://github.com/HoneyHazard/PixelMatchSwitcher#planned-expansion-features) to expedite sharing and retrieval of presets.

---

# Image Capture Walkthrough
  * [Summary](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#Summary)
  * [Prerequisites](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#prerequisites)
  * [Add and Configure a Concealment Scene](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#add-and-configure-a-concealment-scene)
  * [Add a New Match Entry to the Match List](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#add-a-new-match-entry-to-the-match-list)
  * [Initiate Image Capture](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#initiate-image-capture)
  * [Select a Match Region in Video](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#select-a-match-region-in-video)
  * [Snapshot Capture](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#snapshot-capture)
    + [Snapshot Capture Limitations](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#snapshot-capture-limitations)
  * [Automask Capture](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#automask-capture)
    + [Allowed Pixel Error Role During Automask Capture](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#allowed-pixel-error-role-during-automask-capture)
    + [Mask Mode Selection When Doing Automask Capture](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#mask-mode-selection-when-doing-automask-capture)
  * [Consider Pre-recording Video Footage for Image Captures](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#consider-pre-recording-video-footage-for-image-captures)
  * [Tweak and Verify Match Parameters](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#tweak-and-verify-match-parameters)
  * [Configure the Target Scene](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#configure-the-target-scene)
  * [Configure the No-Match Scene](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#configure-the-no-match-scene)
  * [Configure Linger Delay](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#configure-linger-delay)
  * [Add More Match Entries](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#add-more-match-entries)
  * [Save the Preset for Reuse](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#save-the-preset-for-reuse)
  * [Open a Saved Preset](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#open-a-saved-preset)
  * [Export Presets to XML](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#export-presets-to-xml)
  * [Import Presets from XML](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#import-presets-from-xml)

## Summary
Lets put it all together. In this tutorial example we will:
1. Begin with a scene containing video source that has a [Pixel Match Filter](#Pixel-Match-Filter) attached
2. Add a new scene that will cover up a sensitive UI element in game
3. Add a new [match entry](#match-entry) to an empty [match list](#match-list)
4. Use the process of [image capture](#match-image-capture) to obtain a [match image](#match-image) and save it. Both [snapshot](#snapshot-capture) and [automask](#automask-capture) types of capture will be demoed.
5. Tweak the [match parameters](#match-parameters) for optimal matching
6. Configure the [target scene](#target-scene) of the [match entry](#match-entry) to activate a concealment scene that will hide our sensitive info
7. Configure a [no-match scene](#no-match-target) to fall back to when the games does not show the UI element
8. Use [linger delay](#linger-delay) to make sure sensitive region is never leaked during fades
9. Save our configuration to a [preset](#preset) to make it persistent and manageable
10. Backup our [preset](#preset) into an XML for safekeeping

## Prerequisites
Obviously, you will need a *Pixel Match Switcher* plugin. Presently, a build of the [special OBS fork](https://github.com/HoneyHazard/PixelMatchSwitcher#Atomic-Effects-Fork-of-OBS) is required as well to support the plugin. Get an installer containing both [here](#https://github.com/HoneyHazard/PixelMatchSwitcher/releases).

After successful installation follow [earlier instructions](#Pixel-Match-Filter) to setup your video source with an attached *Pixel Match Filter*.

Here we have a single scene with a single video source, which receives video from the game of [Albion Online](https://albiononline.com/en/home). The *Pixel Match Filter* has already been added to the effects list:

![Capture Walkthrough Begin](images/capture_walkthrough_begin.png)

The goal of the demo tutorial will be to automatically conceal the map in the bottom right of the game UI.

## Add and Configure a Concealment Target

### Option #1: Target Scene Item

This describes creating a [target scene item](#target-scene-item) to conceal the map by obscuring it with an image. This will be the *easiest and recommended* way to accomplish the task of hiding the map.

1. Select the scene containing the game source (Albion)

2. In the *Sources* list, hit Plus icon to *Add* a new source:

    ![Add Source](images/capture_walkthrough_add_source.png)

3. Select *Image*:

    ![Add Image](images/capture_walkthrough_add_image.png)

4. Select "Create new" and provide a name. I called mine "Concealment Image":

    ![New Image](images/capture_walkthrough_new_image.png)

5. Locate a desired image on disk:

    ![Select Image File](images/capture_walkthrough_select_image_file.png)

6. Place the image source over the UI element to be concealed (map). Make sure that the newly created images appears first in the order of *Sources* for our scene - before the game source:

    ![Position Image Source](images/capture_walkthrough_position_image_source.png)

### Option #2: Target Filter

![Enter Filters Menu](images/enter_filters_menu.png)

In the *Filters* dialog that shows, click on the *Plus* icon in the *Effect Filters* area (bottom left). In the menu that shows, select *____*.

### Option #3: Target Scene

An alternative to creating a *target scene item* or *target filter* for concealing the map is creating a [target scene](#target-scene) in which the map is concealed. This can be less robust because only one scene can be current in OBS, and when there are multiple UI elements to conceal things can get complicated. Nonetheless, we provide the example for those wishing to use *target scenes* in similar and not-so-similar use cases.

<details><summary>Show Details for Creating a Target Scene</summary>

<br />

Create a scene that will include the original source plus an image source at the location of the map, on top of the video:

1. Duplicate the original scene. I named my new scene "Albion: Conceal Map".
    1. Right click the original scene (Albion)
    2. Select "Duplicate" from menu
    3. Provide name
2. In the new scene, add an image source that will conceal the map.
    1. Select the new scene (Albion: Cover Map)
    2. In the *Sources* list, hit Plus icon to *Add* a new source
    3. Select *Image*.
    4. Select "Create new" and provide a name. I called mine "Concealment Image".
    5. Locate a desired image on disk
    6. Place the image source over the UI element to be concealed (map)

My resulting concealment scene looks like this:

![Concealment Scene](images/capture_walkthrough_concealment_scene.png)

</details>

### Concealment Alternative: Target Filter

## Add a New Match Entry to the Match List
1. Open the plugin's [dialog](#UI-Elements-Overview)

    ![Enter Plugin](images/enter_plugin.png)

2. Click the *Add* ("Plus") button of the [List Actions](#List-Actions):

    ![Add Entry](images/capture_walkthrough_add_entry.png)

3. Double click the new entry's  cell in the *Label* column to begin editing the label:

    ![Relabel](images/capture_walkthrough_relabel.png)

4. Assign a descriptive name. Mine will be called "Map":

    ![New Entry Added](images/capture_walkthrough_new_entry_added.png)

## Initiate Image Capture
With the newly added match entry ("Map") selected, press the *Capture* button (one of the [Image Configuration Buttons](#Image-Configuration-Buttons)).

![Initiate Capture](images/capture_walkthrough_initiate_capture.png)

[Capture Image Controls](#Capture-Image-Controls) will be shown:

![Capture Controls Shown](images/capture_walkthrough_controls_shown.png)

## Select a Match Region in Video
After initiating the image capture, the mouse cursor will also change to a cross, and the [Preview Area](#Preview-Area) will go dimmer to indicate it has entered the [Selection Mode](#Preview-Area-Selection-Mode).

In this mode, you select a rectangular region like you would in a typical image editor. Use this to select the region of the video where the [match image](#match-image) will be extracted.

To make sure your selection is accurate, bring your video source (or wait for it, if possible) to be in a state where the graphics element to be matched is prominently shown
    - In this example, the player will be sure to be in-game and have the default screen shown, where the map is visible.

![Select Region](images/capture_walkthrough_select_region.png)

Notice that *Accept Capture* and *Begin Auto-mask* buttons are now available in the [Capture Image Controls](#Capture-Image-Controls) area.

## Snapshot Capture
The [snapshot Capture](#Snapshot-Image-Capture) is instantaneous, and will have no [image mask](#image-mask). There are situations where a simple snapshot capture, without a match mask, can be sufficient for the task at hand (such as rectangular elements with no transparency). Snapshot capture is, thus, presented here as a quick but less robust alternative to [automask capture](#Automask-Capture).

To perform a *snapshot capture*:
1. Make sure you have completed the previous step of [selecting a video region](#Select-a-Match-Region-in-Video), with your video source prominently showing the graphics element your want to capture (map):

    ![Select Region](images/capture_walkthrough_select_region.png)

2. Click the *Accept Capture* button of the [Capture Image Controls](#Capture-Image-Controls):

    ![Accept Capture Button](images/capture_walkthrough_accept_capture_button.png)

3. *Match Image Previewer* will be shown:

    ![Snapshot Preview](images/capture_walkthrough_snapshot_preview.png)

    - Press *Save* if the image is satisfactory and you want to go forward in the process
    - Press *Cancel* if you want to **go back** and [select a different region](#Select-a-Match-Region-in-View) in video, or if you want the game to show a presentation of graphics element to be matched.

4. After accepting preview the *Save File Dialog* will be shown:

    ![Save Snapshot Image](images/capture_walkthrough_save_snapshot_image.png)

    - Find a good home for the image file and press *Save* to finish the *Snapshot Capture* process.
    - Press *Cancel* to go back to preview.

5. With the newly captured [match image](#match-image) saved, the *Snapshot Capture* is now complete! The *Image File Path* display of the [Match Entry Configuration UI](#Match-Entry-Configuration) will be updated, and the [Video Mode](#Preview-Area-Video-Mode) of the [Preview Area](#Preview-Area) will be visualizing the newly captured [match image](#match-image):

    ![Snapshot Complete](images/capture_walkthrough_snapshot_complete.png)

### Snapshot Capture Limitations
[Snapshot-captured](#Snapshot-Capture) match images may work fine for rectangular, opaque graphics elements of a video, like a QR code. However, they are poorly suited for regions where significant background activity occurs (anything dynamic that is not part of the graphics element being identified).

To demonstrate, lets use the [Preview Mode Selector](#Preview-Mode-Selector) to activate the [Region Preview Mode](#Preview-Region), and also observe the [Match Entry Result Display](#Match-Entry-Result) at two different frames of the video. As you can see, differences in the region's background makes the [match results](#match-result) vary significantly, and thus, makes our *snapshot-captured* [match images](#match-images) poor predictors of the map element.

![Snapshot Results](images/snapshot_results.png)

It may be possible to tackle this wildly unstable matching by carefully [tweaking the match parameters](#Tweak-Match-Parameters). But the optimal and easier way of identifying graphics elements during changing background is with the help of the [automask capture](#Automask-Capture).

## Automask Capture
[Automask capture](#Automask-Image-Capture) is a powerhouse tool for creating [match images](#match-image) in regions where background changes significantly. Much of the steps are similar to the [snapshot capture](#Snapshot-Capture). But instead of being instant, the *automask generation* requires more careful timing by the user. It is not much more complicated, and well worth it, as the resulting match image should have a very neat [image mask](#image-mask).

To perform an *automask* capture:
1. Make sure you have completed the previous step of [selecting a video region](#Select-a-Match-Region-in-Video), with your video source prominently showing the graphics element your want to capture (map).

    ![Select Region](images/capture_walkthrough_select_region.png)

2. Make sure that *before the automask capture starts* - you anticipate, or you are ready to produce, *a changing background* behind the graphics element being captured. Sometimes, a game will do that by itself, such as when there is a background effect or animation behind a UI element of a game lobby. Other times, creating background activity behind a [HUD](https://en.wikipedia.org/wiki/Heads-up_display_(video_games)) element can be as simple as panning the camera in the game world.

    - In this example, the broadcaster has entered a zone in the game and is now ready to move around a little, so the map region of the video does not stay static.

3. Click the *Begin Auto-mask* button of the [Capture Image Controls](#Capture-Image-Controls):

    ![Begin Auto-mask Button](images/capture_walkthrough_begin_automask_button.png)

4. *Automask capture* is now active! The automask button now says *Auto-mask: Active*. And the [Preview Area](#Preview-Area) has exited the [Selection Mode](#Preview-Area-Selection-Mode), and is no longer dimmed. Before any background motion occurs, the video region will be shown in all green in the [Preview Area](#Preview-Area-Video-Mode), signifying the fact that *no part of the region has yet moved enough* to be deemed *dynamic* and become [masked-out](#image-mask).

    ![Automask Started](images/capture_walkthrough_automask_started.png)

5. Do whatever it takes to *produce dynamic changes* in the region being captured.

    - In our example, the player begins moving around the game world, which causes the background behind the map to change

    As dynamic changes continue in the region, more and more regions around the static element (map) will be different from the initial capture frame. These will no longer be shown in green, indicating they will become [masked out](#image-mask) in the [match image](#match-image) being constructed:

    ![Automask Video](images/capture_walkthrough_automask_video.gif)

    Zoomed in view of the region:

    ![Automask Region](images/capture_walkthrough_automask_region.gif)

    The simple approach of moving around can be taken further. If you travel long enough in one direction, the middle of the map will shift and also reveal itself as a dynamic area. This can result a neatly masked-out match image like this one:

    ![Automask Travel More](images/capture_walkthrough_automask_travel_more.png)

6. Click the *Accept Capture* button of the [Capture Image Controls](#Capture-Image-Controls):

    ![Accept Capture Button](images/capture_walkthrough_accept_automask_button.png)

7. *Match Image Previewer* will be shown:

    ![Automask Preview](images/capture_walkthrough_automask_preview.png)

    - Press *Save* if the image and mask are satisfactory and you want to go forward in the process
    - Press *Cancel* if you want to **go back** and [select a different region](#Select-a-Match-Region-in-View) in video, or to restart the automatic detection of the dynamic areas when the element to be captured is better presented.

8. After accepting preview the *Save File Dialog* will be shown:

    ![Save Automask Image](images/capture_walkthrough_save_automask_image.png)

    - Find a good home for the image file and press *Save* to finish the *Automask Capture* process.
    - Press *Cancel* to go back to preview.

9. With the newly captured [match image](#match-image) saved, the *Automask Capture* is now complete! The *Image File Path* display of the [Match Entry Configuration UI](#Match-Entry-Configuration) will be updated, and the [Video Mode](#Preview-Area-Video-Mode) of the [Preview Area](#Preview-Area) will be visualizing the newly captured [match image](#match-image):

    ![Automask Complete](images/capture_walkthrough_automask_complete.png)

### Allowed Pixel Error Role During Automask Capture
Some of the [match paramaters](#match-parameters) play role in in the [automask](#automask-image-capture).

We have previously defined [allowed pixel error](#allowed-pixel-error) in the context of comparing [match image](#match-image) pixels with the pixels of a video region. In *automask capture* we also compare remaining [unmasked](#image-mask) pixels with the region of the video, at every frame. (Every pixel that fails the test is *masked out* from then on).

Rather than introducing a new parameter into software, specific to *automask*, we will reuse [allowed pixel error](#allowed-pixel-error) as the unified parameter to describe the level of scrutiny when comparing pixels. Before [initiating](#Automask-Capture) the *automask capture*, set the value to represent how aggressively the pixels will be masked out.
- *0%* would mean pixels would have to match exactly, frame to frame, to stick around and not become part of the mask-out area.
- *100* would mean all pixels will stick around, which will make *automask* process effectively useless
- Similar to regular comparison of [match-image](#match-image) pixels against the video, values of **5-20%** can be a good place to start

### Mask Mode Selection When Doing Automask Capture
[Mask mode](#mask-mode) describes how the [masked-out](#image-mask) areas of the image are indicated. Select the mode you prefer, and the masked out regions at the end of the [automask](#automask-capture) process will be filled the color or alpha values corresponding to your selection.

## Consider Pre-recording Video Footage for Image Captures
[Automask](#automask-capture) (and [snapshot](#snapshot-capture)) capture works just fine for extracting masked match images from a live video source. Considerable effort has been put into making *automask* a quick, user-friendly, and self-sufficient process that will handle many use cases.

Advanced users, who desire more precise control, can use a preplanned strategy of first *recording* and then *playing back* some footage of your video source for "offline" image captures:

1. One benefit is that, while recording, you are freed up to naturally interact with your game or video source. You can, uninterruptedly, activate every condition that you want your matching rules to handle and have it all recorded.
2. After recording, import the video as a media source. Good timing is beneficial to the automask process, and by having a prerecorded video you can, for example, control playback speed. A media source in OBS can even be paused and let you control individual frame advancement manually, if desired. You can produce automask-generated match images strategically, frame by frame, until they look great.
3. Finally, replace the recorded source with a live video source and you are ready for streaming with very refined match images.

> Be careful to use the same scale and positioning across live and recorded video, and minimize reduction of quality in the recorded video, as much as possible.

## Tweak and Verify Match Parameters
After you have performed an [automask](#automask-capture) or [snapshot](#snapshot-capture) capture, you can tweak the *allowed pixel error* and *match threshold* using the [Match Parameters Controls](#Match-Parameters-Controls):

![Tweak Parameters](images/capture_walkthrough_tweak_params.png)

<details>
<summary>Review <b>allowed pixel error</b></summary>

This is a percentage rating of how close an individual pixel value of a [match image](#match-image) has to be to a pixel of video - in order to be considered matched.
- **0%** would mean pixel color value has to match exactly for the pixel to be considered "matched". Any difference in pixel value, no matter how small, will result in "no match".
- **100%** would mean any difference is tolerated, which will be useful only in limited cases.
- **5-20%** can provide adequate levels of pixel error tolerance in many scenarios.

| **Allowed Pixel Error** | 1.0% | 3.0% | 5.0% | 10.0% |
| - | - | - | - | - |
| [**Region Preview**](#Preview-Area-Region-Mode) | ![Region Preview 1%](images/allowed_pixel_error_1.png) | ![Region Preview 3%](images/allowed_pixel_error_3.png) | ![Region Preview 5%](images/allowed_pixel_error_5.png) | ![Region Preview 10%](images/allowed_pixel_error_10.png) |
| **% Comparisons Matched** | 7.6% | 49.9% | 80.5% | 98.0% |
</details>

<details>
<summary>Review <b>match threshold</b></summary>

This is a percentage rating of how many of the compared [match image](#match-image) pixels (that are not part of the [match image mask](#match-image-mask)), have to match, so that the [match entry](#match-entry) is considered ["matched"](#match-entry-result).
- **0%** would mean any comparison of pixels, no matter how few, will always make the entry "match", which will not be useful at all.
- **100%** would mean every pixel comparison **has to match** for the entry to be "matched", which will be useful only in limited cases.
- **70-95%** can be a good place to start in many cases.
- The right value for *match threshold* is affected by specifics of the [match image](#match-image), [match image mask](#match-image-mask), and user's choice for [allowed pixel error](#allowed-pixel-error).
</details>

<details>
<summary>The rest of the <a href="#match-parameters">parameters</a> <b>do not</b>, usually, need to be changed from their default values</summary>

- After an [automask capture](#automask-capture) was used the [mask mode](#mask-mode) should **not** be changed, so it remains consistent with the mode you have selected when masking out dynamic areas. For [snapshot captures](#snapshot-capture) keep the *mask mode* set to the default value of "Alpha", so accidental masking-out of pixels based on color value can be prevented.
- [X and Y locations](#X-and-Y-location) are set automatically after completing an [automask](#automask-capture) or [snapshot](#snapshot-capture) capture. These controls are available to allow greater flexibility to users, so images manually loaded from disk can be properly positioned. Typically, you do need to adjust the values after a [match image capture](#match-image-capture) from video.
</details>

The goal is precise matching of the element or condition when it's there, and no false positives at other times.

- Use the [video](#preview-area-video-mode) or [region](#preview-area-region-mode) modes of the [Preview Area](#Preview-Area) to visualize the effect of changing the *allowed pixel error* values.

    ![Preview Region](images/preview_area_region.png)

- Use the [Match Result Display](#Match-Entry-Result) to observe and improve the status and details of matching:

    ![Match Result](images/match_result.png)

> As mentioned before, [working on a prerecorded video](#consider-pre-recording-video-footage-for-image-captures) can a helpful strategy for fi image captures. It can also be a good option for strategically tweaking and verifying your *match parameters*, since playback speed can be controlled or paused, and various points of interest in the video can be jumped to in order to examine, improve, and verify your match rules.

## Configure the Target Scene
Now lets configure the [concealment scene](#Add-and-Configure-a-Concealment-Scene) we created earlier to be the [target scene](#target-scene) that is made and kept current whenever out entry is [matched](#match-result).

1. In the [Match List Table](#Entries-List) click the entry's cell under the *Target Scene Column*:

    ![Click Target Scene](images/capture_walkthrough_click_target_scene.png)

2. Select our previously created *concealment scene* from the dropdown:

    ![Select Target Scene](images/capture_walkthrough_select_target_scene.png)

3. The *Match List Table* will be updated to show the selected target scene:

    ![Target Scene Selected](images/capture_walkthrough_target_scene_selected.png)

4. If desired, choose an alternative *transition* for the [target scene](#target-scene). This transition occurs when the entry's [match result](#match-result) goes from *no match* to *match*, and the entry's *target scene* becomes the *current scene* in OBS.

    Keep in mind that *Cut* (default transition) is, oftentimes, *the best transition* to a concealment scene because it is instant, and instant works best for hiding sensitive content. If artistic direction is more important, you can select *Fade* or any other transition you may have available in OBS:

    <details><summary>Show Instructions</summary>

    1. In the [Match List Table](#Entries-List) click the entry's cell under the *Transition Column*:

        ![Click Transition](images/capture_walkthrough_click_transition.png)

    2. Select the desired transition from the dropdown:

        ![Select Transition](images/capture_walkthrough_select_transition.png)

    3. The *Match List Table* will be updated to show the selected transition:

        ![Transition Selected](images/capture_walkthrough_transition_selected.png)
    </details>

## Configure the No-Match Scene
When a sensitive in-game element isn't shown there is probably no point in showing our [concealment scene](#Add-and-Configure-a-Concealment-Scene). The [no-match scene](#no-match-target) option exists just for that.

1. In the [No-match UI Area](#No-match-Selector) click on the *No-match Scene* dropdown:

    ![Click No-match Scene](images/capture_walkthrough_click_no_match_scene.png)

2. Select the desired scene from the dropdown:

    - In the example I'm selecting the scene that contains only the unaltered video source from the game.

    ![Select No-match Scene](images/capture_walkthrough_select_no_match_scene.png)

3. The *No-match UI Area* will be updated to show the selected *no-match scene*:

    ![No-match Scene Selected](images/capture_walkthrough_no_match_scene_selected.png)

4.  If desired, choose an alternative *transition* for the [no-match scene](#no-match-target). This transition occurs when you go from *any* one of the [match entries](#match-entry) matching to *none* of the entries in the [match list](#match-list) matching, and the *no-match scene* is being made current.

    <details><summary>Show Instructions</summary>

    1. In the [No-match UI Area](#No-match-Selector) click on the *No-match Transition* dropdown:

        ![Click No-match Transition](images/capture_walkthrough_click_no_match_transition.png)

    2. Select the desired transition from the dropdown:

        ![Select No-match Transition](images/capture_walkthrough_select_no_match_transition.png)

    3. The *No-match UI Area* will be updated to show the selected *no-match transition*:

        ![No-match Transition Selected](images/capture_walkthrough_no_match_transition_selected.png)
    </details>

## Configure Linger Delay
[Linger delay](#linger-delay) can help prevent fades and other transient effects in games from revealing a sensitive element covered by the [concealment scene](#add-and-configure-a-concealment-scene). If specified, the delay will cause the match entry's [target scene](#target-scene) to stick around for some time after the entry no longer [matches](#match-result).

You edit the *linger delay* value, in milliseconds, using the entry's cell under the *Linger Delay* column. Either click the cell to manually enter a value using a keyboard, or use the *up/down* buttons on the right to nudge the value incrementally:

![Linger Delay Cell](images/capture_walkthrough_linger_delay.png)

## Add More Match Entries
You are likely to have more than one sensitive element in-game that you want to cover. Repeat these previously described steps for every unique element you want to handle:

1. [Add and configure a concealment scene](#add-and-configure-a-concealment-scene)
2. [Add a new match entry to the match list](#Add-a-New-Match-Entry-to-the-Match-List)
3. [Initiate image capture](#initiate-image-capture)
4. [Select a match region in video](#select-a-match-region-in-video)
5. Perform the [automask capture](#automask-capture) or [snapshot capture](#automask-capture)
6. [Tweak and verify match parameters](#tweak-and-verify-match-parameters)
7. [Configure the target scene](#configure-the-target-scene)
8. [Configure the linger delay](#configure-linger-delay)

![Multiple Match Entries](images/capture_walkthrough_multiple_entries.png)

As a reminder, the [Match List Table](#Match-List-Table) shows the [match list](#match-list) entries with the higher priority entries shown on top. This means you should put your most important entries (covering most sensitive content) on top, and the least important entries on the bottom. Use the *Up/Down* buttons of the [List Actions Area](#List-Actions) to move the currently selected entry, so the list can be arranged in appropriate order:

![Move Entry Up/Down](images/capture_walkthrough_move_entry.png)

## Save the Preset for Reuse
We've finished crafting our matching and switching rules, and we should now save them as a [preset](#preset), so we don't lose our work and we can switch back and forth between presets, freely.

1. Click the *Save* icon of the [Presets Controls](#Presets-Controls):

    ![Click Save Preset](images/capture_walkthrough_click_save_preset.png)

2. Enter a descriptive name for the preset and press *OK*:

    ![Name Preset](images/capture_walkthrough_name_preset.png)

You are done! You have a persistent match rule preset.

## Open a Saved Preset
You can pull up a previously saved preset from the dropdown in the *Preset Controls*:

![Select Preset](images/capture_walkthrough_select_preset.png)

Check the [Presets Controls](#Presets-Controls) section for other operations you can do on preset. (*Save As*, *Remove*, etc.)

## Export Presets to XML
XML imports and exports are still being improved at the time of writing, but they are already useful to backup your preset configurations.

After [saving a preset](#Save-the-Preset-for-Reuse), click on the *Export Preset(s)* button of the [Preset Controls](#Preset-Controls):

![Export Button](images/capture_walkthrough_export_button.png)

You will have a choice to export one, several, or all of your presets to an XML:

![Export Selection](images/capture_walkthrough_export_selector.png)

Choose a good place to save an XML:

![Export File Save](images/capture_walkthrough_export_file.png)

Click *Save*.

## Import Presets from XML

Click on the *Import Preset(s)* button of the [Preset Controls](#Preset-Controls):

![Import Button](images/capture_walkthrough_import_button.png)

Locate the preset XML file and press *Open*:

![Import File Open](images/capture_walkthrough_import_file.png)

You will have a choice to import one, several, or all of the presets saved in the XML. Press *OK* after making as selection:

![Import Selection](images/capture_walkthrough_import_selector.png)

It is possible you will have presets in your configuration that have same name as some of the ones being imported. For these situations a dialog will be shown to resolve these collisions:

![Import Collisions](images/capture_walkthrough_import_collisions.png)

Finally, a dialog will be shown upon import completion. It will include details of how collisions were resolved, if any were encountered:

![Import Finished](images/capture_walkthrough_import_finished.png)

---

# UI Details
This section describes UI elements in greater detail.

  * [Presets Controls](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#presets-controls)
  * [Match List Table](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-list-table)
    + [List Actions](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#list-actions)
    + [Entries List](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#entries-list)
    + [No-Match Selector](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#no-match-selector)
  * [Match Entry Configuration](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-entry-configuration)
    + [Image Operation Buttons](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#image-operation-buttons)
    + [Match Parameters Controls](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-parameters-controls)
  * [Capture Image Controls](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#capture-image-controls)
  * [Match Image Preview](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-image-preview)
  * [Match Entry Result](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#match-entry-result)
  * [Plugin Activity Toggles](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#plugin-activity-toggles)
  * [Preview Mode Selector](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#preview-mode-selector)
  * [Preview Area](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#preview-area)
    + [Selection Mode](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#preview-area--selection-mode)
    + [Video Mode](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#preview-area--video-mode)
    + [Region Mode](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#preview-area--region-mode)
    + [Match Image Mode](https://github.com/HoneyHazard/PixelMatchSwitcher/wiki/User-Manual#preview-area--match-image-mode)

## Presets Controls
Use **Preset Controls** widget to save/load/manage persistent match rule [presets](#Presets).

![Preset Controls](images/preset_controls.png)

| Item | Description |
| - | - |
| <img alt="1" src="images/one.png" width="16" /> **Unsaved Changes Indicator** | Shows an asterisk when unsaved changes were made to matching and switching configuration |
| <img alt="2" src="images/two.png" width="16" /> **Preset Selector** | Use the dropdown to select a saved preset |
| <img alt="3" src="images/three.png" width="16" /> **Save** | Save active configuration to a preset |
| <img alt="4" src="images/four.png" width="16" /> **Save As** | Allows saving changes under a different preset name |
| <img alt="5" src="images/five.png" width="16" /> **Revert Changes** | Discards unsaved changes made to a preset |
| <img alt="6" src="images/six.png" width="16" /> **New Configuration** | Switch to a new, blank configuration |
| <img alt="7" src="images/seven.png" width="16" /> **Remove Preset** | Deletes a configuration preset |
| <img alt="8" src="images/eight.png" width="16" /> **Import Preset(s)** | Import one or more presets from an XML file|
| <img alt="9" src="images/nine.png" width="16" /> **Download Preset(s)** | Downloads one or more presets from a URL |
| <img alt="10" src="images/ten.png" width="16" /> **Export Preset(s)** | Export one or more presets to an XML file |

## Match List Table
Use the **Match List Table** to add remove, label, select [match entries](#match-entries), reorder the entries in the [match list](#match-list), and control the switching behavior for each entry.

![Match List](images/match_list.png)

### List Actions
Let you add, remove, and reorder the [entries](#Match-Entry) of the [match list](#Match-List):

![Match List Top](images/match_list_top.png)

| Button | Description |
| - | - |
| <img alt="1" src="images/one.png" width="16" /> **Insert** | Insert a new match entry at the currently selected location |
| <img alt="2" src="images/two.png" width="16" /> **Up** | Move the currently selected entry up, making it higher priority |
| <img alt="3" src="images/three.png" width="16" /> **Down** | Move the currently selected entry down, making it lower priority |
| <img alt="4" src="images/four.png" width="16" /> **Remove** | Removes the currently selected entry |

### Entries List
- shows the [match list](#match-list), with the higher priority [entries](#match-entry) shown on top
- lets you *select* an entry for editing, match image preview and match visualization
- lets you *label* and *toggle* the entries
- lets you configure the [target scene](#target-Scene) for each entry, with a corresponding transition and optional [linger delay](#linger-delay)
- shows you live [result](#Match-Entry-Result) for each entry, in brief

![Match List Table](images/match_list_middle.png)

| Column | Description |
| - | - |
| <img alt="1" src="images/one.png" width="16" /> **Enable** | Toggle the checkbox to enable or disable an entry |
| <img alt="2" src="images/two.png" width="16" /> **Label** | Displays entries' labels. Double-click a cell to assign a descriptive label |
| <img alt="3" src="images/three.png" width="16" /> **Target** | Use the dropdown to select a target scene for switching, or a scene item or filter to toggle |
| <img alt="4" src="images/four.png" width="16" /> **Action** | Use the dropdown to select which transition is activated for a target scene (Cut, Fade, or other), or whether a scene item or filter should be shown or hidden |
| <img alt="5" src="images/five.png" width="16" /> **Linger ms** | When an entry goes from "matched" to "not matched", specify how many milliseconds the "matched" state will linger. Useful when you don't want sensitive information be uncovered during transitions. Click to type in a value or use arrows to increase/decrase values. |
| <img alt="6" src="images/six.png" width="16" /> **Result** | Shows what percentage of the compared pixels have matched in the [match result](#Match-Result), and whether this percentage is sufficient to indicate a "match" (in green) vs "no match" (red) |

Only one entry can be *selected* at a time, and its row appears highlighted in the table. Selected entry becomes target for insert, remove, move up or move down [actions](#List-Controls), and the focus of [Match Result Display](#Match-Entry-Result) and [*Region*](#Preview-Area-Region-Mode) and [*Match Image*](#Preview-Area-Match-Image-Mode) previews.

### No-Match Selector
Lets you configure an optional [fallback target](#No-match-Target).

![No-match Target](images/match_list_bottom.png)

| Item | Description |
| - | - |
| <img alt="1" src="images/one.png" width="16" /> **No-match Scene** | Use the dropdown to select [which scene](#No-match-Target), if any, is activated when none of the entries in the match list have matched |
| <img alt="2" src="images/two.png" width="16" /> **No-match Transition** | Use the dropdown to specify which transition (Cut, Fade, or other) will be used when switching to the [no-match scene](#No-match-Target) |

## Match Entry Configuration

This widget provides controls for configuring the [match image](#match-image) and all of the [match parameters](#Match-Parameters) for the selected [match entry](#Match-Entry).

![Match Configuration Widget](images/match_config.png)

### Image Operation Buttons

This area provides controls for and displays status of the [match image](#match-image).

![Image Operation Buttons](images/match_config_image_ops.png)

| Item | Description |
| - | - |
| <img alt="1" src="images/one.png" width="16" /> **Capture** | Press to show the [Capture Image Controls](#Capture-Image-Controls) for extracting a [match image](#Match-Image) from video |
| <img alt="2" src="images/two.png" width="16" /> **Open File** | Press to obtain a [match image](#Match-Image) from a file on disk |
| <img alt="3" src="images/three.png" width="16" /> **Edit** | Not implemented; reserved for possibly activating a basic image editor in the future |
| <img alt="4" src="images/four.png" width="16" /> **Open Folder** | For an existing match image show the file's folder so it can be opened in an external editor |
| <img alt="5" src="images/five.png" width="16" /> **Refresh** | For an existing match image, allows reloading that image into plugin after it has changed on disk |
| <img alt="6" src="images/six.png" width="16" /> **Image File Path** | Displays the file path for an existing match image. Will indicate error if the file is missing or has failed be open. |

### Match Parameters Controls

This area provides controls for configuring the [match parameters](#match-parameters).

![Match Parameters Controls](images/match_config_params.png)

| Item | Description |
| - | - |
| <img alt="1" src="images/one.png" width="16" /> **Mask Mode** | Select a [mask mode](#Mask-Mode) from a dropdown |
| <img alt="2" src="images/two.png" width="16" /> **Location X and Y**| Location in the video, in pixels, where the top left of the [match image](#Match-Image) will be placed for matching. Normally, does not need to be manually assigned when using the [Capture Controls](#Capture-Image-Controls).  |
| <img alt="3" src="images/three.png" width="16" /> **Allowed Pixel Error** | Set percentage for [allowed pixel error](#Allowed-Pixel-Error) |
| <img alt="4" src="images/four.png" width="16" /> **Match Threshold** | Set percentage for [match threshold](#Match-Threshold) |
| <img alt="5" src="images/five.png" width="16" /> **Invert Result** | When checked, the entry is considered matched when the match percentage is *below* the [match threshold](#match-threshold), not above it |

## Capture Image Controls

Once the **Capture** button of [Match Entry Configuration](#Match-Entry-Configurati) is pressed, the [Preview Area](#Preview-Area) goes into [Selection Mode](#Preview-Area-Selection), and the **Capture Image Controls** are shown to perform the [Match Image Capture](#Match-Image-Capture).

![Capture Image Controls](images/match_config_capture.png)

| Button | Description |
| - | - |
| <img alt="1" src="images/one.png" width="16" /> **Accept Capture** | After a region is selected in the [Preview Area](#Preview-Area), will signal going forward with using that region as the source for match image, and [Match Image Preview](#Match-Image-Preview) will be shown. Can be used to trigger instant (and maskless) **snapshot captures**, or to complete the **automask** mode of [image capture](#Match-Image-Capture).
| <img alt="2" src="images/two.png" width="16" /> **Begin Auto-mask** | After a region is selected in the [Preview Area](#Preview-Area), will initiate the **automask** process for [match image capture](#Match-Imatge-Capture). During the process, the button will appear pressed and be labeled "Auto-mask: Active" |
| <img alt="3" src="images/three.png" width="16" /> **Cancel Capture** | Will hide the **Capture Image Controls**, so the capture request is cancelled and the [Match Entry Configuration](#Match-Entry-Configuration) widget goes back to its normal, non-capture state |

## Match Image Preview

Once user has clicked the **Accept** button of [Capture Image Controls](#Capture-Image-Controls), this dialog is shown to preview the match image and verify it's good.

![Match Image Preview](images/match_image_preview.png)

| Item | Description |
| - | - |
| <img alt="1" src="images/one.png" width="16" /> **Image Preview** | Displays the captured match image to user. In the event [Automask](#Automask) process was used, the masked-out regions will be filled with either a background color or with a checkboard pattern indicating alpha transparency (depending on the [Mask Mode](#Mask-Mode)). |
| <img alt="2" src="images/two.png" width="16" /> **Save** | If the image is good, press **Save** to activate a file save dialog. Upon successful save, [Match Image Configuration](#Match-Image-Configuration) for the selected entry will be updated with the saved file location, as well as X and Y coordinates for placing the image in the video |
| <img alt="3" src="images/three.png" width="16" /> **Cancel** | Press **Cancel** to go back and select a different region in the video, restart the [Automask](#Automask) process, or cancel the capture request altogether |

## Match Entry Result

This widget displays detailed [match result](#Match-Result) status for the selected match entry.

![Match Result](images/match_result.png)

The details shown are:
- How many pixels of the [match image](#match-image) were compared with video (not [masked](#match-image-mask) out)
- How many individual pixel comparisons have matched, as dictated by the [allowed pixel error](#allowed-pixel-error).
- <span style="color:green">**MATCH**</span> or <span style="color:red">**NO MATCH**</span> status, based on whether the percentage of matched pixels to compared pixels has exceeded the [match threshold](#match-threshold).

## Plugin Activity Toggles

The widget provides top-level on/off switches of plugin's main activities. The behavior for each switch is described below.

![Activity Toggles](images/activity_toggles.png)

| Enable Matching | Behavior |
| - | - |
| **ON** | Plugin connects to the [Pixel Match Filter](#Pixel-Match-Filter), the match images are loaded into memory, and matching is active |
| **OFF** | Plugin detaches from the [Pixel Match Filter](#Pixel-Match-Filter), the match images are unloaded, and NO matching is active |

| Enable Switching | Behavior |
| - | - |
| **ON** | Switching is active. The highest priority [entry](#Match-Entry) that [matched](#Match-Result) will cause a switch to the [target scene](#Target-Scene). [No-match target](#No-Match-Target), if specified, will also be causing scene transitions in the absence of matched entries. |
| **OFF** | No scene switching occurs |

## Preview Mode Selector

The selector controls what is being shown in the *Preview Area*. Jump to [Preview Area](#Preview-Area) for more details of each mode.

![Preview Mode](images/preview_mode.png)

| Preview Mode | Description |
| - | - |
| <img alt="1" src="images/one.png" width="16" /> [**Video**](#Preview-Area-Video-Mode) | The *Preview Area* shows video as it goes through the plugin, as well as live visualization of matching for a selected [match entry](#Match-Entry). |
| <img alt="2" src="images/two.png" width="16" /> [**Region**](#Preview-Area-Region-Mode) | Given a selected [match entry](#Match-Entry), the *Preview Area* will show a live visualization of matching in the video that is centered on the match region |
| <img alt="3" src="images/three.png" width="16" /> [**Match Image**](#Preview-Area-Match-Image-Mode) | Given a selected [match entry](#Match-Entry), the *Preview Area* will show the entry's [match image](#Match-Image). If the [mask mode](#Mask-Mode) is *Alpha*, the masked-out areas of the image will be indicated by a checkerboard pattern. |

The [*Region*](#Preview-Area-Region-Mode) and [*Match Image*](#Preview-Area-Match-Image-Mode) preview modes are only available when a [match entry](#Match-Entry) is selected that has an assigned and valid [match image](#Match-Image).

## Preview Area

The **Preview Area** is used to show match image or state of the matching in the video, and allows selection of a region for capturing a match image.

The [Video](#Preview-Area-Video-Mode), [Region](#Preview-Area-Region-Mode), and [Match Image](#Preview-Area-Match-Image-Mode) modes can be switched between using the [Preview Mode Selector](#Preview-Mode-Selector). The [Selection Mode](#Preview-Area-Selection-Mode) is activated when the **Capture** button of [Match Parameters Controls](#Match-Parameters-Controls) is clicked.

### Preview Area: Selection Mode

The **Selection Mode** is activated when the **Capture** button of the [Match Parameters Controls](#Match-Parameters-Controls) is clicked, and the [Capture Image Controls](#Capture-Image-Controls) are shown.

You use this mode to select a rectangular region of the video where a [match image](#Match-Image) will be [captured](#Match-Image-Capture). Use the mouse to select a region like you would with a typical rectangular selection tool of an image editor.

Any part of the video outside of the selection rectangle will be dimmed, so that the region being selected stands out:

![Preview Area: Selection](images/preview_area_selection.png)

### Preview Area: Video Mode

In **Video Mode** the **Preview Area** shows video as it goes through the plugin:

![Preview Area: Video](images/preview_area_video.png)

Given a [match entry](#Match-Entry) has been selected in the [Match List](#Match-List) that has a valid [match image](#Match-Image), the **Preview Area** will also show a live visualization of matching for the selected match entry. When pixels, that are to be compared, have "matched" (as defined by the **allowed pixel error** [parameter](#Match-Parameters)), they are highlighted <font color="green">**green**</font>. Otherwise, the compared and "unmatched" pixels will be highlighted <font color="red">**red**</font>:

![Preview Area: Video and Visualization](images/preview_area_video_visualize.png)

### Preview Area: Region Mode

The **Region Mode** will show a live matching visualization in the video that is centered on the match region. Color visualization is the same as in [Video Mode](#Preview-Area-Video-Mode), with compared and matching pixels highlighted <span style="color:green">**green**</span>, and compared but unmatched highlighted <span style="color:red">**red**</span>:

![Preview Area: Video and Visualization](images/preview_area_region.png)

The **Region Mode** is only available when a [match entry](#Match-Entry) has been selected in the [Match List](#Match-List) and has an assigned and valid [match image](#Match-Image).

### Preview Area: Match Image Mode

The **Match Image Mode** simply shows the [match image](#Match-Image). If the [mask mode](#Mask-Mode) is **Alpha**, the masked-out areas of the image will be indicated by a checkerboard pattern:

![Preview Area: Match Image](images/preview_area_match_image.png)

The **Match Image Mode** is only available when a [match entry](#Match-Entry) has been selected in the [Match List](#Match-List) and has an assigned and valid [match image](#Match-Image).

---

# Advanced Topics for Later
- Manual image import, edit and refresh

# Attributions
https://commons.wikimedia.org/wiki/File:Top_secret.png

# Table Template
| Item | Description |
| - | - |
| <img alt="1" src="images/one.png" width="16" /> |  |
| <img alt="2" src="images/two.png" width="16" /> |  |
| <img alt="3" src="images/three.png" width="16" /> |  |
| <img alt="4" src="images/four.png" width="16" /> |  |
| <img alt="5" src="images/five.png" width="16" /> |  |
| <img alt="6" src="images/six.png" width="16" /> |  |
| <img alt="7" src="images/seven.png" width="16" /> |  |
| <img alt="8" src="images/eight.png" width="16" /> |  |
| <img alt="9" src="images/nine.png" width="16" /> |  |
| <img alt="10" src="images/ten.png" width="16" /> |  |
