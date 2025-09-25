//
//  ContentView.swift
//  AnimationButton
//
//  Created by 川上洵恩 on 2025/09/25.
//

import SwiftUI

struct Segment: Identifiable, Equatable {
    let id = UUID()
    let name: String
    
    init(name: String) {
        self.name = name
    }
}

struct ContentView: View {
    
    @Namespace private var namespace
    @State private var selectedSegment = segments[0]
    
    private static let segments = [
        Segment(name: "A"),
        Segment(name: "B"),
        Segment(name: "C")
    ]
    
    var body: some View {
        HStack {
            ForEach(Self.segments) { segment in
                Button {
                    withAnimation(.easeInOut) {
                        selectedSegment = segment
                    }
                } label: {
                    Text(segment.name)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                .matchedGeometryEffect(id: segment.id, in: namespace, isSource: true)
                .padding(2)
                .frame(width: 100, height: 30)
            }
        }
        .background(
            Capsule(style: .continuous)
                .matchedGeometryEffect(id: selectedSegment.id, in: namespace, isSource: false)
                .foregroundColor(.blue.opacity(0.2))
                .shadow(color: .black.opacity(0.2), radius: 2)
        )
        .background(Color(uiColor: .secondarySystemBackground))
        .clipShape(
            RoundedRectangle(cornerRadius: .infinity, style: .continuous)
        )
        .frame(width: 500, height: 500)
    }
}

#Preview {
    ContentView()
}
