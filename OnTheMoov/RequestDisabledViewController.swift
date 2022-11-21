//
//  RequestDisabledViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit

class RequestDisabledViewController: UIViewController {

    @IBOutlet weak var teamName: UILabel!
    @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var submitTimeLabel: UILabel!
    @IBOutlet weak var destLoc: UILabel!
    @IBOutlet weak var meetupLoc: UILabel!
    @IBOutlet weak var pictureLoad: UIActivityIndicatorView!
    @IBOutlet weak var statusLabel: UILabel!
    

    var helpRequest: HelpRequest? = nil
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        guard let helpReq = helpRequest else {
            return
        }
        teamName.text = helpReq.teamName
        timeLabel.text = helpReq.dropoffTime
        submitTimeLabel.text = helpReq.requestedTime
        destLoc.text = helpReq.dropoffLoc
        meetupLoc.text = helpReq.meetupLoc
        statusLabel.text = helpReq.status
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }

}
