////
////  HomeViewController.swift
////  JivoCareHome
////
////  Created by  Mayank  on 23/02/26.
////
//
//import UIKit
//
//struct HomeSectionModel {
//    let sectionTitle: String
//    let data: [HomeItem]
//}
//
//enum HomeSectionType {
//    case routine
//    case package
//}
//class HomeViewController: UIViewController {
//    
//    @IBOutlet weak var homeTableView: UITableView!
//    
//    private let viewModel = HomeViewModel()
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        registerTableCell()
//    }
//    
////    private func registerTableCell() {
////        homeTableView.delegate = self
////        homeTableView.dataSource = self
////        homeTableView.register(UINib(nibName: RoutineTableViewCell.identifier, bundle: nil),
////                               forCellReuseIdentifier: RoutineTableViewCell.identifier)
//////        homeTableView.register(UINib(nibName: PackageNDetailTblCell.identifier, bundle: nil),
//////                               forCellReuseIdentifier: PackageNDetailTblCell.identifier)
////     
////     
////    }
//}
//
////extension HomeViewController: UITableViewDelegate, UITableViewDataSource {
////    
////    func numberOfSections(in tableView: UITableView) -> Int {
////        return viewModel.sections.count
////    }
////    
////    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
////       return 1
////    }
////    
////    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
////        return viewModel.sections[section].sectionTitle
////    }
////   
////    func tableView(_ tableView: UITableView,
////                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
////        
////        let section = viewModel.sections[indexPath.section]
////        
////        if indexPath.section == 0 || indexPath.section == 1 {
////            
////            
////            let cell = tableView.dequeueReusableCell(
////                withIdentifier: RoutineTableViewCell.identifier,
////                for: indexPath
////            ) as! RoutineTableViewCell
////            
////            cell.configure(with: section.data)
////            return cell
////        } else if indexPath.section == 1{
//////        
//////            let cell = tableView.dequeueReusableCell(
//////                withIdentifier: PackageNDetailTblCell.identifier,
//////                for: indexPath
//////            ) as! PackageNDetailTblCell
//////            
////////            cell.configure(: section.data)
////            return UITableViewCell()
////        } else {
////            return UITableViewCell()
////        }
////    }
////    
////    func tableView(_ tableView: UITableView,
////                   heightForRowAt indexPath: IndexPath) -> CGFloat {
////        if indexPath.section == 0 || indexPath.section == 1 {
////            return 140
////        }
////        
////        return UITableView.automaticDimension
////        
////    }
////    
////    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
////        return 100 
////    }
////}
