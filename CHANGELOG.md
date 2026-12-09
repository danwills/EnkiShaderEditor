# Change Log

## 2.38.6
* Add a sample for each sensor that had none: Light Meter, Barometer, Proximity, Gyroscope, Shake, Compass, Rotation Vector, Microphone Level and Audio Spectrum, each with its reading printed on screen
* Read sensors 50 times a second by default instead of 5, so motion shaders move smoothly (settings still at the old default move over)
* Fix a typo in the Orientation sample

## 2.38.5
* High-res captures of buffer shaders get bigger buffers on phones with more memory, so 4x captures stay sharp
* Fix a stopped screen recording staying in memory
* Tapping a group in the tree view opens its newest shader; newest first mixes shader pack entries in
* Build Shader Pack takes only the newest of each series (Name v1, v2... ), and from the menu starts from the open shader

## 2.38.4
* Add Record Screen (Android 10+): tutorial screen recordings with the app's sound and a voice-over from the microphone, the sound ducking under the voice, a clearer-voice option and the voice on its own track too; volume-down stops it
* Fix big captures resetting the GPU, which saved a black image and could close the app
* Fix long captures of buffer shaders giving up as if stuck
* Fix system audio being refused after it was asked for again
* Show bars over the shader in fullscreen
* Make the quality dropdown only as wide as its labels, so the toolbar fits in 2 rows

## 2.38.3
* Sharper app icon, from a cleaner crystal render
* High-res captures of buffer shaders draw per-frame buffers at the capture's size, so a coarse preview no longer leaves blocky edges

## 2.38.2
* New app icon: a crystal rendered in Enki

## 2.38.1
* Run live previews at high GPU priority and progressive rendering at low, with a setting for each
* Find in Shader searches again each time it opens

## 2.38.0
* Let offscreen buffers have their own size, whatever the quality setting: `///size:WxH`, `///scale:F` or `///minScale:F`
* Capture shaders with offscreen buffers at any resolution or oversampling in Custom Res/Seq
* Fix high-res captures of ShaderToy-style shaders using the screen's iResolution
* Say 1/2× rather than 0.5× in the Custom Res presets

## 2.37.0
* Add a Common section: code every pass of a shader shares
* Add a live mode to Adjust Defines, with a toolbar button, filter and groups
* Add Save as New Shader from Adjust Defines
* Add audio input, system audio, sound passes and shows
* Add keyboard input, typed text and self-editing shader sources
* Add a built-in font texture and a hue/saturation colour disc
* Add upscaling filters, CRT looks and points/splats accumulation
* Add colour maps for every shader
* Add Image Format, Video Format and GIF capture settings
* Add Restart Shader to the Custom Res/Seq dialog
* Replace a pack's older shaders when installing a newer version
* Copy and Share carry the shader's name; pasting offers Replace or Rename
* Keep a running shader's state and clock through edits and leaving the app
* Keep fullscreen and buffers through a rotation
* Allow up to 10000 steps a frame
* Add new samples: Life Viewer, CRT Self-Portrait, Notepad and more
* Make the shader sidebar fill the screen's width
* Fix the editor redrawing every frame

## 2.36.4
* Add ShaderToy-style offscreen buffer passes with tabs and channel slots
* Copy, share and paste whole multipass shaders as one text
* Add shader packs: build, install and Get Shader Pack
* Add Batch Rename & Delete
* Add Exact Pixels texture import for data textures
* Long-press a buffer tab to show that buffer on screen
* Keep the shader running when switching pass tabs
* Add Stop and Save What's Rendered to high-res captures
* Add 4096², 8192² and 8K capture presets
* Size capture tiles by measured speed to avoid GPU resets
* Fix frame sequences failing for some shaders
* Outline the shader name and fps over bright shaders
* Keep the navigation bar briefly after going fullscreen
* Make Fast the default syntax highlighting mode
* Require Android 7.0

## 2.36.3
* Add persistent runtime uniform for wallpapers

## 2.36.2
* Improve editing
* Use display refresh rate for FPS cap
* Ensure non-premultiplied alpha for textures
* Add Simplified and Traditional Chinese translation

## 2.36.1
* Fix main layout for old Androids

## 2.36.0
* Move error SnackBar on top of ActionBar
* Add RGBA noise texture

## 2.35.3
* Detect crash loops and disable bad shaders
* Improve loading fonts and shaders
* Fix database migration

## 2.35.2
* Improve highlighting

## 2.35.1
* Add Russian translation
* Add Microphone Gain uniform
* Fix capturing thumbnails
* Updates for latest Android

