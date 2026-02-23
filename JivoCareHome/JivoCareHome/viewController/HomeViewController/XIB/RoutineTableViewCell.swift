
//
//  RoutineTableViewCell 2.swift
//  JivoCareHome
//
//  Created by iOS Developer on 23/02/26.
//

import UIKit


class RoutineTableViewCell: UITableViewCell {

    @IBOutlet weak var routineCollectionView: UICollectionView!
    
    static let identifier = String(describing: RoutineTableViewCell.self)
    
    private var items: [HomeItem] = []

    override func awakeFromNib() {
        super.awakeFromNib()
        configureCollectionCell()
    }

    private func configureCollectionCell() {
        routineCollectionView.delegate = self
        routineCollectionView.dataSource = self
        
        routineCollectionView.register(
            UINib(nibName: CheckupDetailColCell.identifier, bundle: nil),
            forCellWithReuseIdentifier: CheckupDetailColCell.identifier
        )
    }
    
    func configure(with items: [HomeItem]) {
        self.items = items
        routineCollectionView.reloadData()
    }
}


extension RoutineTableViewCell: UICollectionViewDelegate,
                                 UICollectionViewDataSource,
                                 UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        return items.count
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: CheckupDetailColCell.identifier,
            for: indexPath
        ) as! CheckupDetailColCell
        
        cell.configure(with: items[indexPath.item])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: 100, height: 120)
    }
}
