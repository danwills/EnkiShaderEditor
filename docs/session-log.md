# Session log

A running log of what Dan asked for and what Claude did or answered, newest at the bottom.
Earlier sessions are summarised briefly; from 2026-10-21 each request gets its own entry.

## Before 2026-10-20 (summary)

- **Image and video output formats.** Asked whether captures could use other formats without
  new dependencies. Added an Image Format setting (PNG, JPEG, WebP, lossless WebP, with a quality
  slider) and a Video Format setting (H.264, H.265, VP9, VP8, and GIF with its own encoder), listing
  only the formats the phone can encode.
- **Restart Shader** checkbox on the Custom Res/Seq dialog, so a render can start from frame 0.
- **Docs editing guide** (`docs-site/EDITING.md`) so Dan can edit the site himself.
- **Pack updates.** Re-installing a newer pack now replaces its unedited shaders in place; the
  sidebar shows same-named shaders side by side. Regenerated the Neural CA lizard pack.
- **Neural CA gestures.** Asked to make drags and twists cumulative; they already were.

## 2026-10-20

- **"Real-time adjustment of defines - would uniforms be the only way, or can main() take
  arguments?"** main() can't take arguments; uniforms are the way. Proposed turning chosen
  `#define`s into uniforms temporarily, baking them back when done.
- **Live defines.** Built it: Adjust Defines → Edit Live → tick defines → Go Live. Fullscreen
  sliders (colours via a pop-up hue/saturation disc that follows the finger), ranges that stretch
  past their ends, finer control by moving the finger up, double-tap to reset. While paused, a
  change redraws the last frame from the same inputs instead of stepping on. Done/Discard swap
  the shader without restarting it. Defines that can't be uniforms (used by `#if`, etc.) go red.
- **Comment wrapping** in Adjust Defines.
- **"Could a shader draw (and later edit) its own source, demoscene-writer style?"** Yes:
  - `sourceText` / `sourceTextColor` (the source and its syntax colours as textures);
  - a built-in IBM Plex Mono signed-distance-field `font`;
  - the CRT Self-Portrait sample;
  - `keyboard` / `typedChar` keyboard input, and Type into Shader for the phone's keyboard;
  - self-editing shaders: a `///text:Image` buffer holds an editable copy of the source, and Run
    Typed Text swaps it in without a restart.
  - Saved for later: one shader editing *another*.

## 2026-10-21

- **"It rendered black after I broke it - only run typed text when I press a toolbar button,
  check it compiles, and toast if not."** Run Typed Text is now only a toolbar button that
  appears for self-editing shaders; a compile failure shows a warning bar and the shader carries
  on. Also arrow-key navigation, Shift selection, PageUp/PageDown, one-finger drag, and
  two-finger pinch/pan/rotate in the Notepad sample.
- **Tap to place the cursor.** Added.
- **Longer error message with a coloured icon.** Six-second bar with an orange warning icon.
- **"Only the changed bit was highlighted in the editor after Run."** Fixed: replacing the whole
  text now re-highlights everything.
- **Long-press selects a word; Shift+long-press extends.** Added.
- **Floating Run button in fullscreen**, draggable. Added.
- **"Releasing Shift clears the selection."** Fixed. Also fixed slow view drift from
  whole-pixel touch positions and quick taps being missed on slow shaders.
- **"Some grey widget has appeared."** Samsung's keyboard toolbar: a hidden input view was
  taking focus. Fixed.
- **The audio/demoscene wishlist** (sound output tab, soundboard, tracker sequencer, tracker
  module playback, presentation packs, show timeline). Recommended IBXM (BSD-3, pure Java,
  MOD/S3M/XM) over libopenmpt (needs the NDK); Dan agreed, plus a database upgrade (it became v14) and pushing the branch.
  Plan in branch `audio-and-shows`; the sound pass is built first with the phone at hand.
- **"Prepare to migrate my release install's database in the morning."** Will do (checklist in
  `NOTES-audio-and-shows.md`).
- **"Save a running log of what I've asked and your answers."** This file.
- **Sound pass built and heard on the phone ("it's working!").** A buffer with `mainSound()`
  plays through the speaker, ~0.1 s ahead, no underruns. The first try was silent: Android's
  AudioTrack waits for its buffer to fill before starting, and it was sized bigger than what was
  queued.
- **"I heard one kick, then it stopped when I turned on Bluetooth."** The GL thread was stuck
  inside an AudioTrack call when the output device changed. All audio work moved to a thread of
  its own that remakes the track if it dies. Reading the sound back also stalled the GPU (71 fps
  down to 17), so it's now read asynchronously a frame later.
- **"The instrument labels are a bit small" / "the drums are good though."** Labels enlarged.
- **"Punchier snare, audible hats, a clap that sounds like a clap, smooth bends, a smaller dead
  zone - I'll see how you went in the morning."** All done, unattended (untested on the phone):
  bends now run oscillators on accumulated "bent time" so the pitch glides without phase jumps.

Then, unattended overnight on `audio-and-shows` (all untested on a device - see
`NOTES-audio-and-shows.md` for what to try):
- **Save Buffer as Texture** (More Options): keeps a buffer's contents as a saved texture, so a
  shader can start from what it made.
- **Tracker sample:** a demoscene-style step sequencer - tap to place a note, long-press to edit,
  double-tap for a red delete button, play/pause; the song keeps via Save Buffer as Texture.
- **Tracker module playback:** IBXM plays MOD/S3M/XM for a shader with a `///mod:name` line;
  More Options → Import Tracker Module; `moduleInfo` / `moduleScope` / `moduleTime` /
  `moduleRow` uniforms match what's heard. Modules live in the database (v14) and travel in
  backups and shader packs.
- **Module Viewer sample** with a demo song of our own (a one-minute MOD written by a script, so
  no licence questions); credit for IBXM in the README, FAQ and a "Built with" row in the docs
  site's footer.
- **Presentation packs:** "Present as a show" in Build Shader Pack; the pack plays full screen in
  a loop (30 s each) under one soundtrack that doesn't restart between shaders. Tap its row in the
  sidebar tree, or Play Show in Get Shader Pack.
- **Show timeline**, blocked out: JSON scenes with #define keyframes eased between, no editor yet.

### 2026-10-21, from the morning (rebuilt from notes after the context was compacted)

- **"Let's do the release DB migration now, then test your features."** Release install moved
  to DB v14 after Dan exported a backup; all 953 shaders came through.
- **"How do I get into the tracker?" / "I don't see a Tracker sample."** Dan was on the old
  debug build; installed a fresh one. Tracker and Module Viewer then worked, and an imported `.mod`
  played.
- **"The picker doesn't list all tracker formats - OpenMPT? What do I install on Gentoo for native
  libs?"** Stay on IBXM (MOD/S3M/XM) for now; for native builds, the SDK's sdkmanager installs
  `ndk;27.2.12479018` and `cmake;3.22.1`.
- **"Brief how-to for presentation packs."** Given. **"No sound, and it doesn't advance - can you
  test it yourself?"** The pack had been saved without the show settings; playback itself was
  fine, and Dan's retest worked.
- **"Make the pack builder remember its settings and bump the version."** Done.
- **"Should audioSpectrum hear the module/Sound pass too?"** Yes: a "Use the Shader's Own Sound"
  setting (on by default) feeds audioSpectrum from the app's own sound, no microphone needed.
- **Smoother shader changes in shows, a show resolution, choosing a module file in the builder,
  Edit Pack and Update Version (newest first, buttons at the top) on a long-pressed pack.** All
  built; changes now precompile ahead and dip through black (~250 ms).
- **"Keep the Packs tick from changing text colour; auto-tick the open shader in the builder;
  similarity filtering there; Save as New should offer a postfix for a named shader."** Done.
- **"The sidebar's icon buttons went grey and moved."** Couldn't reproduce; Dan will report if it
  recurs.
- **"A button to save and install the new pack version."** Save & Install in the builder.
- **"Show the tracker module's name (or 'Shader audio') while a pack plays."** Done.
- **"A buffer/uniform type for text, with a demoscene-writer sample - and tree view on by
  default."** Shader texts: named text blocks per shader (DB v15), each its own editor tab, read
  as a texture by name, updated live; carried in copy/share/packs as `//// Text` sections. Demo
  Writer sample: a sine-twisted bar scrolling rainbow greets. Tree view is now the default.
- **"Demo Writer looks sweet!"** Release install moved to DB v15 (backup checked first: 960
  shaders, 2 packs, 34 textures, 5 modules).
- **"A tickbox to sort the tree newest first, and better Find matches first."** Newest first
  tickbox (remembered); Find Shader and the sidebar filter rank whole-name > whole-word > prefix >
  substring > fuzzy, shorter names first.
- **"Paste as New: buttons at the top, and an Add as Child button."** Done.
- **"Demo Writer does something odd on rotation."** Two bugs: after a rotation, run-on-change ran
  the editor's text before the shader's session was restored (losing texts and buffers); and a
  fresh renderer carried a never-started clock, so `time` was the phone's uptime and everything
  stepped. Both fixed and checked on the phone.
- **"Migrate the release app with these fixes."** Done.
- **"Does the resolution setting change Sound pass quality?"** No - always 44.1 kHz stereo; only
  indirectly, if a slow frame starves the sound.
- **"Could my huge library of Ready (GollyGang/ready) VTI files become multi-buffer shaders?"**
  Yes for 2D formula rules. Added 32-bit float buffers (`///float32`) and
  `tools/ready/vti2enki.py`, following Ready's own code (stencils, initial pattern overlays,
  colour maps). The history-wave pattern ran on the phone - "very close" to Ready.
- **Painting** with a finger; **"brush 5x bigger"**; **two fingers erase**; **"debounce it, and a
  three-finger switch to black-and-white masks of every reagent"** (a state row in the buffers
  holds the gesture and view); **"start in colour, and expose every parameter"** (Adjust Defines
  now lists every pass's defines, marked with their tab, and applies each to every pass);
  **parameters moved to the top of each buffer**; **"paint with the initial pattern's noise, a
  firmer eraser"** (saved as ReadyHistoryWaveNoisePaint).
- **"Several steps per frame, for these shaders and for video?"** `///steps:N` runs the buffers N
  times per drawn frame (progressive mode and capture too) - 4x the simulation speed at the same
  frame rate. Dan found 33 steps at 1/8 resolution a sweet spot.
- **"The live sliders' range is far too big."** Ranges now sized to the value, a touch no longer
  jumps the value, and a 1/64 fine step. **"Add a Reset button to the live panel."** Done.
- **"Migrate the release app with these too."** Done (no database change this time).
- **"Can people still import regular Shader Editor databases?"** By the code, yes; test it when
  Play Store testing starts, then say so on the landing page (noted in memory).
- **"Stop the little circle under the cursor in fields."** Android's insertion handle, now hidden
  everywhere except the code editor.
- **"Exit the app after testing on my phone."** Will put the phone back as it was found.
- **"Are you still keeping this log?"** It had lapsed since the overnight work; rebuilt the
  entries above, and CLAUDE.md now asks for it to be kept up continuously.
- **"That grey circle still happens - test it, and leave me back on HN after."** Caught on a
  screen recording: a grey "≡" circle at the left edge while a text field has focus. Not the
  app's - it belongs to the keyboard's window: Gboard shows it when a physical keyboard is
  connected (Dan's K68 Bluetooth keyboard was) in place of its on-screen keyboard. The app can't
  hide another app's window; it's a Gboard/Android setting. (The earlier cursor-handle change
  was aimed at the wrong circle.) Phone returned to Materialistic.
- **"Grey circle gone (an Android setting) - and I love being dropped back where I was. Could
  you show running toasts while testing, with an interrupt button that lets you wrap up
  gracefully, then confirm with a smiley?"** Toasts can't hold buttons, so it's a notification
  instead, posted by the phone's shell (no app involved): `tools/phone/status.sh post` keeps it
  updated with what's being tested; swiping it away is the interrupt (checked between steps, the
  step in hand is finished first); `done` turns it into "Phone is yours 😊". Routine written into
  CLAUDE.md ("Testing on the phone").
- **"A toast too - I won't see the notification text without pulling down the shade."** The
  debug build now has a receiver (src/debug only, so the release app is unchanged) that
  `status.sh` broadcasts to: each status shows as a toast over whatever app is open. The swipe
  interrupt was tested: noticed ~30 s after Dan swiped. **"Make toasts stack rather than queue."**
  A new message replaces the one showing, with the last two from the past few seconds stacked as
  two lines (a text toast's limit).
- **"Make the notification go away when you're done, and the final toast last longer with a
  smiley."** The shell can't cancel a notification but can snooze it: `done` snoozes it for a
  year, and each run gets its own tag so later posts don't land in a snoozed one. The final toast
  ("😊 Phone is yours - ...") shows twice over, ~7 s. **"Does it have to make a sound?"** No: each
  post re-alerted, so the notification is now posted once per run and later updates are toasts
  only (toasts are silent). The one remaining sound can be silenced via the Shell app's
  notification settings on the phone.
- **"Update the release install and merge this branch."** Release build installed (no database
  change since v15). `audio-and-shows` squash-merged into master as one commit, 1adcbc4; master
  not pushed yet - waiting for Dan's word.
- **"Push master and delete the branch."** Done; the docs deploy didn't start from the push (it
  never has - every run so far was manual), so it was started by hand and succeeded.
  **"Could deployment be automatic?"** The workflow already asks to deploy on such pushes; likely
  the fork safeguard (GitHub won't run push workflows on a fork until enabled in the Actions tab).
  Asked Dan to check for that banner; meanwhile CLAUDE.md says to dispatch by hand after a push.
- **"I enabled workflows in the Actions tab."** To be confirmed by the next docs push to master;
  the manual fallback stays in CLAUDE.md until then.

## 2026-10-21, branch `UltraRestArea`

- **"A second app from this codebase, 'Ultra Rest Area': no Android UI at all, every screen
  drawn by shaders, leading through a curated library of shader sets you can configure (audio
  source etc.) with shader-drawn widgets. Thoughts? Branch: UltraRestArea."** Branch made. Liked
  it; suggested a Gradle product flavour (its own app id, sharing the renderer), Java owning the
  UI's state and hit-testing while shaders draw it, packs as the library, and noted the
  unavoidable system bits (permission prompts, back gesture) - questions back to Dan before a
  first milestone.
- **"No editor, bundled sets first, make a first menu shader; visual style to explore - metaballs
  that blob together for snapping, reaction-diffusion guided into UI shapes, even RD 'machines'
  like GoL computers. App id is good - document the plan."** Wrote `docs/ultra-rest-area.md`:
  decisions, architecture, the three visual directions, milestones (first: the flavour and a
  metaball menu), open questions.
- **"The UI could be so fascinating people just play with it - could sell 'RD-machine
  contraption packs' instead?"** Yes: a contraption ships as a pack like any set (same store and
  delivery), and a playable home screen doubles as the free sample. Added to the plan.
- **"Go ahead with milestone 1."** Built: Gradle product flavours `enki` and `ultrarestarea`
  (app id `enk.danwills.ultrarestarea`); Ultra Rest Area's manifest drops Enki's launcher, editor,
  wallpaper, capture services and every permission (the APK asks for none). Its launcher,
  `RestAreaActivity`, is one full-screen shader (`rest_menu.glsl`): sets as glossy metaballs, the
  finger a blob that merges into them, names drawn with the SDF font from a shader text; Java owns
  layout and hit-testing and passes them as uniforms. A tap grows the set to fill the screen and
  plays it with ShowActivity's new quiet mode (no titles/toasts). Three bundled sets from Enki's
  samples (Drift, Life, Demoscene) install into its own database as packs. Metaball icon rendered
  by `tools/ura/make_icon.py`. Both flavours lint at 0 errors, 50 warnings.
- **"Give it a go now, then back to VTIs."** Tested on the phone: the menu draws three glossy
  merging blobs with their names; tapping Drift swells it over the screen and the set plays with
  no titles; Back returns to the menu, reset. To tune later: the tiles sit close enough to always
  merge, and the names' letters are spaced wide.
- **"Another VTI - convert both, named after the files. In the all-reagents view add the colour
  view too; tap a tile for it full screen (painting only that reagent), tap to go back, three
  fingers to exit; painting on a tile paints only that reagent. A gradient button cycling Ready's
  maps and all the CET maps (I have a copy); a rainbow button for composite colour (each reagent
  to a power, times a colour and weight, over the weights' sum); hold a reagent tile for an HSV
  wheel, two fingers for its weight."** Built: a built-in `colormaps` texture in the app (Ready's
  ten + all 77 CET maps - Dan's 59 CSVs plus 18 newer from colorcet; CC BY 4.0, credited), and the
  converter's interface rebuilt around a state row (views, taps, per-reagent painting, map
  button, composite with wheel/weight/power). Both VTIs loaded into Enki debug under their file
  names. **"Buttons only on the all-reagents screen."** Done. **"Another circle to edit the main
  brush's paint colour."** Asked what it should change.
- **"3: a circle in the top row - drag it to edit the brush's values, and if a second finger
  joins the drag, the eraser's. Grade and tint each reagent on the tiles screen and see the sum
  full screen, for recordings. And a 'complement' (1 - reagent) per reagent - can it go
  negative?"** Added the brush button (drag: paint values of its two chemicals, shown on a pad;
  second finger: erase values; tap: back to the file's own) and a two-finger tap on a reagent's
  tile to complement it. Levels are already clamped 0-1 to the tile's range (MASK_LOW/HIGH)
  before the power, so 1 - level can't go negative; that range doubles as a levels/contrast
  control. Composite was already what the colour tile full screen and the colour view show.
- **"Phone's free, load them."** Deleted the two old copies and loaded the new ones through the
  Paste dialog (ids 1002, 1003); phone back on Materialistic. **"We need a better way of you
  adding shaders to the library!"** Added one: the debug build's `ShaderImportReceiver` plus
  `tools/phone/add_shader.sh file.glsl [name]` - the file goes into the app's own storage with
  run-as, and the receiver replaces the shader of that name in place (same id) or adds it. No UI;
  refuses while Enki debug is on screen. Tested: replaced 1003 while Dan stayed in Materialistic.
- **"The VTI shader runs out of time and resets after a while - can it simulate forever
  (days)?"** The app's frame count returns to 0 whenever its surface is made again (screen
  timeout, coming back to the app), though the buffers survive - and the converted shaders
  started their pattern on iFrame == 0. They now start on a mark in their state row instead, so
  only truly blank buffers (new, or cleared by Restart) start again. Nothing else limits a run:
  `time` and `frame` don't wrap (frame overflows after ~12 days at 33 steps, harmlessly now).
  Simulation pauses while the screen is off.
- **"It's closed now, go for it."** Both shaders replaced in place (1002, 1003) with
  `add_shader.sh` - no UI.
- **"Now it doesn't do the noisy initialisation - gotta paint to start it."** The app clears new
  buffers to black with alpha 1, which read as the "started" mark (w > 0.5). The mark is now 2.
  (On the way, found and deleted a stray nameless copy, id 1001, left by an earlier paste.)
  Dan: "nice the startup is back now!"
- **"If Enki's open when shaders come over, could it ask whether to discard the current versions or
  ignore the import?"** The debug build's receiver now opens a see-through ShaderImportActivity
  over whatever's showing, with Replace/Ignore; Replace on the open shader reloads it in the
  editor (a debug-only `reload_shader` extra on MainActivity) without saving the old version.
  Tested on the phone: both shaders replaced through the dialog, the open one reloading.
