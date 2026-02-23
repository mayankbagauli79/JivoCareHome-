//
//  PackageNDetailTblCell.swift
//  JivoCareHome
//
//  Created by Mayank on 23/02/26.
//

import UIKit

class PackageNDetailTblCell: UITableViewCell {
    
    
    @IBOutlet weak var imgPackageNDetaills: UIImageView!
    
    
    static let identifier = String(describing: PackageNDetailColCell.self)
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
       
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

       
    }
    
    func configure(with item: HomeItem) {
           imgPackageNDetaills.image = UIImage(named: item.imageName)
       }
    
}
