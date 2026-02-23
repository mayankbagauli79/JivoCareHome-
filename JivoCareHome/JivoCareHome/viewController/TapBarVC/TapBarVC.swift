//
//  TapBarVC.swift
//  JivoCareHome
//
//  Created by Mayank on 23/02/26.
//

import UIKit

class TapBarVC: UIViewController {
    
    @IBOutlet weak var containerView: UIView!

    override func viewDidLoad() {
        super.viewDidLoad()

        loadHomeVC()
        }
        
        private func loadHomeVC() {
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let homeVC = storyboard.instantiateViewController(
                withIdentifier: "HomeVC"
            ) as! HomeVC
            
            addChild(homeVC)
            
            homeVC.view.frame = containerView.bounds
            containerView.addSubview(homeVC.view)
            
            homeVC.didMove(toParent: self)
        }
    }
