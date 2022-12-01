//
//  RequestSummaryViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit

class RequestSummaryViewController: UIViewController {

    @IBOutlet weak var timeReqLabel: UILabel!
    @IBOutlet weak var timeCompletedLabel: UILabel!
    @IBOutlet weak var helpedLabel: UILabel!
    @IBOutlet weak var teamLabel: UILabel!
    @IBOutlet weak var typeLabel: UILabel!
    @IBOutlet weak var fromLabel: UILabel!
    @IBOutlet weak var toLabel: UILabel!
    @IBOutlet weak var photo: UIImageView!
    
    var helpRequest: HelpRequest? = nil
    
    override func viewWillAppear(_ animated: Bool) {
        guard let helpReq = helpRequest else {
            return
        }
        let userDefaults = UserDefaults.standard
                if userDefaults.string(forKey: COLOR_BLIND) == ON {
                    overrideUserInterfaceStyle = .dark
                    self.view.backgroundColor = .darkGray
                } else {
                    overrideUserInterfaceStyle = .light
                    self.view.backgroundColor = UIColor(red: CGFloat(255.0/255.0), green: CGFloat(243.0/255.0), blue: CGFloat(226.0/255.0), alpha: 1)
                }

        
        timeReqLabel.text = helpReq.requestedTime
        timeCompletedLabel.text = helpReq.completionTime
        helpedLabel.text = helpReq.requestedBy
        teamLabel.text = helpReq.teamName
        typeLabel.text = helpReq.requestType
        fromLabel.text = helpReq.meetupLoc
        toLabel.text = helpReq.dropoffLoc
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
}
