//
//  FoundationTests.swift
//
//
//  Created by Navneet Verma on 12/6/26.
//

import SwiftUI
import Testing
import UIKit
@testable import ReusableUI

struct FoundationTests {

    @Test(arguments: ["#008CC1", "008CC1", " 008cc1 "])
    func hexStringParses(_ hex: String) throws {
        let color = try #require(Color(hex: hex))
        let resolved = color.resolve(in: EnvironmentValues())
        #expect(abs(Double(resolved.red) - 0) < 0.01)
        #expect(abs(Double(resolved.green) - 140.0 / 255) < 0.01)
        #expect(abs(Double(resolved.blue) - 193.0 / 255) < 0.01)
    }

    @Test(arguments: ["", "#12345", "1234567", "GGGGGG"])
    func malformedHexReturnsNil(_ hex: String) {
        #expect(Color(hex: hex) == nil)
    }

    @Test func darkerReducesChannels() {
        let resolved = Color(hex: 0x808080).darker(by: 0.2).resolve(in: EnvironmentValues())
        #expect(Double(resolved.red) < 128.0 / 255)
    }

    @Test(arguments: Font.SS.Weight.allCases)
    func bundledFontsRegister(_ weight: Font.SS.Weight) {
        registerReusableUIFonts()
        #expect(UIFont(name: weight.fontName, size: 12) != nil)
    }

    @Test func minimumLineHeightAddsSpacing() {
        // A minimum line height well above the font's natural height adds the difference as spacing.
        #expect(TextStyle(size: 12, minimumLineHeight: 40).lineSpacing > 0)
        // No minimum line height, or one smaller than the natural height, adds nothing.
        #expect(TextStyle.body2.lineSpacing == 0)
        #expect(TextStyle(size: 26, minimumLineHeight: 1).lineSpacing == 0)
    }

}
