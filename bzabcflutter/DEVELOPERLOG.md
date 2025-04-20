## Notes between developers. Not for public view. ##

## May 14, 2022
- Changed version number in pubspec.yaml to 0.1.0 to conform to semantic numbering convention
- Introduced this file, DEVELOPERLOG.md, to share with fellow developer.
- Working with Flutter v.2.10.5 instead of latest version so plugins can work.
  Jitender is on v.2.10.3
- get: 4.6.3 is incompatible and so reverting back to get: 4.6.1
- android.enableR8=true #Deprecated removed in version 7.0 of the Android Gradle plugin
- pubspec.yaml: flutter_svg: ^1.0.0 #^0.23.0+1 
- Introduce a CHANGELOG.md file now that there more than one developer working on this.
- Can't remove jcenter() because of  buildscript {
                                       ext.kotlin_version = '1.6.10'