//
//  MarkdownCaption.swift
//  DiceCalc
//
//  Created by Mike Dodd on 7/14/26.
//

import SwiftUI

struct MarkdownCaption: View {
    let text: String

    init(_ text: String) {
        self.text = text
    }

    var body: some View {
        let attributed = (try? AttributedString(markdown: text)) ?? AttributedString(text)
        Text(attributed)
            .font(.caption)
            .foregroundStyle(.secondary)
            .fixedSize(horizontal: false, vertical: true)
    }
}
