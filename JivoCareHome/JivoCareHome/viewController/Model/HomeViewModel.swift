//
//  HomeViewModel.swift
//  JivoCareHome
//
//  Created by Mayank on 23/02/26.
//

import UIKit

class HomeViewModel {
    
    // MARK: - Data Source
    
    var menCheckups: [HomeItem] = []
    var womenCheckups: [HomeItem] = []
    var xrayItems: [HomeItem] = []
    var bookingItems: [HomeItem] = []
    var reviewItems: [HomeItem] = []
    var holisticWomenCare: [HomeItem] = []
    var Package: [HomeItem] = []
    
    
    init() {
        loadDummyData()
    }
    
    private func loadDummyData() {
        
        menCheckups = [
            HomeItem(title: "Under 15 yrs", imageName: "ic_manChild"),
            HomeItem(title: "15-30 yrs", imageName: "ic_manYong"),
            HomeItem(title: "30-45 yrs", imageName: "ic_manmiddleAge"),
            HomeItem(title: "45-60 yrs", imageName: "ic_manOld"),
            HomeItem(title: "Above 60 yrs", imageName: "ic_60Plus")
        ]
        
        womenCheckups = [
            HomeItem(title: "Under 15 yrs", imageName: "ic_womenChild"),
            HomeItem(title: "15-30 yrs", imageName: "ic_womenYong"),
            HomeItem(title: "30-45 yrs", imageName: "ic_womenMiddleage"),
            HomeItem(title: "45-60 yrs", imageName: "ic_WomenOld"),
            HomeItem(title: "Above 60 yrs", imageName: "ic_Women60Plus")
        ]
        
        xrayItems = [
            HomeItem(title: "", imageName: "ic_ECG"),
            HomeItem(title: "", imageName: "ic_ultraSound"),
            HomeItem(title: "", imageName: "ic_XRay")
        ]
        
        bookingItems = [
            HomeItem(title: "Booked Package 1", imageName: "ic_Family_care"),
            HomeItem(title: "Booked Package 2", imageName: "ic_Family_care")
        ]
        
        Package = [
            HomeItem(title: "", imageName: "ic_Packages"),
            HomeItem(title: "", imageName: "ic_Packages")
        ]
        
        holisticWomenCare = [
            HomeItem(title: "PCOS", imageName: "PCOS"),
            HomeItem(title: "Fertility", imageName: "Fertility"),
            HomeItem(title: "History", imageName: "Bad Obstetric History"),
            HomeItem(title: "Test", imageName: "Pregnancy Test"),
            HomeItem(title: "Packages", imageName: "Pregnancy Packages"),
            HomeItem(title: "Ultrasound", imageName: "Pregnancy Ultrasound"),
            HomeItem(title: "Care", imageName: "Postpartum Care"),
            HomeItem(title: "Menopause", imageName: "Menopause")
        ]
        
        reviewItems = [
            HomeItem(title: "", imageName: "ic_review"),
            HomeItem(title: "", imageName: "ic_review")
        ]
        
    }
}

