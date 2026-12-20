//
//  AppText.swift
//  DiceCalc
//
//  Created by Mike Dodd on 7/11/26.
//


import Foundation

enum AppText {
    /// Central app name used in UI text so renames happen in one place.
    static let appName = "DiceCalc"
}
// You can use any of these by simply AppText.appName and it will substitute in.  The variable is called appName and it is a string type variable.  Localized strings uses this variable to you cannot delete appName - ever. Example "%1$(appName)@ uses the selected game to choose the right units, terrain, rules, and explanations."  The localizaed key that calls this is "gameSelection.footer"   in Resources/Localizable.xcstrings
