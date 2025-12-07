//
//  Park.swift
//  Assignment7
//
//  Created by user284642 on 12/2/25.
//

import Foundation

struct Park {
    let name: String
    let state: String
    let description: String
    let imageName: String
}

struct ParkData {
    static let parks: [Park] = [
        Park(name: "Yellowstone", state: "WY", description: "First national park, famous for geysers and wildlife.", imageName: "yellowstone"),
        Park(name: "Yosemite", state: "CA", description: "Granite cliffs, waterfalls, and giant sequoias.", imageName: "yosemite"),
        Park(name: "Grand Canyon", state: "AZ", description: "Massive canyon carved by the Colorado River.", imageName: "grandCanyon"),
        Park(name: "Zion", state: "UT", description: "Steep red cliffs and scenic canyon hikes.", imageName: "zion"),
        Park(name: "Acadia", state: "ME", description: "Rocky coastlines and forested mountains.", imageName: "acadia"),
        Park(name: "Rocky Mountain", state: "CO", description: "High peaks and alpine lakes.", imageName: "rockyMountain"),
        Park(name: "Glacier", state: "MT", description: "Glacial-carved peaks and crystal-clear lakes.", imageName: "glacier"),
        Park(name: "Everglades", state: "FL", description: "Wetlands with alligators and unique wildlife.", imageName: "everglades"),
        Park(name: "Joshua Tree", state: "CA", description: "Desert park with funky Joshua trees and rock formations.", imageName: "joshuaTree"),
        Park(name: "Great Smoky Mountains", state: "TN/NC", description: "Misty mountains and old-growth forests.", imageName: "greatSmokyMountains")
    ]
}
