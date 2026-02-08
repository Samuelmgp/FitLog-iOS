//
//  UserModel.swift
//  FitLog
//
//  Created by Samuel Garcia on 2026-02-08.
//

import SwiftData
import Foundation

@Model
class UserModel {
    var name: String
    var age: Int
    var heightMeters: Double
    var weightKilograms: Double

    var preferredUnits: UnitSystem

    init(
        name: String,
        age: Int,
        height: Double,
        weight: Double,
        preferredUnits: UnitSystem
    ) {
        self.name = name
        self.age = age
        self.preferredUnits = preferredUnits

        if preferredUnits == .metric {
            self.heightMeters = height
            self.weightKilograms = weight
        } else {
            self.heightMeters = Measurement(value: height, unit: UnitLength.inches)
                .converted(to: .meters).value

            self.weightKilograms = Measurement(value: weight, unit: UnitMass.pounds)
                .converted(to: .kilograms).value
        }
    }

    // MARK: - Computed Measurements

    var height: Measurement<UnitLength> {
        Measurement(value: heightMeters, unit: .meters)
            .converted(to: preferredUnits == .metric ? .meters : .inches)
    }

    var weight: Measurement<UnitMass> {
        Measurement(value: weightKilograms, unit: .kilograms)
            .converted(to: preferredUnits == .metric ? .kilograms : .pounds)
    }
}
