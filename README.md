# scrollable_positioned_list_ce

[![pub package](https://img.shields.io/pub/v/scrollable_positioned_list_ce.svg)](https://pub.dev/packages/scrollable_positioned_list_ce)

A maintained fork of [scrollable_positioned_list](https://pub.dev/packages/scrollable_positioned_list) from Google's [flutter.widgets](https://github.com/google/flutter.widgets) repository, which has been archived. A Flutter list that can scroll or jump to a specific item index, and tells you which items are visible. Same API as the original.

<img src="https://raw.githubusercontent.com/Munawer-Ali/scrollable_positioned_list_ce/main/screenshots/scrollable_positioned_list.png" width="360" alt="ScrollablePositionedList after jumping to item 5,000" />

## Switching from scrollable_positioned_list

```yaml
dependencies:
  scrollable_positioned_list_ce: ^0.4.4
```

```dart
import 'package:scrollable_positioned_list_ce/scrollable_positioned_list.dart';
```

## What's new in this fork

- Works on current Flutter without warnings (no `pedantic`, no pre null-safety code)
- `ScrollOffsetController`: `jumpTo(offset)`, `currentPosition`, `moveScroll`, `scrollToTop`, `isAttached`
- `clipBehavior` parameter (#482 by @xinoxapps)
- Fixed a null check error when items are added/removed dynamically (#512 by @hwkim1127)
- Fixed a crash when `PageStorage` holds state of another type (#514)
- Fixed errors on state rebuild (#317 by @ioprea), `PageStorage.of` null handling (#484 by @mx1up)
- Uses `Listener.onPointerDown` instead of a pan gesture to stop scroll animations (#426 by @asjqkkkk)

## Usage

A `ScrollablePositionedList` works much like the builder version of `ListView`
except that the list can be scrolled or jumped to a specific item.

### Example

A `ScrollablePositionedList` can be created with:

```dart
final ItemScrollController itemScrollController = ItemScrollController();
final ScrollOffsetController scrollOffsetController = ScrollOffsetController();
final ItemPositionsListener itemPositionsListener = ItemPositionsListener.create();
final ScrollOffsetListener scrollOffsetListener = ScrollOffsetListener.create()

ScrollablePositionedList.builder(
  itemCount: 500,
  itemBuilder: (context, index) => Text('Item $index'),
  itemScrollController: itemScrollController,
  scrollOffsetController: scrollOffsetController,
  itemPositionsListener: itemPositionsListener,
  scrollOffsetListener: scrollOffsetListener,
);
```

One then can scroll to a particular item with:

```dart
itemScrollController.scrollTo(
  index: 150,
  duration: Duration(seconds: 2),
  curve: Curves.easeInOutCubic);
```

or jump to a particular item with:

```dart
itemScrollController.jumpTo(index: 150);
```

One can monitor what items are visible on screen with:

```dart
itemPositionsListener.itemPositions.addListener(() => ...);
```

### Experimental APIs (subject to bugs and changes)

Changes in scroll position can be monitored with:

```dart
scrollOffsetListener.changes.listen((event) => ...)
```

see `ScrollSum` in [this test](test/scroll_offset_listener_test.dart) for an example of how the current offset can be 
calculated from the stream of scroll change deltas.  This feature is new and experimental.

Changes in scroll position in pixels, relative to the current scroll position, can be made with:

```dart
scrollOffsetController.animateScroll(offset: 100, duration: Duration(seconds: 1));
```

A full example can be found in the example folder.

--------------------------------------------------------------------------------

This is not an officially supported Google product.


## FAQ

**Is scrollable_positioned_list still maintained?**
No. Google archived the [flutter.widgets](https://github.com/google/flutter.widgets) repository and the last release is from May 2023. `scrollable_positioned_list_ce` is a maintained fork with the same API.

**How do I scroll to an index in a Flutter ListView?**
Use `ScrollablePositionedList.builder` with an `ItemScrollController`, then call `itemScrollController.scrollTo(index: 42, duration: ...)` or `jumpTo(index: 42)`.

**How do I know which items are visible?**
Pass an `ItemPositionsListener` and listen to `itemPositionsListener.itemPositions`.

**How do I jump to a pixel offset?**
Use `ScrollOffsetController.jumpTo(offset)` (absolute) or `moveScroll(offset: ...)` (relative).

**Where do I report bugs?**
On the [issue tracker](https://github.com/Munawer-Ali/scrollable_positioned_list_ce/issues).
