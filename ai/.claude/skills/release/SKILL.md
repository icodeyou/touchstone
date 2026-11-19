---
name: release
description: Use when the user types /release or "release" on its own, or asks to release, build or publish a new version of the app to the App Store and Google Play, to produce the ipa or the appbundle of a version, or for the store release notes ("what's new", changelog) of a version.
---

# release — build both stores and hand over the release notes

## Overview

One pass in a fixed order, so the user uploads the iOS build while the
Android one compiles. Run it from the app root, where `pubspec.yaml` is.
`X.Y.Z` is the version name and `N` the build number of `version: X.Y.Z+N`.

| # | Step | Waits for the user |
|---|---|---|
| 1 | Ask for the version, write it to `pubspec.yaml` | yes |
| 2 | Build the ipa, compose the release notes meanwhile | no |
| 3 | Ask the user to start the iOS distribution | no |
| 4 | Show the iOS block | no |
| 5 | Build the appbundle | no |
| 6 | Show the iOS block again | no |
| 7 | Show the Android block | no |

Step 1 is the only question. From step 2 on, go to the end without asking
anything: the user is busy in Xcode and reads the chat when a build ends.

## Version

Read the current `version:` line, then ask one question with these four
answers, each label carrying the resulting version:

- **Patch**: `X.Y.(Z+1)+(N+1)`
- **Minor**: `X.(Y+1).0+(N+1)`
- **Build only**: `X.Y.Z+(N+1)`
- **Keep**: `X.Y.Z+N`, `pubspec.yaml` stays as it is

A free answer gives the version name, the build number or both. A missing
build number is `N+1`, a missing version name is the current one.

When the version changes, edit the `version:` line and nothing else, then
commit `pubspec.yaml` alone as `@chore(release): bump version to X.Y.Z+N`.
This commit is made, not suggested: the builds must come from a committed
version. From here on, `X.Y.Z` is the version that ships.

## Builds

```sh
flutter build ipa --dart-define-from-file=api_keys.json --obfuscate --split-debug-info=../dev-obfuscate-infos/ios_X.Y.Z
flutter build appbundle --dart-define-from-file=api_keys.json --obfuscate --split-debug-info=../dev-obfuscate-infos/android_X.Y.Z
```

- `--dart-define-from-file=api_keys.json` is part of the command if
  `api_keys.json` exists at the app root. If it does not, the flag is left
  out.
- The `--split-debug-info` path is written exactly as above, with the real
  version name. It points next to the app folder, not inside it.
- A build takes minutes. Run it in the background and carry on when it
  exits. The only text shown while it runs is one line naming the build
  under way.
- If a build fails, show the last 30 lines of its output and stop there.
  The steps after it are not run.

Compose both notes (section "Release notes") while the ipa builds, so they
are ready the moment it ends. Nothing of them is shown before the ipa
build has succeeded.

## Messages

**After the ipa build**, one message, then start the appbundle build right
away:

1. `build/ios/ipa/` and `build/ios/archive/Runner.xcarchive` are ready, and
   the request to start the iOS distribution now (Xcode Organizer or
   Transporter).
2. The iOS block.

**After the appbundle build**, one message:

1. The path of the bundle, `build/app/outputs/bundle/release/app-release.aab`.
2. The iOS block again, in full. The build output has pushed the first one
   out of sight, so a pointer to it is not enough.
3. The Android block.
4. The "Left out" line.

## Release notes

Two notes from one ranked list of changes:

- the **App Store note** is complete: every change, under Apple's three
  kinds (new features, improvements, bug fixes)
- the **Google Play note** is the top of the same list, within Google
  Play's limit of 500 characters per language.

The locales are the ones the app's slang files cover: `slang.yaml` names
their folder (`input_directory`, searched with its subfolders) and the base
locale, and each `*.i18n.yaml` file name carries its locale code. The notes
are written in English first, and every other locale is the English text
translated line for line.

### Range

The builds come from `HEAD`, so the range ends there. It starts at the
newest tag that is not on `HEAD` itself:

```sh
prev=$(git describe --tags --abbrev=0)
[ "$(git rev-parse "$prev^{commit}")" = "$(git rev-parse HEAD)" ] && prev=$(git describe --tags --abbrev=0 HEAD^)
git log --reverse --no-merges --format='%h %s' "$prev..HEAD"
git rev-list --count --no-merges "$prev..HEAD"
git diff "$prev" HEAD -- <i18n folder>
```

