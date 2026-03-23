# 🎬 AnimationEverything (SwiftUI)

A simple **SwiftUI** project that demonstrates how to apply smooth and dynamic animations to UI elements using `@State` and `withAnimation`.

## Preview

The app displays a text that dynamically changes:

- Position (offset)  
- Color  
- Font  
- Rotation  

All transitions are animated when the button is pressed.

---

##  Features

- State-driven UI updates using `@State`
- Smooth animations with `withAnimation`
- Computed properties for dynamic styling:
  - `offset`
  - `textColor`
  - `font`
  - `rotate`
- Uses `.bouncy` animation

---

## How it works

The UI behavior is controlled by a state variable:

```swift
@State private var tooglePosition: Bool = false
```

When the button is tapped:
```
withAnimation(.bouncy(duration: 1)) {
    tooglePosition.toggle()
}
```

This updates the state and automatically animates all dependent properties.
```
var offset: CGSize {
    CGSize(width: 0, height: tooglePosition ? 100 : 200)
}

var textColor: Color {
    tooglePosition ? .black : .red
}

var font: Font {
    tooglePosition ? .headline : .title
}

var rotate: CGFloat {
    tooglePosition ? 0 : 360
}

```
