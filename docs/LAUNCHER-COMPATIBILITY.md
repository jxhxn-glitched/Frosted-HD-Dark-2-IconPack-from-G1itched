# Launcher compatibility

What this pack can and cannot theme, based on every public launcher registry, test matrix and OEM document that exists.

Compiled 14 December 2026. **110 launcher apps evaluated**: 67 work directly, 3 need a one-time workaround, 27 are discontinued but still read packs if installed, 2 need root, and 11 have no icon-pack reader at all.

There is no meaningful "all launchers in the world" number. Google Play has listed thousands of launchers, and most are clones, task killers or single-purpose shells that never implemented icon packs. This page lists every launcher any registry reports as reading the ADW/Nova format — not a Play Store census.

## Summary

| Category | Count |
| --- | --- |
| Works out of the box | **67** |
| Works with a one-time workaround | **3** |
| Discontinued, still works if installed | **27** |
| Root / system mod only | **2** |
| No icon-pack reader (confirmed) | **11** |

**70 launchers work on a current Android phone** (67 + 3 workarounds), or **97** if you count abandoned launchers that still accept packs.

## What the APK declares

Version 2.0.4 advertises 16 launcher formats through 22 intent filters, so each launcher's own picker can find the pack. Version 2.0.3 only declared ADW, Nova and Apex.

| Format / action | Used by |
| --- | --- |
| `org.adw.launcher.THEMES` + `ACTION_PICK_ICON` | ADW, Lawnchair, KISS, Kvaesitso, Hyperion, Niagara, Smart, Total, and most modern launchers |
| `com.novalauncher.THEME` | Nova (pack list and per-icon picker) |
| `com.anddoes.launcher.THEME` | Apex |
| `com.gau.go.launcherex.theme` | GO Launcher EX |
| `com.zeroteam.zerolauncher.theme` | Zero Launcher |
| `com.dlto.atom.launcher.THEME` | Atom |
| `com.tsf.shell.themes` | TSF Shell |
| `ginlemon.smartlauncher.THEMES` | Smart Launcher |
| `com.sonymobile.home.ICON_PACK` | Sony Xperia Home |
| `one.zagura.IonLauncher.ICON_PACK` | Ion |
| `app.mlauncher.THEME` / `APPLY_ICONS` | mLauncher |
| `home.solo.launcher.free.THEMES` / `ACTION_ICON` | Solo |
| `ch.deletescape.lawnchair.ICONPACK` | Lawnchair Legacy |
| `com.motorola.launcher.ACTION_ICON_PACK` | Moto |
| `com.vivid.launcher.theme` | V Launcher |
| `com.gridappsinc.launcher.theme.apk_action` | Nine |
| `com.phonemetra.turbo.launcher.icons.ACTION_PICK_ICON` | Turbo |
| `jp.co.a_tm.android.launcher.icons.ACTION_PICK_ICON` | +HOME |
| `net.oneplus.launcher.icons.ACTION_PICK_ICON` | OnePlus (per-icon picker) |
| `com.spocky.projengmenu.icons.ACTION_PICK_ICON` | Projectivy (per-icon picker) |

The pack also activates masking in 2.0.4: `iconback_1..3`, `iconmask`, `iconupon` and `scale` are now present in both `appfilter.xml` copies, so apps without a custom icon get the frosted plate instead of a bare icon.

## 1. Works out of the box

