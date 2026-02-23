//
//  PackageNDetailColCell.swift
//  JivoCareHome
//
//  Created by Mayank on 23/02/26.
//

import UIKit

class PackageNDetailColCell: UICollectionViewCell {
    @IBOutlet weak var imgPackageNDetaills: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
       
    }
    func configure(with item: HomeItem) {
        imgPackageNDetaills.image = UIImage(named: item.imageName)
       }
}
