//
//  RadioOptionConvertible.swift
//
//
//  Created by Navneet Verma on 1/20/21.
//

import Foundation

/// A selectable option with a title and an optional description.
public protocol RadioOptionConvertible {

    var title: String { get }
    var description: String? { get }

}
