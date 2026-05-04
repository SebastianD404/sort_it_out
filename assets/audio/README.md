# Audio Assets

This directory contains audio files for the Sort It Out game.

## Supported Audio Formats
- `.mp3` - MP3 audio files
- `.wav` - WAV audio files
- `.ogg` - OGG Vorbis files
- `.aac` - AAC audio files

## Audio File Naming Convention

- `correct_sort.mp3` - Sound when item is sorted correctly
- `wrong_sort.mp3` - Sound when item is sorted incorrectly
- `game_over.mp3` - Sound when level is failed
- `level_complete.mp3` - Sound when level is completed
- `ui_click.mp3` - UI button click sound
- `warning.mp3` - Warning/alert sound

## Adding Audio to the App

1. Place your audio files in this `assets/audio/` directory
2. Update `pubspec.yaml` to include audio files:

```yaml
flutter:
  assets:
    - assets/audio/correct_sort.mp3
    - assets/audio/wrong_sort.mp3
    - assets/audio/game_over.mp3
    - assets/audio/level_complete.mp3
    - assets/audio/ui_click.mp3
    - assets/audio/warning.mp3
```

3. Use the `just_audio` or `audioplayers` package to play sounds in your app

## Example Implementation

```dart
import 'package:audioplayers/audioplayers.dart';

final audioPlayer = AudioPlayer();

// Play correct sort sound
await audioPlayer.play(AssetSource('audio/correct_sort.mp3'));

// Play wrong sort sound
await audioPlayer.play(AssetSource('audio/wrong_sort.mp3'));

// Play game over sound
await audioPlayer.play(AssetSource('audio/game_over.mp3'));
```

## Recommended Audio Lengths
- Correct sort: 0.3-0.5 seconds
- Wrong sort: 0.5-1 second
- Game over: 1-2 seconds
- Level complete: 1-2 seconds
- UI click: 0.1-0.3 seconds

## Audio Resources
- Freesound.org - Free sound effects
- Zapsplat.com - Free sound effects and music
- OpenGameArt.org - Open-source game audio