//import UIKit
//
//
//class HomeViewModel {
//    
//    // MARK: - Data Source
//    var sections: [HomeSectionModel] = []
//    
//    private var menCheckups: [HomeItem] = []
//    private var womenCheckups: [HomeItem] = []
//    private var xrayItems: [HomeItem] = []
//    private var bookingItems: [HomeItem] = []
//    private var reviewItems: [HomeItem] = []
//    private var holisticWomenCare: [HomeItem] = []
//    private var healthPackages: [HomeItem] = []
//    
//    init() {
//        loadDummyData()
//        configureSections()
//    }
//    
//    private func loadDummyData() {
//        // Men Checkups
//        menCheckups = [
//            HomeItem(title: "Under 15 yrs", imageName: "ic_manChild"),
//            HomeItem(title: "15-30 yrs", imageName: "ic_manYong"),
//            HomeItem(title: "30-45 yrs", imageName: "ic_manmiddleAge"),
//            HomeItem(title: "45-60 yrs", imageName: "ic_manOld"),
//            HomeItem(title: "Above 60 yrs", imageName: "ic_60Plus")
//        ]
//        
//        // Women Checkups
//        womenCheckups = [
//            HomeItem(title: "Under 15 yrs", imageName: "ic_womenChild"),
//            HomeItem(title: "15-30 yrs", imageName: "ic_womenYong"),
//            HomeItem(title: "30-45 yrs", imageName: "ic_womenMiddleage"),
//            HomeItem(title: "45-60 yrs", imageName: "ic_WomenOld"),
//            HomeItem(title: "Above 60 yrs", imageName: "ic_Women60Plus")
//        ]
//        
//        // X-Ray & ECG
//        xrayItems = [
//            HomeItem(title: "ECG", imageName: "ic_ECG"),
//            HomeItem(title: "Ultrasound", imageName: "ic_ultraSound"),
//            HomeItem(title: "X-Ray", imageName: "ic_XRay")
//        ]
//        
//        // My Bookings
//        bookingItems = [
//            HomeItem(title: "Family Care Package", imageName: "ic_Family_care"),
//            HomeItem(title: "Senior Citizen Package", imageName: "ic_Family_care"),
//            HomeItem(title: "Basic Health Checkup", imageName: "ic_Family_care")
//        ]
//        
//        // Health Packages
//        healthPackages = [
//            HomeItem(title: "Basic Health Package", imageName: "ic_Packages"),
//            HomeItem(title: "Comprehensive Package", imageName: "ic_Packages"),
//            HomeItem(title: "Executive Package", imageName: "ic_Packages")
//        ]
//        
//        // Holistic Women Care
//        holisticWomenCare = [
//            HomeItem(title: "PCOS", imageName: "PCOS"),
//            HomeItem(title: "Fertility", imageName: "Fertility"),
//            HomeItem(title: "Bad Obstetric History", imageName: "Bad Obstetric History"),
//            HomeItem(title: "Pregnancy Test", imageName: "Pregnancy Test"),
//            HomeItem(title: "Pregnancy Packages", imageName: "Pregnancy Packages"),
//            HomeItem(title: "Pregnancy Ultrasound", imageName: "Pregnancy Ultrasound"),
//            HomeItem(title: "Postpartum Care", imageName: "Postpartum Care"),
//            HomeItem(title: "Menopause", imageName: "Menopause")
//        ]
//        
//        // Reviews
//        reviewItems = [
//            HomeItem(title: "Great service! - John D.", imageName: "ic_review"),
//            HomeItem(title: "Very professional - Sarah M.", imageName: "ic_review"),
//            HomeItem(title: "Highly recommended - Robert K.", imageName: "ic_review")
//        ]
//    }
//    
//    private func configureSections() {
//        // Only add sections that have data
//        sections.removeAll()
//        
//        if !menCheckups.isEmpty {
//            sections.append(HomeSectionModel(sectionTitle: "Men Checkups", data: menCheckups))
//        }
//        
//        if !womenCheckups.isEmpty {
//            sections.append(HomeSectionModel(sectionTitle: "Women Checkups", data: womenCheckups))
//        }
//        
//        if !xrayItems.isEmpty {
//            sections.append(HomeSectionModel(sectionTitle: "X-Ray & ECG", data: xrayItems))
//        }
//        
//        if !bookingItems.isEmpty {
//            sections.append(HomeSectionModel(sectionTitle: "My Bookings", data: bookingItems))
//        }
//        
//        if !healthPackages.isEmpty {
//            sections.append(HomeSectionModel(sectionTitle: "Health Packages", data: healthPackages))
//        }
//        
//        if !holisticWomenCare.isEmpty {
//            sections.append(HomeSectionModel(sectionTitle: "Holistic Women Care", data: holisticWomenCare))
//        }
//        
//        if !reviewItems.isEmpty {
//            sections.append(HomeSectionModel(sectionTitle: "Reviews", data: reviewItems))
//        }
//    }
//    
//    // MARK: - Dynamic Data Methods
//    
//    func addItem(to sectionTitle: String, item: HomeItem) {
//        switch sectionTitle {
//        case "Men Checkups":
//            menCheckups.append(item)
//        case "Women Checkups":
//            womenCheckups.append(item)
//        case "X-Ray & ECG":
//            xrayItems.append(item)
//        case "My Bookings":
//            bookingItems.append(item)
//        case "Health Packages":
//            healthPackages.append(item)
//        case "Holistic Women Care":
//            holisticWomenCare.append(item)
//        case "Reviews":
//            reviewItems.append(item)
//        default:
//            break
//        }
//        configureSections()
//    }
//    
//    func removeItem(from sectionTitle: String, at index: Int) {
//        switch sectionTitle {
//        case "Men Checkups":
//            guard index < menCheckups.count else { return }
//            menCheckups.remove(at: index)
//        case "Women Checkups":
//            guard index < womenCheckups.count else { return }
//            womenCheckups.remove(at: index)
//        case "X-Ray & ECG":
//            guard index < xrayItems.count else { return }
//            xrayItems.remove(at: index)
//        case "My Bookings":
//            guard index < bookingItems.count else { return }
//            bookingItems.remove(at: index)
//        case "Health Packages":
//            guard index < healthPackages.count else { return }
//            healthPackages.remove(at: index)
//        case "Holistic Women Care":
//            guard index < holisticWomenCare.count else { return }
//            holisticWomenCare.remove(at: index)
//        case "Reviews":
//            guard index < reviewItems.count else { return }
//            reviewItems.remove(at: index)
//        default:
//            break
//        }
//        configureSections()
//    }
//    
//    func updateSections(with newData: [String: [HomeItem]]) {
//        for (key, value) in newData {
//            switch key {
//            case "Men Checkups":
//                menCheckups = value
//            case "Women Checkups":
//                womenCheckups = value
//            case "X-Ray & ECG":
//                xrayItems = value
//            case "My Bookings":
//                bookingItems = value
//            case "Health Packages":
//                healthPackages = value
//            case "Holistic Women Care":
//                holisticWomenCare = value
//            case "Reviews":
//                reviewItems = value
//            default:
//                break
//            }
//        }
//        configureSections()
//    }
//}