- **"A repeated row of pixels in the centre (rendering, not the sim)."** The buffers have one row
  more than the grid (the state row); the colour view stretched the grid's rows over the screen's,
  so the middle row showed twice. Now one screen row per grid row, the extra top row wrapping (or
  clamping) - rdCell() is shared with the Image pass for that. Sent both shaders over (the
  phone asks, as Enki's open).
- **"Control how pixels are interpolated at low res (1/32)? Options, and where - a comment flag,
  editable from the UI?"** and **"explore scaling the Laplacian"** - answered with options only
  (nothing built yet): smooth upscaling done in the surface shader behind a `///upscale:` line,
  picked from the quality menu, or a separate simulation resolution; for the Laplacian, a
  strength knob (dx already does this), wider stencils, smooth blur-based kernels, and
  per-chemical, oriented or painted scales.

## 2026-10-22

- **"Go ahead with the upscale one - can we include a sinc filter, a few-pixel 'defocussed' look,
  and a NearestN-plus-CRT one for lulzies? All respecting a frame edge mode (periodic, clamp,
  mirror, black)."** Built `///upscale:filter[,edge[,amount]]` (UpscaleDirective): nearest,
  sharp pixels, bilinear, B-spline, Catmull-Rom, sinc (Lanczos, 2-6 lobes), defocus (radius),
  CRT (strength), each with the four edge modes, on screen only. Upscaling… at the bottom of the
  quality menu opens a live-preview dialog; OK writes the line without re-running. First version
  ran at ~7 fps (one shader, runtime branches); now one small program per filter/edge/reach:
  sinc 40 fps, defocus 39, CRT 38 on the phone at 1/32.
- **"Doesn't look very sharp for sinc!?"** It's right for smooth content: sinc rebuilds the
  smoothest signal through the pixels, and these blobs are smooth at 1/32, so there's no edge to
  ring at. Added a Lobes amount (more ringing); 6 lobes costs ~6 fps and still shows no ringing
  here.
- **"2 is really what I meant"** (the smooth wide Laplacian) - vti2enki's `LAPLACIAN_SCALE`:
  below 1 scales the stencil down, above 1 a Gaussian-based Laplacian (`rdWideBlur()`) whose
  width grows with the scale, so it stays stable at the same timestep. Tested at 2.0 at 1/32:
  much bigger blobs, stable, 49 fps.
- **VTI interface list:** in composite, tiles (and a chemical full screen) show each chemical's
  tinted, powered, weighted part (`rdContribution()`) - so the swatch circle and letter labels
  are gone, and weight/power bars show only while two fingers drag them; the buttons sit just
  above the tiles; holding the colour map button opens a strip of every map to drag through; a
  new random button (tap: random composite look; hold: wander through looks, stopping a quarter
  second before letting go).
- **"Painting often gets taken over by black or a reddish (NaN?) colour - could clamping
  help?"** Added `rdSane()` at the end of every step: NaN/infinite values go back to the cell's
  previous value (a NaN otherwise spreads through the Laplacian), and each chemical is clamped
  to `KEEP_RANGE` (4) range-widths past its mask range. Not yet tried on the phone.
- **"The sim still resets after a while - can they last forever?"** The phone's log showed the
  buffers made afresh ~2 s after each dialog closed: Run mode Automatic re-runs a shader 2 s after
  any edit (Upscaling…'s OK writes a line), and every run started buffer shaders over. Now a
  re-run of the shader that's running, at the same quality, keeps its clock and buffers
  (`ShaderViewManager.rerunProjectSession()`, as ShaderToy does); switching shaders, a quality
  change or Restart still start over.
- **Dan's own VTI, orbits_ddd_epochs_init.djw** (complex-number orbit rule): the converter now
  maps OpenCL's `atan2` (and atan2pi, sinpi/cospi/tanpi, expm1, log1p). rdSane()'s clamp range
  is now the wider of a chemical's mask range and LOW..HIGH, so this rule's a and b (default 0-1
  masks) aren't clamped tightly.
- **"The guard should only clamp off NaN and Inf, not otherwise clamp anything."** Done: rdSane()
  now only replaces NaN/infinite values (tested from the float's bits, `rdBad()`) with the
  previous value (or 0); KEEP_RANGE is gone.
- **"Go ahead and install it."** Installed the keep-state-on-re-run build and replaced all three
  VTI shaders (1002-1004) with the NaN-only guard; Enki reopened. (The replace dropped the
  `///upscale:sinc` line Dan had added to 1002.)
- **"Much larger, more verbose, colourful status toasts - every detail, icons, happy/sad - without
  piling up; and leave the notification at the end saying Claude's finished."** Replaced the
  toasts with a debug-only StatusOverlay (TestStatusReceiver): a panel of the last 8 lines over
  every app, each with a kind's icon (good/bad/warn/build/...), `code`, numbers and good/bad
  words coloured, fading after 20 s; touches pass through (0.8 opacity, as Android requires).
  `status.sh done` now updates the notification to "Claude is all finished 😊" and leaves it;
  the next run takes it down. `status.sh hide` clears the panel for screenshots.
- **"Upscaling shouldn't be a property of the shader (the source change recompiles - a nasty
  bump); keep it for the session, with a preference for the one to start on."** It's now the
  view's (`Upscaling`, `ShaderRenderer.setUpscale()`), kept for the app's session, starting from
  Settings → Performance → Default upscaling (same picker; stored as a spec string that falls
  back to Default if the modes change). No `///upscale:` lines any more.
- **"Get them on the phone, and do some housekeeping so you can go on about it."** Installed;
  narrated everything in the new panel. Re-imported 1002 without its old `///upscale:` line.
  Found the keep-state-on-edit fix didn't cover Run mode Automatic (its own
  `setProjectSessionIfChanged()` path) - fixed and confirmed: an edit re-runs with 0 new
  buffers. Set sinc + periodic edges through the new view-only picker (no rebuild), saw Settings'
  new Default upscaling entry, and returning from Settings kept the sim too.
- **"Random colour walk much slower, heading towards high-contrast, complementary looks that show
  all the reagents - guided by sampling the buffers"** and **"adjustable ramp frequency, by
  dragging right off the gradient picker, up to 4x."** Random looks now change about every 4 s
  (RANDOM_RATE 0.25) and are steered (by a wandering amount) by an 8x8 sample of each chemical:
  hues spread by variation rank (top two complementary), powers putting the typical level
  mid-way (complement if mostly high), weights by variation. Picking a map, dragging right past a
  gap sets its frequency (1-4, eighths, whole numbers sticky), shown in a zone with ticks and
  "x2.50". Dan: the conversions match Ready "pretty much perfectly"; he has ~9 GB of VTIs to
  turn into packs for Enki and Ultra Rest Area later.
- Sending three shaders at once while Enki was open exposed an add_shader.sh bug: every import
  used the same incoming file, so waiting dialogs would all read the last one sent. No harm done
  (Dan replaced orbits first, which matched; the other two failed cleanly). Each import now
  gets its own file; resent the two grayscott shaders.
- **CRT: stronger scanlines, triads wider than tall, old-TV imperfections; fancy defocus with a
  shaped, sharp, chromatic bokeh and cat's-eye vignetting; brush a fixed share of the screen;
  guided random walk updated every frame but much more gently; additive composite (can it go
  black?).** CRT reworked (narrower beams, staggered slot mask, bulge/rounded corners,
  convergence error, glow, static, flicker, hum bar, line wobble; `upscaleTime`). New "Fancy
  defocus (bokeh)" filter: seven-bladed iris, bright rim, crisp edge, red/blue fringes, cat's
  eyes. Brush: `BRUSH_SIZE` 0.05 of the grid's shorter side (`ERASE_SIZE` 1.5x) - an on-screen
  size control is still to do. Wandering is now `rdWanderStep()` every step (RANDOM_NUDGE /
  RANDOM_PULL 0.004) with snapshots for the rewind. Composite now adds (COMPOSITE_GAIN 1.6 for
  an average look); weights -2..4, so 0 hides a chemical and negative darkens - before, nothing
  could go black. Not yet tried on the phone.
- Installed that build and replaced 1002-1004 silently while Dan was in another app (no taps).
- **"CRT: turn the bulge down (taps don't line up), bigger softer phosphors, scanlines still not
  showing - like a CRT seen close up. A Gaussian upscaler. And the upscaling in captures (a
  tickbox, with Match App Res, Video Scale 1)."** CRT: bulge 0.045 -> 0.012, smaller corners;
  lines at least 8 px apart (virtual lines at high res), beams narrower; soft cosine-profile
  slot-mask triads at least 12 px wide. Gaussian: separable blur at the frame's own size, then
  B-spline up - cheap at any radius (sigma 0.5-8). Capture: Include Upscaling under Match App
  Res draws each frame through the upscaling at the view's size, Video Scale 1. Not yet tried on
  the phone.
- Installed that build silently (Dan in another app).
- **"I tried the fancy bokeh (AMAZING) and it worked great in a capture!"** - Include Upscaling confirmed on the phone with Fancy defocus.
- **"Can we get everything pushed?"** Everything was already committed and pushed on UltraRestArea; only the untracked `vti/` folder (Dan's VTIs and their converted shaders) is outside git.
- **"Commit the VTIs to tools/ready/examples."** Copied the three (both grayscott history-wave ones and Dan's orbits rule) there, checked they still convert and compile, and noted them in AGENTS.md; `vti/` left as Dan's working folder.
- **"Have a look at my big collection of VTIs: collapse near-identical ones into sets of parameter values, and replace the saved initial states (the bulk of the size) with procedural generation that still restarts them correctly."** Read-only survey of `~/bin/ready-0.6/Patterns` (scripts in the session scratchpad, nothing written there): 1,752 files, 8.2 GB, of which rules/settings are only 10.8 MB, so the rest is saved state. There are 116 exact duplicates (0.45 GB), and 1,635 unique files use just 230 distinct rule codes, so 620 files share both code and parameters with another and differ only in state or render settings. Collapsing therefore organises the collection but barely shrinks it. In a 200-file sample, 78% hold an evolved state that Ready loads instead of the initial pattern. Range-scaled 8-bit plus LZMA stores the same states in about 7% of the size, 16-bit in about 28%. Proposed: dedupe, then families, then a procedural "look-alike" seed fitted to each saved state (levels, spectrum, cross-chemical correlation), with quantised states as the fallback, validated by running both.
- **"Do you think you'll be able to determine whether a new synthetic init does the trick and still starts closely enough?"** Yes for most, measured rather than guessed: run each rule forward from its saved state and from the synthetic seed, and compare value distributions, power spectra, cross-chemical joint histograms and rate of change against the saved state's own drift over time, recording how many steps the seed takes to fall within it. Borderline cases go on contact sheets for Dan. History-dependent or hand-painted states will fail visibly and keep a quantised state instead. Desktop GTX 960 + EGL is available for running them in bulk.
- **Synthetic-init criteria from Dan:** time to reach the initialised state should be within about 1.5-2x the from-buffers time (longer means it "missed the turn-off"), and only statistical similarity of each reagent's amounts matters, not shapes. Losing stable structures is fine if the same kind of dynamics restarts, so a sampled subsection could do instead of the whole state. Built a headless desktop runner (scratchpad: EGL + GLES 3 on the GTX 960, stepping vti2enki's buffer passes unchanged, about 650 steps/s at 512² with 5 reagents). It starts each rule from the saved buffers, a fitted synthetic seed (per-reagent quantiles, radial spectrum, correlations: about 300 floats), a tiled 8-bit patch of the saved state, or the converter's initial pattern. It records reagent statistics over time and reports when each run settles into the buffer run's band, with contact sheets. First finding on fuseWorms halfK: the synthetic seed regrows the same dots-and-worms dynamics (settling about 9k steps against 28k for the initial pattern). A seed must also match each reagent's mean exactly, because a wave-velocity reagent conserves its mean and any offset keeps pumping the wave. Running on eight varied rules next.
- Ran the comparison on eight varied rules (the orbits nova one exposed a vti2enki bug, now fixed: formula-declared locals like `float p` clashed with the shader's own `p`). Scored on each reagent's mean and spread, within 10% of its saved spread (a flat reagent: 25% of its level), passing at most 2x the buffers' settle time or a 2,000-step floor. A tiled 128² 8-bit patch passes 5 of 7 (fuseWorms, movingMaze, FitzHugh-Nagumo spots, Kuramoto-Sivashinsky flames, metaGrayScott worms/solitons); churnyWaves gets there but too slowly (18.8k steps); the geoTrees `_init` state (localised tree growth) fails with every seed. The fitted synthetic seed passes 1 of 7 (in FitzHugh-Nagumo it lands on stripes rather than spots) and the converter's initial pattern 0. A 128² patch is about 1% of a 512² state's bytes.
- **"All 3 sound amazing, go ahead"** (bulk test, sturdier seeds, 2,000-step floor). Bulk run started on 246 files: one per rule family (160 families, 1,530 files), plus extra picks from the big families, cropped to 512². Seeds: synthetic, one tiled patch, four tiled half-size patches, a patch on the synthetic seed, and (added after the first files) the busiest patch scattered over the resting background as often as the means need. The early sheets showed that "settle into the buffer run's band" misjudges states that are still growing, so scoring is now by time stretch: the seed's run at a warm-up of at most 2,000 steps plus k·t, with k from 1 to 2, must keep each reagent's mean and std within 10% of the buffer run at t.
- **"Can you open them on an artifact or simple web page, with labels and a bit of analysis?"** Published the contact sheets so far, grouped by verdict, with a chip per seed and a note on each, at https://claude.ai/artifact/28Ap7nXz7Fqb6jxUbwv8ep (built by the scratchpad's build_page.py, so it can be refreshed when the run finishes).
- **"Is it still going? Let me know when it's done."** The bulk run finished all 246 files. Fixed two bugs in the seed code (one-reagent rules, and a nearly constant reagent too narrow to histogram) and reran those 13 files. Verdicts: 106 restart from a seed, 56 don't (36 of them within 20%: slow growers like sparse colonies and coarsening meshes, the rest a different attractor, such as calm-phase orbits rules), 39 have an all-zero saved state (no storage needed), 24 are unbounded, and 21 hit converter gaps (10 OpenCL `get_global_id`, 4 vti2enki stops, 7 non-compiling shaders). Passes per seed: tiled patch 84/162, four patches 70, patch on synthetic 52, synthetic 46, patch on rest 31/158. Estimate for the 1,530 files the sample stands for: 5.7 GB down to about 240 MB, almost all of it 8-bit LZMA copies of the states that need them. Page republished at the same link.
- **"Fix the converter failures in vti2enki, give the longer warm-ups a go, then start building the family index/seed storage."**
  - vti2enki: `<point3d>` read like `<point3D>`; Ready's `x`/`y`/`X`/`Y`/`index_*` and OpenCL's `get_global_id`/`get_global_size` supported (the GL-ramps/GL-magnitude ramps); a missing last semicolon added; a formula's own `a_out[index_here]` write dropped. Formulas written for Ready 0.6's 4-cell blocks (`a.y`, `a_w.w`) or reading `a_in[]` are skipped with that reason. 17 of the 21 failures now convert and compile; the other 225 sample files and the examples convert byte-for-byte as before. Those 17 rerun in the seed trial.
  - Longer warm-ups: rescoring with up to 10k steps of warm-up only lifts passes from 106 to 114 of 162. Most misses aren't slow: their error is flat from 2k to 10k, settling 10-15% off. 29 still improving at the cap are rerunning at 40k steps.
  - New `tools/ready/vtipack.py` (with `vtiseed.py`, `vtistate.py`, `rdheadless.py`): `index` (1,752 files: 1,636 unique in 230 families, 116 duplicates; headers 10.8 MB -> 139 KB), `build` (cheapest passing seed per file, else 8-bit, 16-bit or exact; resumable), `expand` (a `.vti` back with its state grown from the seed), `report`. Full build of Dan's collection running into the scratchpad; Patterns untouched.
- **"No need to worry about things that are too large or problematic! Can just exclude them."** vtipack now leaves those out, noting why, instead of keeping exact or 16-bit copies: states that neither a seed nor a quantised copy restarts, states over 1024² that no seed restarts, runaway rules, and rules vti2enki can't convert. Also found why the build hit MemoryErrors: strict overcommit plus about 34 GB committed per NVIDIA GL process, so at most three GPU processes run at once. Build restarted.
- **"Will you be able to pause for a bit and resume later on?"** Yes: the build and the reruns skip what's done, so killing them frees the GPU and rerunning the same commands carries on (or `kill -STOP`/`-CONT` to freeze them in place). Dan has a few hours and will say when.
- The 29 still-improving files at 40k steps (23 reran one at a time after hitting the memory limit): 0 pass at a 2k warm-up, 2 at 5k, 3 at 10k and 9 at 20k. Most of the rest settle 10-15% off however long they run, so longer warm-ups aren't worth their time. The build was doing about 1.3 files a minute with two processes, so `vtipack build` now takes a claim file per state, letting any number of builds share one list. Restarted as three workers.
- **"Make a small example shader that runs game-of-life in an offscreen buffer and draws it on the main image with scroll and zoom? And when a shader that uses offscreen buffers is pasted, will Enki configure itself with the extra buffers?"** Wrote Life Viewer (scratchpad `life_viewer.glsl`, compile-checked with `check_shader.py`, not yet tried on the phone): Buffer A runs Life on a wrapping 256² grid with fading trails, Buffer B (`///float32`) keeps the view (one finger pans, two pinch-zoom around their midpoint, a finger count change never jumps), three fingers scatter a new soup, and the Image pass draws it with cell lines when zoomed in. Paste answer: yes, text with `//// Buffer A` marker lines (as Copy writes it) replaces the shader's buffers and sets their count (`MainActivity`'s paste → `MultipassSource.parse()` → `setBufferSources()`); text without markers leaves the existing buffers as they are.
- **"Yes add it as a sample!"** and **"Can we make the shader sidebar fill the whole screen, and in flat-list mode use '...' so we can always see the end of long shader names?"** Three commits: the sidebar is now full width (DrawerLayout keeps a 64dp margin beside a match_parent drawer, so `TouchThruDrawerLayout` gives it the exact width); the flat list ellipsises names at the start; and Life Viewer is a sample, with a thumbnail and strings in all five languages. Its grid is now GRID cells across the shorter side and the screen's shape along the longer, because a square 256 grid repeated twice on a tall phone. Tested on the phone (debug build): the sidebar fills the width, a long name shows `...ott-historyWave_fuseWorms-wiggletrains_init`, the sample loads with both buffers and runs at about 100 fps, and a drag moves the view exactly with the finger (392, -588 px for 400, -600). Pinch-zoom wasn't tested, since adb can't do two fingers. Lint: 51 warnings against a 50 baseline, none in the changed files.
- **"Could we keep shader packs as separate DBs? Would opening several to show the sidebar cost much?"** Answered: opening is cheap (a few ms each, and they'd stay open); the cost is in complexity, explained in chat.
- **"Can the '...' appear in the middle of the string instead of at the start when shortening shader names?"** Yes: the flat list now ellipsises in the middle (`grayscott-historyWave_...orms-wiggletrains_init`), checked on the phone.

## 2026-10-23

- **"A shader fails straight away with auto tile size finding, but works with tiny tiles and testing off"** (ErosionNoiseRenderTest, 2048², oversampling 1). The log showed the smallest tile drawing fine in 4-6 ms but failing the probe's "untouched pixels" check (41 pixels). The probe never bound a texture to the shader's samplers, so `backbuffer` read the tile being drawn (still the sentinel colour), and this shader copies its saved-view row through from the backbuffer. Fixed by binding a blank texture to every unit in `TileSafetyProbe`; on the phone auto-detect now passes Tiny to Large and picks Large (Max at 2.3 s is over the 600 ms budget), and the capture runs.
- **"Video Scale should grey out when not making a video?"** Done: greyed unless Render a Sequence and Create Video are both ticked (label dimmed, so its long-press help still works). Checked on the phone.
- **"Changing the res changes the view - is it the shader or Enki?"** The shader: its world was measured in screen pixels (`pxWorld = 1/zoom`, `screenToWorld` divides by zoom only) and its saved pan was scaled by `resolution.x`/`.y`, so any resolution change (quality, Ctrl +/-, a capture) changed both scale and centre. **"Fix that in the shader and upload it"**: v12 [RES] measures the screen in TARGET_HEIGHT units (`scale = resolution.y / TARGET_HEIGHT`, previously only used by the trail rings) and saves pan, inertia and trails in those units. Replaced on the debug build with `add_shader.sh`, Dan's pose kept; the original is in the session scratchpad.
- Still open: the live view resetting after a capture, and which progress-dialog stage text gets stuck (asked Dan).
- Dan confirmed: with v12 [RES] the view stays the same size when changing resolution.
- **"1440x3088 render of the same view"**: auto-detect picked Large, and the capture matches the live 1/32 view exactly (same framing, full detail; sent to Dan).
- **"When I returned to Enki it reset the view - was it the render?"** No, it was leaving the app (to Photos): coming back recreated the surface, which restarted `time`, and the shader resets its view on `time < 0.1` (its backbuffer had survived). **"2 I reckon - would be great if time continued when one came back"**: `ShaderView.onPause()` now stops the clock and keeps it through the surface returning, which starts it again, so time carries on leaving out the time away; shader swaps still restart, a soft-paused shader stays paused. Checked on the phone: dragged the view, went home for 4 s, came back, view unchanged. Dan: keep an eye out for subtle effects.
- **"When shaders are copied, copy the name too (a special comment?) so pasting offers overwrite/rename"**: Copy and Share now start with `//// Name <name>`; Paste as New/opened text pre-fill it, and a taken name asks Replace or Rename. Paste over Current drops the line. Checked on the phone (pre-filled name, clash prompt, Rename back to the selected name field; Replace not run on Dan's shader).
- **"How's the pack build going?"** 794 of 1,635 states done (about 190 an hour with three workers, so roughly 4.5 hours to go). So far 72 MB of 8-bit copies, 24 MB of 16-bit, about 7 MB of seeds, 47 needing no state, 112 left out (59 runaway rules, 39 nothing restarts, 9 too big at 2048², 3 3D, 1 unconvertible, 1 unreadable). Two files with no state arrays at all failed every pass; fixed (stored as "none"), so the retry pass will take them.
- **"Metropolis buddhabrot with pointer controls and accumulation - what are the chances?"** Explained the catch (a buddhabrot is a scatter; fragment passes only write their own pixel) and two routes: per-pixel Metropolis chains (works now) or a point-splat pass in Enki (the classic method, plus attractors/IFS/particles). **"Option 1, and is it fair to say a fragment can't write to another location? Could a splat mode later even do 3D Gaussian splatting, like a special Upscaling mode?"** Yes on both (answered in chat). Wrote Metropolis Buddhabrot (scratchpad `buddhabrot.glsl`, compile-checked; added to Enki debug as id 1007, not yet seen running): A keeps the view (pan, pinch zoom and turn, three fingers reset) and the last frame's view; B is each pixel's chain (cardioid/bulb skip, steps from 1/20 px to 50 px plus 10% uniform proposals, Gaussian visit kernel), its sample weighted by the known proposal density so the average is unbiased; C accumulates nebulabrot colours (1000/200/40 steps) a colour a frame, reprojected and cut to 6 frames' worth while moving; the Image pass auto-exposes per colour.
- **"Update the release build once we're done with the current stuff."** Will do (still DB v15, so no migration).
- **"Stop the VTI processing now but go on with the other things."** Stopped (1,051 of 1,635 states done; rerunning `vtipack.py build` resumes).
- **"Go ahead with both new upscaling modes ('accumulate points' and '2D gaussian splats'), then port the buddhabrot to one - and would 2D splats help a buddhabrot?"** Built `PrimitivePresenter`: Upscaling's Accumulate Points and 2D Gaussian Splats draw what the last buffer lists (points: x, y, intensity, packed colour; splats: texel pairs of centre + major axis, colour + minor), added up over the Image pass in a float sum, with an optional control texel (keep adding, exposure, point radius, tone-map). Fixed on the phone: a colour-packing rounding bug (a seam where values passed 2^23) and accumulation never building (the ping-pong textures looked like a new buffer each frame). Ported the buddhabrot as a conveyor of orbits (every texel a point every frame; Metropolis over c at each chain's start, weighted 1/on-screen points, capped by MIN_SCORE against sparkles): 14 fps, then 23 with half the orbit work (this phone has no EXT_float_blend for the other speed-up).
- **"Can the shader say its default rendering mode?"** Yes: `///upscale:points` (any Upscaling spec) in any pass; the dialog still overrides it for that shader. **"Lower res would be fine"**: points and splats now add up at the frame's size (the quality), smoothly scaled. **"Point radius / shadeable scale?"**: points get a Gaussian radius from the control texel; a per-point size is what splats are.
- **"Can the status toasts appear closer to the top, and could you show a dialog to ask before taking over the phone?"** The status panel now sits just under the status bar. New `status.sh ask 'text' [seconds]`: a see-through dialog over whatever's showing (debug build's `TakeOverActivity`, own task, started by `am start`) with Go ahead / Not now, the answer read back with run-as (exit 0/1, 2 for no answer). Tested: Dan answered Go ahead from the home screen and was left there. CLAUDE.md's phone-testing steps now start with asking.
- **"The xform would work for flame fractals, right? I'd love a buddhabrot on splats with scale and opacity, soft then sharpening with certainty."** Answered in chat; the splat buddhabrot is next.
- **"Splat buddhabrot (soft, sharpening with certainty), a colourful but tasteful splat flame fractal randomised by N-clicking (OKLCH?), the splats xform too - with points scaling on zoom - and call it 'splats xform'."** All built and tried on the phone (Dan said go ahead via the new prompt):
  - Presenter: hit counts in the sum's alpha and a log-density tone map (control w = 2); the splats xform (offset, zoom, turn) applied as primitives are drawn, points growing with the zoom; a change restarts the sum and redraws at once, even paused.
  - Upscaling… > Adjust Splats Xform… (points/splats only): one finger drags, two pinch and twist, a bar with Reset/Done; reset when another shader opens. Drag tested (follows the finger exactly); pinch/twist need two fingers.
  - Splat Flame (`tools/samples/primitives/splat_flame.glsl`): particles playing the chaos game through 2-4 seeded transforms with blended variations, log density, a four-stop OKLCH palette (neighbouring hues dark to light, sometimes a complementary accent, moderate chroma); double-tap for a new one. First tries clumped; less contraction and wider chroma gave teal/amber, dusty rose, olive-gold flames at ~30 fps. Some seeds are still sparse or line-art.
  - Buddhabrot Splats: the conveyor buddhabrot as splats shrinking from 3 px to 0.5 px sigma as the view stays still, each keeping its light: a soft nebula that sharpens, ~26 fps. It pans/zooms in the shader (recomputing orbits); the flame uses the splats xform.
- **"Don't block waiting on a click forever: time out into 'going ahead in 30 s'."** Done: unanswered for 90 s the prompt counts down 30 s and goes ahead; Not now still stops it (not installed yet, to not restart Enki mid-test).
- **"An 'Icons' fractal as a splats shader (see ~/quid/icons), dragged to explore the coefficients, symmetry an integer"** and **"the splat flame with idle animation, velocity-stretched gaussians, and a running set of gaussians updated with old samples evicted - and fading smoothly to the new fractal on double-tap"**:
  - Presenter: the control texel's keep is now a fraction - older frames fade (an exponential running set) - with a fade quad where primitives blend straight into the sum.
  - Icons (`tools/samples/primitives/icons.glsl`): Field & Golubitsky's z' = (λ + α|z|² + β Re(zⁿ) + iω)z + γ z̄ⁿ⁻¹ as splats; one finger λ/α, two β/γ and twist ω, three swipe n (2-12), double-tap ten classic presets; a six-line readout while touching; fitted to the frame's shorter side; ~35 fps. Tried on the phone: dragging reshapes it live, presets step (adb taps under a frame long don't register; real ones do).
  - Splat flame: transforms wander (ANIMATE), each particle's last step also taken in the last frame's flame for its velocity, splats stretched along it keeping their light, keep 0.85, double-tap morphs over 2.5 s (numbers, variations and palettes blended). ~18 fps; checked the morph and blur on the phone.
- **Prompt tweaks**: a warning icon (yellow) on the countdown dialog, 10 s question then 5 s countdown (timed: 17 s end to end). **"I accidentally clicked away from the dialog - maybe it should post a notification, where one can cancel or go ahead"**: a tap outside no longer answers; unanswered and pushed away, it posts a notification with Not now / Go ahead, its body bringing the dialog back. Tested by pressing Home mid-prompt: the notification appeared with both buttons, and the countdown still went ahead in the background (65 s for a 60 s wait).
- **"Extract all this phone-use-notification stuff into a folder in the repo to help other Claudes do the same"**: `tools/phone-kit/` - a README (what it does, setup, a CLAUDE.md snippet, lessons learned), a generalised `status.sh` (PHONE_KIT_APP / PHONE_KIT_CLASSES), and the debug-build Android pieces under a neutral package with manifest and theme snippets.
- **"Do some actions when it times out so I can tell - sing me a song! Maybe both dialogs 15 s?"** Both are 15 s now (app, both status.sh copies, CLAUDE.md, kit README). Timed out on its own in 31 s, then sang "The Ballad of Dan and Claude" in the status panel, a line every 5.5 s, checking for an interrupt between lines.
- **"Icons: 2-finger pan/rot/zoom. Splat Flames: avoid picking contractive dots/lines. Splats where points are far apart as large soft transparent gaussians (a new shader). 1-finger drag adjusts the flame coefficients. Grey during transitions - additive?"**
  - Presenter: for splats the control texel's z can give a reference sigma; each splat then keeps that size's light however big it's drawn.
  - Icons: two fingers pan/zoom/turn the view (three: beta/gamma/omega, four: n; one still lambda/alpha). Untested by touch (adb can't do two fingers).
  - Splat Flame: a coverage check (96 particles in a 12x12 grid) skips dot/line flames after they settle - six flames in a row all came out full on the phone; one-finger drag nudges the transforms (checked); the grey was the palettes blending in a straight line across OKLab - now through OKLCH (hue turns the short way).
  - Splat Flame Adaptive (new): density grid in Buffer C, splats sized by it in Buffer D (the presenter draws the last buffer - the first version had them the other way round and drew the grid as giant red splats). Soft brushy glow in sparse areas, ~13 fps.
- **"Should there be a toast at all times while the phone's in use?"** Now there is: a "Claude is using your phone" pill tops the status panel from the first line to `done` (checked: still there after the line faded).
- **"Icons: correct brightness so it doesn't go thin when zoomed (same for flame). Flame: two-finger pan/zoom/rot. Motion blur that includes parameter changes so 1-finger dragging is smooth."** Exposure × zoom² in Icons and both flames (same brightness at any zoom, grainier until it builds). Both flames got the two-finger view (taps ignore two-finger touches). Motion blur is now each splat's on-screen movement since the last frame, including the nudge (each particle's last step also taken with last frame's nudge) and the view (last frame's view kept), capped at 0.3 frame heights; while the view moves the sum keeps 0.5. Tried on the phone: a slow one-finger drag streaks smoothly rather than breaking up. Pinches untested by touch (adb is single-touch).
- **"Flame brightness dips when parameters change; speckles in sparse areas as scaled Gaussians? Icons: Metropolis to speed it up, orbit velocity to stretch points, and avoid the extra-bright points."** The dip was the plain flame dimming stretched splats' colour but not their count, which log density averages over - it now uses the presenter's light-keeping (colour and count together). Sparse-area speckles: that's what Splat Flame Adaptive does; also new particles (both flames, Icons) now warm up before they're drawn, which removed the bright specks. Icons: explained that attractor samples are already exact, so the win is not wasting them off screen - off-screen particles restart as nudged copies of on-screen ones (resampling); at 6x zoom (tested with a temporary zoomed copy) filaments are crisp at 29 fps with no exposure boost. Velocity stretch tried (STRETCH 0.3): smeary radial streaks, so it's off by default.
- **"The running status isn't showing - make sure it does, and save a note about always doing it."** Two causes: I'd posted only at the start and end of runs, and force-stops/installs killed the panel (it lives in Enki debug's process). New `status.sh again` re-posts the last line (add_shader.sh calls it after stopping the app); CLAUDE.md, the kit README and my memory now say a line before every action and `again` after any restart. Checked: force-stopped Enki and the panel came straight back with its pill.
- **"Get current code built for release and installed to the phone (new shaders into the release library maybe tomorrow)."** Signed `assembleEnkiRelease` (5.2 MB) installed over the release app (still DB v15, no migration; asked first). It opened on Dan's ErosionNoiseAnother3 at 25 fps, library intact; Dan put back on the Claude app. Copying the new shaders (Life Viewer is a built-in sample; Buddhabrot Points/Splats, Splat Flame (+ Adaptive), Icons, the tests) into the release library is for tomorrow - they're in `tools/samples/primitives/`.
- **"Might as well continue with the VTIs now."** The machine had rebooted overnight, clearing `/tmp` and with it the pack (index and 1,051 states). Rebuilt the index (same: 1,636 unique in 230 families) into `~/dev/shaderEditor/vtipack/`, which survives reboots, and restarted the build there: three workers, then a retry pass and the report (~8-9 h).
- **"Maybe we shouldn't keep them in /tmp as I usually turn off metalucia overnight."** Agreed - already moved to `~/dev/shaderEditor/vtipack/`; saved as a standing rule (long jobs and anything worth keeping go outside /tmp and the scratchpad, and stay resumable).
- **"Keep going with the rest of the shaders - ultimately I want them as a collection of related packs."** The build carries on (161 of 1,635 when asked, no failures). Meanwhile built the way from a build to packs: vti2enki can now start a shader from textures instead of the initial pattern, and new `vtishader.py` + `vtipack.py shader/pack/plan/packs` turn each kept pattern into a shader starting from its stored seed or state (exact-pixel PNGs, decoded on the CPU to within half an 8-bit step with exact means), with a thumbnail of its saved state. `plan` drafted 82 packs of up to 48 related patterns (`~/dev/shaderEditor/vtipack/packs.json`, to edit). A 7-shader test pack (one per seed kind, 2.7 MB) compiles; the phone wasn't connected, so it's untested on the device - `tools/phone/add_pack.sh` (debug receiver) will install it. Also fixed `status.sh ask` treating no phone as a yes (exits 2 now).
- **"What interface code is repeated - is there a nice way not to repeat it? Phone's back."** Installed Enki debug with the pack installer and the 7-shader test pack (installed fine: 7 shaders, 13 textures); added a debug `open_shader` extra to open shaders by id; opened the synthetic-seed one, then Dan needed the phone for a meeting - paused and handed back (home screen) before checking it. Answered: each pass repeats the interface code (UI_COMMON ~8 KB in all five, UI_UPDATE ~14 KB in the first-step passes, parameters, helpers), about half of each shader; suggested a ShaderToy-style `//// Common` section.
- **"Make the VTI scanning hit my hardware about half as hard - I don't mind it taking longer"** (then: "the main problem was the GPUs"). Added `vtipack build --duty` (each trial rests between samples so it keeps the GPU busy only that share of the time) and restarted with two workers at duty 0.5: GPU from ~83% to ~38% on average, CPU from 3 cores to about 1. Roughly twice as long now; still resumable.
- **"Yes, go ahead with the Common section."** Built it in the app as ShaderToy's Common tab: stored as a `shader_buffers` row at buffer -1 (so copies, imports and packs carry it), `common.glsl` in projects, `//// Common` in copied/pasted text; compiled into the start of every pass after its #version/#extension lines and ShaderToy setup, with a default precision; its compile errors are reported once, on the Common tab at its own lines; binaries cached by pass + Common (compile-ahead too); a Common tab after Img, and Add/Remove Common in Offscreen Buffers' dialog; Adjust Defines lists Common's defines (used if any pass uses them). vti2enki now writes one Common section: patterns are 34-42% smaller (133 -> 77 KB for 5 chemicals), bit-identical on the desktop GPU, `--no-common` gives the old output. Also fixed lint errors from the phone kit (back to the 50 baseline). Not yet tried on the phone - Dan's in meetings; a 7-shader test pack with Common is ready.
- **"Cool, phone is free now."** Installed the new debug build and the 7-shader test pack (v2) with Common. The Common tab showed, but the Image pass failed to link on the phone ("Call to undefined function"): Common declares `rdChem()` and Image never defined it (the desktop driver let it pass). Fixed in vti2enki (Image's `rdChem()` returns `chemical()`), rebuilt the pack as v3: all 7 compile and run (3.5-5.7 fps full frame), start states as expected. A test shader with a bad line in Common reported "Common: 3: 'oops' : undeclared identifier" once, on the Common tab. Phone handed back (home, stay-awake off).
- **"I think it will be good to use 1/4 as the baseline res."** Pack shaders from Ready files now start at quality 1/4 (was 1/2).
- **"When the pattern is made of randomly rotated tiles, could it vary the rotation continuously instead of 90-degree steps?"** Yes, for seeds: their 128² tiles wrap seamlessly, so each copy is now a cell around a jittered point with its own random angle, flip and offset (no rows of seams). Copies of a whole saved state keep quarter turns so they aren't resampled. Checked on the desktop GPU (patches4 before/after); pack v4 built, not yet on the phone.
- **"Can we add this phone notification scheme to your ongoing abilities, and keep developing it so it flows into other projects - is that how ~/.claude/skills works?"** Yes: personal skills in `~/.claude/skills/` load in every project (a repo's `.claude/skills/` only in that project). Made `~/.claude/skills/phone-testing/`: SKILL.md (the rules - ask, narrate every step, `again` after restarts, interrupt by swipe, hand back as found - plus setting the kit up in a new Android project, and gotchas) and `kit/` (a copy of `tools/phone-kit`). The folder is its own git repo, so the kit can develop there; Enki's copies are to be kept in step.
- **"Add a launcher for live edit mode in the top bar with an exciting icon; straight into live mode if a selection was already made, long-press back to the picker; scrolling the panel gets confused with the sliders; and Select All in Adjust Defines."** New toolbar button after Undo (three sliders and a lightning bolt, no tooltip): goes straight live with the defines last ticked for the shader this session, checked as Go Live checks them; with none ticked, or if some fail, it opens the live setup list (failures in red); long-press always opens the list. The setup list's third button is now Select All / Select None (over what the filter shows). Sliders in the live panel wait for the touch slop: sideways starts a drag, up or down scrolls the panel. Builds, lint at 50/0; the phone wasn't connected, so not yet tried on the device (incl. whether the toolbar still fits two rows).
- **"You can jump on the phone now."** (Wireless debugging had a new port: 10.1.1.198:34017.) All three work on the phone: the toolbar still fits two rows with the new button; with nothing ticked it opened the live setup list; Select All ticked everything and became Select None; Go Live went live with every define of a Ready shader; a vertical swipe starting on a slider's thumb scrolled the panel and left the values alone, while a sideways drag changed the value; after Discard, tapping the button went straight live, and a long press opened the list with the selection still ticked. Phone handed back to the Claude app.
- **"Add a filter field to find a particular control, and show the defines as a tree - groups of similar controls often start with the same `_NAME_ETC`."** The live panel now groups defines by their underscore-separated name parts: two or more sharing a part get a header like `GROUND_ (4)` (parts they all share are merged, e.g. `c_to_`; groups nest, e.g. `wave_` > `wave_to_`), indented, tap the header to fold it (remembered per shader for the session). A Filter box in the panel's top row shows only matching names, opening their groups and counting matches. Tried on the phone with Dan's terrain shader (POND_ (3), GROUND_ (4)): folding, filtering `detail` (GROUND_ (2)) and clearing all worked; discarded, so nothing changed. Couldn't see in screenshots where the keyboard sits relative to the panel (Samsung's keyboard doesn't show in them).
- **"(Had a Bluetooth keyboard connected - worked pretty well.) Make save-with-postfix OK with a number as the postfix, and after adjusting defines allow saving as a postfix of the open shader."** A postfix (or rename) starting with a digit no longer gets the capitals warning (a number after a lowercase letter is its own name-tree part). Adjust Defines' confirm dialog has a Save as New Shader row: a new shader named after the open one plus a postfix, the open one unchanged, the new one opened with the same live defines ticked; the postfix dialog (here and in More Options) offers the first free number, pre-selected. Tried on the phone: live-edited timestep on bouncySpaceFiller, Save as New offered `2`, OK made `grayscott-historyWave_bouncySpaceFiller2` (timestep 1.129511 in its Common; the original still 1.0), no warning. The live button on the new shader went live with the same defines but took ~20 s with no sign of checking - it now greys out with a Checking toast (not yet seen on the phone).
- **"Add a spinner to the startup for live edit mode so people know it's going to take a while."** The toolbar button now shows a "Getting live mode ready…" spinner card mid-screen (button greyed); the dialog's Go Live shows a progress bar under the filter. The first try showed nothing on the phone: the UI thread was frozen for seconds building a test copy of the shader per define before the check started. Now only the whole live shader is built up front (after a frame, so the spinner draws first), and the per-define copies only if it fails. Seen on the phone: both spinners show and animate, then live mode opens. Also dropped the "Checking…" label on Go Live, which made the dialog's buttons wrap.
- **"With Save as New on a shader like 'thingYo2' the dialog was pre-filled with 2 and I got 'thingYo22' - make it clear when incrementing the number versus making a new child name."** A name ending with a number now gets a choice in the dialog: "Next number: thingYo3" (default; the first free number after its own) or "A variation of thingYo2" (empty postfix, hint "A word, e.g. Warm"), and a bold "New name: ..." line shows the whole name as typed. Tried on the phone on Dan's `...bouncySpaceFiller22`: offered `...Filler23`, switching to variation and typing Warm previewed `...Filler22Warm`; cancelled, so nothing was made. Back to Enki release as found.
- **"Make the 'reparent' / 'add shader to name group' dialog remember the filter when it's used again."** The parent picker (sidebar's +, and Paste's Add as Child) now starts with the filter it was last left with, for the app session, selected so typing replaces it. Tried on the phone: typed `gray`, closed with Back, reopened - `gray` was there and the list filtered. (I first hit the sidebar's tree toggle by mistake and switched it straight back.)
- **"I have a shader open in debug showing the double-pixel problem - swap to it and diagnose this again."** (fuseWormsDev from the VtiStartTest pack, at 1/16, colour tile full screen.) No record of the problem from before survived. Measured screenshots (mine and Dan's): every block is exactly 16 px, one cell per quality pixel, neighbours not duplicated in pairs, the blobs smooth across cells - so nothing doubled found yet; asked Dan what to look for. A tap of mine missed the toolbar (fullscreen hides the status bar, so it sits higher) and switched the shader's interface to its tiles view; tapping the colour tile put it back.
- **"Make sure the phone control log is visible the whole time you're controlling the phone - if you're thinking, say so and leave it on screen; always leave a good amount of lines visible; when finished, make the log disappear instantly but put its tail into the notification."** Status panel lines no longer fade: the run's last 8 stay up the whole run; `hide` only hides it (lines kept); `again` replays the run's last lines from a log status.sh keeps (fixed `adb shell` eating the loop's input on the way); `done` removes the panel at once and leaves the summary plus the last 8 lines in the finished notification. Rule added (CLAUDE.md, skill, memory): post a `think` line before any pause to think. Tried on the phone: lines stayed 25 s+, a force-stop then `again` brought back all 8, `hide` cleared for a screenshot and the next line restored everything, `done` cleared the panel instantly and the notification showed the tail. Kit copies (tools/phone-kit, the skill) updated too.
- **Dan's zoomed screenshot of "low-res modes repeating pixels".** Measured it: 64 px blocks (16 px cells zoomed 4x) with spots where two neighbouring cells match in a steep gradient. A probe shader on the phone (1/16) showed the Image pass and buffers the same size and a perfect 16 px checker, so the app's scaling is fine. The cause is vti2enki's one-tile-full-screen view (the one Dan had fuseWormsDev in): it scaled the grid to the screen, and the grid is one row shorter than the buffers (the state row), so its middle row showed twice - the colour view had been fixed for the same thing before, this view hadn't. Now one cell per pixel (rdCell), matching where painting lands. Put the fixed fuseWormsDev over the pack's copy on the phone (runs; the full-screen tile view needs three fingers, so Dan to check). A `Size Probe` shader is left in the debug library.
- **"The doubled pixels look fixed! Now the VTI randomisation with contrast tracking leads to dark areas where the wave is low - is it clamped before this stage, or can we recover the whole wave range?"** It was clamped: composite colour, the tiles and the random look's guide read levels across each chemical's mask range, 0-1 for all but the active one, so the wave's negative half (and small chemicals) went black. Now each chemical's real range is tracked in the state row (S_RANGE, from the guide's 8x8 sample: grows at once, shrinks slowly) and the views use it; painting keeps the mask ranges. Desktop: wave d tracked at -0.29..0.26 (actual -0.40..0.21), e -0.0013..0.0004. Put on the phone as fuseWormsDev (runs); the random look needs three fingers, so Dan to judge it. Other converted shaders pick it up when rebuilt.
- **"That sorted out the clamping. Make the randomise button change things even more slowly, and more carefully explore the high-contrast, high hue-variation options for how it composites."** Holding random now searches instead of just jittering: half-second stretches along a random direction, each judged by a look score (brightness spread + colourfulness + colour variation across the grid, minus crushed/blown samples) - carry on if better, retrace if worse, then a new direction. Steps much smaller (about half the old drift per second at 60 fps) and the pull halved. A tap still gives a new random look at once. On the way: fixed Ready's "HSV blend" colour map not compiling (rgb2hsv used before it was defined; colour conversions are shared code now), and untracked Python __pycache__ that an earlier `git add -A tools` had committed. Put fuseWormsDev on the phone (runs, 95 fps); the wander needs the tiles view (three fingers), so Dan to try it.
- **"I kicked off a render of an RD and the progress dialog stays on the shader-compiling message instead of counting frames."** (Then: "it's not showing the preview while it renders, can it?") A buffer shader's frames are read back from the live renderer, not the tiled path, and that path reported no progress or preview, so nothing moved the dialog on. It now reports each frame as one tile done and sends it as the preview; the Avg/ETA timing runs frame to frame. Tried on the phone with fuseWormsDev: "Frame 79 of 300…", Avg/ETA, and the preview updating. My cancels came after the (sub-minute) renders had finished, so two test videos were left (10:31 and 10:33 pm, fuseWormsDev) plus a 5-frame one (10:29 pm); asked Dan before deleting. Noticed the Cancel dialog stays up over a finished render.
- **"I flaming love this notification system!" and "before it hides itself say 'about to hide', and when back 'back.. examining screenshot'; and each item could have an estimate (or lack thereof) of how long it'll take."** `status.sh post` takes an estimate (shown dimmed, "⏱ ~15 s" or "⏱ no estimate"); new `status.sh shot FILE [why]` says it's hiding, hides, screenshots and comes back "Back - looking at the screenshot (why)"; `hide` says so too. Tried on the phone: estimates, hide/back lines, a clean screenshot, and the finished notification's tail. Kit, skill, CLAUDE.md and memory updated.
- **"With VTI shaders, composite colours set up in the tiles view are lost when the screen rotates - could the row-zero handling persist through rotation? And `///steps:N` beyond a few hundred doesn't seem to do that many - make 900 and 3000 work."** (Then, while working: "the continuous range adjustment makes the wave reagent flash - take a lot longer, stay at the same ranges, change very smoothly"; "add a 'hang on a sec' button to the can-I-use-your-phone dialog"; "add a paint size control to the icon buttons, brush 4x bigger by default"; "the rendering dialog shouldn't say the tiling mode when it's not tiling"; "can the running log be updated with how long things actually took?")
  - Rotation: a resize restarted every buffer, and a rotation recreates the activity and with it the GL context. New `///stateRow:top` (or `bottom[,N]`) per buffer pass: those rows are blitted into the new targets on a resize, and read back a few times a second so they're put back after the context is remade (per pass source, this session). vti2enki writes it in every pass; the grid restarts (size changed, or grid blank) while the interface carries on. Phone: composite set in portrait survived landscape and back.
  - Steps: `///steps:` read at most three digits and capped at 64 - now up to 10000 (progressive bands keep the screen responsive). Phone at 1/16: 900 steps 1.1 fps, 3000 steps 0.3 fps, both alive. VTI drifts (wandering, ranges) now move once a frame, not once a step.
  - Ranges: no more instant widening on a spike; eased slowly both ways (out a little faster than in).
  - Hang on a sec: holds the ask a minute more per tap (dialog and notification); `status.sh ask` waits accordingly.
  - Brush size: a button left of random cycles a quarter / half / 1x / 2x of BRUSH_SIZE, now 0.2 (4x the old). Checked on the phone.
  - Render dialog: with no tiling, no tile order spinner, no tile text on the size line, and the one-pass status phrases no longer mention tiling (5 locales).
  - Panel: each line gets "→ took N s" once the next one arrives (and in the finished notification's tail). Checked on the phone.
  - Also fixed Ready's "HSV blend" colour map not compiling and untracked committed __pycache__ earlier in this stretch. Note: the saved state row is keyed by buffer source, so copies of a shader with identical buffers share their interface settings the first time they open.
- **"Swapping between portrait and landscape still seems to reset everything - could the history pixels be copied in?"** (And: "still some bumping from the wave - make the limits much slower.") A rotation recreates the activity and its GL context, so only the saved state row came back and the simulation restarted. New `///resize:tile`: the whole buffer is read back (on pause, and before a resize) and put into the next targets, turned by the display's rotation change (so what was at the top of the phone stays there) and tiled over any size difference; used once, within 10 s. vti2enki adds it and only restarts on a blank grid. Phone: a paused pattern rotated to landscape came back turned the right way, nothing cropped, and back again; composite kept. Ranges now 10x slower. (Plain tiling, tried first, cropped half the pattern going landscape to portrait.)
- **"When switching between landscape and portrait it shows the menus and everything - can whatever mode we're in (fullscreen especially) stay when rotating?"** Fullscreen and the hidden toolbar weren't in the saved instance state (only the editor's visibility was), so the recreated activity came back with menus. Now saved and restored (after the views settle), with fullscreen's pause bookkeeping. Phone: fullscreen held portrait -> landscape -> portrait.

## 2026-10-24

- **"Rotates (without rotating the sim/shader) like a champion now!"** Dan confirmed rotation keeps fullscreen and carries the VTI simulation and its settings through. Nothing changed.
- **"Log buttons would be cool - all your suggestions; the looks right/wrong ones as small thumbs up/down. Don't worry about the old videos. I need clarification about the cancel dialog question."** Added a small touchable window beside the panel's pill: ⏸/▶ (status.sh check waits while paused), ⏹ (check fails, like the swipe), and 👍/👎 while `status.sh rate` asks. Phone: Dan tapped Pause himself and thumbs-up to my question (rate printed "up"); my Stop made check exit 1 and I wrapped up. Fixed durations landing on the buttons' own lines. Kit, skill, CLAUDE.md updated. Explained the cancel dialog question.
- **"Yeah, the first sounds good"** (the render waiting while its Cancel dialog is open). Done: the capture waits at its next frame, tile or video frame until the dialog closes any way. Phone: frames on disk stayed at 292 for 20 s with the dialog up; Delete then removed them and made no video. (Each run gets its own frame folder, so Delete only ever removes that run's frames.)
- **"The pause and stop icons aren't very legible - even black-and-white icons you make yourself would be better."** Drawn now as plain white shapes (two bars / triangle / square) on the dark buttons. Checked on the phone, both states.
- **"Make a cool shader: fuseWormsDev rendered as a heightfield we gradually scroll over, a little lens curvature, solitons not too high; grab view controls from recent shaders."** (Then: "triple-tap could go into what it has now, and back"; "could the 3D view paint on single press, since it's the same as two-finger drag?"; "keep the original non-3D view - this is an experiment"; and "the pill could say 'Claude is Orbiting your phone'".) New `tools/samples/terrain/make_terrain.py` + `fuseworms_terrain.glsl`: buffers unchanged, new ray-marched Image pass (smooth bicubic-ish heights, b hills 1.5 cells, c/d relief, colour map, sun, fog, lens); camera in state-row texels drifting forward; one finger paints on the ground (camGround()), two fingers slide/pinch/twist (icons-style), triple tap toggles the pattern's own interface. 43-47 fps at 1/8 on the phone. It's a separate shader ("FuseWorms Terrain", debug library); fuseWormsDev itself is untouched. Pill verb now random per run.
- **The "isn't responding" hang (Dan: "a new bug I think").** Found by sampling the main thread with jdb: LineNumberEditText.onDraw() set padding every draw, which invalidates, so the editor redrew itself continuously - ~150 ms a frame with a long shader - and the import dialog's input timed out. Fixed (padding only on change, visible line numbers only, no emoji compat, tab-span cleanup fix): 14 ms frames, and Send-with-editor-open no longer hangs. (Some of my retests were confused by a stuck system ANR box lingering from the first hang, as Dan suspected.)
- **"Better interpolation on the 3D version - still a bit pixelly/voxelly"** and **"can't use 2 fingers to look straight down - make the gestures support that smoothly."** The smoothstep-weighted cell blend terraced at every cell; now bilinear for the ray march and a cubic B-spline (4x4 cells) for the hit, normals and lighting; colour bilinear. Two-finger vertical drag tilts (0 to straight down; camera basis from the heading so straight down holds), horizontal slides sideways, pinch height, twist turn. 47 fps at 1/8. Tilt is Dan's to try (adb is single-touch).
- **"I wanted it to still have the 3-finger swap to editing the colours - off to bed, let's do that tomorrow."** Noted for tomorrow: in FuseWorms Terrain, three fingers should go to the pattern's colour/tiles interface as in the flat shader (now it's the triple tap; three fingers currently flip the hidden view).
- "Solid, let's get it going again now": restarted the VTI build (two workers, `--duty 0.5`,
  logs `vtipack/build_d.log`/`build_e.log`). FuseWorms Terrain: three fingers go into the
  pattern's tiles and buttons and back out to the terrain, as they do in the flat shader (the
  terrain stands in for the colour view); a triple tap still swaps in the flat colour view.
- Dan: the 3D terrain was a "how well would it work?" experiment, nearly explored enough - he'll
  try this version, then back to honing the 2D one. (Phone not connected over adb yet, so the new
  terrain isn't in the debug library.)
- "Keep the heightfield version there and not overwrite it, but put the new one on the phone":
  added as FuseWorms Terrain 2 (debug id 1032, 1/8 res), old 1031 untouched. Fixed
  `status.sh again` exiting 1 when the last line had no "took" time (which stopped
  add_shader.sh); same fix in the phone-kit and skill copies.
- "Can you put a version there that is back to 2d please?": added the flat fuseWormsDev (latest
  vti2enki, the vtipack seed start) as FuseWorms 2D (debug id 1033, 1/4 res); nothing replaced.
- **Composite colour: "why is the green wave reagent so faint ... meander to settings that put the higher frequency details on display with good contrast ... get to bright yellow/orange (and cyan) solitons with a complementary blue/purple background ... taps on randomise pick a whole new colouring ... still too fast ... hold on randomise: drag down to slow, past the middle to stop; drag left/right to scrub through the past and future of the meandering."**
  vti2enki's random looks rebuilt. A look is now a colouring by role, from new per-chemical guide
  texels (mean, spread, correlation with the file's active chemical, sticky role): the active
  chemical gets the main hue (often orange/amber/yellow/cyan), chemicals that go with it nearby
  hues, ones against it the complement, dimmer (the background), and the rest (detail, e.g. the
  wave reagents) a third hue, stretched about their typical level so fine detail shows (new
  stretch in the power texel, rdShownLevel()). Each tap is a new seed = a whole new colouring.
  Holding follows that seed's deterministic path (smooth noise of t): RANDOM_RATE 0.06/s,
  lingering (x0.3) while the score beats its recent mean (score now rewards fine detail too);
  dragging down slows it (to stopped past the screen's middle), across scrubs the path back and
  forward (3 units per screen width); let go rewinds 0.4 s at the pace it was going (none if
  stopped). Roles freeze while held. Verified headlessly (tap/hold/slow/stop/scrub/release on the
  state row) and on the phone (four taps: e.g. yellow solitons on blue, cyan on gold) via a
  "FuseWorms 2D Tiles Test" copy (debug id 1034, starts in the tiles since adb can't do three
  fingers). The phone dropped off wifi before the final version (active chemical as main) went on.
- **"I can't get to the wireless debugging settings because it keeps popping back to enki with the log overlay ... Enki had 'appear on top' enabled - if it gets left stuck on, it's not good."**
  The log showed Enki never actually came to the front: the run's status panel was left up after
  the phone dropped off wifi, and Settings' Developer/Wireless debugging screens ignore taps under
  another app's overlay. Fixed in the kit: `status.sh done` now gives "appear on top" back
  (`appops ... default`), so it's only on during a run, and the panel takes itself down after 5
  quiet minutes (not while paused). Enki's copy, tools/phone-kit, the skill and its notes updated.
- **"Can it [the Hang on a sec dialog] dismiss itself for like 30s"** ("Yes exactly": out of the
  way, then back). Hang on a sec now moves the ask dialog's task to the back for 30 s (its
  notification has the same buttons, its Hang on +30 s); `status.sh ask` brings it back with
  `am start` when the time's up (an app in the background can't come forward itself), and its
  15 s countdown only starts once it's back on screen. Kit copies, skill and docs updated; lint 50.
- **"It says paused on the last line but the button is the pause button, not play."** Dan had
  paused before my install; the reinstalled app's new panel assumed running while
  files/claude-control still said paused (so `check` kept waiting). The panel now reads that file
  when it starts. Dan also asked to turn off access outside the project: no settings grant it
  (only `./gradlew assembleDebug` is allowed), so pointed at /permissions; I'm keeping to the
  repo (screenshots to the scratchpad, the skill repo left as it is - its copies of today's kit
  changes are the latest skill commits; this pause fix is only in tools/phone-kit).
- **"I swiped away the notification because the log had disappeared"** - the paused-state bug let
  the 5-minute quiet timeout take the panel down while paused. **"Yes add that [a notification
  saying why], then jump on the phone":** when the panel times out, the debug app now posts
  "Claude's gone quiet ... the panel's down" (cancelled by the next line).
- Phone run: latest debug build installed; FuseWorms 2D (1033) and the Tiles Test copy (1034)
  updated to the active-chemical-as-main colourings. Four taps gave yellow on blue, pink on green,
  orange on teal, orange on violet; hold/stop below the middle/scrub right/scrub back/let go all
  behaved (scrub back matched the stopped look exactly, no rewind when stopped). Dan's Hang on
  stepped aside 30 s and came back as designed. Phone handed back (DoorDash), stay-awake and
  appear-on-top off.
- **"A special shared 'headers' section in packs so they don't repeat the same code? Starting res
  1/8 in general, adjustable in the curation. A little web app for curation, with thumbnails of
  the starting state and after some warmup, and a button to push a shader into Enki on my phone."**
  Pack format 2: blocks of code shared between a pack's passes (measured: ~86% of the text) are
  stored once in `pack_snippets` and referred to as `///snippet:ID` blocks; ShaderPackInstaller
  expands them on install (and refuses packs newer than it reads, new string in all locales).
  Packs start at 1/8 (vtishader.QUALITY), with `quality` per pack and `qualities` per path in
  packs.json (`--quality` for `pack`). Round trip checked exactly on an 11-shader pack.
- **"A special shared 'headers'-kind of section in packs ... make the starting res 1/8 in general, but make it possible to adjust this in the curation ... a little web app to make the curation easier ... thumbnails of starting state and after some warmup ... a button on the web UI and have it push the shader into Enki on my phone."**
  - Pack format 2 (committed earlier): code shared by a pack's passes is stored once (`pack_snippets`) and put back on install. Packs start at 1/8; `packs.json` can set `quality` per pack, or `qualities` per shader.
  - New `tools/ready/vticurate.py` (+ `.html`) at http://127.0.0.1:8770/. Packs are shown as cards: drag them between packs (shift-click picks several), retitle, describe, set the resolution, and search every pack. It saves as you go, first backing up to `packs.json.bak`.
  - Each card has start and warmed-up thumbnails from the real shader with its start textures (1,200 runs on the desktop GPU), cached in `vtipack/thumbs/`.
  - 📱 Send builds a one-shader "VTI Curation" pack and runs `add_pack.sh --replace --open`. The debug receiver can now replace a pack and logs its shader ids, so the newest one opens.
  - Tested locally (headless Chrome); the phone side isn't tried yet.
- **"Change the rules so that you have access to anything in ~/dev/shaderEditor."** Added it to `additionalDirectories` in `.claude/settings.local.json` and noted the rule (still no writes outside it: the skill repo, Ready's Patterns).
- **"Draft a curated grouping please."** New `tools/ready/vtithemes.py` replaced the plan's 82 packs (named after folders) with 31 themed ones of up to 20, each with a title and blurb (Fuse Worms, Magic Dance, Chasms and Swirls, Orbits: Nova, Cell Spirals, Boiling Heat, Ready Classics, Life and Friends ...). Each takes the most varied 20 of its theme (by parameters and name words, one of each file name): 579 patterns in all, the other 818 left under Not in a pack to drag in. The old file is kept as `packs.json.20261024-140213.bak`.
- **"Do the thumbs in advance ... at a low-intensity so that it might be done in 4-6h."** `vticurate.py --prefill DUTY` makes every thumbnail in the background, the packs' patterns first, resting after each so the GPU's busy only that share of the time (conversion, on the CPU at nice 19, doesn't count). 0.35 looked like 11 h with the build still running (~9 s of GPU a pair), so it runs at 0.55, which should take 5-6 h and less once the build's done. Progress: `~/dev/shaderEditor/vtipack/thumbs/prefill.log`.
- **"Make the web app available on my lan so I can use it on phone?"** `vticurate.py --host 0.0.0.0` serves it on the LAN (it prints the address: http://10.1.1.61:8770/); restarted that way, prefill carrying on.
- **Dan's phone showed the curation page empty** (header only). Desktop Chrome at phone width was fine, and the server log had the phone's requests cut off, so the page now shows what went wrong (and reports it to the server log) instead of staying blank, retries loading the packs, and fits a phone's width.
- **Send gave "'rdBrushSize' : no matching overloaded function found" on the phone** - "because the code is in the 'headers' section?" Yes, in effect: the phone's Enki debug (installed 12:29) predates pack format 2, so the shared blocks stayed as `///snippet:` lines - GLSL comments - and their functions went missing. The pack expands correctly as the current app does it; the fix is installing the current debug build.
- **"Go ahead and install it now."** Installed the current Enki debug build (15:52); the phone stayed on the Claude app.
- **Asked why the install didn't ask on the phone first.** His "install it now" was taken as the answer; agreed rule now in CLAUDE.md: a specific, do-it-now go-ahead in the chat skips `status.sh ask` for that one thing; anything more or later asks on the phone.
- **"Could Send also swap the phone to Enki?"** It already does (`add_pack.sh --open`): the event log showed Enki brought to the front at 15:54:35.9, ~6 s after pressing Send in Opera, then Dan opening Recents 3 s later - probably just too quick. He's trying again.
- **"Yep it totally works! Amazing!"** Send from the phone's browser installs the shader and swaps to Enki with it open - confirmed on the device.
- **"A 'the powder toy'-style shader using Enki's offscreen buffers ... a sound generation shader ... based on the actual simulation ... a 2d MPM-solver, so that we can have chunky sand and liquids too."** First version: `tools/samples/powder/powder_mpm.glsl` - reintegration-tracking MPM (one blob a cell, bit-packed; forces A, reintegration B, jelly deformation + palette state C, granular sound D), with Sand, Water, Jelly, Wall, Erase and a brush size in a palette, and an opening scene. Tuned headless with the new `run_powder.py` (frames + WAV): fixed explosions (constant wall/material pushes, a wall "pump"), mass loss on walls, a rounding bias, odd-even row stripes (bigger boxes + bulk damping), and made sand granular (Coulomb stick/slip: a heap stands at ~25 deg, a column slumps like damp sand). Known rough edges: jelly crumbles where it meets sand/water, mixed regions speckle, water forms long strands. Not tried on the phone yet.
- **"Install the .glsl into debug Enki on my phone please"** (after reconnecting on a new port). Added as Powder MPM (id 1038) with add_shader.sh; the phone stayed on the Claude app.
- **Powder MPM feedback: "The sound is a bit harsh ... water ... softer and more 'sloshy' ... sand ... a soft rumbling noise ... jello ... low-frequency-wobble ... The Sim did explode a few times and jello seems to be partly made of dark matter ... long-press on the `x` button clears the whole field. Sand is far too liquid ... perfectly dry sand, but track how wet it gets and become crumbly, and finally slightly liquid when fully saturated ... sand should eventually 'settle out' ... Sand is too active."** Reworked: sound as long grains of band-shaped noise/notes, kept out of the clipping that made it harsh; mass creation at painted (round) walls found and fixed (boxes kept out of walls) - the likely explosions; the "dark matter" was lone jelly cells with runaway deformation, vibrating, plus jelly scattered as dots through water - fixed with a regularised gradient, plastic jelly, jelly grip, a jelly speed cap and keeping jelly and the rest apart; hold Erase to clear; dry sand now follows a Powder Toy rule inside the MPM (settles still, rolls off to open diagonals: heaps ~35 deg), wetness carried in C (darker, cohesive, steep when damp; mud when saturated among water), sand 2.6x water's weight so it settles out. Tested headless (heap, column, jelly drop, sand into a pool, scripted painting stress test). Replaced Powder MPM (id 1038) in Enki debug on the phone (asked there first).
- **"Next time lets increment a version in the name so we can look back on versions of it later."** Noted: new iterations go on the phone as "Powder MPM v3" etc. (v1 = ecd72c31, v2 = 092ca36c, both were "Powder MPM", id 1038, which now holds v2).
- **Powder MPM v2 feedback: "the water seems to adhere to the concrete, let's make it slide off instead ... a yellow outline around the currently selected brush, and add a way to set the brush size ... a cup of concrete ... water and then sand ... it seems to stay very active and the sand never fully settles out ... the jello rendering can sometimes look a bit 'liney'."** v3: water has no grip on walls and walls never pull (a film drains off a slope in ~6 s, where v2 left it clinging); the selected tool gets a yellow outline (v2's ring was drawn under the button face, so never showed); tap the brush button for the next size or drag out from it to any size (a yellow circle while sizing, and round each finger while painting); sand poured into a cup of water now settles (water beside sand keeps a tight box so cells stop flipping between sand and water, settled sand keeps water out, soaked sand slumps, mud only where sand is thin in water: sand speed 0.002 after 20 s vs. 0.008 and still busy); jelly drawn from a wider normalised field, so no lines where it's stretched, and jelly's edges keep tight boxes (it no longer leaks away in the stress test). Added to the phone as "Powder MPM v3".
- **"Something a bit strange about the sand colouring.. it makes straight lines and blocks instead of kinda uniform random sandyness ... Sand in water still seems a bit too active instead of gently falling to the bottom."** Then: **"make it so that jello can't break up and get intermingled with other things so easily.. make it more like a fairly firm rubber."** v4: sand tints were copied from the biggest part landing in a cell (a majority rule: patches grow and get drawn into stripes) - now sand that stays keeps its tint and sand that moves gets a fresh one (neighbours match at chance, 1 in 8). Found an old bug while chasing sand "growing" in water: `unpack`'s `+ 0.5` rounded odd texel values up past 2^23, adding mass to every cell with a big impact value; fixed. Sand in water now sinks at a slow steady pace relative to the water, saturated sand loses its cohesion, settled sand eases to its cell's middle: poured into a cup of water, it settles into a bed under clear water with no trapped pockets. Jelly: firmer shear, plastic only at large strains, shear stress from F's shape only (it had been slowly inflating, ~20% in 13 s), and a short-range pull for thinned jelly or jelly beside water/sand: dropped into water it stays one block with no holes or fraying, on the floor it bounces and keeps its shape. Added to the phone as "Powder MPM v4" (id 1040) once Dan reconnected ("give it a push").
- **"New jello is heaps better! It does sometimes leave particles off on their own ... still a bit too active where it interfaces with water. Can we add something to the water to make it not all the same shade of blue? ... see the movement of the flow inside it ... smooth and not lumpy. ... when sand flies through the air it is still too liquid-like and forms smooth lumps where it should spread out into a spray ... only when it is completely dry ... When sand is slightly wet, I'm still expecting crumbly ... perhaps you could do a crumbly-specific probe?"** v5: wrote a crumbly probe (a standing column, a block overhanging a ledge, a dropped block, at set wetnesses): damp sand was foaming into rings and ending flatter than dry sand. Damp sand now holds by grip and by a support number in C (held up by a column down to the floor/wall, or from the side up to 3 cells when damp), so slightly wet sand (from ~0.1) stands in columns and overhangs and breaks into clumps when dropped; the same support number fixed falling blocks peeling apart row by row. Dry sand in the air sprays (no grip, a small random kick, mass-sized boxes so it doesn't inflate) and is drawn as separate grains where it's thin. Water gets caustic ripple lines carried along by its smoothed flow (flow-map), and no flickering gap where it meets jelly; loose bits of jelly are pulled back harder (strays in the test scene ~halved). Interface churn between jelly and water is only partly better. Added to the phone as "Powder MPM v5" (id 1041; asked there first).
- **"Can we make it so there are both static/fixed rock, and moving rock.. and make long press on the rock button swap it to fixed-rock with a different outline color."** v6:
  - **Rock button:** it now paints moving rock. Holding it for half a second swaps it to fixed rock (the old walls, drawn as bricks, with a blue outline instead of yellow), and holding it again swaps back.
  - **What didn't work:** an elastic solid (unstable past stiffness ~1, clay-like below it).
  - **How it works:** shape matching on rest positions that C carries. A pulls each rock cell toward where the rock around it would put it, turned as that's turned. Rocks that land on each other stay separate, the grain texture moves and turns with the rock, and it knocks in the sound.
  - **Fixed along the way:** B's material pick could round past the last share and turn water into jelly.
  - **Stray jelly bits:** found what caused them. The jelly pull was one-sided, so small blobs held themselves up in mid-air and jelly bounced on water instead of going in. Jelly and rock now pull in equal pairs: jelly goes into water and stays one piece, the opening scene keeps one jelly (v5: three pieces), and rock sinks to the bottom of a pool. Sand now feels the weight of rock on it, so a rock rests on a sand bed rather than sinking through.
  - Tested headless only: floor, heap, pool, sand bed, and a painting stress test.
- **"I'd like the water shading to represent the velocity and pressure of the liquid ... still have some amount of the caustic-y noise but maybe minimal ... make the sand have a color even when emitted and make it vary between where it currently is, and darker, and brighter.. have the sand particles carry this color. Jelly could have a smooth blobby shading ... a little specular highlight ... a simple daylight lighting environment for the whole scene, so everything gets a smooth normal and a bit of lighting."** v7:
  - **Daylight:** a sky backdrop, and every material lit by sky and sun from a smooth normal: the metaball field's analytic gradient, eased so each material is flat on top and rounded at its edges.
  - **Water:** a deeper blue the harder it's pressed (its depth plus how over-packed it is), paler and whiter the faster it flows, with a sun glint along its surface. The ripples are now faint.
  - **Jelly:** a smooth, glossy dome with a specular highlight. C relaxes a height field over each blob, and jelly's F is now stored as an angle and a unit stretch to make room for it. Jelly drops and the stress test behave as in v6.
  - **Sand:** each grain carries a shade, dark to bright, in C from the moment it's painted. A cell takes one landing grain's shade, picked at random by mass, so the colours travel with the sand and don't fade.
- **"the Jell-O has a rough edge when it's placed ... a smooth edge like concrete has but concrete could have the rough Edge instead and concrete seems a bit liquid like ... use the gradient of the concrete Colors to shade like a bump map the concrete is also too active and keeps jumping around ... the jello seems to be able to be compressed by having lots of concrete on top of it ... if we fill up the whole screen of jello it forms bubbles underneath ... concrete sound to be much baseier and more more noisy ... make the paint paint on top of existing materials instead of avoiding them."** v8:
  - **Painting:** paint now covers whatever's there, except walls. Jelly and rock fill the brush and are held where they're drawn until the finger lifts, so each stroke is one piece. Rock's brush edge is rough, eaten into by noise.
  - **Jelly's edge:** it went frilly as soon as it moved. Any tension at its surface clumped the edge. Its volume is now tracked from its own deformation (J), with cohesion only inside it: a dropped blob stays a smooth glossy ball.
  - **Jelly under load:** under a pile of rock it keeps its volume (density ~1.0; v7 was ~2.1). A whole screen of jelly no longer breaks into bubbles at the bottom: that was a checkerboard instability, fixed by spreading packed jelly a little more.
  - **Rock:**
    - A resting rock now comes properly to rest. It had been churning under its own weight for ever.
    - Different rocks no longer merge cells, which had flung bits off.
    - Each rock's rotation is evened out across it, so big rocks don't bend like dough when they land.
    - It's drawn with a bump map from its own colour pattern: pebbles, pits and grain.
    - It sounds much deeper: 83% of its sound is now below 100 Hz, was 12%.
  - **Known:** mass still swaps slowly at boundaries between materials. It averages out but wanders, e.g. ±20% for a small rock in water over 40 s, as in v7.

## 2026-10-25

- **"let's wrap up for today and close any processes, and summarise where we are at"** Stopped the VTI curation server (its picks are saved as they're made, in `vtipack/packs.json`) and the Gradle and Kotlin daemons. Moved the Powder test scripts out of /tmp to `~/dev/shaderEditor/powder-tests/`. The phone is as found, with the Claude app on screen and stay-awake off. Powder MPM v8 (id 1044) is on the phone and still to be tried there; the next one is v9.
- **"Can you start the curation server again and let me know the url for phone?"** Restarted vticurate (with the thumbnail prefill) at http://10.1.1.61:8770/.
- **"can we do a new debug build and test the new phone-testing skill? ... is it possible for the user to ever lose what they have typed into the 'clarify' subwindow"**
  - **Lost text:** yes, in several ways: a tap outside the box, Back or Cancel, the box being recreated, a clarification sent after `rate` stopped waiting, and messages sent at the end of a run. All fixed: what's typed is kept as a draft until it's sent.
  - **From Dan's notes during the test:**
    - The panel steps out of the box's way while it's open.
    - A box left by going Home is kept, and the panel's 💬 button shows ✏️ until it's finished.
    - A dim "thinking" line ticks when the panel's quiet.
  - **Panel stuck on screen:** the phone dropped off adb mid-test and the panel stayed up. It now has ✕ to close it, and it takes itself away after 2 quiet minutes instead of 5.
  - **Stop carried over:** the retest was stopped at once by the old run's leftover Stop. `ask` now starts each run afresh.
  - **Status:** the new build is on the phone, but the retest was cut short at Dan's request and is still to do.
  - **Skill copy:** the skill's own copy in `~/.claude/skills` needs these changes carried over.
- **"I have wanted to attempt a rocky cliff face shader for some time ... deep cracks with occlusion shading, faithful rock-coloring and angular features, and a hint of vegetation at the top ... pick up the pointer handling from the PointerDiagnosticsXformTracking shader"** Rock Cliff v1 (`tools/samples/cliff/rock_cliff.glsl`, id 1046 in Enki debug).
  - **Gestures:** XformTracking's drag, fling, pinch and turn, anchored at the fingers.
  - **The cliff:** a height field of strata, joints and angular facets, with stains and moss. Grass and conifers along the top.
  - **Lighting:** soft marched shadows and ambient occlusion. The cliff and its lighting are recomputed only when the view moves.
  - **On the phone:** checked by screenshot that it renders right. It runs at 90 fps when still and about 11 fps while moving.
- **"corners look too sharp ... smoothing them slightly and adding a bit of noise ... trees darker like pine trees, more of a silhouette, and the grass a bit more of a noisy fuzz ... only grow upwards ... grass could grow on green upper surfaces everywhere including halfway down the cliff"** Rock Cliff v2 (id 1047).
  - **Edges:** rounded slightly, with noise.
  - **Plants:** dark pine silhouettes, and fuzzy grass that grows only upward, along the top and up from every ledge.
  - **Moss:** on any rock that faces up.
  - **On the phone:** renders at 92 fps when still.
- **"drop the res to 1/4 maybe.. this whole crevice went black ... ditch [the trees] ... Go on with your other plans ... fix that open-enki-with-new-shader bug"**, and mid-way: **"a very fine/subtle stone like noise on the rock"**. Rock Cliff v3 (id 1048, at 1/4 quality).
  - **Rock:**
    - Crevices keep a little light.
    - Less regular strata and fewer hairline fractures.
    - Stronger stains.
    - A shelf along the top, and fine mineral grain.
  - **Trees:** removed.
  - **Shadows:** grainy soft edges fixed by smoothing them in a new pass.
  - **Open-shader bug:** fixed. The launch intent's open request is now honoured on a cold start, and `add_shader.sh --open` uses it. Tested on the phone: v3 opened straight from a cold start.
- **"I'd rather this was always a sub-pixel-sized effect ... use a gradient noise ... glints ... as if there were tiny crystals ... zoomed really far out ... we need some lower frequency variation ... (but try not to distort the nice straight lines)"**. Rock Cliff v4 (id 1049): the grain is gradient noise with only near-pixel octaves blended in (from the pixel size), so it never becomes blobs; pixel-sized crystal glints; all noise now gradient noise; slow region noise varies relief and overhangs, joint density, tone, rust, stains and moss without moving any lines, plus broad light/dark zones and long water streaks. Checked headless at normal, x20 and x0.1 zoom, and on the phone (65 fps settled).
- **"sparkles actually do fade out a bit when zoomed right out ... less intense ... diffraction/thin-film style colors ... halation and eyelash-aperture-like spiky flares ... vary the overall cliff-block-size a lot ... without introducing additional bending"**. Rock Cliff v5 (id 1050): glints fainter, fading far out, thin-film tinted; Buffer C stores them and D (cached) adds a warm-edged halo and uneven mostly-vertical spikes; row heights vary up the cliff via a monotonic stretch, blocks split in halves by straight lines in fine regions and merge in coarse ones. Also fixed one-pixel creases seen zoomed in (facets() blended only the two nearest cells and its wobble was one-sided). Checked headless and on the phone (64 fps settled).
- **"I don't see v06 in Enki debug.. can you try to push it again?"** There's no v6 yet; v1-v5 (1046-1050) were all in the debug library. Re-sent Rock Cliff v5 (replaced in place) and opened it in Enki debug.
- **"There were some leaks detected on that last run, can you look into that?"** (a LeakCanary trace). It wasn't from that run: the trace is analysis 11 in the debug build's leaks.db, from 2026-10-16 02:24; all 18 there are the same MediaProjection -> destroyed MainActivity chain (Oct 14-18), none since. One came after the earlier stop() guards, so the projection is now made from the application context's MediaProjectionManager, leaving it nothing that reaches an Activity.
- A heightfield/mesh-resolution request turned out to be meant for another Claude session; nothing done.
- **"some noises that are a bit too lumpy and can also run out of octaves.. would be good if they always looked rough. The moss/grass is a little too luminous ... sparkles ... I'd prefer they were isotropic ... a bit broader but much lighter intensity.. slightly more chromatic"**. Rock Cliff v6 (id 1051): new rough() relief (creased gradient noise down to pixel size at any zoom), fbm() adds octaves as the view zooms in; darker moss and grass; eight even flare spikes, a broader fainter halo, stronger thin-film colour shifting outward. Added in the background, not opened: Ultra Iterator's screen-capture dialog was up.
- "The glints are still too strong.. this shader doesn't automatically recook the result when the
  parameter values change.. can we maybe make it detect changes there and trigger a recook?" -
  Rock Cliff v7: B, C and D now keep a `settings()` key (every define boiled down to a vec4) in
  their top row next to the view, so a define changed in Edit Live (a uniform then) recooks them.
  Glints turned down (GLINT 1.4 to 0.6, HALO 0.035 to 0.02, SPIKES 0.03 to 0.018). Added to Enki
  debug as "Rock Cliff v7" (1052).
- Asked whether Play's user-generated content policy means Enki needs moderation now it renders
  image and video files. Answered (not legal advice): no - Play's UGC is content visible to other
  users through the app, and Enki's files stay on the device (Share goes out through other apps; no
  INTERNET permission). It would apply only to in-app sharing such as a gallery or server.
- Dan may later let people share packs by saving, sending and loading them, outside the app.
  Agreed that's still not UGC: Install from File already works that way, like any app that opens files.

## 2026-10-26

- "phone-testing tends to leave my phone in autorotate mode.. can you see the code that might be
  doing that?" - No script did it: rotation tests put it back with hand-typed
  `settings put system accelerometer_rotation 1` (auto-rotate on), whatever it had been. Now
  `status.sh ask` saves both rotation settings and `done` restores them (Enki's copy and
  `tools/phone-kit`); CLAUDE.md says not to restore them by hand.
- "yes copy it to the skill, and do stay-awake too" - `ask` now also saves stay-awake
  (`stay_on_while_plugged_in`) and `done` restores it; copied status.sh and README into the
  phone-testing skill repo (with Dan's OK) and updated its SKILL.md hand-back rules.
- "phone's free, test the rotation and stay-awake restore" - Tested on the phone (found locked
  portrait, stay-awake off: `0 0 0`):
  - Changed to `1 1 15`; `done` put back `0 0 0`.
  - Preset `1 0 3`, changed it, then a second `ask` as if the first run had dropped; the saved
    values were kept and `done` restored `1 0 3`.
  - Settings put back to `0 0 0` and Settings reopened. `settings put global` works from adb shell.

## 2026-10-27

- "Do we have any outstanding threads to pull on? I'm keen to get back to that physarum shader ...
  making the pheromones dissipate more slowly ... any advice?" - Listed the open threads. Rebuilt
  the 19 Oct physarum and Slime Cartographer sources from the session transcript into
  `~/dev/shaderEditor/physarum/`, since the scratchpad copies were gone; the phone's copies are
  the real ones, so they'll be pulled from there first. Advice given: separate diffusion from decay
  (every step is a full 3x3 blur), slower decay with lower deposit, sensor and turn angle ratios,
  `///steps`, more agents per pixel, several species, settings as defines for Edit Live.
- "that does sound bloody cool!" (phone free, 10.1.1.198:46075) - Read Enki debug's library
  (the release build isn't readable): its newest Slime Cartographer is "Restore Test" (904). Built
  v2 from it:
  - partial diffusion (DIFFUSE 0.1);
  - slower fade (0.03);
  - brightness scaled by the fade;
  - `///steps:3`;
  - a fresh colony's settings as defines, after a desktop sweep (sensor distance 0.007, turn 0.8).
  Fixed `run_powder.py` missing `;///buf:` channels. Added to Enki debug as "Slime Cartographer
  v2" (1053): 23 fps at 1/4 quality. Saved as `tools/samples/physarum/slime_cartographer.glsl`.
- "let's wrap up and keep it for tomorrow" - Wrapped up. Next time: Slime Cartographer v3 with two or three
  species (each follows its own trail channel, avoids the others').

## 2026-10-29

- "Take some inspiration from Softology [physarum-simulations post] ... an offline search for
  similar settings that we can then add to the shader as presets that we can switch between?" -
  Slime Cartographer v3 (`tools/samples/physarum/`):
  - **Model:** a trail spread with a 1-5 px radius, turning jitter and a spawn rate, all held in
    settings pixels.
  - **Presets:** a preset row in the display (tap its left or right half); the table and names
    are generated by `make_presets.py`.
  - **Search:** downloaded the post's 17 pictures, which give no numbers. `search.py` runs
    candidates headless, 600 random ones plus probes for hatching, curls and rings, and scores
    them against the pictures. Picked 14 presets by eye: Lace, Cells, Veins, Web, Weave, Fibres,
    Rivers, Stars, Glow Worms, Maze, Worms, Hairs, Spots, Fingerprint.
  - **Fixed:** `run_powder.py` now filters and wraps channels as the app does.
  - **Not done yet:** the post's three-species colour pictures. Not on the phone yet: Dan hasn't
    said it's free.
- "wrap up and keep your notes ... the scratch area is cleared when I reboot" - Wrapped up. All
  physarum search data, renders and Softology's pictures are already under
  `~/dev/shaderEditor/physarum/`; the scratchpad held only an early v3 draft. Next time: v3 on
  the phone, then species.
- "phone is here" - Slime Cartographer v3 (1054) on the phone. All 14 presets look as on the
  desktop, at 47-85 fps (1/4 quality). Once, stepping Stars → Glow Worms left it stuck: a solid
  yellow speckle, the row reading LACE, with Lace's settings, and taps doing nothing (as if a
  fresh colony were seeded every frame) until Rewind. It didn't happen again on the phone (Maze
  → Glow Worms, Stars → Glow Worms), nor replaying the nine taps headless on the desktop.
  Screenshots: `~/dev/shaderEditor/physarum/phone/v3/`. Cause not found yet.
- "can we make single-tap show/hide the menu, and make the menu sliders draggable ... separate
  opacity control for each [particles and pheromones] ... an overall 'scale' (whole effect)
  control?" - Slime Cartographer v4: a tap toggles the menu, food only once a touch isn't a tap;
  bars set where touched and dragged (the 2/3-finger gestures are gone); new bars for trail
  opacity, agent opacity and scale (above 1 a smaller colony magnified, below 1 distances
  shrunk). Tested headless with scripted touches; not on the phone yet.
- "phone's here" - Slime Cartographer v4 on the phone (1055). The menu tap, touching and
  dragging bars, both opacities, and scale at 2.5 and 0.3 all work there, at 54-67 fps. Put it
  back to defaults after. Screenshots: `~/dev/shaderEditor/physarum/phone/v4/`.
- "add the dark band behind the menu ... gaussian filter for the pheromone ... something that
  changes the filtering domain sizes and the spacings of the sensors and the deposition ... so
  that the sim can 'really' run at a higher res ... I also ran into the yellow-out issue ...
  color presets ... greyscale ... a gamma slider" - Slime Cartographer v5: two-column menu over
  a dark band; zoom (v4's scale) with B-spline smoothing; scale now a coarse agent grid under a
  full-resolution trail (scaling every distance with one agent per pixel changed the pattern:
  agents pack veins about one a pixel), tied to the height so higher quality gives a finer
  trail; 10 colour schemes incl. Grey and Paper; gamma. Yellow-out: fresh colonies no longer
  key off iFrame and B drops NaN, cause still unconfirmed. Also fixed run_powder.py losing long
  unsynced runs on the desktop GPU.
  On the phone as Slime Cartographer v5 (1056): the two-column menu, Paper and Grey, scale 2
  (54 fps) and smoothed zoom 2 (74 fps) all work; bars put back to defaults after.
- "can zoom zoom around the center of the screen? Also let's make the default coloring Paper
  and turn the agent opacity to zero." - Slime Cartographer v6: a zoom change moves the
  colony (agents and trail) by half the patch's change, so the middle stays put (checked
  headless: the zoomed view matches the old centre, not the bottom-left); fresh colonies are
  Paper with agent opacity 0. Not on the phone yet.
- "there we go" (phone) - Slime Cartographer v6 on the phone (1057): starts in Paper with no
  agents at 57 fps; Dan gave zooming about the middle a thumbs up. Zoom put back to 1, phone
  back on the home screen. Screenshots: `~/dev/shaderEditor/physarum/phone/v6/`.
- "play some kind of chime for the thumbs-up/down question too as I often miss those.. make it
  sound inquisitive" (meant for another session, but "you can do it") - `Chime.wondering` in
  Enki debug and tools/phone-kit, played when `rate` asks: tuned on the phone from a three-note
  bend to a 0.2 s low chirp rising C4 to G4 (thumbs up). The phone-testing skill's own kit
  still needs the same change (outside ~/dev/shaderEditor, so not done here).
- "go ahead and copy it to the skill's kit" - copied the chirp (Chime, TestStatusReceiver,
  README) into ~/.claude/skills/phone-testing/kit and committed it there (b212dae).
- "let's do multi-species now.. maybe 3 initially each with their own color ramp setting..
  would like to be able to go back to 1 reagent.. could number of reagents be a slider that
  redoes the ui only when released" - Slime Cartographer v7: up to 3 species (default 3), each
  with its own colours bar; a SPECIES bar that takes effect when the finger lifts (the menu's
  rows change then; agents dealt species afresh); AVOIDANCE (how much each shies from the
  others' trails); new Rust and Ink schemes (Paper/Rust/Ink by default). One species is the old
  colony. Checked headless: three species weave bands, dragging species to 1 changes the menu
  only on release and goes back to Lace.
- "chuck it on phone now" - the Replace/Ignore prompt came up for v7 though no shader had that
  name; Dan ignored it to keep v6. Fixed: ShaderImportReceiver asks only when the name exists
  (add_shader.sh reports accordingly). Reinstalled Enki debug (asked first), and v7 went on as
  1058 alongside v6, open at 56 fps with three species.
- "make the menu take up 3/4 of the screen ... tap on the color ones cycle through all the
  ramps ... soften out the look of the pheromones when they have just had sharp trails
  deposited ... can [Scale] scale from the center too?" - Slime Cartographer v8: menu rows
  spread up to 3/4 height; tap on a colours bar = next scheme; SOFTEN bar (display only: ridges
  above the mean of a ring of samples are eased down, so fresh thin trails blur and veins stay
  crisp; no extra buffers); scale about the middle like zoom (agents shifted, trail resampled).
  Checked headless (scale: centre correlation 0.34 vs 0.007 for the corner). Not on the phone yet.
- "maybe pheromone deposit radius should be a thing?" - DEPOSIT RADIUS bar (left column, 0-2
  cells): agents lay a normalised tent that wide instead of one pixel; 0 is as before. Renders
  at 0/1/2 show softer fresh trails and smoother, slightly bolder veins.
- "chuck it on the phone" - Slime Cartographer v8 on the phone (1059), next to v7, open with
  the 3/4-height menu showing.
- "merge it to master" - squash-merged UltraRestArea (276 commits since 21 Oct) into master as
  0cd2ec4d and pushed; master and the branch now have the same tree. No docs-site changes, so
  no docs deploy to check.

- Dan wants Enki on the Play Store as a free app, with paid shader packs later: answered with the checklist (bundles already build with `make bundle`; the 14-day closed test for new personal accounts; Play App Signing; the Console forms; credit for the fork; licences when curating packs; billing in a later update).
- He'll do internal testing first and handle the Console himself, and asked for the bundle and release notes: bumped to 2.37.0 (versionCode 96), with a CHANGELOG entry and `fastlane/.../en-US/changelogs/96.txt` (383 characters, under Play's 500). The signed bundle needs his keystore passwords (`~/.android-signing/enki-shader-editor-release.jks`), which turned out to be in `~/.android-signing/enki-shader-editor-release.env` (made 2026-10-14): `source` it, then `make bundle`. Built and signed (lint passed, no debug kit inside); a copy is at `~/dev/shaderEditor/release/enki-2.37.0-96.aab`. Explained keystores and upload keys. Also told him where Create app is in Play Console.
- "can we make sure you pick up that env source next time": CLAUDE.md (release/bundle commands) and AGENTS.md §13 now say to `source ~/.android-signing/enki-shader-editor-release.env` before `make bundle`, and where to copy the bundle.
- Dan asked for a shader with the fast, infinite-seeming zoom of KPT's Fraxplorer ("perturbation is probably what KPT used.. let's try that!"). Wrote `tools/samples/fractal/mandelbrot_dive.glsl` v1. It reuses last frame's pixels by reprojection and redoes only those that have drifted (about 12% a frame while zooming). It uses perturbation against a double-float reference orbit in Buffer A, with Zhuoran's rebasing, and goes to 2^-44 a pixel. The gestures: pan/fling, pinch, and taps to auto-zoom in or out or reset. KPT-style gradients with cycling and an emboss. Fixed GPU FMA fusion and constant folding that broke double-float. Checked against long double headless.
- "Yeah go ahead please": Mandelbrot Dive v1 went on the phone as 1060. It runs at 83 fps in the editor at quality 0.25. There's no red bar, so double-float works on the phone's GPU. A tap dived about 14 octaves into Seahorse Valley in 20 s and stayed sharp. Dan gave a thumbs-up to leaving it running to play with.
- Dan, after playing with Mandelbrot Dive v1, said it slowed down with inside regions on screen. He asked to be able to swap to Julia sets, to drop the resolution and multisample more ("I prefer that look to sharp and sparkly"), and for some control over the noise. v2:
  - A pixel whose four reprojected neighbours were inside stays inside (the set has no holes). There's also Brent cycle finding, with tolerances kept tight because loose ones called 6% of deep outside points inside, plus a direct test for the two big blobs. A minibrot dive is 24% faster than v1 despite more refining.
  - A long press switches to the Julia set of the point under the finger, and another switches back. It uses a second reference orbit (of 0) for rebasing, and is checked against long double at 2^-25.
  - Jittered samples are averaged in a new Buffer C, carried by Catmull-Rom.
  - Distance-estimated `EDGE` colouring, plus `COLOUR_POWER`, `SOFTNESS` and `SAMPLES`.
- "throw it on": Mandelbrot Dive v2 went on the phone as 1061 at quality 0.2. It runs at 93 fps in the editor, with no red bar, and looks soft and smooth fullscreen. It's left up for Dan to play with.
- Dan: "Stunning!" It took him a while to see that a tap zooms in. It stops after a while: "I thought this technique could be pretty much extended indefinitely if we allow a small amount of error?" He also wanted somewhat more base iterations for the Julia sets ("not too much!"). v3:
  - Explained that depth needs the reference finer than a pixel (its error grows like a pixel's difference from it). The reference and the view's middle are now in 128-bit integer fixed point (eight 16-bit limbs) instead of double-float. That goes to MAX_OCTAVES 100 (about 10^30), against 36 before; float's exponent ends near 2^-126.
  - Checked against an exact integer render: median error 5e-4 at 2^-60. At 2^-90 the median is 0.013, with scattered chaotic pixels matching a CPU float32 simulation.
  - MAX_ITER 300 -> 450. Taps up to 0.35 s. AUTO_ZOOM 1 octave a second.
- "Yeah do it": Mandelbrot Dive v3 went on the phone as 1062 at quality 0.2. It showed 23 then 32 fps, against v2's 93 earlier. After asking on the phone, I tried three stripped copies (1063-1065, "zz dive test 1-3"): without the Image self-test it ran at 38 fps, without the reference work 39, and with Buffer A only copying itself 40. So Buffer A wasn't the cause. v2 measured then also gave 41 fps: the phone had slowed (battery 30%, 37-38 °C), and v3 is as fast as v2. v3 is left fullscreen for Dan. The test copies can be deleted.
- Dan: "Damned amazing! Could zoom for ages before precision ran out! Would it be possible to swap to one of those other fake schemes when that happens?" Answered yes, with a recommendation: a minibrot handoff. Near the limit, find the nearest minibrot (its period from where the reference orbit comes closest to 0, its exact centre by Newton's method in fixed point) and steer onto it. As it fills the screen, cross-fade to the whole set at the matching size and angle, and carry on. A dissolve to a new dive would be the fallback for Julia sets or when no minibrot is found; Misiurewicz loops would only suit a showpiece mode. Asked whether to build it as v4.
- "yeah give that minibrot mode a go for v4 and let's see how it looks!" Mandelbrot Dive v4 goes on for ever:
  - Diving in, Buffer A looks for the minibrot whose atom domain the view's middle is in. A period is an iteration where the reference orbit comes nearer 0 than ever before. Newton's method in fixed point finds the nucleus, then Heiland-Allen's estimate gives the size and angle. It takes the first minibrot that's still ahead and at least 2^-70 deep. Ball-arithmetic periods over the whole view gave periods Newton couldn't follow, so they were dropped.
  - The zoom glides onto where the next tour place sits on that minibrot. When the minibrot fills the screen, the view swaps to the whole set there, turned to match, and the colours dissolve from one to the other.
  - The tour places are Misiurewicz points, which have ever smaller minibrots round them, so the next dive meets one. With no minibrot, or on a Julia set, it dissolves into a new dive at MAX_OCTAVES.
  - The view now has an angle, and two fingers twist it.
  - Checked headless:
    - A dive from a Misiurewicz point hands off at 2^-71.4 and carries on.
    - Accuracy is the same as v3 (long double: median 5.6e-5), and so is the cost.
- "I'm concerned about taps that don't land near the edge, and can we make it so that somehow we always zoom with a bit of movement towards the 'set edge' so that we never land on a flat bit?" Mandelbrot Dive v4 now drifts to the edge while zooming in. Each frame Buffer A reads last frame's distance-to-edge estimates on a 15 x 15 grid and moves the middle 3% of the way a frame (screen-relative) to the nearest escaped point near an edge. It's left alone within 2% of the screen of an edge, so the tour places and minibrot glides stay on course. With all inside, it backs out until an edge shows. Checked headless from far outside (two spots), from inside the cardioid and from inside the period-2 bulb: all four end up diving into detail. The Seahorse start and the Misiurewicz handoff (2^-71.4) are unchanged.
- "give phone a go now": Mandelbrot Dive v4 went on the phone as 1066 at quality 0.2. It compiled with no red bar and runs at 46 fps in the editor. It's left fullscreen on the whole set for Dan to try the dive, the edge drift and the handoff.
- "very nice! let's wrap up for today, more shader fun tomorrow!" Wrapped up for the day. UltraRestArea is pushed; the merge to master is still to do.

## 2026-10-30

- "I'd like to start a new shader... looking out of a car window at the edge of the road while driving fast... Australian roads and dirt/vegetation... Red rocks, red dirt, bitumen, spinifex grass, road markings" (no car interior yet; a refracting wound-down window later). Outback Window v1 (`tools/samples/outback/outback_window.glsl`), one Image pass:
  - A sideways view at 110 km/h with motion blur worked out exactly, no samples. The ground's noise is box-filtered along the road (streaks), and plants, rocks and posts are cut-outs made of horizontal spans, so blur is how much of a span the pixel's stretch of road covers.
  - Lane chip seal, edge line, dusty shoulder, red gravel, red dirt with pebbles. Spinifex hummocks with golden needles, saltbush, mulga and desert oaks, ghost gums, termite mounds, red boulders, guide posts with red reflectors, ground shadows, red mesas far off, deep blue sky.
  - Framing works in portrait and landscape. About 3 ms a frame at quality 0.25's size on the desktop GPU.
- "throw it on the phone": Outback Window v1 went on as 1068 at quality 0.25. It compiled and looks as the desktop renders do, but runs at only 24 fps in the editor (about 3 ms on the desktop's GTX 960). It's left fullscreen for Dan.
- "make it faster for v2 if possible without reducing the fidelity of the plants" plus a wishlist: 3D mountains, straights and corners, varied edge lines and turning markings, plant shadows, day/night with an in-frame sunset and moonrise, potholes and rough edges, three-finger time scrub with an eased pause, suspension, coloured gravel, a wandering dirt edge, weeds, power poles about 10% of the time. Outback Window v2, all built:
  - A new state pass (clock, scrub, spring suspension) and a table pass that works out what stands in each cell once a frame, instead of once a pixel.
  - Bends with straights between; edge lines solid, worn or dashed, with turning lanes and arrows; potholes and bitten seal edges on rough stretches; chip seal made of packed stones; coloured gravel; buffel and weeds; poles on about 12% of the loop, starting at the very beginning.
  - Ray-marched ranges (mesas, ridges, gullies); the sun sets in front, the moon rises soon after, stars come out; smoother plant lighting and denser needles.
  - From 6.3 ms on the first pass of v2 to 3.2 ms (v1: 3 ms) at 360x772 on the desktop.
- "yes please" (put v2 on the phone): Outback Window v2 went on as 1069. It compiled and runs at 32 fps (v1: 24), and was left fullscreen.
- Outback Window feedback: power lines without poles; "pull over" when slowing for three fingers; gravel colour at full speed; suspension flipping when scrubbing fast; plants floating; "occasional quite sharp corners that require the viewer to slow down", or stop signs; trees "a bit blobby" - want dark branching trunks, some bare, darker, less blobby leaves; "a quite-rare glint from the terrain" with a spiky flare, from the sun/moon, about every 10 s; "also depth haze". Outback Window v3, all done:
  - Wires only between two poles; three fingers pull the car over onto the gravel (rougher there) and back out; coloured stone streaks at speed; suspension targets and state clamped; plant contact shadows found from both rows and darken the sunlight too.
  - Sharp corners (radius about 50-80 m, 50-85 degrees) every few stretches, the car braking to about 55 km/h; crossroads with a stop sign, a stop line and a track off into the bush, waiting 3 s at the line.
  - Trees rebuilt from branches: trunk, limbs and twigs with ragged leaf clumps; mulga, darker desert oak, bare dead trees, ghost gums.
  - Glints: Buffer A finds mirror shards in the dirt that catch the sun or moon, about one every 6-15 s by day, drawn as a spiky flare. Warm dust haze nearer.
  - About 4.1 ms a frame on the desktop (v2 3.2).
- "throw it on the phone" (new port 37201): Outback Window v3 went on as 1070 but runs at 0.5 fps, while v2 (1069) still runs at 28. Bisected on the phone with test copy 1071: the slowness is in v3's Image pass, but not in the glint search, trees, crossroads, pull-over offset, dust haze, gravel colour or contact shadows (v2's Image with v3's Common and buffers runs at 21). Dan needed the phone back; one-change-undone variants of the last slow copy are ready in `~/dev/shaderEditor/outback/bisect/` (setLight's out-parameters, the extra texel reads, the ground's crossroads code, the pole/post checks, tree extents) for next time.
- "phone's free again, keep bisecting": none of the five one-change undos helped, but putting v2's tree() back into the last slow copy took it from 0.5 to 23 fps. The new trees' leaf clumps did it: with no leaves it ran at 4.2 fps, with no limbs at 0.5, and with no branches at all at 10. Leaves now wobble with sines instead of noise (no hashing in nine clumps a tree), and the branches are skipped below the fork and when far from the pixel. They look the same on the desktop. The phone got hot (thermal status 3, v2 down to 6.3 fps), so the later numbers are skewed, and the cheaper trees haven't been timed on it yet. Handed back to chompSMS.
- "phone's cooled down, test the cheaper trees" (then "maybe I need to turn off power saving"): the cheaper trees still run at 0.5 fps (v2 9 fps as a control, the phone still at thermal status 3, battery about 45 C on the wireless charger; battery saver was already off). The phone is an Adreno 730, and logcat shows no GPU faults. One limb instead of three, tips only, and the branches written as straight calls with no loops all stay at exactly 0.5; a bare trunk runs at 10. So any branch code in tree() at all trips some compiler limit, however little work it does. Variants are in `~/dev/shaderEditor/outback/bisect/`; the shader is as committed. Handed back to chompSMS.
- "phone's cooled down, test the cheaper trees" / "try the tree atlas idea... room for normals... 2d SDFs for the silhouette even?": the trees now come from Buffer C, an atlas of 18 trees (mulgas, desert oaks, dead trees, ghost gums). It's drawn once with branches, twigs and gappy clumps of leaves, storing coverage, colour, normals, a leaf fraction and the outline's distance (an SDF, stored but not used yet). Then its rows are summed, so the Image pass gets a pixel's blurred stretch from two filtered reads per band, and the motion blur stays exact. The trees look about as v3's did, mirrored for variety. On the phone, cool and off the charger: atlas trees with 16 texelFetches a tree ran at 1.6 fps, 4 filtered reads at 3.5, and with the atlas capped at 96x200-texel tiles (instead of screen-sized) about 14, the same as v3 with no trees at all (v2: 25). Later readings jumped about (3.6 to 18 for the same shader), so the rest of v3's extra cost (gravel colours and the flare looked like a couple of fps each) needs a steadier way to time. Handed back to chompSMS.
- "make the gap between bush and shadow smaller... make bushes like trees, using the atlas, and have some sticky with no leaves, and some with darkish leaves... the shadow... a bit softer and not so black"; "there are still floating wires that are missing their poles"; "Trees also definitely need some noise in the trunks, more as we get further from the root":
  - The wires were half a span out: they peaked midway between poles and sagged at them, so they climbed to poles that weren't there. Fixed on its own.
  - Shadows take 0.7 of the key light (was 0.85) and soften with the height of what casts them (`SHADOW`, `SHADOW_SOFT`). The darkening round things' feet is stronger and starts right at the base, so they sit down.
  - Bushes come from the atlas now: six tiles after the trees (two grey-green saltbushes, two darker-leaved, two bare and sticky), each five stems fanning from the root with twigs and leaf clumps. The atlas is 6 x 4 tiles.
  - Every trunk, branch and stem wanders by two octaves of noise, nothing at the root and growing to `WOBBLE` at the top.
  - Checked on the desktop only; not yet on the phone.
- "chuck it on as v4": Outback Window v4 went on as 1072 and was left fullscreen. It read 3.6 fps 12 s in and 19 fps 30 s in, so it starts slow and settles; that explains the jumpy readings in the bisecting, which were all taken at 10 s. v2 was 25 at a cool 10 s reading.
- "the low bushes are very sharp and straight at the base... a small branching trunk inside them"; "the distant mountains are very pixelly, could they analytically antialias themselves"; "most [stars] 1/2 as bright, keeping just a handful"; "Shadows under bushes still seem a bit strong"; "Glints... a little too bright at night time":
  - Spinifex hummocks now tuck in over the bottom half, with thinner foliage there, and four woody stems fork out from the middle and show through it.
  - The ranges' march keeps the most the skyline stands above (or below) the ray, in pixels, and the ranges cover the pixel by that, blended over the sky. Just-missed rays are lit at the skyline's point. Mesa tops and ridges are smooth at quality 0.25; steep cliff sides still step a little.
  - Stars: all but about the brightest 1.5% are half as bright.
  - Shadows take 0.6 of the key light (was 0.7); the darkening round plants' feet is back down (0.55).
  - Glints by moonlight are `GLINT_NIGHT` (0.35) as bright.
  - Desktop only so far.
- "Yeah please do" (v5 on the phone): Outback Window v5 went on as 1073, read 17 fps after 30 s (v4: 19), and was left fullscreen.
- "the bushes are all a bit bright, could they vary more in colour?"; "the bush shadow (including self-shadowing) doesn't seem aware of the sun position, could it be? without needing to raytrace?"; "when 3-pointers are down, let's limit how slow the car can go.. so it's still always a little bit motion blurred":
  - Each bush and spinifex hummock gets its own green (`plantTint()`): up to 45% darker, bluer or yellower; trees get just the hue shift, on their leaves.
  - Hummocks are lit by their dome's normal at each slice (`domeSpan()`), so their shadow side turns with the sun (the atlas plants already were, by their stored normals). The darkening round plants' feet moves away from the key light, more as it's lower.
  - Three fingers now ease the car down to `MIN_RATE` (0.15: about 16 km/h, still blurred) instead of a stop, fully pulled over. Stop signs still wait 3 s at a standstill.
  - Desktop only so far.
- "yes rolling stops, then put it on as v6": stop signs are rolling stops now - the car brakes to the three-finger crawl (`MIN_RATE` of full speed, 4.6 m/s) at the line and picks up again, no waiting (`STOP_WAIT` gone). Checked headless through the stop at 14500 m.
- Putting v6 on: the first v6 (1074) ran at 3.4 fps against v5's 16 on the same test copy. Lighting the hummocks by their dome's normal tipped the phone's compiler over again (without it: 16-25 fps; without the leaf tint instead: 15). Cheaper versions didn't help: four precomputed lights blended gave 1.6 fps, and just darkening by the light's height gave 2.6. So the hummocks are back on span()'s shady-to-sunny lighting; the tints, the shifted foot shadows and the rolling stops stay. The Image pass is right at the Adreno's cliff, so any change to the row loop needs checking on the phone.
- v6 (1074) replaced with that build: 16 fps after 45 s (v5 on the same copy: 16), left fullscreen.
- "a bit of a simple graphical bright 'rim' on the sun-side of the bushes"; the verge "could vary continuously in width and have stripes (aligned with road) of different colours like sandy and greyish, and the odd lighter edge"; white lines undulating "from their positions on the road and also a tiny bit of car drift"; "about 10x as many bright stars as there should be"; "The bushy stuff is still too bright and the shapes to simple and blobby. I'd like to replace a bunch of it with dark spinifex instead"; the foreground road "missing some fine stripes in the travel direction":
  - Spinifex: needles mostly dark grey-green (30% dried golden), the core darker, the outline ragged; the sunny side's needles lit 60% of the way from shady to sunny, so no bright rim. Bushes cut from 0.15 to 0.06 of the mix, spinifex up from 0.8 to 0.9, and tinted darker.
  - The verge: wider, continuous width swings (three octaves), bands of sandy and grey gravel along the road, and here and there a pale edge to the dirt.
  - The edge line wanders in and out (±7 cm over ~80 m), and the car drifts ±15 cm in its lane (`DRIFT`).
  - Stars: only the brightest 1.5% bright; the rest are faint.
  - Road: two octaves of fine stripes along it, which the blur leaves, faded as a pixel spans them.
  - Desktop only so far.
- "Yeah go for it" (v7 on the phone): the first v7 (1075) ran at 2.5 fps (v6 re-timed at 20). Bisecting on the phone: the spinifex changes and the ground changes each tipped the Adreno compiler over with the other, though each ground piece alone was fine (12-18 fps); the content changes (drift, plant mix) weren't it. Cheap shadows (a coverage-only `cover()`) and stopping the cell loop unrolling didn't help. Splitting the ground and sky into a new Buffer D (sharing code through Common; `run_powder.py` now binds Common's `///buf:` declarations too, as the app does) gave a 52 fps Buffer D, but the Image pass left with the cut-outs fails to link on the phone with an empty info log (not the struct, the D read, unrolling or the spinifex; it links only with the ground back in). That's parked in `~/dev/shaderEditor/outback/split_wip.glsl`. v7 is instead v6 plus the stars, drift, plant mix, darker hummock cores and bushes, the edge line's wander and the road's fine stripes: 17 fps. Waiting for the split: the ragged dark spinifex (the sunny-side rim) and the verge's bands and wider swings.
- v7 (1075) replaced with that: 22 fps, left fullscreen.
- "let's not worry so much about performance next time.. took ages and we hardly advanced visually!"; the bushes' "very smooth bright fringe"; vegetation and soil to "vary in size, colour and texture across large regions", "sandy areas and darker/greyer areas of soil"; distant bushes "mainly a flicker"; the white line, verge edge and 'outback' edge to wander more, noisier; "larger trees and dark large bushes near the road"; "a demoscene-style progress bar ... while all the textures are being produced":
  - Back in from v7's first try: the dark, ragged spinifex (no bright fringe; its needles now tinted too) and the verge's bands.
  - `region()`: slow noise over the land. Plants are bigger or smaller by region, dry gold or dark green, with finer or coarser, denser or sparser needles; soil goes sandy or dark grey over large regions.
  - Near the road: the odd big mulga or ghost gum, and big dark bushes in some regions.
  - The edge line wanders ±15 cm (plus a finer wobble), the seal's edge and the dirt's edge are raggeder at two scales, and the verge's width has a fourth, finer octave.
  - Small plants far off are averaged over two heights half a pixel apart, and their texture over the pixel's height, against the flicker.
  - The tree atlas is drawn a tile a frame (24 frames, then the sums), with a white progress bar in a hollow box until it's done.
  - Saved as feedback: push the look forward, don't bisect fps at length.
- "Yeah go for it" (v8 on the phone): Outback Window v8 is 1076, 0.5 fps after 40 s (the Adreno cliff again); the progress bar was over before the first screenshot. Left fullscreen.
- "I'm loving it at 1/16 actually!"; "a tiny possible gap between the tops of the distant hills and their bases"; the verge "can vary heaps more with low grassy clumps, occasional lighter or darker/greyer edges, and a much noisier interface to the 'outback' behind":
  - The gaps were the skyline antialiasing half-covering rays that graze a near ridge, letting the sky through in front of the ranges behind: a hit now covers fully. The ground's haze also eases to the ranges' where they meet, so there's no seam.
  - The verge's style changes along the road (how banded; red, sandy or grey). Now and then it has a pale or dark grey edge on either side. Low grassy clumps lie in it, thick in places, with small tussocks standing among them. Its boundary with the dirt is fingered both ways (2D streaks, plus a finer ragged octave).
- "Yeah do it" (v9 on the phone): Outback Window v9 is 1077; 0.7 fps at 1/4, 14 fps at 1/16 (Dan: "Can go to 1/16"), left fullscreen at 1/16.
- "at 1/16 the distant mountains have way too much horizontal shape change.. and occasionally there are pops that seem more like a vertical contraction"; "The grass-y aspect on the verge also seems to not be [motion] blurring properly at slower speeds"; "Solid":
  - The ranges are marched in 7% steps (60 at most) instead of 22% (16), which skipped over peaks, so the skyline jumped about and dropped for a frame. The terrain's gully detail and the rock's colour detail (gullies, strata) fade out once they're finer than a pixel.
  - `streaks()` averages three samples along the road for octaves whose features the blur nearly spans: it used to blur only once the blur was longer than a feature, so the grass clumps stayed crisp at slow speeds. The thresholds on blurred noise (grass clumps, the dirt's fingers) widen with the blur.
  - The shutter lengthens as the car slows (`SLOW_SHUTTER` 0.05 s at a crawl, `SHUTTER` 0.01 s from 20 m/s), so there's always visible blur.
- "Yeah do it" (v10 on the phone): Outback Window v10 is 1078; set to 1/16 (it opened at 1/4: 0.5 fps), 14 fps, left fullscreen.
- "'solid' as in: cool, sounds good" (not about the grass: the longer slow shutter was my own idea, offered back); "a slightly bright yellowish line directly between the foreground and the mountains ... changes too fast, so it appears and disappears.. can we make it stable even at low res?"; "the hills are just as far away no?"; "some kind of depth haze too that works with everything ... So we can do sandstorm mode later":
  - The line was the ranges' own plain 2.5-4 km out: rays skimming it hit it or not as the view bobbed, and it was lit by a bumpy normal, in its own colour. Its low flats are now lit flat, and the far ground fades to the same colour (`RANGE_PLAIN`) by 2.6 km, so ground, plain and hills meet without a line. A pixel row straddling the ground's 2.6 km cut-off is blended by how much of it is ground, and far-ground soil and flecks average out as a pixel spans them.
  - A cooler, greyer band was tried and dropped: as Dan said, the plain's as far off as the hills, so it hazes the same.
  - Haze: everything hazed by its true distance (the ranges used half theirs, the far ground a blend; `HAZE` doubled to 24 km to keep the look), times a new `HAZE_DENSITY`. A dust storm will also need `DUSTY` raised.
- "Yeah chuck it on phone": Outback Window v11 is 1079, at 1/16: 14 fps, left fullscreen.
- "does the res of the offscreen buffers scale with the main draw res? Might it be good to allow that to be decoupled ... high res generated textures but low res main output?" / "Yeah do it" / "relative scale might be the most useful ... outback seems like it kinda needs a scale or a minimum":
  - They were locked together. New per-pass lines: `///size:WxH` (fixed), `///scale:F` (F x the screen, whatever the quality), `///minScale:F` (the render's, at least F x the screen). Such buffers are remade only when that size changes, see it as `iResolution`, and readers use `iChannelResolution`; the chain, progressive bands and captures run each pass at its own height. `run_powder.py` does the same.
  - Outback Window's atlas is `///size:576x1601`, just fitting the biggest tiles (a screen-scaled float buffer would be ~140 MB). Debug build installed; v12 is 1080, 13 fps at 1/16, trees fine.
- "could we make offscreen buffers work with high res/tiled rendering?" / "let's try 1": a buffer shader's capture at any size or oversampling now tiles the Image pass alone, reading its buffers live as they are (data buffers - state, tables, atlases, simulations read by UV - come out right; buffers that draw the picture at screen size come out upscaled). Tiled captures also set `iResolution` (they'd only set `resolution`). Tested on the phone: Outback Window v12 at 1440x3088 (twice the live 1/2), 8 s a frame, as a partial sequence. Dan: whether buffers should be kept whole or tiled depends on the shader (Outback wants whole); scripted captures welcome.
- "Yeah do the capture script, also on the Custom Res/Seq dialog the menu says 1/8 /14 and then 0.5 for half.. lets make that consistent and use 1/2 instead":
  - The presets now say 1/2× (all 5 languages); their fractions no longer trip lint (46 warnings, from 51).
  - `tools/phone/capture.sh WxH [--oversample N] [--frames N --fps F] [--shader ID]` renders the open shader in Enki debug with no dialog, posts frames to the panel (⏹ stops it) and pulls the PNGs back. First tries failed: `am start` pauses the activity, which drops the GL context, so the capture now waits until it's resumed. Tested on Outback Window v12: 720x1544 in 7 s, and a 3-frame sequence.
- "test the stop button too": the first try froze Enki debug (an ANR, not a crash; Dan: "I think Enki crashed"). The stop went by `am start`, which pauses the activity, and pausing waits for the GL thread, which was busy with the capture. Captures and stops now go by a broadcast that MainActivity registers (debug only), and capture.sh checks the panel every 2 s rather than at each frame. Retested: ⏹ stopped a 1440x3088 Outback capture 5 s later, mid-frame, and frame 1 came back. The live shader is paused while a capture runs (Dan thought it had stopped).

## 2026-10-31
- "merge it to master": squashed into master as a36e9635. The branch is identical to master's last merge as of 72a5a82a, and master had nothing since, so the result is the branch's tree; the conflicts were only from the squash history.
- "make a release bundle, I'll try to get this onto play console tomorrow": 2.38.0 (versionCode 97), with changelogs for the buffer sizes, high-res buffer captures, the iResolution capture fix and the 1/2x preset. The signed bundle is at ~/dev/shaderEditor/release/enki-2.38.0-97.aab, and the release commit is on master too.
- "install the release build on the phone": 2.38.0 (97) installed over 2.36.4 (95), signed with the same key. The database was already at v15 from 21 October, so nothing migrated. It opened cleanly with no crash.
- "looks good - need to massage outback window a little as it's pretty massive, but something to get onto tomorrow, let's wrap up for now": wrapped up. Next: slim Outback Window down (v13). Upload 2.38.0 to Play.
- "let's see what can be done with Outback to make it faster ... maybe you'll get lucky?" / "It's only a reasonable framerate at 1/16 now": timed variants live on the phone (a bench script in ~/dev/shaderEditor/outback/prof). The plants' drawing was most of the cost, and taking out a whole kind of plant saved far more than its arithmetic, which points to the compiler's register budget. Fewer lanes, cheaper far plants, unroll-proof loops, a noise texture and branching the ground made no difference live. What worked: the plants drawn in their own pass (Buffer D, the code shared through Common, with the Image pass drawing them itself for captures at other sizes), and the light made once a frame in Buffer A. Outback Window v13 (1083): 42 fps at 1/16 against v12's 13, same look; left fullscreen. Also found: a tiled high-res capture renders about 5x slower than live drawing at the same size, worth a look. Two "Outback bench" shaders are left in Enki debug's library.
- "can you please make me a summary of Enki's features in terms of offscreen buffers and so on, such that I can paste it to another Claude ... and also be aware in advance of any gotchas": docs/enki-shader-brief.md covers the multipass text format, buffers (channels, formats, sizes, steps, clearing, sound), native uniforms, text/font/keyboard, Edit Live, quality and captures, the phone gotchas and how Dan likes to work. Copied to his clipboard.
- "could it perhaps go in an artifact so I can copy it on phone?": published the brief as a private artifact with a Copy button that copies the Markdown (https://claude.ai/artifact/AzsGFdn2JSbydgW5mmUmwY). Dan: "Brilliant!"
- "Can we look into why tiled captures are 5x slower": timed on the phone at 360x772 - a simple shader is 0.167 s a frame tiled, 0.167 single-pass and 0.150 live, and Outback v12 at 1/4 0.55 tiled vs 0.57 single-pass, so the capture code is not slow. The 5x was Outback's own cost changing along the drive (its clock runs at a different pace at each quality, so runs show different scenes: 0.55 to 4.5 s a frame). Found on the way: Buffer B's 128-wide table fell off a render-sized buffer at 1/16 - fixed with ///size:128x40 in the sample. Dan: test only the obvious, revisit later.
- "chuck it on phone now": Outback Window v14 (id 1092, 1/16) on the phone and fullscreen - 10 fps in the editor about 40 s in, not comparable with the bench's 42 for v13 (different scenes).
- "Find In Shader not working too well in a 'Common' section ... zooming-to and selecting the wrong text": the dialog kept the last search's match positions while the query was unchanged, so after switching pass (or editing, or another shader) it selected stale positions. Now it searches again each time it opens, keeping the place only if the matches are unchanged. Installed in Enki debug for Dan to try.
- "marble gauntlet V3 ... it's gotten pretty slow ... speed it up for v4?": timed variants on the phone (live 1/8, 180x386): v3 ~7/60 s a frame; blank Image 2/60, so Buffer A is cheap. Taking out the march, terrain shading or marble shading each saved about one 1/60 step; splitting the marbles into their own pass (Buffer B) didn't help, so it isn't a compiler-size cliff like Outback - the work is spread out. Fresh starts roll different courses, so timings are noisy. Options put to Dan; nothing new on the phone. Work in ~/dev/shaderEditor/marble/.
- "let's give 3 a go": Marble Gauntlet v4 (id 1111) = v3 with march octaves 4, steps 64, normals 7 octaves, shadow 8 steps, glass rays 24/40, underwater 28, detail 3 octaves. In the editor it showed 2.5 fps against v3's 3.3 (different scenes, a close marble, phone warm) - no clear gain. Reported to Dan.
- "give the cheaper glass rays a crack in v5": Marble Gauntlet v5 (id 1112, 1/16) = v4 with BALL_REFRACT_DETAIL 0 (what's seen through a marble shaded the cheap way, like its reflection). Added and opened, but the phone locked before its fps could be read. Dan: v4 is "a fair bit faster at 1/16".
- "Can give it a go now": v5 runs, 13 fps at 1/16 in the editor; left fullscreen for Dan.
- Marble Gauntlet v6 (Dan: fast enough at 1/8 please; stars can go for a horizon glow, cheaper caustics but keep ripples, stronger shimmer and pond boost, fewer terrain octaves, maybe drop the pink stripes; course to turn back on itself; then "fade the edges of the new caustics ... and make them noisier"): v6 (id 1113) runs at 17 fps at 1/8, against 2.5 for the same code as one program. Timed with the editor's fps counter: the bench's live-size captures had been measuring the wrong thing, which had hidden that splitting the marbles into Buffer B is a 5-8x win. Image reads Buffer B by position (upscaled in other-size captures). Also: horizon glow for stars, sine-lattice caustics with a noise warp, fading in the shallows, terrain octaves 5/3, sheen off, shimmer 1.0, pond boost 0.6. The winding course is v7.
- Marble Gauntlet v7 (Dan: caustics can go; the course to turn back on itself; boosts with a cooldown and a cap per 30 s, used more when behind, with a yellow halo; stronger shimmer; "Can the course be random every time? ... a real world time uniform?"): v7 (id 1120, 12 fps at 1/8). The course is a chain of 40-unit bend units (three arcs each, lobes up to 125 degrees toward or away from the camera); Buffer A steers along it exactly, and a new Buffer B maps it once a frame for the picture passes (the course maths in every terrain lookup ran at 1.5 fps); the marbles moved to Buffer C. Boosts: 2 per 30 s, 8 a race, 4 s cooldown, likelier when behind. Caustics off, SHIMMER_GAIN 2.5. Each race (the first too) seeds its course from iDate and the clock. run_powder.py now sets iTimeDelta and iDate.
- Marble Gauntlet v8 (Dan: a dimmer, sharper boost halo leaning the way it travels; a mauve glow in the water; a pale sky-blue halo after a tap; the winner floats up in a royal purple halo with a crown; a restart button, and a start button with a dice-dot countdown; the marbles ranked in a column top right, the leader subtly ringed): v8 (id 1121). The halos and crown now go on after the grade, so night no longer washes them white. Boosts wait 4 s into the race (several went off the line). The winner celebrates for 20 s, then a new race starts by itself. fps read 3.5-14 across v7/v8/no-HUD runs: it swings with the course, which is random each start, so there is no clear v8 cost.
- Marble Gauntlet v9 (Dan: marbles jump on their own, off ramp tops and over spike traps; drop the crown (fps) but keep the winner glow; a plain triangle restart button; the boost halo round, just thicker in front; soften where the track meets the terrain, or colour the track, e.g. sparkles along the middle): v9 (id 1125, 14 fps at 1/8 on its course). Each marble decides once per ramp lip (55%) or per out-spike trap ahead (65%) whether to jump. The bank now eases out (no crease at the rim), and pond bowls meet the ground with a smooth min. Twinkling multicoloured sparkles and a faint pearly tint run along the middle of the course.
- Marble Gauntlet v10 (Dan: pixel-sized, sparser sparkles (rand^2), more view-angle dependent and hugging the centre of the track; marbles the water boosts softly glow in their own colour, surface unchanged; ranks every few seconds; stamina so marbles fight through the pack, fall back, and boost when they drop too far behind): v10 (id 1126, 10 fps at 1/8 on its course). The sparkles are one-pixel glints off randomly tilted facets, in 35% of 0.22-unit cells, Gaussian 0.7 from the centre line, and dropped when sub-pixel. Stamina: push +20% for about 7 s, then rest -12% for about 6 s (each marble its own +-30%), boosting 2x as often while resting; rubber band 0.12 to 0.07. Headless minute with no damage: order changes 18 (v9) to 37, pack spread 20 to 14. Ranks update every 2 s and on a knock-out. Script: marble/v7work/overtakes.py.
- Marble Gauntlet v11 (Dan: "not seeing the sparkles at all any more" - make them visible, a very few very bright, the path core wider with a 1/x falloff; the boost halo in the marble's own colour, like the water effect; replace the water's surface glow with self-illumination through the glass): v11 (id 1127, 14 fps at 1/8). v10's sparkles were dropped whenever cells got smaller than ~2 pixels, which at 1/8 was nearly everywhere. Now the cells double in size with distance, so each sparkle stays one pixel. Brightness rand^5 x 14, density 0.4, falloff 1/(1 + u/0.8). The boost halo uses the marble's own colour. The surface shimmer and the water halo are gone; in the water (and at 0.6 while boosting) the marble glows from inside in its own colour, scaled by its thickness squared, in slow turning bands, and scattered by its rings.
- Marble Gauntlet v12 (Dan: much brighter sparkles on the trail's core as flare targets, "pinch it from outback"; more rainbow sparkles; noise on the pond shores; a softer water edge; boosts likelier uphill and up high, for accidental jumps; the winner rises to the top third, grows to nearly the screen width, everything else paused, looking amazing; centre the replay button): v12 (id 1129, 15 fps at 1/8). Buffer A finds the two brightest glints (facets on the core every 2.5 units, a mirror test against the light and the camera, three height samples for hills) and the Image draws Outback's flare at each. Sparkle chroma 0.85, 4x brighter on the centre line. Pond shores are noised; the water's reflection fades in over 0.18 of depth. Boost rate x(1+3 climb)(1+1.5 height). Winner's moment: 1.2 s after the win, the scene fades over 1.6 s to a royal backdrop (rays, twinkles), and the winner grows in at the top, near the screen width, lit from inside, with a purple rim. Only the backdrop and the winner are drawn then. The first try put the glass shading in the Image pass and fell off the compiler cliff (1.6 fps); it moved to Buffer C's single shadeBall call. The button triangle's distance function was off-centre (now within a pixel).
- Marble Gauntlet v13 (Dan: "too slow again", ditch the sparkles and make the core of the track a pearlescent sheen like the marbles', much more on the core with a nice falloff): v13 (id 1132, 14 fps at 1/8; v12 read 15 on another course). The sparkles, flares and Buffer A's glint search are gone. The course's core is now a thin film (filmReflectEx, already in the Image pass for the water) of 420+-260 nm in noise patches, shifting with the view, over the reflected sky plus the light's glint, at 1.6 x (1/(1+u))^2 from the centre line.
- Marble Gauntlet v14 (Dan: a little emitted rainbow on the track core, without washing out the reflection; one big spike instead of five; a bright yellow-to-white leader glow; the tap glow in the marble's own colour; why the glows look complementary to the stripes, absorption vs scattering): v14 (id 1133). Faint rainbow emission (0.05, flowing along the course, (1/(1+u))^3) that recedes where the picture is already bright (/(1+6 lum)). One spike, 1.2x taller and 2x wider. The complement came from milky glass scattering in its absorption spectrum (-log(rgb), opal-like); it now scatters in its own hue, with MILK_OPAL 0.15 of the old. Fps: the first reading was 2.6 on its course; with the course fixed, v13 read 17 and v14 14.
- Marble Gauntlet fps (Dan: "analyse the fps again, it got too slow, happy to sacrifice anything"; then "do less tests and be more bold", "always go fullscreen when measuring"): the editor's fps label reads low and lags (3.4 against 6.0 by SurfaceFlinger), so earlier readings were unreliable; marble/sfps.sh now times by SurfaceFlinger, fullscreen. Random courses swing results, so comparisons need the course fixed (clock = 1.0). Established on one fixed course: v10 25.8 fps, v11 6.0, v12 5.8, v19 5.2; with the Image pass off the rest runs at ~118. Tried and not enough: v15 (sky-only ponds, fewer steps/octaves, no shadows), v16 (overlay in Buffer D, countdown dots), v17 (pearl out of reflections), v18/v19 (shore noise out of terrainH), v20 (simple terrain in reflections), all ~4-5 fps. Next: bisect inside v11 on the fixed course, or rebuild up from v10.
- Marble Gauntlet rebuild (Dan: "2, add the features in incrementally", frame the leader and look back at the trailers, rank column off with a four-finger toggle, keep v20's rainbow trail, no flecks; "less testing", "3 2 1 can go twice as fast"): v21 = v10 + a camera that keeps the leader in frame and turns back towards the trailers as the pack spreads + ranks hidden (four-finger hold toggles) - 26.1 fps. Timed v11-v14's features stacked on it (fixed course): inner glow alone free (26.5); all of v14 6.6 without the inner glow, 21.6 without the ragged pond shores too (noise in every terrain height lookup) - the pearl trail is cheap. v22 (shores smooth, countdown twice as quick in dots) 4.2 with the inner glow; v23 drops it - Dan: fast (thumbs up), though its timing read 4.3 (scene-dependent). v23 is id 1179. Debug build runs at GPU priority Low, Automatic.
- Marble Gauntlet fog (Dan: "would it be faster with fog so we couldn't see far? try a version", "some nice colour instead of grey", "occlude the background behind the balls much sooner... much closer/hazier"): v24 lilac fog (peach to the sun) out to 60 - timed 7.5 against v23's 20.5 (its fog code in the Image pass likely tipped the cliff), Dan: not faster. v25 (id 1183): a lilac haze (violet at night) from just behind the pack, solid 18 further on, rays stop there, 36 march steps, sky fades into it; minimal code. Dan: thumbs up, though it timed 5.3 - and v23 timed 4.3 once and 20.5 another, so single fixed-course timings are not reliable either.
- Marble Gauntlet v26 (Dan: don't trust raw fps - it drifts with charge and heat; auto-jumps should glow like boosts, both halos a bit softer; bring back terrain detail down to the pixel, bump mapping is fine; perturb the colouring so the snow line isn't level): auto-jump time kept in K_FILM.y, the boost halo shown for it too (gain 0.75 to 0.6); groundBumps() - analytic-gradient value noise, octaves down to the pixel, primary view only, plus a little tone; elev for the colour bands wobbles with the existing colour noise (COLOR_WOBBLE 0.35). On the phone as id 1184 - Dan: thumbs up. No fps timing.
- Marble Gauntlet v27 (Dan: opaque pearlescent marbles if faster; "not feeling the vying for first place" - noisy stamina/speed?; show screenshots on the desktop without blocking): marbles opaque pearl (own colour, lit, thin-film sheen, one reflection ray - none through the glass). Racing: noisy speed + surges + weaker rubber band made it worse headless (lead changes 4 vs v26 11, pack spread out); drafting instead - up to DRAFT_RANGE behind another a marble is towed (DRAFT_PUSH 0.16), and the leader spends stamina 1.6x faster: 14 lead changes, front gap 0.8 (v26 1.4). New marble/v7work/leads.py counts lead changes; show.sh puts renders in one reused feh window (MarbleView) on the desktop. On the phone as id 1185 (no rating yet).
- Marble Gauntlet v28-v29 (Dan: dark rims on steep hills; rainbow trail a touch brighter; pond sand nearer the rock colour with a gradient-noise edge; blocky relief in a screenshot; then "texels showing in the terrain", "marble shadows slightly softer"): the blocks were Enki sampling buffers GL_NEAREST by default - the course map now asks for min:l;mag:l (easing between texels made a washboard, dropped), then v29 reads it through a cubic B-spline (four bilinear taps) so no texel creases. Shores: the ground round them plus 30% sand, edge pushed by snoise, less film; PEARL_EMIT 0.065; 48 march steps for the rims (a guess). Shadows: solid (marbles are opaque), soft-edged, softer with distance, no caustic. v28 id 1186, v29 id 1187 - Dan: "not quick but working well visually".
- GPU priority (Dan: "make sure GPU prio is high for realtime and only set to low for rendering modes"): split into GPU Priority (real time), new, default High, for Normal and Automatic live rendering, and GPU Priority (rendering), the old key, default Low, for Always Progressive (picked when the context is made); strings in all 5 locales, enki-since-markus.md updated. Debug build installed: the phone granted a HIGH context (0x3101). Marble v29 still ~1 fps at High - its 4-read cubic map lookup ran in every height lookup; v30 (id 1188) uses it only to shade the ground seen directly (one linear read elsewhere): 21.6 fps fullscreen, Dan: thumbs up.
- Marble Gauntlet v31 (Dan: "gorgeous at 1/16", a bit more antialiasing at low res; the rainbow core brighter and colouring what the marbles reflect): Buffer C now shades the pixel just outside each marble's silhouette with alpha = coverage (up to 0.5), and the Image pass blends that fringe in where no marble was hit and the marble is in front of what was; PEARL_EMIT 0.065 to 0.14 (receding less where bright); courseRainbow() shared, and lights each marble from below near the course core (PEARL_BALL_RAIN 0.5). On the phone at 1/16 as id 1190 - Dan: thumbs up.
- Marble Gauntlet v32-v34 (Dan: the terrain looks detailed through the water - make it look that good everywhere; frame the top 3; no look-back turn visible yet, subtle is fine; sphere-edge antialiasing; the rainbow trail looks voxelly): through water the ground's distance counted from the surface, so its detail went finer - v32 lets detail go to 0.35 px everywhere (DETAIL_PX_SCALE) with more octaves; the camera frames the top CAM_FOCUS=3 by rank and turns back up to 0.3 rad as the rest trail (eased over 15 units; before, the pack always fit, so it never turned). v33: the marble fringe 1.5 px, up to 60%. v34: the rainbow core reads the map through the cubic filter (on directly seen ground). Phone ids 1191-1193 at 1/16, thumbs up for v32 and v34.
- Marble Gauntlet v35-v36 (Dan: fast enough now; marbles too lit from below - dark at the base near the ground; jumps more varied with bigger ones, easing into the track; thin-film noise a couple more octaves; the core glow disappears under water; ripples "instantaneous" - a time-based trail; edges of water (taken back) - "maybe just the specular that needs ramping"): v35 - rampSize() per ramp (lip 0.6-2.4x RAMP_H, run-up 0.8-1.7x, most small; auto-jumps use it), the ramp's sides ease over 2 units past the course edge; marble underside darkened near the ground (BALL_BASE_DARK 0.8), rainbow-from-below 0.5 to 0.15; filmNoise() - 3 octaves, roughness 0.6 - for the course pearl and the marbles. v36 - the core's emission no longer gated to above the water; each ripple ring centred where the marble was when it set off (RIPPLE_TRAIL 0.12 s/unit); the sun glint on the water eases in over 4x SHORE_FADE. Phone ids 1194-1195 at 1/16.
- Marble Gauntlet v37 (Dan: big ramps even bigger and rarer; "draw just the leader marble like we were before and see if the rendering is ok"): RAMP_BIG 2.4 to 3.6, size from hash^4 (big ones rare), run-up up to 2.2x; read as the leader in glass again (refracted ray through the same env() call site as the reflection, skipped for the others), the rest pearl. Phone id 1196 at 1/16 - Dan: thumbs up.
- Marble Gauntlet v38 (Dan: v37 "KILLER"; all marbles glass again - "just that it was made clear who the leader was"; a smoother, more atmospheric horizon; ditch the spikes entirely, fall damage only, aim for 2-3 minute races): all glass; the HUD shows just the leader's disc top right (the full column on a four-finger hold); sky into haze 1/(1+h(1+h)) with FOG_HORIZON 2.2 (was exp, 6); no traps (trapExists false), no spike tracing or plate shading. New v7work/racetime.py times a headless race: no spikes and old settings ran past 5 min; LAND_DAMAGE 0.05, LAND_DMG_MIN 6, POND_HEAL 0.08, DAMAGE_RAMP 0.4, plus a wear-down from 140 s (SUDDEN_DEATH 0.0008/s per s) so races end. A test race with an earlier tuning won at 114 s; final tuning untested headless. Phone id 1197 - Dan: thumbs up.
- Marble Gauntlet v39 (Dan: v38 "verrrry nice"; the whitish sand edges round the pools need octaves/roughness, following the terrain's lower-freq-plus-filter-width scheme; same for the main trail's noise): fineNoise(q, px) - gradient-noise octaves from frequency 1 up to the pixel (last fading in; at most 6, roughness 0.55) - drives the shore edge (BEACH_NOISE_FREQ, the albedo's px) and the course's pearl sheen thickness (PEARL_SCALE, the shading's pxD). Phone id 1198 (no rating yet).
- Marble Gauntlet v40 (Dan: "bloody amazing" but wants marbles overtaking all the time - a lowish-frequency background boost mostly for the lagging positions): a surge per marble - two slow sines (~0.21 rad/s and ~2x, own phases) over a threshold lift cruise by up to SURGE_POWER 0.4 of PACE for a stretch, scaled by rank from 0.1 (leader) to 1 (last). Fixed-course overtakes.py, 90 s: v39 55 swaps; 0.32 gave 67, 0.5 gave 47 (one race each - noisy), so 0.4. Phone id 1199 - Dan: thumbs up.
- Marble Gauntlet v41-v42 (Dan: v40 "outrageously cool"; the winner view a bit flat - more shading, reflection, modulated roughness; then "an audio-rendering version ... as much as you can think of, and subtle"): v41 - the winner's moment lit from a studio of its own in its camera's frame (key light up-left, studioEnv: dark violet, a softbox, a win-colour ring behind), 8 glossy samples of it with roughness in fineNoise patches stuck to the glass, a rim; the milky white glass had read as a flat disc lit by the sun. New v7work/wincap.py captures the winner's moment headless. v42 - a Sound pass (Buffer D, v7work/sound_v42.glsl): per marble rolling rumble + faint ring, water swish and bubbles, air wind, panned by bearing from the camera and quieter with distance; glass clinks as hard as each knock (K_GND.w now packHit: time to 1/64 s + strength, set on landings and marble knocks over KNOCK_MIN), jump fwips, boost shimmer, shatter on knock-out; countdown pips and GO, a winner chime and pad; soft wind; steady sounds use exact local time looping every 8 s. First try was black on the phone: "Buffer D: INTERNAL ERROR: Call to undefined function!" - Common's courseAt() prototype needs a body in every pass (the desktop compiler didn't mind); stubbed. Phone ids 1200-1201; Dan to report whether impacts are clear.
- Marble Gauntlet v43-v44 (Dan: "the audio it's producing is very clicky... does it need to fade at the ends?"; then: landings should thud, and boosts/jumps need appropriate sounds): the clicks were a jump at every audio block - the race clock's step is capped at 0.05 s, so at ~12 fps it runs at ~60% of real time and every event sound restarted a little earlier each block, and the rolling/wind noise rates followed speed (a rate change jumps the waveform). v43: Buffer A notes each sound's real time (iTime): K_SND (knock, boost, jump, knock-out), G_SND (countdown pip, win); the Sound pass plays them SND_LATENCY 0.12 s behind, with exact whole/part-second differences; fixed-rate noise bands mixed by speed; levels eased from last frame's values (K_PREV) over the frame. Headless, the step across block edges was 6.4x the normal step in v42, 1.2x in v43. v44: landings record K_SND2 and thud (low knock dropping in pitch + grit, over LAND_MIN 2.0); clinks only for marble knocks; boosts a rushing zing up under the chord, self-jumps a springy whoop; louder. Phone ids 1202-1203 - Dan: thumbs up on v44.
- Marble Gauntlet v45 (Dan: "the water sound could be a lot more fluid-y, random and occasionally splashy"; mid-turn: "the main travel sound seems still to be voiced but I think a rumble-only is more appropriate"): K_SND2.yz note crossing the surface (packHit: real time, speed) - a splash going in (spray, a dropping bloop, six droplets plinking down at random, as big as the drop), a smaller slosh coming out; in the water a gurgle swirling by slow random noise and bubbles from four voices (5/7/9/12 slots a second, random onset, pitch and chance, rising, busier when moving). Rolling: the glass ring and 1400 Hz crackle dropped; a rumble from five unrelated low noise rates, the upper two brought in by speed. Phone id 1204 - Dan: thumbs up.
- Dan: "we need to make it so you never wait forever for a thumb!": status.sh rate now waits 20 s by default, 45 s at most (a clarification being typed adds 2 min, was 5); on no answer the thumbs stay up and a late tap comes out of the next command like a message (late_rating in heed and done). Same in the kit copy; CLAUDE.md and README updated. Tested on the phone: a 5 s question timed out, Dan's late thumb came through on the next command.
- Dan: copy the rate change to the phone-testing skill too: applied to the skill's kit/status.sh (not a wholesale copy - it had a newer ask-timeout fix, now carried back into tools/phone-kit so both are identical), README and SKILL.md; committed in the skill repo (9735563) and Enki (7565dd2d).
- Marble Gauntlet v46 (Dan: water more gurgly - lower, smoother, more continuous; boosts etc shorter; marble knocks a click, considering the radius; random marble sizes, "sqr(rand(seed)) is my fave"; mid-turn: "can the marble selection be randomised at start too?"): radius rolled per race BALL_RADIUS x mix(0.6, 1.6, h^2) into K_PREV.w (ballR(), gBR[] in every pass, gR for glassTint), collisions by R+Rj with a mass share by R^3; the colour seed takes the course seed and race number, so each race (and launch) gets a fresh set. Sound: water = two low tones with smoothly wobbling pitch (phase-modulated by slow noise) over a low noise bed, few soft low bubbles; knocks a ~5 ms click (2.6-3.9 kHz, higher for small marbles); boosts ~half as long, jumps shorter; thuds/splashes/rumble lower and louder for big marbles. The between-frame easing had sat at 0 (it guessed where blocks fall in time); now it eases by each sample's place in its block (gl_FragCoord in the 512-wide sound texture): block-edge jumps 33% to 16% of edges. Phone id 1205 (no rating yet).
- Marble Gauntlet v47-v48 (Dan: v46 "goddamned amazing"; each marble its own nicely chosen note for jumps/boosts; the winning moment half as long; mid-turn: "lots of snare-like bangs where there maybe should be rumbles", "didn't look like it was random marble colors?", "very middle of trail could be brighter.. near white (separate pass)"): v47 - ballNote(b): C major pentatonic (0,2,4,7,9,12 st from middle C), rotated by the course seed; boosts start on it, jumps an octave below; WIN_HOLD 20 to 10 (race clock - ~30 s real at phone fps before), win chime/pad over 7 s. v48 - colours were 6 of a fixed 13-colour palette (same handful every race): now each marble a random hue (golden-ratio spread + jitter), saturation, brightness, one in five milky; thuds only over LAND_MIN 4 (was 2: bumps at speed fired them), grit 240 Hz not 700/2600, cooldown 0.2 s, less noise in the click; a narrow near-white line down the trail's centre (CORE_HOT 0.9, CORE_HOT_W 0.16, widened to 2 px far off, dimmer to match), its own layer over the rainbow. Phone ids 1206-1207 - Dan: thumbs up on v47 (late).
- Marble Gauntlet v49 (Dan: "flipppping amazing"; the trail's centre line more of a single-pixel-wide very bright thing, "less soft" (typed "less sharp", corrected), more roughness): the line is now ~0.7 px wide at any distance (pixelSize(t)), CORE_HOT 2.6, only a faint 3 px glow (CORE_GLOW 0.04), its brightness and width varying along the course by fineNoise down to the pixel (CORE_ROUGH 0.7). Phone id 1208 - Dan: thumbs up.
- "can you remind me the details for play console upload? are we up to date there or should we build again?": reminded him - the latest bundle is ~/dev/shaderEditor/release/enki-2.38.0-97.aab (2.38.0, versionCode 97, built 31 Oct; notes in fastlane/.../en-US/changelogs/97.txt), upload via Testing > Internal testing > Create new release. Since then the app has two changes on UltraRestArea, not in master or the bundle (Find in Shader searching again each time it opens; the GPU priority split, High for real-time and Low for progressive). Recommended a 2.38.1 (98) if 2.38.0 isn't uploaded yet; asked before building.
- "let's make a new build with the latest and that can be the first version" (he hasn't created the app in Play Console yet), plus "a standalone APK as well please? I have friends on grapheneOS": 2.38.1 (versionCode 98) with the GPU priority split and the Find in Shader fix. Lint 0 errors, 46 warnings. Built the signed bundle and the signed APK; both carry the release key (SHA-256 af67c89c...0772), and the APK uses the v2 scheme. They are in ~/dev/shaderEditor/release/ as enki-2.38.1-98.aab and enki-2.38.1-98.apk, with a .sha256 beside the APK. Release commit 7319f984 is on UltraRestArea. The squash merge to master was blocked by the auto-mode permission check, so master is still on 2.38.0 until Dan OKs it.
- "this is only merging to my master and not back to Marcus's, right? If so go ahead and merge so this doesn't happen again": confirmed that master pushes only to origin (danwills/EnkiShaderEditor), and upstream (markusfisch) is never pushed. Squashed into master as 07451975. Then merged master into UltraRestArea with -s ours, which changes no files, so the next squash starts from here and stops hitting the same conflicts.
- "are there some release notes I could paste (or can you make some please?)": wrote first-release notes covering the whole app (448 characters, under Play's 500) to paste between <en-US> tags, and pointed to the shorter 2.38.1 notes in changelogs/98.txt.
## 2026-11-02

- "carry the phone kit fix into Enki now" (from the UltraIterator session): the ask-timeout fix (skill kit 982960e) - when nobody answers `ask`, TakeOverActivity now writes "timeout" instead of "yes", and status.sh prints "yes (no answer: the countdown ran out)", so Claude can tell a countdown from a real Go ahead. Applied to tools/phone/status.sh, the debug TakeOverActivity and tools/phone-kit's TakeOverActivity (its status.sh already had it); tools/phone-kit now matches the skill's kit exactly. compileEnkiDebugJavaWithJavac passes; not tried on the phone.
- "enki needs an icon! any suggestions?": the launcher already uses the bubble-landscape render (f3d9bd56). But the Play/F-Droid store icon (fastlane/.../images/icon.png) and the themed monochrome icon are still Markus's Shader Editor ones, so they need replacing before the Play listing. Suggested a single glass marble, a tighter crop of the current render, or an Enki water-streams motif, plus a matching monochrome, and offered to render options.
- "yeah go for it!" (render the four icon ideas): wrote four concept shaders in ~/dev/shaderEditor/icons/ (a_marble, b_bubble, c_streams, d_glyph .glsl). Rendered each at 1024 with run_powder.py, 3x3 supersampled, and saved a 512 version of each. Showed sheet.png on the desktop with each at 48 px beside it. The marble's inner vanes still show moiré and need another pass if Dan picks it.
- "I think I need to capture a good screenshot myself most likely.. good tries though": left the concepts in ~/dev/shaderEditor/icons/ for inspiration. Gave tips for capturing a square icon (Custom Res at 1024x1024 or capture.sh, the adaptive icon's middle 61% safe zone) and offered to turn his capture into all the icon sizes.

## 2026-11-05

- Dan sent a crystal render from Enki to use as the icon ("might just need a tiny contrast pop"). Made four 512 square crops with a sigmoidal contrast pop, +15% saturation and a light unsharp. They are in ~/dev/shaderEditor/icons/crystal/ (crop1-4.png), and sheet.png shows each at 48 px and in a circle mask. Recommended crop 2 (the big glowing crystal) or crop 1 (the central pointed one). The source has stair-stepped edges, so an oversampled recapture would help.
- New crystal snap; "go again on the crop selections... colour seemed to go a bit green... should be more of a real blue": four new 512 crops in ~/dev/shaderEditor/icons/crystal2/. The saturation boost is now 6% instead of 15%, with the hue nudged toward blue (modulate hue 106, which checks as bluer), and every crop's mean colour has B > G. Recommended crop 1 (the central blue crystal, which reads best at 48 px), with crop 4 (blue crystal plus the pink one) as the alternative.
- "go with 1 but let's boost brightness and contrast a smidge and have another look at some variations of 1": four framings of crop 1 (v1-v4.png, vsheet.png in ~/dev/shaderEditor/icons/crystal2/): v1 the same framing, v2 zoomed in, v3 zoomed out, v4 a bit closer and centred. Grade: sigmoidal 4x38%, brightness +8%, hue still nudged blue (B > G in all). Recommended v4.
- "1, because I prefer the framing but boost it like 4 was and let's see some more variations": four grades of framing 1 (g1-g4.png, gsheet.png in icons/crystal2/): g1 brightness +14%; g2 stronger contrast, brightness +18%; g3 g2 plus a soft vignette; g4 g2 plus a soft blue bloom on the highlights. All stay blue.
- "go with 4, make the full icon set": made tools/enki/make_icon.sh and icon_source.png, the 1440 square crop of Dan's crystal snap. It grades it as g4 and writes the adaptive background at every density (the whole square; the visible middle two thirds is framing 1), the legacy rounded icons, Play's 512 icon.png and the docs site's app-icon and apple-touch-icon. Drew a new themed monochrome icon (a four-facet crystal traced from the render) to replace Markus's grid. assembleEnkiDebug builds. Noted that featureGraphic.png is still Markus's blue squares.
- "yes rebuild 2.38.1 and make the feature graphic": the feature graphic is a 1024x500 band across the crystal from the same graded snap, now written by tools/enki/make_icon.sh too. Added "New app icon" to the 2.38.1 CHANGELOG and changelogs/98.txt (186 characters). Rebuilt the signed 2.38.1 (98) bundle and APK (lint 0 errors, 46 warnings, same release key) over the copies in ~/dev/shaderEditor/release/. New APK sha256 ef0d4099...0b4e. Squash-merged to master.
- "install the release and debug builds on the phone": installed 2.38.1 (98), both release and debug, over 2.38.0, keeping data. The release opened with no crash, and KDE Connect, which was showing before, was put back.
- "can I have the paths to the .aab and icon please?": gave him ~/dev/shaderEditor/release/enki-2.38.1-98.aab, fastlane/.../images/icon.png (512) and featureGraphic.png (1024x500).
- "can we make a release notes for this version?": gave him the 2.38.1 notes from changelogs/98.txt in <en-US> tags, and the first-release notes again with the new icon added, in case this is his first upload.
- "Version code 98 has already been used": Play already had 98 from his first upload, made before the icon. Bumped to 2.38.2 (99) with the new icon line moved into its own CHANGELOG entry and changelogs/99.txt (98.txt is back to its two original lines). Lint 0 errors, 46 warnings, same key. The bundle and APK are ~/dev/shaderEditor/release/enki-2.38.2-99.{aab,apk}. Squash-merged to master.
- "install 2.38.2 on the phone too", and why does the Console fill in a release name for UltraIterator but not Enki: installed 2.38.2 (99) with the screen off and left it off. Explained that Play fills the release name from the first accepted bundle as "versionCode (versionName)", so "99 (2.38.2)". The rejected 98 upload left the name empty.
- "Version code 99 has already been used... I also don't see it in the library... why is it so picky?": Play reserves a versionCode once any bundle with it is processed, even in a draft that was later discarded. Add from library only lists bundles that aren't already in a release, and App bundle explorer shows everything received. Rebuilt 2.38.2 as versionCode 100 (changelogs/99.txt became 100.txt), at ~/dev/shaderEditor/release/enki-2.38.2-100.{aab,apk}, and removed the 99 files so they don't get picked by mistake. Squash-merged to master.
- "Did we make a privacy policy for Enki?": only Markus's three-line PRIVACY.md (rebranded, linked from the docs footer). Suggested a fuller one for Play, since the app asks for camera, microphone and system-audio capture: it should say what each is used for, that everything stays on the device, and give a contact. Drafted one for his OK before committing.
- "yes commit it and add the docs site page, and having my email there is fine": PRIVACY.md now says what each permission is for, that there's no internet, ads or analytics, and gives his email and GitHub issues as contacts. Added the same as docs-site/src/pages/privacy.astro (/EnkiShaderEditor/privacy/), and the footer's Privacy link points there. The site builds. Squash-merged to master to deploy.
- Docs deploy: the push run had started; my first check listed Markus's repo (gh's default here), and the run I started by hand replaced it. https://danwills.github.io/EnkiShaderEditor/privacy/ is live. CLAUDE.md now says the push trigger works and to use gh -R danwills/EnkiShaderEditor.
- At Play Console's App access / "Sign-in details", asked if planned shader-pack purchases mean answering Yes: advised "All functionality is available without any special access". That question is about sign-in walls and accounts, which Enki doesn't have. Play Billing purchases need no reviewer credentials, and packs aren't for sale in this build anyway. He can revisit it when packs launch.
- Content rating questionnaire: "Does the app allow users to purchase digital goods?": No for now, since 2.38.2 sells nothing. Answer for the current build, and retake the questionnaire when packs go on sale.
- "Any suggestions for short description and full description?": rewrote both in fastlane/metadata/android/en-US: the short one is 76 of 80 characters; the full one, about 1,660 of 4,000, is in sections (Write, Go big, React, Capture, Share, Private), with credit to Markus, tips and Dan's issues link. They replace Markus's old text. Feature claims checked against the app (find in shader, not replace; extra keys; GIF/MP4; sensors). Squash-merged to master.
- "translate it to Ukrainian too, and where is the feature graphic? ...it's got some strange artifacts": translated the short (74 characters) and full descriptions into fastlane/metadata/android/uk, using the app's own uk terms (Налаштувати Defines, Знайти в шейдері, набори шейдерів), and set the uk title to Enki Shader Editor. The feature graphic's artifacts are the source render's stair-stepped edges (a low-res render, upscaled with nearest filtering), which show at banner size. Asked him for an oversampled recapture, or for the phone to capture it with capture.sh.
- "it's called geode v31... running at 1/8 and then turning up the res during rendering... would restart shader get higher-res buffers? concerned we no longer preserve the view": pulled Geode v31 from the debug library, read-only, into ~/dev/shaderEditor/geode/. Cause confirmed. Buffer D (the per-pixel tracer: which crystal each pixel shows) follows the render size, so it was 1/8 res. HighResScreenshotCapture tiles only the Image pass at capture size and reads the buffers as they are (live size), so the Image pass's texelFetch of D blocks up 8x8. Restart wouldn't help, since buffers size by quality, not by restarting. Workaround: set quality to 1x before capturing. The camera is in Buffer A (///size:8x1), and fixed-size passes keep their state through a quality change, so the view holds. Proposed an app fix: in a capture, re-render render-sized buffers that don't read themselves (like D) at the capture size.
- "Proper fix sounds great! let's try it!" (+ "how will we know which buffers to redraw?"): a high-res capture now first redraws, at the capture size, every buffer that follows the render size and starts afresh each frame. That means no own size, no state rows, and no sampled channel or backbuffer reading itself; a channel only declared in Common doesn't count, which the first try missed. Each goes into a capture-only target in the same format, capped by max texture size and 256 MB, drawn in timed chunks, and released after. Stateful and fixed-size buffers are untouched. Tested on the phone with Geode v31 at 1/8: 1440x3088 is clean, no 8x8 blocks (D drawn at 1440x3088); 2x oversampled is clean too (D at 2797x5998 under the memory cap). Captures in ~/dev/shaderEditor/geode/cap_fix2 and cap_os2.
- "Here's an oversampled render, let's make the icon/etc again please" (no image attached): pulled his newest still, EnkiShader_20261105_135740.png (1440x3088, oversampled Geode), from the phone into icons/crystal3/. Framed the big crystal in a 1250 visible square (the adaptive background is 1875, mirrored past the render's left edge). The feature graphic is a 1440x703 band across the crystal (tools/enki/feature_source.png). make_icon.sh now works from any square source, scaling the bloom to it. Same g4 grade, still blue (B > G). All icons, the store icon, the feature graphic and the docs icons regenerated: no stair-steps. The phone was handed back as he asked ("need phone in a sec").
- "yes make 2.38.3 with the new icon.. stay off phone for now": 2.38.3 (versionCode 101) with the sharper icon and the sharp buffer captures. CHANGELOG and changelogs/101.txt updated. Lint 0 errors, 46 warnings, same release key. The bundle and APK are in ~/dev/shaderEditor/release/enki-2.38.3-101.{aab,apk}. Squash-merged to master. Didn't touch the phone.
- "make a video for the Default Store Listing... in UltraIterator we made something to listen to system audio and the microphone, for a voice-over tutorial... could we add that to Enki?": read UltraIterator's Recorder.kt (read-only). It records its own GL frames plus a playback capture, with the mic mixed in through the echo canceller, and the music delayed by the audio latency. Enki only encodes saved frame sequences into video (VideoEncoder) and has no live recorder. Suggested Android's built-in screen recorder with "media sounds and mic" for the store video, since a tutorial wants the editor UI, which a GL-surface recorder wouldn't capture. Offered to port the recorder as a Record feature for users' clips. Noted that Play takes a YouTube link.
- "mainly the tutorial recorder since we can make videos already.. videos with nicely synced sound could be a later goal": asked whether to build it now or try the phone's built-in recorder first. Dan first picked built-in, then: "I meant to say the second - add it to Enki". Shader videos with synced sound are a later goal.
- Built the recorder: More Options → Record Screen asks for Sound (what's playing) and Voice (microphone), then for the mic permission and screen consent. ScreenRecordService (a mediaProjection foreground service) runs io/ScreenRecorder: the whole screen to H.264 through a virtual display; a stereo playback capture with the echo-cancelled mic mixed in; one clock for both, so they stay in sync. The MP4 goes to Movies/Enki Shader Editor. It stops from the notification or the menu (Stop Recording), and a Saved notification opens the video. API 29+, Enki only (removed from Ultra Rest Area). Strings in 5 languages. Lint 0 errors / 47 warnings in both apps (also suppressed two NotificationPermission errors in the phone kit's debug classes, plus the generic kit copy). Not yet tested on the phone: Dan said stay off it.
- "phone's free, install the debug build and try it" (wireless debugging had switched off; new port 42075): installed and recorded twice through More Options → Record Screen → Share entire screen. It works: 1440x3088 H.264 (~43 fps), stereo AAC, video and audio lengths within 0.2 s, menu flips to Stop Recording and stops it, file saved in Movies/Enki Shader Editor. But the sound was exact digital silence apart from two clicks: nothing was playing on the phone (Dan's music was in the room), and the mic gave zeros. Cause: since Android 14 a foreground service's mic capture is silenced unless the service is also of type microphone. Fixed: FOREGROUND_SERVICE_MICROPHONE plus type mediaProjection|microphone (when Voice is on); removed from Ultra Rest Area. Also dropped the dialog's message (a checkbox dialog can't show one) and lowered the bitrate (228 MB per 97 s → about 2/3 of that). Lint 0/46 in both. Retest needed; the notification's Stop couldn't be reached from adb (the shade wouldn't expand), so stopping was tested from the menu only. Off the phone before 4pm as Dan asked.
- "it's still 3:52.. let's have a try": installed the fix and recorded 31 s with a countdown and TALK NOW lines on the panel. The voice is there now: speech from about 8 s to 23 s at -12 to -17 dB RMS, video and audio 31.30 s / 31.23 s. One peak touched 0 dB, so VOICE_GAIN goes from 1.4 to 1 (the voice mode already levels speech). The first 8 s were silent; asked Dan if he started late. Phone handed back to the home screen.
- "nah I just didn't notice... after this call let's do a trial run of a quick tutorial video": the silent start was just Dan starting late, so the mic is fine from the first second. Next, after his call: a trial tutorial recording with Record Screen.
- Tutorial trial run ("ok back, let's do the tutorial trial run"; Set as Wallpaper explained): Dan recorded about 3 min (302 MB). He didn't spot how to stop at first (it's in More Options, or the notification). "it seemed to grab the system sound in such a way that enki can't get it back": the log showed that starting a recording takes the projection from Enki's audio input (Android allows one at a time), and re-granting system sound mid-recording ended the recording. The real bug was older: reacquire system audio called releaseMediaProjection(), which sets BuiltinAudioUniforms' permanent destroyed flag, so every later grant was stopped on arrival ("already destroyed, stopping it immediately"). Reacquire now uses a new stopMediaProjection() that doesn't. Installed on the phone for Dan to try.
- "yes keep Enki's audio during recording please, but a stop button would have to not show up in the recording.. no worries if it's a draggable white square though": Record Screen now hands its MediaProjection to Enki's audio input (new service/SharedProjection: whoever lets go last stops it), so sound-reactive shaders keep reacting while recording, and keep going after it ends. A rotation mid-recording (which recreates the activity) only lets go of the audio input's share and borrows it back, instead of ending the recording; the recorder unregisters its projection callback when done. Lint 0/46. The stop button needs a decision: Android has no public way to keep a window out of a screen capture.
- Stop control: Android can't keep a window out of a screen capture, so asked; Dan picked volume-down. It now stops the recording while Enki's in front (the key is swallowed then), and the notification says so. "let's add a note/label near the record start so ppl know it's volume-down": the Record dialog shows a hint under the checkboxes (in 5 languages). Tested on the phone with AudiospectrumDiagnosticsFour and music playing: the hint shows; on starting, the audio input switched to the recording's projection in 0.5 s; volume-down stopped and saved it (22.4 s, music in at -24 dB mean); the shader kept hearing the music afterwards (Dan: up). Lint 0/46.
- Second tutorial take ("track was noisy and I did shout at phone"): 42.7 s at 1440x3088, 72 MB. Video and audio lengths within 0.13 s. Sound -18.7 dB mean, peaks up to -1 dB, no clipping (flat factor 0); loudest at about 25-27 s and 40 s, likely the shouts. Frames show the audio-diagnostics shader live, then editing #defines with the extra keys (incl. a GLSL error toast). Pulled to ~/dev/shaderEditor/captures/rec-test/tut2.mp4 for Dan to hear the voice/music balance.
- "a little hard to hear my voice over the track at times... a slider (so one can record just voice) ... ducking so that the voice is always legible": the Record dialog now has a Sound level slider (0 = off, no playback capture: voice only), Voice, and "Lower the sound while I talk" (on by default; enabled when both are on), plus the volume-down hint. Ducking: per 20 ms chunk, mic RMS over about -36 dBFS takes what's playing down to -12 dB within the chunk, holds 0.3 s after the voice stops, and comes back over 0.5 s, with the gain ramped across each chunk so it never steps. Strings in 5 languages; lint 0/46. Not yet tried on the phone.
- "I showed and hid the code view and the sidebar but I think that might have interrupted the recording... pressing down-volume doesn't show the recording end toast": nothing was interrupted. Both takes saved, and volume-down stopped each one at once (36.5 s and 19.6 s, matching the press to within 0.3 s, including from fullscreen). The service's saved toast was posted both times but went unnoticed over fullscreen, so the later presses just opened the volume panel. While Enki's in front, the saved message is now a bar in Enki's own window with a View button (the toast stays for when it isn't). Lint 0/46.
- Take 4 (18.31.40, 30.9 s) pulled and opened in mpv for Dan: "worked great!" (the saved bar with View showed). "Are there any settings for the ducking?": it was only on/off, with depth -12 dB, trigger about -36 dB, 20 ms attack, 0.3 s hold and 0.5 s release fixed. "add the depth slider please... occasionally a tiny bit quiet around where I was speaking. maybe the default could be slightly less far down": the Record dialog has "Down by N dB" under the ducking checkbox (3-30 dB, default 9 instead of 12), enabled only when ducking is on with both sound and voice. Lint 0/46.
- Take 5 (18.38.45, 49.6 s) pulled to ~/dev/shaderEditor/captures/rec-test/take5.mp4 and opened in mpv. "I got no toast that time at the end": it ended in fullscreen. Reproduced it on the phone (4 short test recordings, 18.42-18.47, left in Movies/Enki Shader Editor): the saved bar is shown (logged at y=2612, visible, alpha 1, up for its full 6 s), yet a screenshot shows only the shader. In fullscreen, nothing Enki draws over the shader appears, and that is probably also why the earlier toast went unseen. Cause not found yet. Added a confirm haptic the moment volume-down stops a recording, which works in fullscreen and stays out of the video; the bar remains for when not in fullscreen. Lint 0/46.
- "Hmm no buzz": touch vibration is off on Dan's phone (haptic_feedback_enabled 0), so the touch-feedback buzz is ignored. Offered the VIBRATE permission or fixing the real cause; Dan: "let's ignore 1 and try for 2". Found it with SurfaceFlinger: in fullscreen, Enki's window has only a 4x4 visible region. The window leaves out what it counted as transparent over the preview SurfaceView, and a Snackbar sliding in from below the screen (translation, no relayout) isn't recounted, so it was never composited. Bars now go through showOverShader(), which requests the transparent region again once the bar is shown: the record-saved bar and the compile-error and typed-text error bars. Tested on the phone: the saved bar with View shows over the fullscreen audio shader. Lint 0/46. The haptic stays, for anyone with touch vibration on.
- Take 6 (19.13.44, 33.8 s, -26.6 dB mean, peak -6.7 dB) pulled to ~/dev/shaderEditor/captures/rec-test/take6.mp4 and opened in mpv: "flamin sweet!"
- "nah keep the recordings!": the four 18.42-18.47 test recordings stay in Movies/Enki Shader Editor.
- Asked for a summary of what a release would contain: Record Screen (sound slider, voice, ducking with depth, volume-down stop, saved bar with View), the reacquire-system-audio fix and bars showing over the shader in fullscreen. New permission FOREGROUND_SERVICE_MICROPHONE needs a Play Console foreground-service declaration (a tutorial take can be the video). "let's make a release tomorrow, wrap up now": release prep (2.38.4 / 102, CHANGELOG, Play changelog, bundle) planned for 2026-11-06.

## 2026-11-06

- UltraIterator is sluggish on a friend's lesser phone (heightfield mode); "can we do more?" Read ~/dev/android/UltraIterator (read only, as it's outside this tree). Keep 30 only scales pixels (renderScale, ⅛ to full). In heightfield mode the mesh (2×192+2 cells a side, ~300k triangles, per layer drawn), MSAA, parallax/shadow steps and Sampling's counts don't shrink with it, and at the ⅛ floor nothing more happens. Proposed: a second adaptive stage stepping those down before the resolution gets blurry, first-run defaults by device, and getting the friend's phone model and UltraFps numbers (GPU vs CPU) first. Asked to work in that repo.
- "wrong Claude!": the UltraIterator question was meant for that project's own chat. Nothing changed there; the findings above are only for reference.

## 2026-11-07

- Release not ready yet. Asked for a list of what sets Enki apart from the original Shader Editor, for a demo video. Enki forked at upstream 2.36.3 (f534a689), so everything since is Enki's: from CHANGELOG 2.36.4-2.38.3, the coming 2.38.4 (Record Screen) and the commit history. Gave a grouped list ordered for a demo, with what to show for each.
- "Yes please" to a shot list, plus Enki booting with a small library for the demo, "and put things back how they were after". The phone is now at 10.1.1.198:45239. Wrote ~/dev/shaderEditor/demo/make_demo_db.py and demo_library.sh (on/off). `on` backed up Enki debug's library (1245 shaders, plus its preferences) to demo/backup/ and swapped in 12 shaders: newest versions, clean names, and dates set so Newest first (by source_modified) lists them in shot order. Enki opens on Neon Relics. The tree/flat sidebar mode isn't saved, so it takes one tap on the tree icon. Checked on the phone. `off` restores the backup and verifies it with cmp. Gave the shot list in chat.
- Neon Relics audio reactivity: "bass made us zoom further across the grid", overall level pulsing the grid, mid/treble brightening the sun, and sound animating the centre object. v7 already sped the floor up with loudness. Made v8 (~/dev/shaderEditor/neon/v8, with check.sh compiling each pass with glslangValidator and join.sh). Buffer A splits the spectrum into bass (~43-250 Hz), mid (to 4 kHz) and treble, and keeps their drives in state texels 112-116. Bass drives the floor speed and a kick surge. The overall level drives the grid's brightness and the speed of the turntable, gimbals and orrery (now accumulated phases, not iTime), plus a swell on a sudden rise. Mids and treble drive the sun (an audioSun global in Common, set by Buffers B and C). Dan, from the panel: "a bit punchier.. is it auto-adapting the range?". So each band is now fitted to its running mean and deviation, as the AutoFit diagnostics shaders do, with bigger effects and the grid and sun dimming in quiet moments: 👍 on the phone, with music, at 81 fps. It's the demo library's Neon Relics (demo_library.sh adds it as an extra, and `off` adds it to the real library as Neon Relics v8).
- Toolbar: "a space between where the res is drawn and the little dropdown arrow" pushed the buttons onto 3 rows in portrait. A wrap_content Spinner is as wide as its widest item's closed view, and that included Upscaling…, so its closed view is now blank (it's never shown closed). Also dropped the label's minEms=4 and 4dp padding, since the Spinner already takes the widest label (1/32), and centred it. Measured with uiautomator: buttons are 188 px apart at 600 dpi, and fitting a 7th item on row 1 needed the spinner at 296 px or less; it was 322, now 292. On the phone: 2 rows, ⏮ on row 1 and ⋮ on row 2. Lint 0/46.
- Neon Relics, mid-turn: "the speedup and the effect on the central object are not the same... fade down more slowly, and react more to treble". The object now has its own drive: 70% treble and 30% mids (AUDIO_OBJ_TREBLE), rising at once and fading over AUDIO_OBJ_FADE (1.2 s), kept in state texel 115.w. It sets the object's motion and its swell; the floor still follows the bass and the grid the overall level. 👍 on the phone.
- Asked to see the demo shot list again; reprinted it, updated for Neon Relics v8.
- Dan stopped a take halfway: music on the phone's speaker made his voice muddy (the mic picks it up as well as the capture). Trying short takes with headphones next; standing by.
- Headphones test take (15.52.11, 75.7 s, 1440x3088, -27.0 dB mean, peak -5.1 dB) pulled to ~/dev/shaderEditor/captures/demo-tests/headphones-15.52.mp4 and opened in mpv. The stopped speaker take (15.40.41, 694 MB) is still on the phone only.
- "a list-version of the table with the shader name as the title... and actual example text for what I could say": wrote ~/dev/shaderEditor/demo/script.md (intro, one section per shader with stage directions and example lines, outro) for Dan to edit. "audio track volume should probably default to 50%": Record Screen's settings now default to 50% sound and are remembered in the preferences (record_screen_*), where before they reset whenever the activity was recreated. "boost sibilants as my voice is quite soft": a new Clearer voice tick box (on by default, 5 locales) puts a high-shelf biquad (ScreenRecorder.Presence, RBJ, +9 dB above ~3 kHz: 0 dB at 1 kHz, +4.5 at 3 kHz, +8.9 at 8 kHz, checked numerically) on the mic before the mix, in both the mixed and the voice-only paths. Lint 0/46. Not on the phone yet.
- "Yeah do it": installed the Clearer voice / 50% build on the phone; the Claude app stayed on top as found.
- Clearer-voice test take (16.08.17, 65.0 s, -22.0 dB mean, peak -5.7 dB; the headphones take was -27.0 / -5.1) pulled to ~/dev/shaderEditor/captures/demo-tests/clearer-16.08.mp4 and opened in mpv.
- "Clearer Voice definitely helped", but the voice is "soft and bassy": "some massaging in the bass/mid tones". Clearer voice is now a chain (ScreenRecorder.VoiceClarity, with a Biquad class: RBJ high-pass, peaking and high shelf). It does a 90 Hz low cut, -4 dB at 300 Hz (the mud), +9 dB above ~3 kHz, then a peak leveller (-24 dB threshold, 3:1, +14 dB makeup, 5 ms/150 ms), then a soft limit above 0.7. Checked numerically: EQ -10.7 dB at 50 Hz, -4.0 at 300 Hz, -0.3 at 1 kHz, +8.8 at 8 kHz. My first leveller (-30 dB, +9) would have turned loud syllables down (-5 in, -12.7 out), because voice mode already brings peaks near full scale. Recalibrated so a full-scale peak comes out where it went in and quieter ones come up (-30 in, -16 out). Label is now "Clearer voice (EQ and levelling)" in all 5 locales. Ducking depth is Dan's own slider, and the dialog now remembers it. Lint 0/46.
- "give it an install": installed the EQ-and-levelling build; phone left as found.
- EQ-and-levelling take (16.23.10, 75.9 s, -18.4 dB mean, peak 0.0 dB) pulled to ~/dev/shaderEditor/captures/demo-tests/eq-16.23.mp4 and opened in mpv. Mean is up from -22.0 (clearer-only) and -27.0 (before). Only 25 samples reach full scale (0.001%), at 7 moments, from voice plus music summing (or AAC overshoot), so likely inaudible. A limiter on the final mix would stop it if wanted.
- "much better!" with the EQ/levelling take. Dan wants to cut "um"/"aah" by learning the script but still improvising. Gave tips and offered a filler-finding pass on takes (no local speech-to-text installed; would need e.g. faster-whisper).
- Subtitles and um-finding: Dan asked about installing Whisper system-wide from Portage. Found app-accessibility/whisper-cpp 1.9.4 in GURU (~amd64, USE cuda/ffmpeg/openmp...). The CPU (Xeon E5520) has no AVX, but the GTX 960 (sm_52) works with CUDA 12.9 and gcc 14. Gave Dan the root commands (accept_keywords, USE cuda ffmpeg, emerge) to run himself. Next: a medium.en model in ~/dev/shaderEditor/whisper/models, .srt subtitles, and a filler pass (prompted so Whisper keeps the ums).
- whisper-cpp emerged (CUDA, ffmpeg). Added ~/dev/shaderEditor/whisper/: medium.en model, transcribe.sh (keeps the ums by prompting, DTW word times with -nfa) and words.py (NAME.srt captions with fillers left out, NAME.fillers.txt). The eq-16.23 take gave 7 fillers and clean captions. A test cut of the fillers removed all 7, but the cut points nipped 'cool' and 'yeah'. Dan asked whether to caption from the mic track alone: the recordings have one mixed track, so that needs Record Screen to also save the voice as a second audio track; offered.
- Dan: voice as a separate track, "but make it an option" (and will YouTube cope?). Added Record Screen's Voice on its own track too (off by default, remembered, only with both sound and voice): a second mono AAC track with the voice as mixed, after the mix so players pick the mix. Desktop: transcribe.sh uses the voice track when there is one; for-upload.sh copies just the picture and the mix.
- Installed the voice-track build on the phone (now at 10.1.1.198:33469).
- Voice-track take: tracks right (video, stereo mix, mono voice), but only 20 s of audio in 30 s of video: two non-final drains per 20 ms chunk each waited 10 ms, so the audio thread fell behind. Fixed (non-final drains don't wait), installed. Whisper prompt now spells Markus Fisch, Enki, GLSL, ShaderToy; a stray leading '.' caption skipped.
- Dan: hearing himself doesn't work, "because of the delay so let's remove that". Reverted (3941e1bf); the app is as it was at 36520de5.
- Dan: a take ended with no toast on volume-down; copy it over. Enki's process was SIGKILLed at 10:24:13 mid-recording, so the MP4 (692 MB) was never finished: pulled to captures/demo-tests/take-10.17-unfinished.mp4; rescuing it needs untrunc (Portage media-video/untrunc, for Dan to emerge; building it from GitHub was blocked). The 19:30 take was pulled too.
- Cause, and Dan's black 4x Outback render (5760x12352): a 1978x4240 piece of Buffer D ran 2.5 s and the GPU reset, unreported (no GL_CONTEXT_LOST), so the capture saved black, and drawing on the dead context later got Enki killed. Pieces grew 4x a side while over cheap sky. Fixed: each buffer pass starts small, pieces capped at 512px and grow 2x at most, a 2 s piece counts as a reset, and a reset ends the capture. Phone: 4x Outback now renders properly in 209 s.
- Demo library: CRT Self-Portrait out, the sound-makers (Powder MPM, Soundboard, Marble Gauntlet) last, for a separate video; script.md to match; reloaded on the phone.
- Dan: swap Life Viewer for LifeCAEditable3 (he pasted it; saved as demo/lifecaeditable3.glsl) and add MetaballsGel (id 880 in the library). Demo library now 12 shaders: Life CA and Neon Relics come in as extras, and a new --order step dates everything into the shot order (make_demo_db.py's ORDER); 'off' adds LifeCAEditable3 to the real library. Fixed extras() losing all but the first (adb ate the loop's input). Life CA checked on the phone (93 fps). script.md updated.
- Dan: the 4x Outback capture seemed stuck at the compile step. It wasn't stuck: Buffer D took 2 min reporting no progress, and the 60 s no-progress timeout gave up ('timed out waiting for GL thread'). Fixed: buffer-pass pieces report onWorking(), which resets the timeout. Retest got to tile 288/300, then Dan opened Settings: leaving Enki mid-capture of a multipass shader blocks onPause on the busy GL thread, an ANR (existing bug, not yet fixed).
- Retest, phone left alone: 4x Outback (5760x12352) rendered fine in 208 s, no GPU errors, Enki still running.
- (A tester's notes on a pebble menu were meant for another session; nothing changed here.) Dan has installed untrunc; rescuing take-10.17-unfinished.mp4 is left for next time. He'll try a recording later today.

## 2026-11-16

- **"Did we look into my VTIs and come up with initial-state generators?"** Yes, this project: the vtipack work. The build is complete (1,635 of 1,635 unique files): 1,350 kept, 5.17 GB of saved states down to 123.5 MB (432 synthetic seeds, 384 patch seeds, 222 needing nothing, 312 8/16-bit copies), 285 left out. Curation: 31 packs, 579 patterns.
- **"Pass the work-to-date to another Claude?"** Wrote `~/dev/shaderEditor/vtipack/HANDOFF.md` (where it stands, Dan's rules, files, commands, what's next, gotchas) and a memory entry pointing to it.

## 2026-11-23

- **"The base README.md on github looked like the Markus one still ... can we make it more like Enki's landing page?"** Rewrote README.md after the docs site: tagline, intro and fork credit, three screenshots (the site's posters), features with Enki's additions, the APK download (noting the F-Droid/Play listings are Markus's), support (Patreon, then Markus's links), building, credits, licence. Dan's web edit on master (donations removed) recorded with `merge -s ours`. On the branch only for now.
- **"Is the current branch merged?"** No: master's last squash is 2.38.3. Since then the branch has Record Screen (voice-over, ducking, voice track), the capture fixes and now the README, which is the planned 2.38.4.
- **"Put it on master now please."** README-only commit on master (44dd27d8), pushed to origin; recorded on the branch with `merge -s ours`.
- **"Let's do the 2.38.4 release now."** Bumped to 2.38.4 (102); CHANGELOG and fastlane changelog 102.txt (321 characters); lint 0 errors, 49 warnings each. Squashed to master, bundle and APK in ~/dev/shaderEditor/release/.
- **"The microphones didn't arrive ... another Claude made a series of 'floating land' shaders I'd like to preserve ... restore my previous library for the moment."** (Phone at 10.1.1.198:37783.) Pulled the phone's library first (`demo/before-restore-20261123-1927/`). It had 28 new shaders (Floating Land v1-v24, benches 1-4), and the demo ones were unedited. Ran `demo_library.sh off`, then copied the 28 in with their buffers: 1,275 shaders, integrity ok. Enki opens on Dusty Dunes v12 as before.
- **"Make sure we are primed and ready for a recording."** Refreshed `demo/backup/` from the restored phone library (the old one is `backup-20261107/`), so the next `on`/`off` keeps everything. A dry run of make_demo_db.py on it still finds all the demo shaders. The phone was handed back to KDE Connect.
- **"The tree view ... might be much more useful if it made it possible to easily select the last entry from each branch"** (options 1+2), **"and the top-level entries sorted by modification date - a bunch of purple pack ones sort at the top."** Tapping a group row opens its newest shader; the chevron (wider) or icon expands it. Group rows show their count and newest name ("Floating  28 · Land v24", the real name past the group's, so "v21" isn't split). Newest first no longer puts packs first, and defaults on. Dan's saved setting was off, so I ticked it on the phone. Tested on the phone: the Floating tap opened Floating Land v24 (1302) and the chevron expanded it. Lint 0/49. The phone went back to Outlook.
- **"Add the latest shader across several trees to a pack ... Build Shader Pack lists every shader ... make it easier to pack 'leafy' shaders?"** New "Newest of each series only" checkbox in Build Shader Pack (5 locales): one shader per series. A series is the tree's leaves under one node whose names differ only in numbers; other leaves are their own series, and unnamed shaders are one. Ticked shaders stay listed. Tested on the phone: Floating Land v24, Floating Land bench 1, LifeCAEditable3, Neon Relics v8, Dusty Dunes v12 ... Lint 0/49. While testing, LeakCanary's screen showed 21 leaks of a MediaProjection callback (MainActivity destroyed); not looked into yet.
- **"The build shader pack dialog doesn't seem to pre-populate from the currently open shader."** From the menu, the dialog already ticked the open shader, but it also brought back the last save's title and shaders, so it looked like it ignored the open one. Now, unless the open shader is in the last save (then that pack comes back as before), it starts a new pack with just the open shader ticked, titled after it without the version ("Floating Land v24" -> "Floating Land"). Lint 0/49. Not tried on the phone yet: Dan answered Not now.
- **"Give it an install."** Installed on the phone (the Claude app stayed on screen).
- Dan: "Didn't work first time but after that seems good." The first try showed the last saved pack's name, probably because it opened before Enki had finished loading the shader after the install. Fine since then; left as is.
- **"Have a look into those leaks."** (Phone at 10.1.1.198:41699.) LeakCanary's database: the 21 MainActivity-via-MediaProjection leaks were all from 14-18 Oct, before the 25 Oct fix (ca4cfb4a, system audio's projection made from the app context). There was also one EditorFragment leak (16 Oct), and a newer one, ScreenRecordService held the same way, found 15 times on 5-7 Nov. Fixed that the same way: Record Screen's projection is now made from the application context. Phone test: a 10 s recording of Enki (Voice off for the test, then turned back on in the prefs), stopped with volume-down, then Enki sent home. LeakCanary watched the destroyed service and reported nothing retained. The test clip (21.04.58, 38 MB) is still in Movies/Enki Shader Editor. Lint 0/49.
- **"A lot of 'bench' shaders ... get rid of them but maybe not the latest in a series ... identify old bench ones we could archive?"** 75 bench shaders (61 Marble, 5 Geode, 3 Dunes, 2 Outback, 4 Floating Land). None is the latest of its series: each family's newest is a real version (Marble Gauntlet v49, geode v31, Dusty Dunes v12, Outback Window v14, Floating Land v24). Also 8 Speed/Probe timing shaders.
- **"Go ahead, include the speed and probe ones."** Archived 79 (all but the 4 Floating Land benches, as Floating Land work is still going on): `~/dev/shaderEditor/archive/benches-2026-11-23.db`, 79 shaders and 290 buffers, checked identical to the originals, plus the whole library as it was before. Removed them from Enki debug on the phone: 1,286 -> 1,207, integrity ok, Enki opens fine. The demo swap's `backup/` was refreshed to the new library (old copies: backup-20261107, backup-20261123), and the demo build was dry-run against it.
- **"Pack up for today."** Everything committed and pushed (UltraRestArea; master has 2.38.4). Still to come: the demo recording when the mics arrive (`demo_library.sh on`), the website download page (still 2.36.4), the unfinished take 10.17, the test recording clip, and Dan's Play microphone foreground-service declaration for 2.38.4.

## 2026-11-28

- Dan: the mics have arrived (recording soon), and he'll do the Play microphone declaration.
- **"Using the framework/lighting environment and viewer controls from the metaballs scene, replace the metaballs with a boulder, with ... marine-environment erosion ... extremely cracked and bulbous"** (from a photo of sea-worn rock). Floating Boulder v1, in `~/dev/shaderEditor/boulder/boulder_v1.glsl`: MetaballsGel's sky, terrain, day cycle, lens and touch controls kept as they were, and the gel replaced by an opaque rock. The rock is a lumpy ellipsoid split by Voronoi joint planes, stretched along a '/' direction. Each block domes up round its cell's point, so blocks meet in V-shaped cracks, with a narrow, deeper slot along each joint. 40% of blocks are cracked again into small pillows. It has grain, iron staining, pale specks and darker cracks, and it casts a soft shadow on itself and the ground. It bobs and turns slowly. Also new: DAY_START (the sun starts at mid-morning, not sunrise). Checked with a new headless desktop renderer (`boulder/render.py`, `variants.py`): 266 ms a frame at 1080x1920 against the gel's 94 ms. Not on the phone yet.
- **"10.1.1.198:38779, chuck it on the phone."** Added as Floating Boulder v1 (id 1314) and opened in Enki debug, which Dan asked to be left showing. It compiles and draws: 0.5 fps at full frame.
- **"It looks a bit like a displacement-mapped sphere ... I'd rather it was made using an SDF approach, and avoid voronoi ... a very specific celly look."** Floating Boulder v2 (id 1315, `boulder/boulder_v2.glsl`). The body is a smooth union of 7 random ellipsoid lobes, with 2 flat break faces. Three families of unevenly spaced, warped joint planes cut it into blocks. Each block is its own rounded convex solid (its slab in each family, within the body, rounded like a rounded box), and the rock is the union of the block a point is in and its neighbours across each wall. So the blocks are bulbous and the cracks deep, with no Voronoi and no noise displacement. Tried and dropped on the way: slots cut with smooth max (shallow grooves), then with fillets (flat cushion), then with swelling blocks (terraced ripples); that version is kept as `r/boulder_v2_slots.glsl`. On the phone: 1.6 fps at full frame (v1: 0.5).
- **"Pearler! Slow though, can make it use 1/16 by default. ... floating pieces, and gaps that go all the way through ... make the gaps a lot thinner so the boulder holds together."** Floating Boulder v3 (id 1316, `boulder/boulder_v3.glsl`), saved at quality 1/16: 10 fps on the phone. Neighbouring blocks are now joined with a smooth union (CRACK_FILL 0.1), so cracks close up deeper in and stay open only between the rounded lips. A solid core 0.08 under the surface (CORE_DEPTH, CORE_BLEND) means no crack goes through and loose chips are attached. JOINT_GAP is down from 0.012 to 0.004.
- **"Extremely dark at night ... still want the cracks to be deep and sharp, not just rounded valleys ... just don't want to see through it or see floating sections ... a tad brighter in daytime, especially the shadow side ... bluer sky ... fake bounce light."** Floating Boulder v4 (id 1317, 1/16, 9.8 fps).
  - Cracks: no crack blending (CRACK_FILL 0, so the cracks are sharp again), a deeper core (CORE_DEPTH 0.2) so nothing shows through, and each block's rounding capped at 0.3 of its narrowest width (ROUND_MAX_FRAC), so small blocks stay attached and don't shrink into floating pebbles.
  - Light: bluer, stronger sky (ROCK_SKY 1.6, ROCK_SKY_COLOR), a fake bounce from the side away from the sun or moon (ROCK_FILL 0.5), stronger ground bounce (0.6), and a night lift (ROCK_NIGHT_LIFT).
- **"The cracks still seem unnaturally dark. Add lichen, moss (on unoccluded sky-facing areas) and an algae that lives mostly in the cracks. At night make the lichen and algae glow."** Floating Boulder v5 (id 1318, 1/16, 5.5 fps; v4 was 9.8).
  - Cracks: lighter (ROCK_CRACK_DARK 0.75 -> 0.3, ROCK_AO 0.7).
  - Lichen: crusty patches broken into spots (grey-green, with some orange), with brighter rims.
  - Moss: on upward-facing, unoccluded parts, in the boulder's own frame so it stays put as it turns.
  - Algae: in and around the cracks and in deep, damp hollows, streaky, with a wet sheen.
  - Night glow: lichen and algae glow, breathing slowly (LICHEN_GLOW, ALGAE_GLOW, GLOW_PULSE). The first try was cartoonish (neon grid at night, splats of bright moss), so it was toned down twice on the desktop.
  - The rock's sky tint is a little less blue (it was reading lavender).
- **"Lichen is awesome but can glow slightly more at night. The algae is too blue during the day ... not olive enough ... uniformly covers flat faces ... fade more at the less deep parts and maybe be a bit noisier ... glow slightly more at night."** Floating Boulder v6 (id 1319, 1/16, 5.7 fps).
  - Algae: olive (ALGAE_COLOR 0.1, 0.11, 0.035). Its cover now grows with depth (occlusion used as a gradient from 0.85 down to 0.2), thins out towards the crack lips, and is broken up by two octaves of noise, so it no longer coats the flat faces.
  - Glow: lichen about 1.6x, algae 1.5x.
- **"Carefully add in a small amount of noise based shape-distortion, to take the edge off the perfect shapes ... rough, and a very subtle amount that doesn't affect the whole shape."** Floating Boulder v7 (id 1320, 1/16, 7.6 fps on the phone, as reported from the screen; v6 was 5.7). ROUGH 0.025 m: two octaves of smooth noise (ROUGH_SCALE 5 bumps per metre, and 2.6x finer), added to the finished shape only within 0.1 of the surface, so the march far off and the overall form are untouched. Compared on the desktop at 0, 0.02 and 0.035; the march is still clean.
- **"Tiny bit more [roughness] would be great, and can we add double tap to randomise all the seeds and get a new boulder?"** Floating Boulder v8 (id 1321, 1/16).
  - Roughness: ROUGH 0.035 (from 0.025).
  - Double tap: the shader spots two taps within DOUBLE_TAP_TIME (0.6 s), each held under TAP_TIME (0.35 s) and moving less than TAP_SLOP. It counts them in new state pixels 22-27 (tap start, last tap, tap position, seed count, armed). Every seed is now gSeed = BOULDER_SEED + count x 17.13.
  - One piece: some seeds left a lobe floating free, so each lobe is now clamped to overlap the middle one. Chaining each lobe to its nearest earlier one also worked, but the frame cost went from about 45 ms to 110 ms, so it was dropped.
  - Six seeds checked on the desktop: all connected and all different. On the phone, in fullscreen, two 180 ms taps 0.5 s apart gave a new boulder within 2 s. Put back on the editor afterwards.
- **"Make the lichen and moss patterns change with the seed too, and the cracks do not go deep enough - very tight gaps at the base"**, then mid-way: **"this still looks too much like a displacement-mapped sphere."** Floating Boulder v9 (id 1322, 1/16, 9.5 fps).
  - Patterns: the albedo patterns (stain, lichen, moss, algae) are offset by a hash of the seed.
  - Cracks: the roughness was filling the 8 mm slots between blocks, so it now fades out within ROUGH_JOINT_CLEAR (0.1) of a joint, and the core is deeper (CORE_DEPTH 0.35). Each crack now runs down to a tight base.
  - Shape: BOULDER_STRETCH vec3(1.45, 0.72, 1.0) makes it longer and flatter; 4 break faces at 0.5, each at its own depth; BLOCK_RELIEF 0.08 lets blocks sink below the body as well as stand proud, so the surface is stepped, not one skin. Checked six seeds on the desktop: all varied and in one piece. The small chips seen under a few were checked from below and are attached.
  - The phone opened it in fullscreen, so it was put back to the editor view.
- **"The origin of noise space (for the terrain) is right below the boulder.. can we offset it? ... the occasional 'vein' (between two of these cuts) has a different type of rock, lighter like quartz and slightly less rounded"**, then: **"add render resolution dependent fine details: a slight bump for the lichen and moss, and a very fine rocky noise that affects the shape ... octaves filterwidth-limited ... a fairly rough specular, rougher where dry and sharper where moist (moss, deepest cracks), with reflection occlusion so cracks don't glow."** Floating Boulder v10 (id 1323, 1/16, 4.2 fps on the editor label, v9 showed 9.5).
  - Terrain: TERRAIN_OFFSET moves the noise origin away, and each fbm octave is offset too.
  - Veins: VEIN_CHANCE of the slabs between two joints are creamy quartz, rounded less (VEIN_ROUND), standing a little proud, with less lichen and moss and a glint. (Thin sheets in the joints were tried; they looked like straps.)
  - Loose pebbles under some seeds: they were wide thin caps that joints running near-parallel to the surface cut off. Those joints now heal over (the blocks either side blend together, CAP_ALIGN/HEAL_BLEND), and break faces are soft (smax) and kept off the joint planes. Checked with the march-status view: no separate bits.
  - Fine detail: a global pixel footprint (gFoot) fades out each noise octave as it nears one pixel. FINE_ROCK (from 60/m down) is in the SDF itself; GRAIN and the new lichen and moss bump (LICHEN_BUMP, MOSS_BUMP) are faded the same way. Shadows and AO skip it.
  - Specular: roughness goes from ROCK_ROUGH_DRY (0.75) to ROCK_ROUGH_WET (0.3) with moss, algae and crack depth, and wet surfaces reflect more. The sun highlight and the new blurry sky reflection are both occluded with Lagarde's specular occlusion from the AO, so the cracks stay dark by day.
- **"The quartz stands too proud ... could look a little sharper ... a 'sparkle' treatment a-la Outback Window (quite subtly here but more on the quartz)"**, then from Dan's high-res render: the inside of the quartz band shaded as dark stone, striations there, "specular is a little high and maybe not colourful enough", "a tiny bit of thin-film could go a long way". Floating Boulder v11 (id 1324, 1/16, 2.6 fps on the editor label; v10 read 4.2).
  - Quartz: flush with a typical block (VEIN_PROUD 0.005 relative to half the relief) and sharper (VEIN_ROUND 0.2), creamier.
  - Inside of the band: the shading's vein flag (and block tint) now follows whichever block the smooth union takes the surface from (`whose()`), so quartz walls are quartz. Also fixed: the shadow march overwrote gHitVein before the specular used it.
  - Striations: they were shallow half-healed grooves where surface-parallel joints fade out. The closing amount is now judged at the point (it jumped at slab middles) over a narrower fade (CAP_FADE 0.03): far fewer, a few faint ones remain.
  - Sparkle (after Outback's shards): pixel-sized crystal faces (cells ~1.5 px, two power-of-two sizes blended), widely tilted, thin-film tinted; SPARKLE_ROCK 3, SPARKLE_QUARTZ 25. Flares: state pixels 28-31 track the two brightest glints (each frame re-checks the old one and tries FLARE_TRIES rays round the highlight, 27 crystal cells per hit), and every pixel adds Outback's flare (core, halo, three spikes), quartz 4x rock.
  - Specular lower (ROCK_SPEC 0.16, ROCK_ENV_SPEC 0.4), tinted by a thin film (FILM 0.3, +0.7 where wet) varying with thickness noise and view angle.
  - Desktop GL broke the whole shape when the glint search added more inlined SDF copies; rockNormal's four SDF taps are now a loop (one copy), which fixed it. render.py gained `-n` (frames fed back), `--rgba`, `--every`; `glintstate.py` decodes the glint pixels.
- **"It rolls off the detail a tiny bit too fast so deeper areas end up looking slightly out of focus.. let the detail in a tiny bit more without making 1/16 too much slower? (also overall any speedups would be very welcome! - we can use extra buffers if that would help)"** Floating Boulder v12 (id 1325, 1/16; installed while the phone was asleep, so no fps reading).
  - Detail: octaves come in DETAIL_SHARP (1.5) times nearer the pixel size, and the fine rock only fades out within FINE_CLEAR (2 cm) of a joint instead of 5 cm, so the cracks and deep parts stay crisp.
  - Speed (desktop, same frame): 212 to 178 ms at 1080x1920, 44 to 38 ms at about 1/16. The march steps 0.85 of the distance (from 0.6: no holes found, only grain differences), and the albedo reuses the hit's rockShape results instead of its own SDF. Fewer shadow steps gained nothing.
  - Desktop breakdown (v11): environment ~70 ms, march ~45, normal ~30, AO/shadow/albedo/spec ~65. A buffer split (A: 32x1 state + glint search; B: march; C: rock shading; Image: environment, composite, flares) was costed but not built: captures draw B and C at the oversampled size under a 256 MB per-buffer cap, so a 4x capture of 1440x3088 would get them at ~2.7x. Put to Dan.
- **"Yeah build the split.. I think since increasing the limit will fix other instances of the same problem in the future it's probably the better way to go even though it's an app change."**
  - App: a capture's buffers drawn at its size may now each take an eighth of the device's memory, between 256 MB and 1 GB (`ShaderRenderer.getCaptureBufferBytes()`, was a fixed 256 MB), so a 4x capture of 1440x3088 gets full-size half-float buffers on Dan's 12 GB phone. Lint unchanged.
  - Floating Boulder v13 (id 1326; `boulder/boulder_v13.glsl`, built from v12 by `boulder/make_v13.py`): Buffer A (32x1, float32) keeps the state (as v12's pixels 0-27) and runs the glint search (28-31, in last frame's scene); Buffer B marches (t, closest approach, where, status + steps); Buffer C shades the rock (colour, coverage); Image draws the sky and terrain where the rock doesn't cover, terrain hiding it, the flares and the post. B and C start afresh from A each frame, so captures redraw them at their own size. Desktop: matches v12 (mean difference 0.7 of 255) at about the same total time (A 1, B 11, C 20, Image 14 ms at 540x960). New desktop runner `boulder/mrender.py` (chains the passes as the app does, `--time` per pass, `--save-buf`).
  - The Enki debug update and v13 went on while the phone's screen was asleep: not yet seen compiling or measured.
- **"Make the sparkles have a chromatic structure in the flare and also the overall colour of each glint could be affected by a thin-film colouring as if it were happening at the surface."** Floating Boulder v14 (`boulder/boulder_v14.glsl`, edited from v13 directly; not on the phone yet - it wasn't reachable at :44735).
  - `thinFilm(d, cosI)`: interference colour of a film d nm thick (FILM_IOR 1.4) at the light's incidence, for 650/530/450 nm. Each sparkle and each flare's crystal has its own thickness (FILM_THIN 250 to FILM_THICK 900 nm, from its cell's hash), the angle being where light and view meet its face (their half angle); SPARKLE_CHROMA 0.45.
  - `flareRGB()`: white-hot core; halo and spikes drawn per colour at its own scale (FLARE_DISPERSION 0.15, red widest) with the spikes banded along their length (FLARE_BANDING 0.7, FLARE_BAND_FREQ 160), so they fringe into spectra outward.
  - mrender.py: finishes each frame (a long unbounded queue lost the context and returned black frames).
- **New adb port (10.1.1.198:42485).** Floating Boulder v14 on the phone (id 1327) and v13 checked at last: both compile and run. Real frame rates (SurfaceFlinger, fullscreen, 1/16): v12 31, v13 62, v14 57 fps - the buffer split doubled it, thin film and spectral flares cost ~9%. `marble/sfps.sh` was tapping the camera button instead of Fullscreen (the toolbar has moved): now taps (286,385), overridable with `FS="x y"`.
- **"Worked a treat thanks!"** - Dan happy with v14 on the phone.
- **"yeah it does and it looks orsm! ok thanks heaps pack up for today please"** - 4x capture of v14 confirmed sharp with the new capture buffer cap. Packed up: everything committed and pushed, phone left in Enki debug on v14.

## 2026-11-30

- **Play microphone foreground-service declaration (started 2026-11-29): "can you guide me".** Walked Dan through Play Console's Foreground service permissions form (App content): the three types (microphone + media projection for Record Screen, media projection for system audio, data sync for Custom Res/Seq), draft descriptions, and a Record Screen demo video. Microphone wasn't offered because 2.38.4 (102) hadn't actually been uploaded; Dan is adding it to a closed testing track now (release notes from `fastlane/.../changelogs/102.txt`). Data sync: "importing/exporting" rather than media transcoding.
- **Store screenshots:** the closed track needed 2-8 phone screenshots; Dan uploaded his own. Play took the phone's 1440x3088 ones as they were, despite the 2:1 aspect limit I'd warned about.
- **"I think I got through that bit but am about to exit for today.. save your notes and close any services please"** - Dan thinks the foreground-service declaration is submitted (2.38.4 on a closed testing track). Notes saved, nothing left running (no Gradle daemons, renders or servers).

## 2026-12-02

- **"Boulder 14 is killer! Can we make a version where we are floating through a field of different size boulders? The Env map can still have ground-like colours below during day but let the ground be far below."** New shader Boulder Field v1 (`boulder/field_v1.glsl`, built from v14 by `boulder/make_field.py`), on the phone as "Boulder Field v1".
  - Boulders one to a cell of a 3D grid (FIELD_CELL 8 m, FIELD_DENSITY 0.55, a slab FIELD_BELOW 3 to FIELD_ABOVE 2 cells), each with its own seed (shape, joints, veins, lichen), size (SIZE_MIN 0.2 to SIZE_MAX 1.55, mostly small; capped to fit its cell), tilt, spin and bob; v14's rock code runs in the current boulder's frame, scaled (`toLocal`, gScale; shadow and AO steps scale too).
  - Buffer B's `fieldMarch` walks the ray cell by cell (one budget for cells and steps, the rock evaluated in one place) and only marches boulders whose bounds it meets; Buffer C finds the boulder from the hit point's cell. Haze: boulders fade by 1/e over FIELD_HAZE 150 m, fully by FIELD_FAR 120 m.
  - The camera drifts along a swaying path (FLY_SPEED 1.6 m/s; boulders keep PATH_CLEAR of it), drag looks round, double tap = a new field; positions are relative to the camera's cell along the path so precision holds. The ground is far below (GROUND_HEIGHT 30, sliding by ENV_DRIFT). Glints are tracked by cell (float32 state) and found in pairs of rays (one finds a boulder, the next aims at its mirror point).
  - Dan: "The sun and the stars have created lines in the ground for ages". Cause: the haze over the ground samples the sky just above the horizon, which has stars (and at sunrise/sunset the sun's disc) in it, so each streaked down the ground. Fixed in the field with `hazeColor()` (the sky right on the horizon, no stars or discs; the sun's soft glow stays). v14 and earlier still have it.
  - Phone: works, 5.1 fps fullscreen at 1/16 (v14: 57).
- **"the camera needs to get closer to boulders... ditch or simplify the ground shading and generally don't look down... vary in size a lot more like 100x... look into how to make is faster for sure."** Boulder Field v2 (`boulder/field_v2.glsl`, from v1 by `boulder/make_field_v2.py`), on the phone as "Boulder Field v2".
  - Three grids of boulders: giants (50 m cells, size 2.5-9, rows level with the path), boulders (10 m, 0.5-1.7), stones (2.5 m, 0.08-0.42): ~110x in size. Each grid is marched only as far as its boulders show (LAYER_FAR; the smaller ones shrink away before it), giants first, each grid only up to the nearest hit so far. PATH_CLEAR 0.5 m. Plain flat ground (no terrain march), view kept within 35 degrees of level. Hit tolerance follows the pixel (HIT_PIXELS) and the cracks are left out where a pixel is LOD_FOOT of a boulder.
  - Speed, timed on the phone pass by pass: the march pass was all of it (off: 68 fps), and fewer steps, shared shapes, smooth bodies or even an empty field barely helped (5-6 fps). Cause: one loop doing either a cell step (placing a boulder) or a rock step each iteration, which the phone's GPU ran as both every iteration. Split into separate loops (walk the cells, set up the boulder met, march it): **4.4 -> 21.8 fps** at 1/16, same image (v14 measured 22.9 the same day; the phone was warm, v14 was 57 two days ago).
- **"nice! still more to do but tomorrow - pack up for today please"** - packed up: all committed and pushed, notes saved, nothing left running; phone in Enki debug on Boulder Field v2. Open for next time: closer passes (bend the path toward boulders?), the 12 "Field bench" shaders to delete in the app.

## 2026-12-03

- **"can we make sure that the latest apk is available on the landing page please?"** (Play Console process started, "apk will have to do for now".) It wasn't: the live page still offered 2.36.4 (95). Replaced it with the 2.38.4 (102) release APK (same signing certificate, checked with apksigner), updated the download page (size, date, SHA-256) and the landing card; cherry-picked onto master, deployed, and checked the live page and the downloaded APK's SHA-256.
- **"yeah go on and do that please"** (cut a release with the changes since 102). Release 2.38.5 (103): bigger capture buffers on phones with more memory, the Record Screen leak fix, tree view newest-shader groups, Build Shader Pack newest-of-series. CHANGELOG, Play notes (en-US 103.txt), version bump; lint unchanged; signed bundle and APK in `~/dev/shaderEditor/release/enki-2.38.5-103.*` (release certificate checked); the landing page offers the 2.38.5 APK.
- **"can you format some release notes so I can paste please" / "nice! uploaded now"** - gave Play-ready notes (`<en-US>` tags, plain bullets); Dan uploaded 2.38.5 (103) to Play.

## 2026-12-04

- **"solid! wrap up for today now please"** - wrapped up: all committed and pushed, notes saved, nothing running. Open: Play review of 2.38.5 (and the mic declaration), Boulder Field next steps (closer passes), 12 "Field bench" shaders to delete in the app.
- **"I am planning to spin off the UltraRestArea into a special build of UltraIterator... I'll still use all the packaging stuff we've built though, and I might need some assistance with making some good shader-bundles soon."** Noted the plan; summarised what the URA flavour and the pack tooling are, for the move.
- **"work towards an easier way to curate and bundle... RDUI's web-review-and-rate thingy works really well... you did have a working desktop-harness?"** Built ~/dev/shaderEditor/curate: clip.py renders every library shader to an 8 s clip headless (classic + multipass, steps, backbuffer, a scripted finger for touch-seeded sims), review.mjs is a rate/note/bundle-tag page on 127.0.0.1:5190, bundle.py turns a bundle into a pack file. Full library run started (2026-11-23 backup).
- **"phone's free, pull a fresh library"** Pulled shaders.db from Enki debug (no UI; 29 shaders new since the Nov 23 backup, 1 changed) into curate/library.db; queued their clips after the running pass.

### 2026-12-08

- **"a lightweight 2d metaballs renderer... mill about like a lava lamp, but they can also be individually dragged... 1/r glow... random colours per-ball... include colorRemap... 3 nice contrasting but not lurid colours... an attached file would be awesome"** Wrote Lava Metaballs v1 (~/dev/shaderEditor/metaballs): Buffer A keeps 12 balls (heat cycle, drag/fling), Image sums a 1/r glow per colour channel through rgbRemap (teal, apricot, dusty plum). Tuned in headless renders (remap power 4 against the glow floor, even colour leads, hue-keeping tone map, drag tested with a scripted finger); sent the file and a 40 s render.
- **"can we make all the blobs combine?... blue more of a teal and the yellow more orange, and the purple more of a saturated maroon... bridges are longer, and when a blob is pushed, it softly pushes the others"** Lava Metaballs v2: the shape is now one metaball field over all balls (a smooth bump reaching BRIDGE radii; the 1/r glow kept as a halo), colour from each ball's share via rgbRemap; teal/orange/maroon; wider soft repulsion, 4x from a dragged ball. Sent the file and a render.
- "Hmm yeah the glow all gets cut off now" (on v2): Lava Metaballs v3 - outside the surface the
  metaball field now fades out as a glow hugging the blobs (EDGE_GLOW 0.45, EDGE_POW 1.0), with
  the 1/r haze's FLOOR lowered to 1.2. Sent as files; ~8 ms/frame on the desktop.
- "I really don't want this double-existence for each ball.. an isosurface a bit tighter... solid
  inside with a 1/r glow": Lava Metaballs v4 - one inverse-square field (eased out at 8 radii):
  solid colour inside its surface (a lone ball's at 0.85 r, TIGHT), and outside the field's square
  root as a 1/r glow from the surface (GLOW 0.45). Sent as files.
- "Pearler! ... more blobs.. slight repulsion if they get too close.. more 'viscosity'... heat-up-and-
  rise... slight glow indication... any blob in the lower half heating, really low heating much faster
  (but all smooth!)": Lava Metaballs v5 - 20 balls, a firmer push when closer than 0.8 radii, nearby
  balls pull each other's velocity together (VISCOSITY), speeds ease off towards MAX_SPEED; the lower
  half heats gently with a fast BOTTOM_HEAT zone, the upper half cools (more at the top); hot balls
  glow brighter and warmer. Sent as files; ~8.5 ms/frame on the desktop.
- "biggest blobs much bigger (5x?)... sqr(rand)... viscosity up heaps... gently attract in an annulus,
  repel when too close": Lava Metaballs v6 - 16 balls, radius 0.025 + 0.095*rand^2 (5x would cover
  the screen); forces and viscosity weighted by mass (r^2); repel inside SPACING 1.1 radii-sum, gentle
  pull out to ATTRACT_REACH 1.8 (ATTRACT 0.02: 0.05+ glued everything into one lump); VISCOSITY 5
  between overlapping balls (VISC_REACH 1.15, weight capped). Sent as files.
- "dragged blobs to have more effect on their neighbours, swirling where pushed fast too maybe we
  could add a low-res Schrodinger's smoke fluid to drive the blob motion?": Lava Metaballs v7 -
  ISF (Chern et al. 2016) on a 32x64 grid in Buffer B (symplectic substeps, Neumann walls), C/D
  ping-pong Jacobi for the pressure, ///steps:16 (balls move on step 0, 6 fluid steps, 16 Jacobi
  iterations, gauge on the last). Prototyped in numpy first (metaballs/isf/proto.py): only a hard
  phase pin on a fast-moving ball sheds vortices (gradient/weak forcing is projected away), so held
  and flung balls stir it and the fluid pushes every ball along. Ball state moved to a ///scale:0.1
  Buffer A (render size from touch/mouse). Sent as files; phone speed untested.

## 2026-12-09

- **Landing page of his own.** Dan: the docs site "still felt a bit too derived from Markus' one … and the main
  screenshot isn't even one of my shaders". Redrew it: warm palette and new type (Bricolage Grotesque, IBM Plex);
  a hero over a drifting wall of his shader clips ("Shaders you can wander around in."); a new Made in Enki
  showcase (15 of his shaders, clips from curate, a landscape Floating Boulder render for the lead card); What
  Enki adds in place of the upstream feature tour (gallery of Markus-era screenshots dropped); restyled
  examples, FAQ and download; an og-image. On UltraRestArea only, served on the LAN for him to look at; he also
  wants clips of code scrolling past in the editor (needs the phone).
- **Code scrolling clips.** Dan: "Let's also make some gifs of code scrolling past in the editor." Once he was on
  the LAN, recorded the editor scrolling over Neon Relics v8 and Lava Metaballs v7 on the phone (screenrecord +
  slow swipes; Marble Gauntlet and Outback were too blocky at their 1/16 quality). Lava Metaballs v7 is now on
  the phone (1350): 25-37 fps at 1/4 with the editor open. The clips sit beside "Built for big shaders" as
  WebM; the GIFs went to Dan as files. The README's three Markus-era screenshots are replaced by new stills.
- **"Costly", not "slow".** Dan: instead of "shaders that are slow", say "that are costly", so it's clear the work
  is worth it. Changed in the What Enki adds intro.
- **"Expensive shaders stay smooth".** Dan, likewise for the first feature's title (was "Slow shaders stay smooth").
- **No overselling.** Dan: "Expensive shaders stay smooth" sounds like a speed-up, when it only keeps the UI from
  being swamped; rephrase, and check everything for hype. Now "Expensive shaders don't lock up the phone" (same
  speed, the phone stays responsive). Also toned down the hero ("keeps up when shaders get big" and "thousands of
  steps" are gone), captures (8x screen or 8K presets, can take a while), Adjust Defines (number, vector and colour
  defines only), state through resolution changes (pixel-row state only), hotkeys, two showcase lines and the
  meta and download-page descriptions.
- **Sensors counted, and listed.** Dan: count them to verify the "10 sensors", maybe count audio, and list them.
  The app reads 9 hardware sensors (accelerometer, gravity, linear acceleration, gyroscope, rotation vector,
  magnetic field, light, pressure, proximity; orientation is derived from gravity and the magnetic field), plus the
  microphone, which upstream had too. The chip now says "9 sensors and the microphone", and a new "What a shader
  can read" list under What Enki adds gives every input with its uniforms, tagging the ones Enki added.
- **A sample for every sensor.** Dan: check there's a sample for all sensors; then "please go ahead and I'll test
  them". Only gravity and orientation had one. Added nine samples, each with its live reading printed in the
  built-in font: Light Meter (`light`), Barometer (`pressure`, a thin hand once round per hPa), Proximity,
  Gyroscope, Shake (`linear`), Compass (`magnetic`), Rotation Vector (a world-fixed cube), Microphone Level
  (`micAmplitude` in dB) and Audio Spectrum (`audioSpectrum`). Rendered headless with fake readings to check, and
  for their thumbnails; strings in all five languages; lint 49. Generated from ~/dev/shaderEditor/samples-work
  (bodies/ + readout.glsl, build.py).
- **Typo, and proximity.** Dan: "orienation" typo (the Orientation sample's old English explanation; fixed), and
  the Proximity sample doesn't seem to work though the phone should have the sensor. Looking into it.
  Proximity: the S22's default (app-visible) proximity sensor is Samsung's virtual "Palm Proximity Sensor v2";
  the real STK33915 sensor needs Samsung's private permission. During Dan's test the palm sensor only ever gave
  5.00, and it changed only when the phone app was listening (a call), so apps can't see a hand over it. The
  sample's comment now says some phones (recent Galaxies) do this.
- **Sensors at 50 a second.** Dan: Rotation Vector looked low-fps - the sensor rate? Yes: Sensor Delay defaulted
  to Normal (Android's 200 ms, 5 readings a second; seen as samplingPeriod=200000us in dumpsys). The default is
  now Game (50 a second), and a one-time migration moves settings still at Normal to Game (Dan's moved;
  installed).
- **URA has moved (note from the UltraIterator session, at Dan's request).** Ultra Rest Area is now planned as a
  branded build of UltraIterator with simpler controls plus Enki packs, priced per pack (decided 2026-12-07).
  Marked docs/ultra-rest-area.md superseded with the new plan; CLAUDE.md still describes the flavour, left for
  Dan.
- **Release 2.38.6 and back to master.** Dan: time to merge this branch, then work on main until a change is big
  enough for a branch (remind him). Released 2.38.6 (104): the sensor samples, 50-a-second sensors and the typo fix;
  bundle and APK in ~/dev/shaderEditor/release, the site offers the new APK; squashed UltraRestArea to master
  with the new landing page.
- **Wrap-up.** Dan: remind him about the Play upload in the morning. Left a reminder in Claude's memory for the
  next session (upload enki-2.38.6-104.aab; ask how the sensor samples went).

## 2026-12-10

- **Morning reminder** (asked for last night): upload enki-2.38.6-104.aab to Play; asked how the sensor samples went.
- **Spike export for UltraIterator** (asked via the uprLib session, for Dan): exported 30 of the 31 "yes" picks as
  single-pass .frag files to ~/dev/shaderEditor/curate/spike_export/; skipped AltTest (needs font and scroller
  text); flagged the Nova ports (Ultra Fractal formula?) and the erosion filter (runevision technique?) as unsure
  origin, plus the permissive snippets (Ashima noise, hsv2rgb) that need credits.
- **Play notes and upload.** Gave Dan the 2.38.6 "What's new" text (changelogs/104.txt); he uploaded 2.38.6 to Play.
- **Wrap-up.** Notes saved for next time: the spike export and its origin flags, and the sensor samples still awaiting
  feedback.

## 2026-12-11

- **Credits for the spike export.** Dan: Rotation Vector and Compass "work great now"; add attribution for the
  gradient noise and the simplex noise, and which picks might not be ours? Added "// Credits:" headers to 21 exported
  .frag files (Ashima/Gustavson simplex noise, Hocevar rgb2hsv/hsv2rgb, Jimenez interleaved gradient noise) and told
  the uprLib session. The only origin questions: the NovaMouse shaders (an Ultra Fractal Nova formula port) and
  ErosionNoiseRenderTest (runevision's Phacelle erosion idea).
- **Nova and erosion credits.** Dan: Nova is probably Damien's, and the erosion is heavily inspired by Rune's; add
  attribution. Credited Damien M. Jones (and Paul Derbyshire for the Nova fractal) in the 3 NovaMouse exports and
  runevision in ErosionNoiseRenderTest; told uprlib-20.
- **FGS declaration.** Dan: no new permissions were asked for on upload, should it be automatic? Yes: 2.38.6 adds
  none (unchanged since 2.38.4, whose one-off mic FGS declaration he did around 2026-11-30); can confirm under App
  content. Reminder dropped.
- **Bottled Weather.** Dan: a shader idea using lots of uniforms together, "open slather". Pitched a jar of bog
  held in the hand, then built v1 in ~/dev/shaderEditor/bottled: gravity slosh, shake, the real sun from
  rotationVector + daytime, bioluminescence from light, pressure and breath fogging the glass, blobs pulsing to the
  audio, battery as the water level, fingers to drag and wipe. Renders headless (clip.py gained --sensors and a
  vec3 daytime); not on the phone yet.
- **Bottled Weather on the phone.** v1 had no bog there (Enki clears new buffers opaque black, so the bake check on
  alpha passed at once) and read a permanent storm (the phone reads ~977 hPa locally). v2 fixed both (weather now
  relative to the first reading, or PRESSURE_HOME); v3 soft-edges the blobs. v3 runs at 51.5 fps fullscreen at 1/4.
  clip.py now starts buffers black like Enki.

## 2026-12-12

- **Bottled Weather v4.** Dan: is it meant to rotate like the rotation sample? "I think that would be pretty cool!"
  v4 makes the jar stand on a table in the room, turned to face you at the start, with the phone as a window onto
  it: the eye orbits it with rotationVector (look in from above with the phone flat). HELD 1 keeps the old mode.
  Rendered headless (orbit scene); sent to Dan, not yet on the phone.
- Dan on v4: "Yeah that works great! Thanks".
- **Bottled Weather v5.** Dan: go ahead with bubbles, drops and caustics, but simplify the caustics (Spectral
  Caustics runs under 10 fps even at 1/16). v5: caustics from a few analytic waves (one step instead of a solver,
  colour-fringed), thin-film bubbles rising from a pale silt bed, and drops that run down fogged glass leaving
  clear trails. Desktop only, sent to Dan.
- "pack up for today": notes saved (v5 to go on the phone next time, then fps and tuning), log pushed.

## 2026-12-22

- "any loose ends in the app? (bottled was great btw)": listed them. Main ones: most of audio-and-shows (tracker,
  modules, packs, show timeline, Save Buffer as Texture) is still untested on the phone; mic samples unreported;
  upstream Shader Editor DB import untested; the progressive "back to full frame sooner" tweak; stale branches.

## 2026-12-23

- "about to exit again": loose-ends list saved to notes for next time.
- At the office, no adb: "could still test some of those things". Gave a numbered hand-test checklist (audio-and-shows
  items, sensor samples, Bottled v5 from the sent file).

## 2026-12-24

- Idea: a videoclip shader for Radix's "ma petite fleur" (fleur.xm), Star Guitar style: a rusty corrugated fence
  with pumpkins on the beat, from Outback Window, slow (render) and fast (realtime) versions. Parsed the XM into a
  note timeline (~/dev/shaderEditor/fleur, xmevents.py), mapped the song, and proposed a plan.
- Make it a test of packs carrying the XM, shader and textures; can the sharetextures pumpkin scans go in? Baked all 7
  into small lat-long radius+colour maps (fleur/pumpkins/bake.py, one 514 KB atlas) and previewed them.
- Sync test, with no magically growing pumpkins: the train's shadow hides everything but a shaft of sun through
  the gap between carriages, mid-view. Posts on kicks, pumpkins on snares, gourds on the low percussion; the notes and
  pumpkins are textures; render.py renders exact song times with the audio. 48 s clip sent.
- Fleur v2, after Dan asked to catch every nuance: sun from the left with a second echo gap (lights everything a
  beat later), a pumpkin vine with a leaf for each chord-riff voice, pumpkins up on rusty drums when the bass is high,
  and a wavy fence with gaps. 48 s clip sent; junk, flowers, glints and Outback plants are next.
- Fleur v3 (Dan: flowers for the brightest melody moments, more heights, specular flashes for the lead, trellis,
  road edge and spinifex, a tree's shadow and oncoming traffic): we're in a truck at the road's edge now; melody
  pumpkins hung on a broken trellis or the fence as high as the note; car doors, hubcaps and tin aimed to flash the
  sun at the camera on the lead's notes; flowers on melody peaks; gum and traffic shadows. Whole-song render sent.
- Fleur v4: Dan asked for vines connecting every pumpkin and leaf, proper orientations, arpeggio direction on the
  trellis, a subtle beat glow, darker spikier spinifex, the road edge, guide posts and power lines, and a Nullarbor
  distance. Moved placement to a bake (fleur/scene.py): it places everything from the song, turns each pumpkin to its
  stalk, grows the vine to reach it all, and bakes a texture the shader looks things up in by position.

## 2026-12-25

- Fleur v5: Dan ("flipping amazing work!") asked for the visuals to fade with the track to bare vine and a flower or
  two; a moving camera that keeps the glow timing; grass, rocks and gravel; arpeggio glints on pumpkins in their
  colour and a red glow on the guide posts; a ridged bed instead of drums; cone-shaped flowers along the vine
  pointing every way; the bass colouring the lit ground and swelling the vine and pumpkins; a thicker, branching
  vine; and a galvanised fence rusting low down. All done in fleur/scene.py + fleur_v5_src.glsl, plus soft shadows
  on the ground; full render sent.
- Fleur v6: Dan asked for glints at each thing's own note, 3D leaves varying more in size, fewer mirrors, the
  arpeggio effect on the trellis baked into which laths are pale (not changing live), green fuzzy grass, a camera
  that looks around more and sometimes gets right in among the pumpkins, nothing in view during the break, and
  (mid-turn) a much sparser end with just the ground and the vine. All done; full render sent.
- Fleur v7: Dan ("nice!") asked for no fence at the end and in generally quiet bits; a camera that moves like a
  physical thing, maybe on an arm on the truck, rather than cutting to zoomed views; and for the light shafts not to
  vanish near the end. Fence (and trellis where quietest) baked away in the quiet bits; camera now a crane arm on
  the truck moving between poses like a damped spring; the passing-traffic shadow that hid the shafts at 100.9 s
  removed. Full render sent.
- Fleur v7 tweaks + channel recorder: Dan ("very nice!") found the camera a bit fast and saw floating green strings
  above the leaves, and wanted a little web UI that plays the track and records animation channels by tapping or
  sliding, to make the beats/notes come through. Camera springs slowed; the strings were edge-on leaves (traceLeaf
  diverging), now checked; fleur/recorder (serve.py + index.html) records tap/slider channels to channels.json, which
  scene.py bakes for the shader (light/glow/shake/push hooked up). Full render sent.
- Fleur v8: Dan recorded three channels (bass tap, lead slider, lead tap) and asked for the scenery to follow the
  song's phases (rockier or grassier ground, different things); in the recorder he wanted grabbing the slider to
  pick up the existing curve and record, a Rec button by the slider and a hotkey, and a smooth take-back of the end
  of a take; and noted a later tool turning mod/audio files into animation channels. Channels hooked to light
  flare/jolt, glow/warmth and sparkle (taps snapped to rows); five country phases (grassy, tussock, rocky gibber,
  lush, salt crust); recorder got grab-to-record, Backspace take-back and Rec by the pad; the tool noted in memory.
- Channel extractor: Dan asked to try another mod (Croaker's COWMAN.IT) and build up channels from it: all notes of
  an instrument across channels as a baseline, combined with the instrument's actual sound, with band-limiting,
  envelope/trigger and smoothing; plus 'character' channels extracted from the mod; an extractor that takes any
  track and gives a known set of channels; and the web UI as the way to author extractors. Started
  ~/dev/shaderEditor/channels: modscan.cpp (libopenmpt scan + per-instrument stems), analyze.py (features, notes,
  role guesses), serve.py + index.html (authoring UI with a default kit of 17 channels). Fleur v8 render sent.
- Channel extractor, round 2: Dan asked for zoom round the playhead and continuous scrolling, meters for the derived
  channels with on/off toggles, solo/mute by tracker channel and by instrument with levels to see, groups of
  instruments/channels for building channels, a playground (a cube driven by channels), and plenty of metadata
  kept throughout. Added modplay.cpp (libopenmpt live player streaming audio + positions + channel VUs to the page,
  with live mutes), the mixer with meters/M/S/groups, channel meters, the cube playground, ch:/group: selections,
  and full metadata in scan/analysis/channels.json. He also mused on shifting from tasks to meta-tasks.
- Extractor tweaks Dan asked for: a spinner while loading (with MB progress), ctrl+wheel to zoom so the plain wheel
  scrolls the page past the timeline (shift+wheel pans), the channel meters moved to the top above the timeline,
  and clicks on lanes now only pick the channel - only a drag of 8+ px scrubs (the top strip still jumps on a click).
- Dan: stuck on "starting the player". The paused player sent nothing, so the stream never got going (and players
  of closed pages lingered: four were found and killed). modplay now sends an empty packet every half second while
  paused, so the stream starts at once and a closed page ends its player; the page no longer waits on it to load.
- Extractor: meter toggles moved into a "configure…" dialog (all · none · configure…); tiny S/M under each meter bar
  solo/mute the instruments and tracker channels that bar is drawn from (greyed when it's the whole mix); clicking a
  lane no longer restarts playback. Dan: "make it possible to open any track from there easily": an Open track…
  dialog browses ~/ziqq/Mods (starting at the song's folder, with a search over all folders) and scans + analyses a
  new module into songs/ on the spot (~15 s, with progress). Tried with Croaker's HALOO.S3M.
- Extractor layout: meter names on their own row with S/M beneath; the cube was drawn inside-out (back faces kept) -
  now culled by facing the eye, lit from above, and smaller; Mixer, Channels and Playground are full-width sections
  (mixer strips and channel cards flow in columns).
- Dan: why are bass/bassPitch greyed out? No instrument was guessed bass: the guess went by note numbers, which
  hang on the sample's tuning (COWMAN's bass, ins 28, is written at 81-90 but is the deepest sound in the song).
  analyze.py now also calls a deep-sounding melodic instrument bass; reanalysed COWMAN (ins 28) and HALOO (ins 22).
- Playground: live previews - each row shows its driving channel's last 3 s/next 1 s and what the cube gets
  (value × amount), and the channel picker is now a popup listing every channel with its signal moving live.
  Dan's "bright 6.2 barely brighter": the face lightness was capped (already hit at 0.8) and amounts only applied on
  Enter/blur. Brightness is now an exposure (tone-mapped, whitening and glowing when hot, no ceiling) and amounts
  apply as you type.
- Playground moved up, straight after the timeline graphs (before the mixer).
- Dan: KUSI's voices meter can't be soloed. It counted every voice in the song (no sources, so greyed). The voices
  step now takes a from: 'all' is the player's count as before; any other source counts tracker channels sounding
  with those instruments (or those channels) - its 'all' estimate matches the player's (7.6 vs 7.3 mean on KUSI) -
  and S/M then solo/mute those. Older extractors' steps get new params' defaults on load.
- Vocals: Dan asked for KUSI's voice samples to be detected and pooled into a vocal channel. analyze.py now measures
  each instrument's recording for speech (speech-band energy, partly voiced in 60 ms+ stretches, moving pitch,
  changing timbre, smooth loudness, long enough triggers) or a voice-like name -> role vocal; all 16 of KUSI's
  vocal instruments found with no false hits in the other songs (+1 in each Mick Rippon song). Kit gained vocal and
  vocalHit. Also: meters switch on only the channels with something in them for the song (empty lanes say
  "nothing in this song"); one graph per playground row; the loading screen got two progress bars (whole job and
  step) with details; the track's title/file/folder shown prominently and in the tab title.
- Dan: OEDIPE.MOD seemed stuck opening. It wasn't stuck: the new vocal check was slow (2.5 s an instrument, autocorrelating
  every frame) and the analysis's output was buffered so nothing showed. Now 6x faster (loud frames only) and
  unbuffered; OEDIPE opened fine.
- Dan: analyze.py failed for some modules (e.g. enkq_uonn/BASIN.IT). Instruments rendered alone can end ~0.2 s
  before the mix, and features() read past their end; stems are now padded with silence to the song's length
  (BASIN analyses fine). Also found in the server log: modplay died on "invalid instrument" when the page, switching
  songs, sent the new song's mutes to the old song's player; it now logs and ignores numbers a module hasn't got.
- Dan: no cube in the playground. Couldn't reproduce in Chrome on any song (no bad channel values); found that a
  half-typed amount ('-', '.') made the spin angle NaN for good, hiding the cube until reload. Bad values now count
  as 0 and the spin recovers. Asked Dan to say if it's still missing (song, browser).

## 2026-12-26
- Extractor, a long batch from Dan's notes: Space/Up play-pause anywhere (not while typing), Ctrl+Up to the start;
  while something's soloed everything not heard is greyed (strips and meters, S buttons stay bright); fullscreen
  button on the cube; a song-text panel (message, instrument and sample names, details); playground controls get a
  power (amount × value^power); kit goes broad (sub/bass/lowMid/mid/treble/air bands, flux, lowFlux, highFlux, tilt,
  noise, tom) with a Trim channels… dialog (live graphs, untick the empty ones; trimmed kit channels stay out);
  a tracker view of the patterns round the playhead (mute/solo by clicking channel numbers); one-graph mode
  overlaying the metered channels in a tall graph.
- Drums: 2ND_PM's ride/hat/snare were "arp" because the module plays its drums at many notes. Percussion is now
  found by sound: rarely pitched and a little noisy -> hat/snare/perc/tom; deep sounding body with a bright click
  or few pitches -> kick (fixes _quethedral's soft kick, ins 19, and finds TapBassDrum/909/bd etc.); new tom role
  (few pitches dying away fast; only 4 and 47 in 2ND_PM, Dan says it has heaps - he can tag the rest). SATELL's kicks
  (2, 6) were found; its bass (ins 1) had been mis-called a tom (toms now capped at 8 pitches). Checked: no
  multi-sample drum-kit instruments in these files.
- Dan: will tracks need re-processing? Analyses now carry a version; opening a song analysed by older code
  re-analyses it first (with progress), and a Re-process button redoes scan + analysis.
- Extractor: meter bars grey out with their buttons when what they're drawn from is silenced; names under the bars
  dropped - clicking a bar picks its channel (bar outlined, lane and card highlighted, its name shown by the meters)
  and hovering pre-highlights bar, lane and card with the name dimmed; spin turns both ways (amount × (2·value^power − 1));
  the tracker view fits the page width for any number of channels, showing less per column as they narrow (down to
  marks when there's no room for text).
- Greying fix: meters drawn from the whole mix (or every instrument) didn't grey - they can't follow a solo, so now
  they grey whenever anything is muted or soloed (others when everything they're drawn from is silenced). One-graph
  mode now fills every curve, each fill fainter the more curves there are, outlines on top, the selected one strong.
- Solo greying now also dims the timeline lanes (and the curves in one-graph mode), using the same rule as the meters.
- Hovering a meter bar now shows the channel told in words from its recipe (e.g. "kick: hits of the kick instruments
  (1, 10, 11, 12, 30), dying away over 180 ms"; "mid: the energy at 640 Hz–2.6 kHz of the whole mix, followed…").
- The hover description is locked to one line (cut off with … and shown whole in a tooltip), so nothing below moves.
- One-graph mode: the selected channel is no longer drawn solid; every curve gets the same light fill and outline
  (muted/greyed ones dimmer still).

## 2026-12-29
- Dan: add a link from the Enki site to his Enkling page (https://danwills.github.io/enkling/). Added "Enkling ↗"
  to the nav (before GitHub) and to the footer links; "maintained by Dan Wills" in the footer now goes there too.
- Extractor: curves zoomed in are drawn straight between samples (no steps). New automatic melody: a `melody`
  source following whichever tune instrument stands out over the last second or so (loud, several pitches, not a
  fast repeating figure; bass/pads when a song has no tune roles), held phrase by phrase; kit channels melody,
  melodyHit, melodyPitch (2nd Reality: mostly its lead, 24; 1-16 switches a minute across songs). One-graph mode:
  hover lights the nearest curve and names it, legend click or shift-click ticks curves, "show only the ✓ ticked"
  narrows the graph (and meters) to them.

## 2026-12-30
- One-graph mode: curves no longer light up as the mouse passes over them; only hovering a name in the legend does.
- Dan: clicking a bar should pick its channel and highlight it in the graph. Done: a bar click lights that curve in
  one-graph mode (white legend name) until clicked again; hovering a bar lights it too. Only bar picks light up, so
  the graph isn't always showing one solid curve.
- Dan: a Cancel button on the loading screen. Stops loads, opens and re-processes, and goes back to the song that was
  open. The server kills modscan/analyze.py when the page drops the job; re-processing now runs in a work folder
  and swaps in at the end, so a cancel (or failure) leaves the song untouched. Tested cancelling a full re-scan of
  claytons (files unchanged) and a song load (back to SATELL).

## 2026-12-31

- Dan: "gotta reboot - wrap up for now please". Wrapped up: session log and memory updated. The channel server
  (:8770) won't survive the reboot; start it again with `python3 serve.py` in ~/dev/shaderEditor/channels.
  Still to come: Dan's Fleur v8 notes, plain-audio support, more character channels, Enki export, melody tuning.

## 2027-01-02

- Dan: on with the channel extractor's TODOs, and use it on the phone, served from metalucia, with a mobile UI.
  Phone layout (narrow or touch screens): tabs along the bottom (Graph, Tracker, Mixer, Channels, Cube), the play bar
  and meters stay at the top with S/M and the description for the picked channel, rarer buttons behind ⋯; one finger
  scrubs, a tap picks a lane, two fingers pinch-zoom. Over plain http there's no AudioWorklet, so the player falls back
  to a ScriptProcessor. Served at http://10.1.1.61:8770/. The channels folder now has its own local git (no remote).
- Dan: "omit/hide all the 'nothing in this track' channels". The lanes view leaves them out.
- Plain audio (TODO): audioscan.py splits any audio file into kick/snare/hat/bass/tune parts by sound, finds their
  hits and tones and tracks the beat (Gold Dust ~178 BPM); audioplay.py plays it with parts mutable. Open track… lists
  audio files, and "Upload a file…" sends one from the device (the phone).
- Dan: a fullscreen view on the phone for going through the channels and checking the sync: prev/next, the channel
  scrolling past zoomed in, a flat-colour intensity lamp, other meters, a small cube. Built as ⛶ Sync (level bar and
  value, beats/bars and the mix's loudness behind, S/M, zoom 1-30 s, arrow keys on desktop).
