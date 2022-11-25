//
//  HelperHomeViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore
import FirebaseFirestoreSwift

class HelperHomeViewController: UIViewController {

    @IBOutlet weak var recentRequests: UITableView!
    @IBOutlet weak var activeRequestButton: UIButton!
    var request_uid: String? = nil
    
    let firestore = Firestore.firestore()
    
    override func viewWillAppear(_ animated: Bool) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let userRef = firestore.collection("helper").document(uid)
        userRef.getDocument(as: HelperStudent.self) { result in
             switch result {
                case .success(let helper):
                 if helper.active_request != nil {
                     self.activeRequestButton.setTitle("View Active Request", for: .normal)
                     self.request_uid = helper.active_request
                 } else {
                     self.activeRequestButton.setTitle("No Current Active Request", for: .normal)
                 }
                case .failure(let error):
                    print("Error decoding team: \(error)")
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

    @IBAction func viewActiveRequest(_ sender: Any) {
        if request_uid == nil {
            let controller = UIAlertController(
                title: "There are no current active requests",
                message: "Wait for your team to request help to get On the Moov!",
                preferredStyle: .alert)
            
            controller.addAction(UIAlertAction(title: "OK", style: .default))
            present(controller, animated: true)
        } else {
            let requestRef = firestore.collection("requests").document(request_uid!)
            requestRef.getDocument(as: HelpRequest.self) { result in
                switch result {
                case .success(let request):
                    print("VIEW ACTIVE REQUEST STATUS:", request.status)
                    if request.status == "Pending" {
                        self.performSegue(withIdentifier: "RequestDetailedSegue", sender: request)
                    } else if request.status == "Accepted" {
                        self.performSegue(withIdentifier: "AcceptedRequestSegue", sender: request)
                    }

                case .failure(let error):
                    print("Error decoding request: \(error)")
                }
            }
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "RequestDetailedSegue" {
            let nextVC = segue.destination as! RecentRequestDetailedViewController
            let request = sender as! HelpRequest
            nextVC.helpRequest = request
        } else if segue.identifier == "AcceptedRequestSegue" {
            let nextVC = segue.destination as! ActiveRequestDetailViewController
            let request = sender as! HelpRequest
            nextVC.helpRequest = request
        }
    }

}
