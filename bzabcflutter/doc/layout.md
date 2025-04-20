
# Project layout (file structure)

Root Level ("lib" folder):

  - main.dart: main program stub
  - gravitybrain.dart: the REAL main program
  - config.dart : App configuration and settings
  
  folders:
  - uil: User Interface eLements folder. For example:
    - numeric input widget
    - video player
  - screens: The basic "screens" of the app. Examples:
    - login.dart: the login screen
    - course_nav.dart: the lesson/unit navigation screen
  - server: server communication logic
  - data: data (assets and state) management code. Example:
    - assets.dart: cache assets (sound & images).
  - questiontype: renderers and data holders for the various 
    question types


