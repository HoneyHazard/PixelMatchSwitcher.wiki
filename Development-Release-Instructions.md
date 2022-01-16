0. Merge a feature branch into master, tag the PixelMatchSwitcher for release, delete the feature branch

    ```
    cd PixelMatchSwitcher
    git checkout master
    git merge feature_branch

    git tag 0.xx.x-alpha
    git push
    git push --tags

    git branch -D feature_branch
    git push origin :feature_branch
    ```

1. Pull a **stable version** of OBS into obs-studio-atomic-effects fork:

    ```
    cd obs-studio-atomic-effects
    git checkout master
    git pull obs master --tags
    git push

    git checkout results_latest
    git merge master
    git push --tags

    git checkout results_stable
    git merge 2x.x.x
    git push --tags

    ```

2. Merge the latest into obs-studio-pixel-match-switcher fork for building:

    ```
    cd obs-studio-pixel-match-switcher
    git checkout master
    git pull
    git pull atomic results_stable
    ```

3. Update the windows installer version to 2x.x

    ```
    cd obs-studio-pixel-match-switcher
    nano UI/installer/mp-installer.nsi
    ```

    Change `APPVERSION` and `SHORTVERSION` to 2x.x

    Change `PMVERSION` to new Pixel Match Switcher release version.

    `git add UI/installer/mp-installer.nsi`

4. Make the latest of PixelMatchSwitcher included in the tree:

    ```
    cd obs-studio-pixel-match-switcher
    git add UI/frontend-plugins/PixelMatchSwitcher
    ```

5. Update submodules (can't hurt)

    ```
    cd obs-studio-pixel-match-switcher
    git submodule update --recursive
    ```

6. Commit and tag obs-studio-pixel-match-switcher fork and push:

    ```
    cd obs-studio-pixel-match-switcher
    git commit -m "release 0.xx.x-alpha"
    git tag 0.xx.x-alpha
    git push --tags
    git push
    ```

7. Monitor build actions of the obs-studio-pixel-match-switcher:

    https://github.com/PixelMatchSwitcher/obs-studio-pixel-match-switcher/actions?query=workflow%3A%22CI+Multiplatform+Build%22

    Click on the latest build. Wait for successful builds and download artifacts.

7. Download, rename Win64 zip:

   `obs-studio-with-pixel-match-switcher-0.xx.x-win64.zip`

8. Windows build of *obs-studio-pixel-match-switcher*:

   i. Set `TWITCH_CLIENT`, `TWITCH_HASH`, `RESTREAM_CLIENTID`, `RESTREAM_HASH`, `VIRTUALCAM_GUID`, `CEF_ROOT_DIR`, `CEFWRAPPER_LIBRARY_DEBUG`

   i. Build **Release**!

   i. Ensure the latest CEF Minimal Binary Distribution for Windows is C:\cef_binary

   i. Update obs-move-transitions and SceneSwitcher are updated in the build tree

   i. Ensure Integrate StreamFX, Move, Websockets, Spectralizer, Shaderfilter and 32-bit build of obs-virtualcam-module are in `C:\Users\admin\Documents\Releases\extra`

   i. Ensure Live is unpacked to `C:\Users\admin\Documents\Releases\live` (http://p.strms.net/obsplugins/)

   i. Run `prepare_installers.bat` under `UI/installer`

   i. Obtain and rename `obs-studio-with-pixel-match-switcher-0.xx.x-bundle-x64.exe` and `obs-studio-with-pixel-match-switcher-0.xx.x-bundle-live-x64.exe` in `C:\Users\admin\Documents\Releases`

9. Download, unpack, rename OSX build:

   `obs-studio-with-pixel-match-switcher-0.xx.x-untested-OSX.dmg`

10. Download, unpack, rename Ubuntu 18 build:

   `obs-studio-with-pixel-match-switcher-ubuntu18-0.xx.x-amd64.deb`

11. Download, unpack, rename flatpak:

   `obs-studio-with-pixel-match-switcher-0.xx.0.flatpak`

12. Build on Debian 10 (optional):

    ```
    cd obs-studio-pixel-match-switcher
    git pull
    git submodule update --recursive
    cd ..
    mkdir build-obs-studio-pixel-match-switcher
    cd build-obs-studio-pixel-match-switcher
    cmake -DUNIX_STRUCTURE=1 -DCMAKE_INSTALL_PREFIX=/usr -DCMAKE_BUILD_TYPE=Release ../obs-studio-pixel-match-switcher
    sudo checkinstall --install=no --backup=no --fstrans=no --deldoc=yes --pkgname=obs-studio --pkgversion="0.xx.x-pixelmatchswitcher" --pkggroup="Applications/Multimedia"
    sudo chown 1000:1000 obs-studio_0.xx.x-pixelmatchswitcher-1_amd64.deb
    ```

    Rename to `obs-studio-with-pixel-match-switcher-debian10-0.xx.x-amd64.deb`

13. Draft a release with attached binaries:

    Go to https://github.com/HoneyHazard/PixelMatchSwitcher/releases

    Press "Draft a new release" (or "Edit" to attach new files)

    - tag: 0.xx.x-alpha
    - name: 0.xx.x-alpha
    - description: include OBS version tag or a 7-digit hash of the latest OBS commit used in compilation
    - attach binaries:
      - `obs-studio-with-pixel-match-switcher-0.xx.x-win64.zip`
      - `obs-studio-with-pixel-match-switcher-0.xx.x-bundle-x64.exe`
      - `obs-studio-with-pixel-match-switcher-0.xx.x-bundle-live-x64.exe`
      - `obs-studio-with-pixel-match-switcher-0.xx.x-untested-OSX.dmg`
      - `obs-studio-with-pixel-match-switcher-ubuntu18-0.xx.x-amd64.deb`
      - `obs-studio-with-pixel-match-switcher-debian10-0.xx.x-amd64.deb`
      - `obs-studio-with-pixel-match-switcher-0.xx.x.flatpak`
