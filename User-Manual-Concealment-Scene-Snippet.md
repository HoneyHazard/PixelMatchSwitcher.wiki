
2. Select our previously created *concealment scene* from the dropdown:

    ![Select Target Scene](images/capture_walkthrough_select_target_scene.png)

3. The *Match List Table* will be updated to show the selected target scene:

    ![Target Scene Selected](images/capture_walkthrough_target_scene_selected.png)

1. If desired, choose an alternative *transition* for the [target scene](#target-scene). This transition occurs when the entry's [match result](#match-result) goes from *no match* to *match*, and the entry's *target scene* becomes the *current scene* in OBS.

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