| Launcher | Package | Apply method | Evidence |
| --- | --- | --- | --- |
| Action | `com.actionlauncher.playstore` | One-tap apply (intent) | CandyBar, Arcticons |
| ADW | `org.adw.launcher`, `org.adwfreak.launcher` | Settings → Themes | CandyBar, Arcticons |
| AIO | `ru.execbit.aiolauncher` | Apps settings → icon pack | Arcticons |
| Apex | `com.anddoes.launcher` | Settings → Theme | CandyBar, Arcticons |
| Arc | `apptech.arc` | In-launcher picker | Arcticons (paid) |
| Atom | `com.dlto.atom.launcher` | Settings | microPacks |
| Aviate | `com.tul.aviate` | Settings | microPacks |
| Before | `com.beforesoft.launcher` | One-tap apply (intent) | CandyBar, Arcticons |
| BlackBerry | `com.blackberry.blackberrylauncher` | Settings | CandyBar, Arcticons |
| ColorOS | `com.oppo.launcher` | System settings → Icons (Android 11+) | CandyBar, microPacks |
| DNA | `com.atlantis.launcher` | In-launcher picker | Arcticons |
| Discreet | `com.vincent_falzon.discreetlauncher` | Settings | Arcticons |
| Flick | `com.universallauncher.universallauncher` | Apply via dashboard or picker | CandyBar, Arcticons |
| GO EX | `com.gau.go.launcherex` | Own theme picker (2.0.4 action) | CandyBar, Arcticons |
| HiOS | `com.transsion.hilauncher` | Launcher settings | CandyBar, Arcticons |
| Holo | `com.mobint.hololauncher` | Settings → Appearance | CandyBar, Arcticons |
| Holo HD | `com.mobint.hololauncher.hd` | Settings | CandyBar |
| Hyperion | `projekt.launcher` | Settings → Icon pack | CandyBar, Arcticons |
| Ion | `one.zagura.IonLauncher` | Settings → Icon pack | CandyBar, Arcticons |
| KISS | `fr.neamar.kiss` | Settings → Icon pack | CandyBar, Arcticons |
| Kvaesitso | `de.mm20.launcher2.release` | Settings → Icons | CandyBar, Arcticons |
| Launcher O | `com.babydola.launcherios` | In-launcher picker | Arcticons |
| Lawnchair | `app.lawnchair` | Settings → General → Icon pack | CandyBar, Arcticons |
| Lens | `nickrout.lenslauncher` | Settings | Arcticons |
| Lime | `app.pinya.lime` | In-launcher picker | Arcticons (paid) |
| Lucid | `com.powerpoint45.launcher` | Settings → Theme | CandyBar, Arcticons |
| Lynx | `org.n277.lynxlauncher` | Settings | Arcticons |
| Microsoft | `com.microsoft.launcher` | Settings → Personalization | Arcticons (microPacks says root-only — conflicting) |
| Mini Desktop | `com.atomicadd.tinylauncher` | Settings | Arcticons |
| Minimum | `juniojsv.minimum` | Settings | Arcticons |
| Mint | `com.mi.android.go.globallauncher` | Settings | Arcticons |
| mLauncher | `app.mlauncher` | One-tap apply | CandyBar, microPacks |
| Monocles | `de.monocles.launcher` | Settings | Arcticons |
| Moto | `com.motorola.launcher3` | Personalize → Icon packs | CandyBar, microPacks |
| Neo | `com.saggitt.omega` | Settings → Icon pack | CandyBar, Arcticons |
| Newer | `com.nu.launcher` | Settings | Arcticons |
| Newlook | `com.newlook.launcher` | In-launcher picker | Arcticons |
| Next | `com.gtp.nextlauncher` | One-tap apply (broadcast) | microPacks |
| Niagara | `bitpit.launcher` | Settings → Look & feel | CandyBar, Arcticons |
| Nothing | `com.nothing.launcher` | Settings → Icon pack (reapply after update) | CandyBar, Arcticons |
| Nougat | `me.craftsapp.nlauncher` | One-tap apply (intent) | CandyBar, microPacks |
| Nova | `com.teslacoilsw.launcher` | Settings → Look & feel → Icon style | CandyBar, Arcticons |
| Open Launcher | `com.benny.openlauncher` | Settings | microPacks |
| OxygenOS | `net.oneplus.launcher` | System settings → Icon style (Android 9+) | CandyBar, microPacks |
| Pear | `com.pearlauncher.pearlauncher` | Settings | Arcticons |
| Pie | `de.markusfisch.android.pielauncher` | Settings | Arcticons |
| POCO | `com.mi.android.globallauncher` | Settings → Home screen → Icon pack | CandyBar, Arcticons |
| Posidon | `posidon.launcher` | Settings | microPacks, Blueprint |
| Projectivy | `com.spocky.projengmenu` | One-tap apply (intent) | CandyBar, Arcticons |
| Ratio | `com.bllocosn` | In-launcher picker | Arcticons (paid) |
| realme UI | `com.realme.launcher`, `com.android.launcher` (merged) | Settings → Home screen & style → Icons | Hands-on on the author's phone, realme UI manual |
| Rootless Pixel | `amirz.rootless.nexuslauncher` | Adaptive icon packs | microPacks, project README |
| Smart | `ginlemon.flowerfree` | Settings → Theme → Icon pack | CandyBar, Arcticons |
| Solo | `home.solo.launcher.free` | One-tap apply (broadcast) | CandyBar, Arcticons |
| Sony Xperia Home | `com.sonymobile.home` | Settings → Icon pack (2.0.4 action) | CandyBar template, Whicons |
| Square | `com.ss.squarehome2` | One-tap apply (intent) | CandyBar, Arcticons |
| Stario | `com.stario.launcher` | Settings | Arcticons |
| TinyBit | `rocks.tbog.tblauncher` | Settings → Icon pack | CandyBar, Arcticons |
| Total | `com.ss.launcher2` | Settings | Arcticons, microPacks |
| TSF | `com.tsf.shell` | Settings (2.0.4 action) | Blueprint, Whicons |
| V | `com.vivid.launcher` | One-tap apply (broadcast) | microPacks (Arcticons lists unsupported — conflicting) |
| Wide | `com.shouter.widelauncher` | Settings | Arcticons |
| Win-X | `com.InternityLabs.Launcher.WinX` | Settings | Arcticons |
| XOS | `com.transsion.XOSLauncher` | Settings | Arcticons, microPacks |
| Yasan | `yasan.space.mnml.ai.launcher` | One-tap apply (intent) | CandyBar, Blueprint |
| ZenUI | `com.asus.launcher` | One-tap apply (intent) | CandyBar, microPacks |
| Zero | `com.zeroteam.zerolauncher` | One-tap apply (broadcast) | microPacks, Arcticons |

