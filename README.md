# World of Tanks source code

This repository contains readable source and data files from the World of Tanks
client. Each client release is stored on a branch named `X.X.X.X/BUILD`, matching
the version and build number published with that client.

After a successful push, the updater automatically sets GitHub's default branch
to the highest numeric `X.X.X.X/BUILD` branch on the origin push destination.
Other branch names are ignored, and uploading an older client does not select it
over a newer remote version. This also runs when there are no new changes to commit.

Install GitHub CLI (`gh`) and run `gh auth login` with an account that has
administrator access to this repository. The automatic update supports a single
`github.com` origin push URL. If the settings update fails, the updater reports
an error explicitly stating that the push succeeded and retains its recovery
workspace for retry. Pass `--no-default-branch-update` to skip the settings update,
for example `python -B update_repository.py --apply --commit --push --no-default-branch-update`.
Dry runs and updates without `--push` do not change GitHub settings.

## Local clean checkout

The updater also applies client file changes to
`%USERPROFILE%\PycharmProjects\WorldOfTanksCodeClean`. It adds new client files,
replaces changed client files that exist in the checkout, and deletes client
files removed upstream. Files outside the upstream delta are left alone. If an
upstream change touches a file you customized locally, the import replaces that
file or deletes it if it was removed upstream.

The clean checkout stays on its current branch and its changes are left for
you to stage, commit, and push. The first sync uses client 2.4.2.0 build 1007
as its baseline. Later runs remember the last applied import in an ignored
state file in this reference repository. Dry runs preview both updates. Pass
`--no-clean-repository` for a reference-only import, or
`--clean-repository PATH` to choose the destination before the first sync.
If the destination starts at a different release, pass `--clean-baseline REV`
with the matching reference Git revision on the first sync.

## Repository contents

- Python source decompiled from `.pyc`/`.pyo`, without the usual bytecode and
  embedded-filename banner comments.
- GameFace and web source: JavaScript, TypeScript, CSS, HTML, JSON, and related
  text configuration.
- ActionScript exported from each SWF or SWC into an adjacent
  `<filename>.swf.source/` or `<filename>.swc.source/` directory.
- XML, definitions, localization, settings, prefabs, models, processed visuals,
  tracks, texture-format descriptions, and other compact structural resources.
- Root client metadata, including `version.xml`.

Large rendered and media assets such as textures, video, audio, and compiled
geometry are not included.

The updater caches XML conversion using the original client file's SHA-256 and
the saved output's SHA-256. After the first applied update records these hashes,
unchanged XML resources reuse their verified repository output and are kept out
of the unpacker's scan. New or changed XML files, and files whose saved output
is missing or modified, are processed again. This includes root metadata and
loose resources that override packaged files; existing XML exclusions still apply.

Packed XML is detected by its binary signature regardless of filename extension,
including `.model`, `.visual_processed`, `.track`, and `.texformat` resources.
Packed or unreadable cached outputs are never reused. After the main unpacking
pass, remaining packed resources are retried in isolated batches of at most 5,000,
with up to 100 files per temporary directory to reduce process and filesystem
overhead. Unique temporary filename prefixes prevent basename collisions.
Temporary `.xml` extensions prevent the unpacker's extension filters from
skipping resources; output filenames and their XML root names are restored.
Missing, binary, or unreadable results stop the update before synchronization.
The known unsupported
`story_mode/vscript/plans/SCC_GrafZeppelin_client.xml` plan remains explicitly
excluded and preserved as client bytes. Recovery workspaces from older updater
versions are regenerated so an earlier completed conversion phase cannot bypass
these checks.