## 2.35.0
* Improve option menus
* Improve code completions
* Show all errors in a bottom sheet
* Support GLES30 with camera uniform
* Use CameraX for camera uniform

## 2.34.3
* Use a Snackbar for GLSL error messages
* Update Ukrainian translation

## 2.34.2
* Add a setting to hide native suggestions of the soft keyboard
* Add Ukrainian translation

## 2.34.1
* Use bracket characters as default completions
* Improve auto-completion

## 2.34.0
* Add a suggestion bar with auto-completions over the keyboard
* Add option to sort shaders by last modification
* Fix showing PagerTabStrip when adding uniforms/textures

## 2.33.3
* Add notification uniforms

## 2.33.2
* Fix click detection in the overflow menu

## 2.33.1
* Fix overflow menu on pre Lollipop

## 2.33.0
* Update design of overflow menu
* Improve setting/updating live wallpaper
* Add Electric Fade sample shader
* Fix showing wallpaper on Samsung's One UI

## 2.32.0
* Use lexer based syntax highlighting
* Improve monochrome icon

## 2.31.1
* Use system monospace font by default
* Disable ligatures by default

## 2.31.0
* Add popular fonts and ligatures
* Fix highlighting error line

## 2.30.0
* Add show line numbers option
* Add horizontal scrolling
* Migrate to AndroidX

## 2.29.0
* Add a search menu item to filter uniforms and textures
* Disable Insert Tab menu item when code is hidden

## 2.28.4
* Fix loss of scroll position when pasting text

## 2.28.3
* Replace no-break spaces with single spaces

## 2.28.2
* Remove too big textures to keep the app working

## 2.28.1
* Improve importing textures

## 2.28.0
* Add a setting to use the tab key for indent or focus navigation

## 2.27.0
* Define SHADER_EDITOR in fragment shader

## 2.26.0
* Add media volume uniform
* Fix cleaning source from invalid characters

## 2.25.0
* Add nightMode uniform

## 2.24.0
* Add touchStart uniform

## 2.23.5
* Skip too large textures when importing
* Fix showing SQL exceptions when importing a database

## 2.23.4
* Fix support for RTL layouts

## 2.23.3
* Hard-code text orientation of the source editor to left
* Automatically convert ShaderToy sources
* Add a monochome launcher icon for Android 13

## 2.23.2
* Fix opening FAQs in browser
* Remove unnecessary WRITE permissions for Android Q+

## 2.23.1
* Fix handling battery updates on Android O+

## 2.23.0
* Add powerConnected uniform
* Fix registering for battery updates on Android N+

## 2.22.0
* Import/Export SQLite database

## 2.21.0
* Add daytime uniform

## 2.20.0
* Open live wallpaper picker if app is not set as live wallpaper
* Apply Material Design to preferences
* Extra preview is completely full screen now

## 2.19.0
* Add 1/16 and 1/32 quality levels
* Set quality to 1/2 for shaders added by intents
* Update toolbar title when shader is renamed

## 2.18.0
* Turn on autosave by default
* Add support for GLES 310 and 320
* Add GLES 300 sample shader
* Add Cloudy Conway sample shader

## 2.17.0
* Add undo/redo to editor
* Make all default actions Floating Action Buttons
* Move "Save as" menu item directly below "Save"
* Add more intent filters for application/glsl files
* Load shaders as UTF-8 text
* Prefer TYPE_GAME_ROTATION_VECTOR for the rotation uniform
* Fix showing inactive cube map bitmaps in composer

## 2.16.0
* Add uniform for rotation vector sensor
* Alternatively calculate rotation matrix from rotation vector if necessary
* Fix using accelerometer sensor to calculate gravity

## 2.15.0
* Adds frame count uniform

## 2.14.0
* Adds import and export for shaders

## 2.13.0
* Adds a preference to auto save changes

## 2.12.0
* Adds a preference to disable syntax highlighting for large shaders

## 2.11.0
* New app icon
* Added adaptive app icon for Android 8.0
* Added FAQ menu item to answer common questions
* Added swirl gun example
* Shows a message for "Set wallpaper" when not set as live wallpaper

## 2.10.6
* Expose rotation and inclination matrix as uniforms
* Rename rotation uniform to gyroscope

## 2.10.5
* Fallback to old gravity and linear acceleration calculation if necessary
* Add uniform for geomagnetic inclination angle

## 2.10.4
* Fix remapping of orientation uniform
* Use system-calculated gravity and linear acceleration data

