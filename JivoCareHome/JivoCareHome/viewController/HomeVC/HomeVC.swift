//
//  HomeVC.swift
//  JivoCareHome
//
//  Created by Mayank on 23/02/26.
//

import UIKit

class HomeVC: UIViewController {
    //MARK: - OUTLETS
    
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblAddress: UILabel!
    @IBOutlet weak var viewHealthImage: UIView!
    
    @IBOutlet weak var txtfieeldSearch: UITextField!
    @IBOutlet weak var btnMic: UIButton!
    
    @IBOutlet weak var colCheckUpMen: UICollectionView!
    @IBOutlet weak var colCheckUpWomen: UICollectionView!
    
   
    @IBOutlet weak var colXRay:  UICollectionView!
    
   
    @IBOutlet weak var btnOpenClose: UIButton!
    
    @IBOutlet weak var lblDataOne: UILabel!
    
    @IBOutlet weak var btnOpenCloseTwo: UIButton!
    
    @IBOutlet weak var lblOpenDataTwo : UILabel!
    
    @IBOutlet weak var colHolisticWomenCare: UICollectionView!
    
    @IBOutlet weak var colCheckupPackage: UICollectionView!
    @IBOutlet weak var colCheckUpBooking: UICollectionView!
    @IBOutlet weak var colReview: UICollectionView!
    
    @IBOutlet weak var scrolView: UIScrollView!
    
    @IBOutlet weak var stackDetailTwo: UIStackView!
    
    //MARK: - VARIBLES
    private let viewModel = HomeViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCollectionView()
        registerCellsCol()
        configureLayouts()
    }
    //MARK: - BUTTON ACTION
    
    @IBAction func btnActShowDetaill(_ sender: Any) {
        stackDetailTwo.isHidden.toggle()
    }
    
    private func configureLayouts() {
        
        scrolView.contentInsetAdjustmentBehavior = .never
        let xrayLayout = UICollectionViewFlowLayout()
        xrayLayout.scrollDirection = .horizontal
        xrayLayout.itemSize = CGSize(width: 110, height: 110)
        xrayLayout.minimumLineSpacing = 10
        xrayLayout.minimumInteritemSpacing = 10
        colXRay.setCollectionViewLayout(xrayLayout, animated: false)
  
        let holisticLayout = UICollectionViewFlowLayout()
        holisticLayout.scrollDirection = .vertical
        holisticLayout.minimumLineSpacing = 16
        holisticLayout.minimumInteritemSpacing = 16
        
        let columns: CGFloat = 4
        let spacing: CGFloat = 16
        let totalSpacing = (columns - 1) * spacing + 32
        let width = (view.frame.width - totalSpacing) / columns
        
        holisticLayout.itemSize = CGSize(width: width, height: width + 35)
        colHolisticWomenCare.setCollectionViewLayout(holisticLayout, animated: false)
        
        
        func makeHorizontalLayout(for collection: UICollectionView, height: CGFloat) {
            let layout = UICollectionViewFlowLayout()
            layout.scrollDirection = .horizontal
            layout.minimumLineSpacing = 16
            layout.itemSize = CGSize(width: view.frame.width - 40, height: height)
            
            collection.setCollectionViewLayout(layout, animated: false)
        }
        
        makeHorizontalLayout(for: colCheckUpBooking, height: 200)
        makeHorizontalLayout(for: colCheckupPackage, height: 200)
        makeHorizontalLayout(for: colReview, height: 180)
    }
    
    
    private func registerCellsCol() {
        
        // MARK: - Collection Cells
        colCheckUpMen.register(
            UINib(nibName: "CheckupDetailColCell", bundle: nil),
            forCellWithReuseIdentifier: "CheckupDetailColCell"
        )
        
        colCheckUpWomen.register(
            UINib(nibName: "CheckupDetailColCell", bundle: nil),
            forCellWithReuseIdentifier: "CheckupDetailColCell"
        )
        
        colXRay.register(
            UINib(nibName: "CheckupDetailColCell", bundle: nil),
            forCellWithReuseIdentifier: "CheckupDetailColCell"
        )
        
        colHolisticWomenCare.register(
                UINib(nibName: "CheckupDetailColCell", bundle: nil),
                forCellWithReuseIdentifier: "CheckupDetailColCell"
            )
        
        colCheckUpBooking.register(
            UINib(nibName: "PackageNDetailColCell", bundle: nil),
            forCellWithReuseIdentifier: "PackageNDetailColCell"
        )

        colReview.register(
            UINib(nibName: "PackageNDetailColCell", bundle: nil),
            forCellWithReuseIdentifier: "PackageNDetailColCell"
        )

        colCheckupPackage.register(
            UINib(nibName: "PackageNDetailColCell", bundle: nil),
            forCellWithReuseIdentifier: "PackageNDetailColCell"
        )
    }
   
}



