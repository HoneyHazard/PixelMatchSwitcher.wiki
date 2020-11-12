1. Pull the latest from OBS into obs-studio-atomic-effects fork:

    ```
    cd obs-studio-atomic-effects
    git checkout master
    git pull obs master
    git checkout atomic-effects
    git merge master
    git push
    ```

2. Merge the latest into obs-studio-pixel-match-switcher fork for building:

    ```
    cd obs-studio-pixel-match-switcher
    git pull atomic atomic-effects
    git submodule update --recursive
    ```

3. Make sure the latest of PixelMatchSwitcher is included in the tree:

    ```
    cd obs-studio-pixel-match-switcher
    git commit UI/frontend-plugins/PixelMatchSwitcher
    ```

4. Update the windows installer version to 0.xx

    ```
    cd obs-studio-pixel-match-switcher
    nano UI/installer/mp-installer.nsi
    ```

    Change `APPVERSION` and `SHORTVERSION` to 0.xx

5. Tag obs-studio-pixel-match-switcher fork and push:

    ```
    cd obs-studio-pixel-match-switcher
    git tag 0.xx.0-alpha
    ```