If the repository has no tag, `prev` is the commit that set the version
name of the release before this one
(`git log --format='%h %s' -G'^version:' -- pubspec.yaml` lists the commits
that touched the line, this release's own bump first). The i18n diff gives
the app's own words for each feature, in every locale. When a subject does
not tell what the user sees, read the commit's body and diff.

### Selection

A change is a candidate when a person who used `$prev` meets it in normal
use of `$new`. A change that exists on iOS only is a candidate for the App
Store note alone, one that exists on Android only for the Google Play note
alone. Judge the net result of the range: a change added then reverted is
no change, a value tuned three times is its last value. Several changes to
the same screen element (a gesture and its progress bar, a button and its
two entry points) are one candidate.

Everything else goes in the "Left out" line:

- paywall and upsell screens, analytics and surveys, debug and support aids
- copy that only rewords existing behaviour, one-time screens, logo and
  spacing polish
- a feature taken away. A removal is a candidate only when it takes a step
  away from the user, like an account that is no longer needed, and its
  kind is then Improvement.

Give each candidate one kind:

| Kind | The candidate is | en | fr | es | it |
|---|---|---|---|---|---|
| New feature | something the user could not do or see in `$prev` | `NEW` | `NOUVEAUTÉS` | `NOVEDADES` | `NOVITÀ` |
| Improvement | something of `$prev` that now works better | `IMPROVEMENTS` | `AMÉLIORATIONS` | `MEJORAS` | `MIGLIORAMENTI` |
| Bug fix | a repair of something already broken in `$prev` | `BUG FIXES` | `CORRECTIONS` | `CORRECCIONES` | `CORREZIONI` |

Rank the new features and improvements together by how many users meet the
change and how often: the screen every user opens comes before a tab, a
change for everyone comes before a subscriber-only one. A candidate of one
platform takes its rank in the same list, and the other store's note skips
it.

### Wording

- One sentence per bullet, starting with `• `.
- Features carry the name the app's strings give them. A screen or control
  with no string is described by what the user does with it.
- A gesture's direction is written only after reading it in the code.
- A feature behind the premium check in the code starts with the name the
  app's strings give its premium offer, followed by a colon.
- Each translation addresses the user the way the app's strings of that
  locale do ("tu" or "vous" in French).

### App Store note

In order, as plain text, with a blank line between the parts:

1. One sentence for the first ranked candidate, ending with a period. This
   sentence is that candidate's only line.
2. The `NEW` heading, then one bullet per remaining new feature, in rank
   order.
3. The `IMPROVEMENTS` heading, then one bullet per remaining improvement, in
   rank order.
4. The `BUG FIXES` heading, then one bullet per bug fix, each named by its
   symptom, the one most users met first.

A kind with no bullet has no heading.

### Google Play note

In order, with no heading and no blank line:

1. The same opening sentence as the App Store note.
2. One bullet per following ranked candidate, five at most: its App Store
   bullet, shortened.
3. A last bullet for the bug fixes, on top of the five, when there is at
   least one. It starts with `Fixed:`, translated in each locale, and names
   one or two of them by their symptom.

The opening sentence is one sentence for both stores: when it is shortened
here, the App Store note takes the shortened one.

Bring the English note to 400 characters at most, since the other languages
run a fifth longer. Translate, then count every language:

```sh
python3 -c 'import sys;print(len(sys.stdin.read().strip()))' <<'EOF'
<the note>
EOF
```

While a language is over its limit (400 English, 500 any other), shorten
the wording of all of them. When wording is as short as it gets, remove the
lowest ranked feature bullet from all of them.

### iOS block

One fenced block per locale the app is translated in, and no other: an app
translated in English and Spanish gets an English and a Spanish block
only. English comes first, and each block is titled with the name of the
language in that language:

````markdown
**App Store X.Y.Z** (`<prev>..HEAD`, <count> commits)

**English** (<n>/4000)
```txt
<English App Store note>
```

**Français** (<n>/4000)
```txt
<French App Store note>
```
````

### Android block

One fenced block for all locales, with one count per locale in the title:

````markdown
**Google Play X.Y.Z** (EN <n>/500, FR <n>/500)
```txt
<en-US>
<English Google Play note>
</en-US>
<fr-FR>
<French Google Play note>
</fr-FR>
```
````

The language tags and their closing tags are literal: the console reads
them, so the block is pasted as is.

The block holds one tagged part per locale the app is translated in, and
no other: an app translated in English and Spanish gets `<en-US>` and
`<es-ES>` only. The tag of a locale is `en-US` for `en`, `fr-FR` for `fr`,
`es-ES` for `es`, `it-IT` for `it`, and for any other locale the Google
Play code of that language.

### Left out

`**Left out:**` then one line, grouped by reason, comma separated.

No note is written to a file.
