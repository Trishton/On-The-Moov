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
    

    var tName:String = ""
    var reqTime:String = ""
    var time:String = ""
    var dest:String = ""
    var meetup:String = ""
    var status:String = ""
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        teamName.text = tName
        timeLabel.text = time
        submitTimeLabel.text = reqTime
        destLoc.text = dest
        meetupLoc.text = meetup
        statusLabel.text = status
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
