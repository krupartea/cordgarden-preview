# CordGarden preview

Two programs for the Mac, each installed on its own:

- **CordGarden** plays drums inside your music program, such as Cubase, Ableton Live or Reaper (not
  Logic yet: see Good to know). It comes with a test kit to try it with.
- **CordCollector** is an app that records your own drum kit for CordGarden, through your audio
  interface and its microphones.

This is version 0.2.0, a test build for Macs with Apple silicon or Intel and macOS 11 or later.

## How to install

Both are installed the same way: you paste one line into Terminal, the Mac's window for typing
commands. It takes a minute.

1. **Open Terminal.** Press the Command key (⌘) and the Space bar together, type `Terminal`, and press
   Return. A window with a line of text and a blinking cursor opens.
2. **Copy the line** for what you want to install, below. Hold the pointer over the grey box and click
   the copy button at its right.
3. **Paste it into Terminal and run it.** Click inside the Terminal window, press ⌘ and V together,
   then press Return.
4. **Wait for "Installed".** It shows what was installed and where. You can close Terminal then.

If a box asks whether Terminal may use your Documents folder, click **Allow**.

To update to a newer version later, run the same line again.

### CordGarden, the plugin

```bash
curl -fsSL https://raw.githubusercontent.com/krupartea/cordgarden-preview/main/install.sh | bash
```

It downloads about 320 MB: the plugin, and the test kit into `Documents/CordGarden/Kits`.

CordGarden is a **VST3 plugin**, not an app: you won't find it among your apps, and it doesn't open by
itself. Your music program finds it and opens it inside one of its tracks. It is installed in the one
folder where every music program on a Mac looks for VST3 plugins:

```
~/Library/Audio/Plug-Ins/VST3
```

(`~` is your home folder. Finder hides its Library folder: to see it, click Go > Go to Folder... in
Finder's menu bar, paste the line above and press Return.)

If your music program was open while you installed, quit it and open it again: it looks for new
plugins as it starts. In Cubase, see [CordGarden in Cubase](#cordgarden-in-cubase) below.

### CordCollector, the app

```bash
curl -fsSL https://raw.githubusercontent.com/krupartea/cordgarden-preview/main/install-collector.sh | bash
```

It downloads about 12 MB and puts CordCollector into your Applications folder.

Then **find it like any other app**: press ⌘ and Space together, type `CordCollector` and press Return.
It is also in Launchpad and in the Applications folder in Finder; to keep it in the Dock, right-click
its icon there while it is open and choose Options > Keep in Dock.

The first time it opens, macOS asks two things. Click **Allow** (or OK) for both:

- **The microphone**: that is how macOS calls every audio input, your interface's included. Without
  it, CordCollector hears nothing.
- **Your Documents folder**: the kits it records go into `Documents/CordGarden/Kits`, where CordGarden
  finds them.

After an update, macOS asks about the microphone once more.

<details>
<summary><b>Why Terminal?</b></summary>

These test builds aren't signed with a paid Apple developer certificate. macOS blocks such a program
when it was downloaded with a web browser; downloaded by Terminal, it isn't blocked. The two scripts,
[install.sh](install.sh) and [install-collector.sh](install-collector.sh), are short, if you want to
read what they do first.

</details>

<details>
<summary><b>Installing without the one line</b></summary>

1. Download the zips from [Releases](../../releases/latest) and open them (a double-click unzips).
2. Move what came out where it belongs, making the folders that aren't there (Finder's Go > Go to
   Folder... takes these paths):
   - `CordGarden.vst3` into `~/Library/Audio/Plug-Ins/VST3`
   - the `Synthetic` folder into `~/Documents/CordGarden/Kits`
   - `CordCollector.app` into `Applications`
3. Unblock them: paste this into Terminal and press Return.

   ```bash
   xattr -dr com.apple.quarantine ~/Library/Audio/Plug-Ins/VST3/CordGarden.vst3 /Applications/CordCollector.app
   ```

</details>

## CordGarden in Cubase

1. Start Cubase, or restart it if it was open: it finds new plugins as it starts.
2. Project > Add Track > Instrument. In the Instrument menu, CordGarden is under Drum. Add Track
   opens its window with the kit loaded. If macOS asks whether Cubase may use your Documents folder,
   allow it: the kits are there.
3. Click a drum in the picture to hear it, or play: C1 is the kick, D1 the snare, F#1 the hi-hat.
   The Mapping tab lists every note and lets you change them.
4. For the drums' names in the drum editor: in the Inspector, open the drum map menu (it reads
   "No Drum Map") and choose Create Drum Map from Instrument.

The ? button at the top right of the window explains whatever you point at.

If CordGarden is not in the list, open Studio > VST Plug-in Manager and rescan.

## CordCollector

1. Connect your audio interface, with the microphones on the drums, before you open CordCollector.
   It takes the interface with the most inputs by itself; the **Audio** button at the top picks
   another.
2. Type a name for the new kit and click **Create**. Then go through the steps along the top:
   **Mics** (tick the inputs with a mic, name them, set their gains), **Noise floor** (a short
   silence), **Kit** (add the drums and record them, one at a time).
3. There is nothing to export: the kit is saved as you go, and CordGarden lists it among its kits.

The **?** button at the top right explains whatever you point at, like CordGarden's.

## Good to know

- **An open hi-hat needs the pedal.** CordGarden reads the hi-hat pedal from MIDI controller 4.
  Without it, every hi-hat note plays closed.
- **Memory.** The test kit takes about 1.5 GB for each CordGarden in a project.
- **VST3 only.** Logic needs an Audio Unit, which is not in this build.
- **What it was tried on.** macOS 15 with Apple silicon: CordGarden in Cubase 13, CordCollector with
  an Audient iD14. The Intel half passes its tests under Rosetta; it has not met an Intel Mac.

## Remove

- **CordGarden**: delete `CordGarden.vst3` from `~/Library/Audio/Plug-Ins/VST3`, and the `CordGarden`
  folder from `~/Library/Application Support`.
- **CordCollector**: drag it from Applications to the Bin, and delete the `CordCollector` folder from
  `~/Library/Application Support`.
- **The kits**, recorded and test: the `CordGarden` folder in Documents.
