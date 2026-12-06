//
//  HomeView.swift
//  SwiftUI_CodingPractice
//
//  Created by Nitin on 06/12/26.
//

import SwiftUI

// The home screen: a list where each row opens one demo.
struct HomeView: View {
    var body: some View {
        // NavigationStack gives us the back button and the navigation bar.
        NavigationStack {
            // List shows one row per item. The rows come from `Demo.allCases`, in the order of the enum.
            List(Demo.allCases) { demo in
                // Tapping a row pushes the demo's screen onto the stack.
                NavigationLink(demo.title, value: demo)
            }
            .navigationTitle("Home")
            // Tells the stack how to open a `Demo` value, using its `destination`.
            .navigationDestination(for: Demo.self) { demo in
                demo.destination
            }
        }
    }
}

// One case per demo screen. To add a demo: create its folder, then add a case with its title and destination.
enum Demo: CaseIterable, Identifiable, Hashable {
    case state
    case binding

    // `Identifiable` needs a unique id for each row. The case itself works, since each case is unique.
    var id: Self { self }

    var title: String {
        switch self {
        case .state: "State Demo"
        case .binding: "Binding Demo"
        }
    }

    // `@ViewBuilder` lets this switch return a different view type for each case.
    @ViewBuilder
    var destination: some View {
        switch self {
        case .state: StateDemoView()
        case .binding: BindingDemoView()
        }
    }
}

#Preview {
    HomeView()
}
