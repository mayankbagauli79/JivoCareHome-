//
//  CheckupDetailColCell.swift
//  JivoCareHome
//
//  Created by iOS Developer on 23/02/26.
//

import UIKit

class CheckupDetailColCell: UICollectionViewCell {

    @IBOutlet weak var mainImage: UIImageView!
    
    @IBOutlet weak var mainLbl: UILabel!
    
    static let identifier = String(String(describing: CheckupDetailColCell.self))
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    
    func configure(with item: HomeItem) {
           mainLbl.text = item.title
           mainImage.image = UIImage(named: item.imageName)
       }

}
