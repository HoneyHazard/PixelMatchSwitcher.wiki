> :construction: This feature is very fresh and is likely to undergo changes

# Intro

- Preset Downloads allow convenient retrieval of presets from online servers. This will allow preset developers to conveniently share their work with users
- Use instructions should be straightforward and presented below.
- The process of creating hosted presets is somewhat manual at the moment, and will be subject to further discussion and development.

# Walkthrough

# Implementation Details
> :construction: Implementation details are subject to review and change

- [libcurl](https://en.wikipedia.org/wiki/CURL#libcurl) serves as a backend for all downloads, which allows retrieval from HTTP, HTTPS, FTP and more
    - It is already an OBS dependency and used by multiple modules
- An XML file is hosted somewhere. It can contain one more multiple presets
    - Within the XML file, the image filenames, currently, *have to be* in absolute URL format.
    - See example preset and images hosted in this repository:
https://github.com/HoneyHazard/PixelMatchPresets/
- User initiates retrieval by entering full URL of the XML file location:
    - ex: `https://raw.githubusercontent.com/HoneyHazard/PixelMatchPresets/main/meta.xml`
- An XML file is downloaded and parsed into preset data structures. User is presented with a choice to import one, several, or all of the available presets.
- For every selected preset, it's images are queued for download. Several threads work on downloading images.
- Downloaded preset images are stored in the plugin's data folder.
    - On Windows this will be: `%APPDATA%\obs-studio\plugin_config\PixelMatchSwitcher\presets`
- There will be a subfolder for every preset that combines its name with a hexagonal hash suffix that is based on the URL of origin
    - For example: `Game_33b75e27` where `Game` is the name of the preset and the rest is URL hash.
- User is able to cancel the retrieval process during the XML download or images download, and to retry in the event of failures.
- The preset data structures are adjusted to use the downloaded and locally stored images, instead of URLs. The adjusted presets data structures are now saved into local configuration and available for use.
- Just like when importing presets from XML, the user will have options to replace/rename/skip an incoming preset when a preset already exists with the same name.
- Match images that were downloaded are flagged as such (in the preset data structures). In the event these images are "orphaned" (not used by any other preset or active match configuration) the user will be prompted to delete them from the plugin's data directory.
  - Examples of cases where downloaded images can become orphaned:
    - Match entry is removed
    - Match entry is modified to use another image that was not automatically downloaded
    - Preset is removed
    - Preset is overwritten
