//
//  ViewController.swift
//  Click the Button
//
//  Created by Thiago Monteiro on 10/20/22.
//

import UIKit
import GoogleMobileAds
import FirebaseDatabase

class ViewController: UIViewController {
    @IBOutlet weak var bannerView: GADBannerView!
    @IBOutlet weak var textView: UILabel!
    var timeLeft = 20
    var count = 0
    @IBOutlet weak var countText: UILabel!
    var timer_complete = false
    var ref: DatabaseReference!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        bannerView.adUnitID = "ca-app-pub-3940256099942544/2934735716"
        bannerView.rootViewController = self

        
        startTimer()
    }
    
    func startTimer(){
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            
            self.timeLeft -= 1
            
            self.textView.text = "\(self.timeLeft)"
            
            if(self.timeLeft == 0){
                timer.invalidate()
                self.timer_complete = true;
                
                self.ref = Database.database().reference()
                
                self.ref.child("top10").setValue(self.count)
            }
        }

    }
    
    @IBAction func counterButtonClicked(_ sender: Any) {
        if !timer_complete{
            count += 1
            countText.text = "\(count)"
        }
    }
}


