## Configure your system and obtain a build of OBS with atomic effects
- Follow instructions to obtain the needed OBS fork source and build it: https://github.com/HoneyHazard/obs-studio-atomic-effects/wiki/Building-and-Running-on-Windows
- For reference, my OBS source directory is at: `C:\Users\admin\Documents\obs-studio-atomic-effects`
- For reference, my OBS build directory is at: `C:\Users\admin\Documents\builds\obs-studio-atomic-effects-Desktop_x86_windows_msvc2017_pe_64bit-Debug`

## Additional system environment variable(s) needed
- `Qt5Core_DIR`: mine is `C:\Qt\5.10.1\msvc2017_64\lib\cmake\Qt5Core`

## Obtain source and begin configuring
- `git clone git@github.com:HoneyHazard/PixelMatchSwitcher.git`
- Use CMake or CMake-enabled IDE to generate a build structure

## CMake variables need to be set
- `LIBOBS_LIB`: mine is `C:/Users/admin/Documents/builds/obs-studio-atomic-effects-Desktop_x86_windows_msvc2017_pe_64bit-Debug/libobs/Debug/obs.lib`
- `LIBOBS_INCLUDE_DIR`: mine is at `C:/Users/admin/Documents/obs-studio-atomic-effects/libobs`
- `LIBOBS_FRONTEND_API_LIB`: mine is `C:/Users/admin/Documents/builds/obs-studio-atomic-effects-Desktop_x86_windows_msvc2017_pe_64bit-Debug/UI/obs-frontend-api/Debug/obs-frontend-api.lib`
- `LIBOBS_FRONTEND_INCLUDE_DIR`: mine is `C:/Users/admin/Documents/obs-studio-atomic-effects/UI/obs-frontend-api`
- `LIBOBS_UI_DIR`: mine is `C:/Users/admin/Documents/obs-studio-atomic-effects/UI`
- `W32_PTHREADS_LIB`: mine is `C:/Users/admin/Documents/builds/obs-studio-atomic-effects-Desktop_x86_windows_msvc2017_pe_64bit-Debug/deps/w32-pthreads/Debug/w32-pthreads.lib`

## Finish configure, generate, build it!
- Make sure you specify "Visual Studio 16 2019" as the generator for the project

## Configure OBS build directory for debugging Pixel Match Switcher
This is for configuring things so you can debug your latest and actively developed versions of the OBS fork and Pixel Match Switcher. The alternative is to use installation scripts but that way you have to reinstall whenever anything in OBS or the plugin changes
### Make a symbolic link to Pixel Match Switcher dll. I started Command Line Prompt with administrator rights and did:
```
cd C:\Users\admin\Documents\builds\obs-studio-atomic-effects-Desktop_x86_windows_msvc2017_pe_64bit-Debug\rundir\Debug\obs-plugins\64bit
mklink pixel-match-switcher.dll C:\Users\admin\Documents\builds\PixelMatchSwitcher-Desktop_x86_windows_msvc2017_pe_64bit-Debug\Debug\pixel-match-switcher.dll

```
### Make a symbolic link to Pixel Match Switcher data directory (contains our effect files). With Command Line Prompt and admin priviledges, I did:
```
cd C:\Users\admin\Documents\builds\obs-studio-atomic-effects-Desktop_x86_windows_msvc2017_pe_64bit-Debug\rundir\Debug\data\obs-plugins
mklink /D pixel-match-switcher C:\Users\admin\Documents\PixelMatchSwitcher\data
```
## Now you can run and debug the OBS fork and the plugin as you are working on them!