// MARK: - Setup
extension HomeVC {
    private func setupCollectionView() {
        
        let allCollections = [
            colCheckUpMen,
            colCheckUpWomen,
            colXRay,
            colHolisticWomenCare,
            colCheckUpBooking,
            colReview,
            colCheckupPackage
        ]
        
        allCollections.forEach {
            $0?.delegate = self
            $0?.dataSource = self
        }
    }
    
}

extension HomeVC: UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        
        if collectionView == colCheckUpBooking ||
            collectionView == colCheckupPackage {
            return viewModel.bookingItems.count
        }
        
        if collectionView == colReview {
            return viewModel.reviewItems.count
        }
        
        if collectionView == colCheckUpMen {
            return viewModel.menCheckups.count
        }
        
        if collectionView == colCheckUpWomen {
            return viewModel.womenCheckups.count
        }
        
        if collectionView == colXRay {
            return viewModel.xrayItems.count
        }
        
        if collectionView == colHolisticWomenCare {
            return viewModel.holisticWomenCare.count
        }
        
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        if collectionView == colCheckUpBooking ||
           collectionView == colCheckupPackage ||
           collectionView == colReview {
            
            guard let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: "PackageNDetailColCell",
                for: indexPath
            ) as? PackageNDetailColCell else {
                return UICollectionViewCell()
            }
            
            if collectionView == colReview {
                cell.configure(with: viewModel.reviewItems[indexPath.row])
            }else if collectionView == colCheckupPackage {
                cell.configure(with: viewModel.Package[indexPath.row])
            } else {
                cell.configure(with: viewModel.bookingItems[indexPath.row])
            }
            
            return cell
        }
        
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "CheckupDetailColCell",
            for: indexPath
        ) as? CheckupDetailColCell else {
            return UICollectionViewCell()
        }
        
        if collectionView == colCheckUpMen {
            cell.configure(with: viewModel.menCheckups[indexPath.row])
        }
        else if collectionView == colCheckUpWomen {
            cell.configure(with: viewModel.womenCheckups[indexPath.row])
        }
        else if collectionView == colXRay {
            cell.configure(with: viewModel.xrayItems[indexPath.row])
        }
        else if collectionView == colReview {
            cell.configure(with: viewModel.reviewItems[indexPath.row])
        }
        else if collectionView == colHolisticWomenCare {
            cell.configure(with: viewModel.holisticWomenCare[indexPath.row])
        }
        
        return cell
    }
}
extension HomeVC: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if collectionView == colCheckupPackage {
            
            let height: CGFloat = 220
           
            let horizontalInsets: CGFloat = 32
           
            let spacing: CGFloat = 16
            let availableWidth = collectionView.frame.width - horizontalInsets - spacing
            let width = availableWidth / 1.5
            
            return CGSize(width: self.colCheckupPackage.frame.size.width, height: height)
        }
       
        if collectionView == colCheckUpBooking ||
           collectionView == colReview {
            
            let height: CGFloat = collectionView == colReview ? 180 : 220
            let width = collectionView.frame.width * 0.75
            return CGSize(width: width, height: height)
        }
        
        return (collectionViewLayout as? UICollectionViewFlowLayout)?.itemSize ?? CGSize(width: 100, height: 100)
    }
    
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        
        if collectionView == colCheckupPackage ||
            collectionView == colReview {
            return 0
        }else if collectionView == colCheckUpBooking {
            return 0
        }
        
        return 10
    }
    
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        insetForSectionAt section: Int) -> UIEdgeInsets {
        
        if collectionView == colCheckupPackage ||
           collectionView == colReview {
            return UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        }
        
        if collectionView == colHolisticWomenCare {
            return UIEdgeInsets(top: 10, left: 16, bottom: 10, right: 16)
        }
        
        return .zero
    }
}


