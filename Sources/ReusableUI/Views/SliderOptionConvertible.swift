//
//  SliderOptionConvertible.swift
//
//
//  Created by Navneet Verma on 2/10/21.
//

import SwiftUI

/// A note shown under a slider option: an optional icon and text.
public struct SliderOptionNote {
    public var image: Image?
    public var text: String?

    public init(image: Image? = nil, text: String? = nil) {
        self.image = image
        self.text = text
    }
}

/// An option that can be chosen with a `StepSlider`.
public protocol SliderOptionConvertible {
    var title: String { get }
    var description: String? { get }
    var image: Image? { get }
    var imageCaption: String? { get }
    var note: SliderOptionNote? { get }
}

public extension SliderOptionConvertible {
    var description: String? { nil }
    var image: Image? { nil }
    var imageCaption: String? { nil }
    var note: SliderOptionNote? { nil }
}
