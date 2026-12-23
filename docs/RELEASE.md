# Making a release

1. Set the new version as `RADIO_VERSION` in `src/player/radio_version.h` and in the version marker at the top of `web/index.html`, in the pull request that needs it.
2. Merge to `main`. The workflow [Build](../.github/workflows/build.yml) runs the tests, builds the plugin and writes the draft of the release: notes, `FreeRadioFM-<version>.zip` and `SHA256SUMS.txt`.
3. Download the ZIP from the draft on the Releases page and test exactly that file in the game.
4. Edit the notes if needed, then publish. The next push to `main` rewrites the draft, so edit them last.

Every pull request is checked by the same workflow: the workflows, shell scripts and Python (actionlint, shellcheck, ruff), one version number everywhere, the host tests, a build without a warning, and the tests of reloading and of the menu on Windows. Dependabot brings newer versions of the actions once a month.

The notes list the merged pull requests by their labels. The label comes from the branch: `feature/`, `fix/`, `docs/`, `test/`, `chore/`. `skip-changelog` leaves a pull request out.

## Changes from the PS5 version

This repository shares its history with [PS5-Free-Radio-FM](https://github.com/corgan2222/PS5-Free-Radio-FM), so git can bring changes over:

```sh
git remote add ps5 https://github.com/corgan2222/PS5-Free-Radio-FM.git
git fetch ps5
git switch -c feature/from-ps5
git cherry-pick <commit>
```

Cherry-pick single changes rather than merge: the manuals, pictures and release files of the PS5 are not here.
