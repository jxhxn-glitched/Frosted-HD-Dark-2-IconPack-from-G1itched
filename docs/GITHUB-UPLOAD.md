# GitHub upload guide

The folder is already a Git repository with a `main` commit and a `v2.0.4` tag.
`debug.keystore` is deliberately ignored and must never be uploaded.

## 1. Create the repository

On GitHub, create a new **public** repository named:

```
Frosted-HD-Dark-2-IconPack
```

Do **not** initialize it with a README, license, or `.gitignore`; those files are
already in this folder. If you choose a different repository name, update the
remote URL below.

## 2. Push the prepared repository

From the folder containing this guide:

```sh
git remote add origin https://github.com/jxhxn-glitched/Frosted-HD-Dark-2-IconPack.git
git push -u origin main
git push origin v2.0.4
```

Use a GitHub personal access token as the password when prompted, or sign in
with `gh auth login`. Do not paste the token into the remote URL and do not
commit it.

Check what will be uploaded before pushing:

```sh
git status
git ls-files | grep -Ei 'keystore|\.jks$'   # should print nothing
```

## 3. Publish the release

### Web UI

1. Open **Releases → Draft a new release**.
2. Choose tag **v2.0.4**.
3. Title: `Frosted HD Dark 2 IconPack 2.0.4`.
4. Paste `docs/GITHUB-RELEASE-NOTES.md` as the description.
5. Upload `releases/Frosted HD Dark 2 IconPack from G1itched.apk`.
6. Publish the release.

### GitHub CLI

```sh
gh release create v2.0.4 \
  "releases/Frosted HD Dark 2 IconPack from G1itched.apk" \
  --title "Frosted HD Dark 2 IconPack 2.0.4" \
  --notes-file docs/GITHUB-RELEASE-NOTES.md
```

## 4. Verify

- The repository shows the README and preview image.
- The **Actions** tab completes the `Build Frosted HD Dark 2 IconPack` workflow.
- The release page has the APK attached.
- The APK SHA-256 matches:

```
432491ee322e3d567711068938676dad2f313645d5b5bb8d83f6d5baf120227f
```

## If you start from a plain folder instead

```sh
git init -b main
git add .
git commit -m "Frosted HD Dark 2 IconPack 2.0.4"
git tag -a v2.0.4 -m "Frosted HD Dark 2 IconPack 2.0.4"
```

Then follow steps 1–4.
