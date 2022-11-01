//
//  RecentRequestDetailedViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit

class RecentRequestDetailedViewController: UIViewController {

    @IBOutlet var toLabel: UIView!
    @IBOutlet weak var fromLabel: UILabel!
    @IBOutlet weak var disabledPronouns: UILabel!
    @IBOutlet weak var requestType: UILabel!
    @IBOutlet weak var disabledName: UILabel!
    @IBOutlet weak var picture: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func noButton(_ sender: Any) {
    }
    
    @IBAction func yesButton(_ sender: Any) {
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