## 2.10.3
* Insert preprocessor directives after #version

## 2.10.2
* Remove non-ascii characters from pasted source code

## 2.10.1
* Match version declaration of vertex shader

## 2.10.0
* Try to acquire a GLES 3.0 context if available

## 2.9.1
* Fix broken backbuffer preset selection
* Fix crash when setting backbuffer parameters

## 2.9.0
* Choose any shader as the template for new shaders
* Remap orientation uniform when device is rotated
* Show shader name in settings summary too
* Fixed initializing camera

## 2.8.1
* Fixed clearing empty backbuffer
* Fixed floating action button icon color

## 2.8.0
* Set a texture for the initial backbuffer
* Replace already existing uniform statements when adding them
* Samples can have a lower quality setting

## 2.7.0
* Collection of sample shaders added
* Use front or back camera as texture
* New uniforms to rotate camera frame to match with device orientation
* Give shaders a name
* Use a low-pass filter on the orientation uniform

## 2.6.1
* Use previous defaults for sampler texture params
* Converted shader samples indenting style

## 2.6.0
* Support custom texture parameters for each sampler
* Removed laser lines shader

## 2.5.3
* Enable/disable listening for battery events in wallpaper service

## 2.5.2
* Fixed terminating wallpaper service after use
* Fixed reusing list items

## 2.5.1
* Added a splash screen to give feedback while loading
* Fixed input type of editor to allow GBoard swipe shortcuts
* Fixed loading of external images on Yotaphone 2

## 2.5.0
* Added orientation uniform exposing azimuth, pitch and roll
* Fixed rotation uniform
* Improved description for rotation and magnetic sensors
* Sorted preset uniforms by name for a better overview
* Double tap zooms/restores in texture viewer
* Reformatted to standard Android coding style
* Use left/right padding for editor only

## 2.4.6
* Set current shader as wallpaper shader

## 2.4.5
* New setting to open preview activity in new task

## 2.4.4
* Support Nougat's multi-window mode
* Removed superfluous ScrollView around EditText
* Update highlighting after setting an error line

## 2.4.3
* Made ftime's period definable in shader source

## 2.4.2
* New second and subsecond uniform, changed ftime
* Extra uniform to transfer fractional part of time
* Fixed date uniform, now updates properly every second

## 2.4.1
* Fixed inserting code from texture fragment

## 2.4.0
* Support for samplerCube
* Configurable tab width
* Deep Link for App Indexing
* Run lint and FindBugs when building for release
* Renamed project directory to app

## 2.3.1
* Added date/time and startRandom uniform
* Allow underscores and hyphens in texture names
* Show texture name in texture view
* Add READ_EXTERNAL_STORAGE permission for API < 19

## 2.3.0
* Exposure of light, pressure and proximity sensors
* Expose magnetic field sensor
* Fixed binding of multiple textures
* Create sensor listeners on demand

## 2.2.0
* Add uniforms by picking them form a list
* Moved quality spinner to the right/end
* Fixed monitoring battery level
* Drop glClear() to preserve pixel buffer
* Only show update wallpaper if set as wallpaper

## 2.1.0
* Change render resolution/quality
* Fixed inserting sampler2D statement

## 2.0.3
* Handle out of memory exception

## 2.0.2
* Better names for time constants and labels
* Additional sample shaders
* Put ImageView's behind translucent system bars

## 2.0.1
* Button to rotate source image for texture
* Intent filter for text/plain and image/\*

## 2.0.0
* Material Design refactoring
* Import and use textures from images on the device
* Update wallpaper shader from menu
* Wrap time variable
* Use highp where available
* Run shader in extra activity
* Support multiple touches
* Turn wallpaper black when battery is low
* Converted to gradle

## 1.6.3
* Bind texture again for drawing into framebuffer

## 1.6.2
* Show overflow icon in action bar for Lollipop

## 1.6.1
* Show source if it's hidden and there's an error

## 1.6.0
* Fixed y-flipped rendering when using a frame buffer
* Support for gyroscope and battery

## 1.5.0
* Remove trailing white space on save
* Improved auto indenting

## 1.4.0
* Implemented back buffer
* Preference to change update delay of editor
* Preference to set editor text size

## 1.3.0
* Set rate of sensor events

## 1.2.0
* Improved auto-indenting
* Exposed wallpaper offset

## 1.1.2
* Fixed dead-lock when no program is running

## 1.1.1
* Removed String.isEmpty()

## 1.1.0
* Show FPS in spinner label
* Added FPS gauge
* Added simple auto indenting
