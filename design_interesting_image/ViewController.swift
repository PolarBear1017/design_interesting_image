//
//  ViewController.swift
//  design_interesting_image
//
//  Created by Hui Fan on 2025/8/2.
//

import UIKit


class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        func addStarLable(x: CGFloat, y: CGFloat, rotationAngle: CGFloat) {
            let starLable = UILabel(frame: CGRect(x: x, y: y, width: 30, height: 30))
            starLable.text = "⭐️"
            starLable.font = UIFont.systemFont(ofSize: 25)
            starLable.transform = CGAffineTransform(rotationAngle: (.pi / 180) * rotationAngle)
            dogImageView.addSubview(starLable)
        }
        
        // dog image
        let dogImage = UIImage(named: "dog")
        let dogImageView = UIImageView(image: dogImage)
        dogImageView.frame = CGRect(x: 5, y: 200, width: 393, height: 393)
        dogImageView.contentMode = .scaleAspectFit
        dogImageView.layer.borderWidth = 10
        dogImageView.layer.borderColor = CGColor(red: 1, green: 0, blue: 0, alpha: 0.5)
        dogImageView.layer.cornerRadius = 50
        dogImageView.clipsToBounds = true
        view.addSubview(dogImageView)
        
        // meaage Lable
        let messageLabel = UILabel(frame: CGRect(x: 115, y: 225, width: 140, height: 30))
        messageLabel.text = "Hello, World!"
        messageLabel.textColor = .gray
        messageLabel.font = UIFont.systemFont(ofSize: 25)
        dogImageView.addSubview(messageLabel)
        
        // star emoji
//        let starLable = UILabel(frame: CGRect(x: 40, y: 40, width: 30, height: 30))
//        starLable.text = "⭐️"
//        starLable.font = UIFont.systemFont(ofSize: 25)
//        dogImageView.addSubview(starLable)
        
        addStarLable(x: 50, y: 50, rotationAngle: 45)
        addStarLable(x: 100, y: 20, rotationAngle: 30)
        addStarLable(x: 150, y: 10, rotationAngle: 60)
        addStarLable(x: 200, y: 10, rotationAngle: 30)
        addStarLable(x: 250, y: 20, rotationAngle: 60)
        addStarLable(x: 300, y: 50, rotationAngle: 45)
        
    }
}




#Preview{
    let storyboard = UIStoryboard(name: "Main", bundle: nil)
    return storyboard.instantiateInitialViewController()!
}
