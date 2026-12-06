//
//  Demo_@Binding.swift
//  SwiftUI_CodingPractice
//
//  Created by Nitin on 06/12/26.
//

import SwiftUI

// @Binding lets a child view read AND change a value that a parent view owns.
// The child keeps no copy of its own; it gets a two-way link to the parent's @State.
struct BindingDemoView: View {

    // The parent owns the data, so it uses @State.
    @State private var isOn = false
    @State private var volume = 50.0

    var body: some View {
        VStack(spacing: 30) {
            Text("Parent sees: \(isOn ? "On" : "Off"), volume \(Int(volume.rounded()))")
                .font(.headline)

            // `$` passes the binding (the two-way link), not the plain value.
            BindingToggleCard(isOn: $isOn)
            BindingVolumeSlider(volume: $volume)
        }
        // Colors mark each view's area so you can see the layout. Green: parent, yellow: BindingToggleCard, red: BindingVolumeSlider.
        .background{
            Color.green
        }
        .padding()
    }
}

// Child view: declares a @Binding, and the parent supplies it.
struct BindingToggleCard: View {
    @Binding var isOn: Bool

    var body: some View {
        // Changing the toggle writes straight back to the parent's `isOn`.
        Toggle("Power", isOn: $isOn)
            .padding()
            .background(.yellow.opacity(0.8), in: RoundedRectangle(cornerRadius: 12))
    }
}

struct BindingVolumeSlider: View {
    @Binding var volume: Double

    var body: some View {
        VStack {
            Text("Volume: \(Int(volume.rounded()))")
            // The slider moves the parent's `volume` as the user drags.
            Slider(value: $volume, in: 0...100)
        }
        .background(Color.red.opacity(0.8), in: RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    BindingDemoView()
}