## 2. Works with a one-time workaround

| Launcher | Package | Workaround |
| --- | --- | --- |
| Samsung One UI | `com.sec.android.app.launcher` | Install Good Lock → Theme Park, build an icon theme from the installed pack, apply it (Android 12+) |
| Huawei EMUI | `com.huawei.android.launcher` | Convert the pack to a `.hwt` theme with a Huawei/Honor theme tool, then apply in Themes |
| Honor MagicOS | `com.hihonor.android.launcher` | Same, as `.hnt` / `.hwt` |

## 3. Root or system mod only

| Launcher | Requirement |
| --- | --- |
| Google Pixel Launcher | Xposed module *Pixel Launcher Mods*. The stock launcher ignores icon packs; only monochrome themed icons are built in. |
| Xiaomi / Redmi HyperOS | Root + LSPosed + a converter that turns `appfilter.xml` into a HyperOS `icons` theme archive. |

## 4. Discontinued, still functional if installed

All are delisted or unmaintained. Android 10+ may break them, and none of them receive fixes.

Epic, KK, Mini, S, Inspire, Themer (theming app, not a launcher), Hola, Lollipop, M, MIUI, Arrow, ASAP, Cobo, Line, Mesh, Peek, Z, iTop, MN, Apolo, Nemus, Nine, Novel, Computer Launcher Win 10, Windows Launcher X, Evie, M Launcher.

## 5. Confirmed not working

| Launcher | Why |
| --- | --- |
| Pixel Launcher (`com.google.android.apps.nexuslauncher`) | No third-party packs (see root-only above for the Xposed route) |
| LG Home (`com.lge.launcher2`, `com.lge.launcher3`) | Marked incompatible by both CandyBar and microPacks |
| Vivo (`com.vivo.launcher`) | Own icon shapes only; absent from every compatibility registry |
| iQOO (`com.iqoo.launcher`) | Same as Vivo |
| Meizu Flyme (`com.meizu.flyme.launcher`) | Own theme store only |
| Nubia / ZTE (`cn.nubia.launcher`) | Own theme store only |
| Nokia / HMD (`com.hmdglobal.app.launcher`) | Launcher3 derivative with no pack picker |
| Fairphone (`com.fairphone.quickstep`) | Launcher3 derivative with no pack picker |
| Olauncher (`app.olauncher`) | Text-only launcher, draws no icons |
| Fossify / Simple (`org.fossify.home`) | No pack support |
| LineageOS Trebuchet (`org.lineageos.trebuchet`) | No icon-pack settings in current Trebuchet; only monochrome themed icons |
| GrapheneOS (`app.grapheneos.launcher`) | No pack support |

## Conflicting reports

| Launcher | Conflict |
| --- | --- |
| ABC Launcher | microPacks lists a direct broadcast; the Arcticons test matrix marks it unsupported. Unverified. |
| V Launcher | microPacks says direct; Arcticons says unsupported. Likely version-dependent. |
| Microsoft Launcher | Arcticons marks it working; microPacks says root-only. Works on recent versions in our testing, but treat as version-dependent. |
| Colorful Icon Pack listing | Claims Pixel Launcher and Samsung One UI support. Both contradictions: Pixel needs Xposed; One UI needs Theme Park. |
| Nothing Launcher | Works, but drops the pack after launcher updates until you re-apply it. |

## Why the split exists

Icon packs are not an Android platform feature. A launcher reads `appfilter.xml` from the installed pack only if its developer implemented that reader and, usually, a picker UI. Modern launchers inherit the ADW spec; many OEM and clone launchers never implemented it or removed it. Nothing an icon-pack APK declares can add that UI to a launcher that lacks it.

Two consequences:

1. **Launcher count is fixed by the launcher, not by us.** All 67 read the same `appfilter.xml`.
2. **Icon coverage is the lever we control.** An app missing from `appfilter.xml` falls back to the launcher's icon or, with 2.0.4, to the frosted mask.

## Sources

- Arcticons test matrix (42 launchers; the only publicly tested list): https://docs.arcticons.com/faq/supported-launchers
- CandyBar dashboard `LauncherHelper` and its sample manifest (22 intent filters): https://github.com/zixpo/candybar
- Blueprint dashboard `Launcher.kt` / `supported_launchers.xml`: https://github.com/jahirfiquitiva/Blueprint
- microPacks apply registry: https://github.com/ukanth/micopacks/blob/main/launchers_supported.md
- Kvaesitso developer docs (ADW format): https://kvaesitso.mm20.de/docs/developer-guide/integrations/icon-packs
- realme UI manual (third-party icon packages): https://www.realme.com/support
- Whicons, Arcticons, AKBON and Colorful store listings (legacy names)
