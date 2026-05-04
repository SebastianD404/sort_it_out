# Audio Files Download Guide for Sort It Out

This guide lists all the audio files you need to download for your app with direct recommendations.

## Audio Files to Download

### 1. **correct_sort.mp3** - Item sorted correctly
- **Duration**: 0.3-0.5 seconds
- **Sound Type**: Positive/success chime
- **Recommended**: "positive chime" or "success sound"
- **Download from**: 
  - Freesound.org: Search "positive chime" or "success bell"
  - Zapsplat.com: Search "correct" or "success"
  - OpenGameArt.org: Search "success"

### 2. **wrong_sort.mp3** - Item sorted incorrectly
- **Duration**: 0.5-1 second
- **Sound Type**: Error/buzzer sound
- **Recommended**: "buzzer" or "error sound"
- **Download from**:
  - Freesound.org: Search "buzzer" or "error"
  - Zapsplat.com: Search "wrong" or "fail"
  - OpenGameArt.org: Search "error"

### 3. **level_complete.mp3** - Level successfully completed
- **Duration**: 1-2 seconds
- **Sound Type**: Triumphant/victory music
- **Recommended**: "victory" or "level up"
- **Download from**:
  - Freesound.org: Search "victory" or "success jingle"
  - Zapsplat.com: Search "level complete" or "victory"
  - OpenGameArt.org: Search "fanfare"

### 4. **game_over.mp3** - Level failed
- **Duration**: 1-2 seconds
- **Sound Type**: Sad/failure sound
- **Recommended**: "game over" or "fail sound"
- **Download from**:
  - Freesound.org: Search "game over" or "failure"
  - Zapsplat.com: Search "fail" or "lose"
  - OpenGameArt.org: Search "game over"

### 5. **ui_click.mp3** - Button click
- **Duration**: 0.1-0.3 seconds
- **Sound Type**: Soft click/tap
- **Recommended**: "button click" or "UI click"
- **Download from**:
  - Freesound.org: Search "click" or "button"
  - Zapsplat.com: Search "click" or "button press"
  - OpenGameArt.org: Search "click"

### 6. **contamination_warning.mp3** - Contamination alert
- **Duration**: 0.5 seconds
- **Sound Type**: Warning beep/alert
- **Recommended**: "warning beep" or "alert"
- **Download from**:
  - Freesound.org: Search "warning" or "alert"
  - Zapsplat.com: Search "alert" or "warning"
  - OpenGameArt.org: Search "warning"

### 7. **pileup_alert.mp3** - Pile-up warning
- **Duration**: 0.3-0.5 seconds
- **Sound Type**: Urgent beep
- **Recommended**: "urgent beep" or "alarm"
- **Download from**:
  - Freesound.org: Search "alert" or "beep"
  - Zapsplat.com: Search "alarm" or "beep"

### 8. **spawn_sound.mp3** - Item spawned
- **Duration**: 0.2-0.3 seconds
- **Sound Type**: Whoosh or pop sound
- **Recommended**: "whoosh" or "pop"
- **Download from**:
  - Freesound.org: Search "whoosh" or "pop"
  - Zapsplat.com: Search "spawn" or "appear"

## Where to Download

### Free Audio Resources:
1. **Freesound.org** (Most Popular)
   - Huge collection of free sounds
   - Need free account (simple registration)
   - Filter by duration and license
   - URL: https://freesound.org

2. **Zapsplat.com** (Game-Focused)
   - Great for game sounds
   - No account needed for most downloads
   - Good quality sound effects
   - URL: https://www.zapsplat.com

3. **OpenGameArt.org** (Open Source)
   - All sounds are open source/free
   - Good for game development
   - URL: https://opengameart.org

4. **Pixabay** (General)
   - Free music and sound effects
   - No account needed
   - URL: https://pixabay.com/sound-effects

5. **Pexels** (General)
   - Free sound effects and music
   - No account needed
   - URL: https://www.pexels.com/search/sound-effects

## Steps to Add Audio Files

1. **Download Audio**:
   - Go to one of the websites above
   - Search for the sounds listed above
   - Download as MP3 format (most compatible)

2. **Save Files**:
   - Save each file to: `assets/audio/`
   - Use exact filenames from list above

3. **Update pubspec.yaml**:
   ```yaml
   flutter:
     assets:
       - assets/audio/correct_sort.mp3
       - assets/audio/wrong_sort.mp3
       - assets/audio/level_complete.mp3
       - assets/audio/game_over.mp3
       - assets/audio/ui_click.mp3
       - assets/audio/contamination_warning.mp3
       - assets/audio/pileup_alert.mp3
       - assets/audio/spawn_sound.mp3
   ```

4. **Run Project**:
   ```bash
   flutter pub get
   flutter run
   ```

## File Format Requirements

- **Format**: MP3 (recommended) or WAV, OGG, AAC
- **Sample Rate**: 44.1 kHz or higher
- **Bitrate**: 128 kbps or higher
- **Channels**: Mono or Stereo

## Quick Recommendation: Best Sites to Start

**For Quick Setup** (Most Reliable):
1. Go to **Zapsplat.com** first
2. Download game sound effects with keywords:
   - "correct" → correct_sort.mp3
   - "wrong" → wrong_sort.mp3
   - "victory" → level_complete.mp3
   - "fail" → game_over.mp3
   - "click" → ui_click.mp3
   - "warning" → contamination_warning.mp3

This should take about 10-15 minutes to collect all 8 files.
