# numberpicker_ce

[![pub package](https://img.shields.io/pub/v/numberpicker_ce.svg)](https://pub.dev/packages/numberpicker_ce)

A maintained fork of [numberpicker](https://pub.dev/packages/numberpicker) by Marcin Szałek, which has not been released since April 2023. Same API.

<img src="https://raw.githubusercontent.com/Munawer-Ali/numberpicker_ce/main/screenshots/numberpicker.png" width="360" alt="Vertical, horizontal and decimal NumberPicker" />

## Switching from numberpicker

```yaml
dependencies:
  numberpicker_ce: ^2.2.2
```

```dart
import 'package:numberpicker_ce/numberpicker.dart';
```

## What's new in this fork

- `onStop` callback, called when the user stops scrolling (#155 by @DarienRomero)
- Selection decoration is drawn below the number, not over it (#147 by @AishaTariq)
- Picker re-centers correctly when `minValue` / `maxValue` change (#144 by @moderateroni)
- Builds on Flutter 3.22+ (#151 by @prologikus)
- No timers left running after the picker is removed, no overscroll glow or scrollbars inside the spinner

NumberPicker is a custom widget designed for choosing an integer or decimal number by scrolling spinners.

![ezgif com-gif-maker](https://user-images.githubusercontent.com/16286046/110208631-aabb8480-7e88-11eb-8a92-4e77636965ce.gif)

## Example:
(See `example` for more)

```dart
class _IntegerExample extends StatefulWidget {
  @override
  __IntegerExampleState createState() => __IntegerExampleState();
}

class __IntegerExampleState extends State<_IntegerExample> {
  int _currentValue = 3;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        NumberPicker(
          value: _currentValue,
          minValue: 0,
          maxValue: 100,
          onChanged: (value) => setState(() => _currentValue = value),
        ),
        Text('Current value: $_currentValue'),
      ],
    );
  }
}
```


## FAQ

**Is numberpicker still maintained?**
The original `numberpicker` package has not had a release since 2023. `numberpicker_ce` is a maintained fork with the same API.

**How do I know when the user stopped scrolling?**
Use `onStop`, it is called when scrolling ends. `onChanged` is still called for every value.

**Where do I report bugs?**
On the [issue tracker](https://github.com/Munawer-Ali/numberpicker_ce/issues).
