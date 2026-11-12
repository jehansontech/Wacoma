//
//  String+Extensions.swift
//  Wacoma
//
//  Created by Jim Hanson on 11/12/26.
//

extension String {

    public var containsWhitespace: Bool {
        return !self.allSatisfy({ $0.isWhitespace })
    }
}
