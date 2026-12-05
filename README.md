# CordGarden preview

CordGarden is a drum sampler plugin in the making. This page holds a test build for the Mac and a kit
to try it with.

- **The plugin**: a VST3, version 0.1.0, for Apple silicon and Intel Macs with macOS 11 or later.
- **The synthetic kit**: eight pieces in ten microphones. Its sounds are made by a program, not
  recorded: it is there to try the plugin with, not to sound like a real kit.

## Install

<details open>
<summary><b>One-line installation (recommended)</b></summary>

Open Terminal (in Applications > Utilities), paste this line and press Return:

```bash
curl -fsSL https://raw.githubusercontent.com/krupartea/cordgarden-preview/main/install.sh | bash
```

It downloads about 345 MB, puts the plugin into `~/Library/Audio/Plug-Ins/VST3` and the kit into
`~/Documents/CordGarden/Kits`. If macOS asks whether Terminal may use your Documents folder, allow it.

Why Terminal: this build is not signed with an Apple developer certificate. macOS blocks such a plugin
when it was downloaded with a browser; fetched this way, it does not. [install.sh](install.sh) is
short, if you want to read what it does first.

</details>

<details>
<summary><b>Manual installation</b></summary>

1. Download both zips from [Releases](../../releases/latest) and unzip them.
2. Move `CordGarden.vst3` into `~/Library/Audio/Plug-Ins/VST3` and the `Synthetic` folder into
   `~/Documents/CordGarden/Kits`, making the folders that aren't there. In Finder,
   Go > Go to Folder... takes these paths.
3. Unblock the plugin, in Terminal:

   ```bash
   xattr -dr com.apple.quarantine ~/Library/Audio/Plug-Ins/VST3/CordGarden.vst3
   ```

</details>

## In Cubase

1. Start Cubase, or restart it if it was open: it finds new plugins as it starts.
2. Project > Add Track > Instrument. In the Instrument menu, CordGarden is under Drum. Add Track
   opens its window with the kit loaded. If macOS asks whether Cubase may use your Documents folder,
   allow it: the kit is there.
3. Click a drum in the picture to hear it, or play: C1 is the kick, D1 the snare, F#1 the hi-hat.
   The Mapping tab lists every note and lets you change them.
4. For the drums' names in the drum editor: in the Inspector, open the drum map menu (it reads
   "No Drum Map") and choose Create Drum Map from Instrument.

The ? button at the top right of the window explains whatever you point at.

If CordGarden is not in the list, open Studio > VST Plug-in Manager and rescan.

## Good to know

- **An open hi-hat needs the pedal.** CordGarden reads the hi-hat pedal from MIDI controller 4.
  Without it, every hi-hat note plays closed.
- **Memory.** The kit takes about 1.5 GB for each CordGarden in a project.
- **VST3 only.** Logic needs an Audio Unit, which is not in this build.
- **What it was checked on.** Cubase 13 on macOS 15, Apple silicon. The Intel half passes its tests
  under Rosetta; it has not met an Intel Mac.

## Remove

Delete `CordGarden.vst3` from `~/Library/Audio/Plug-Ins/VST3`, the `CordGarden` folder from Documents,
and the `CordGarden` folder from `~/Library/Application Support`.
