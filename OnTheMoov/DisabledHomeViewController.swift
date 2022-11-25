//
//  DisabledHomeViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore

class DisabledHomeViewController: UIViewController {

    @IBOutlet var recentRequests: UIView!
    @IBOutlet weak var activeRequestButton: UIButton!
    @IBOutlet weak var recentReqTableView: UITableView!
    
    var request_uid: String? = nil
    
    let firestore = Firestore.firestore()
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let userRef = firestore.collection("disabled").document(uid)
        userRef.getDocument(as: Team.self) { result in
            switch result {
            case .success(let team):
                if team.active_request != nil {
                    self.activeRequestButton.setTitle("View Active Request", for: .normal)
                    self.request_uid = team.active_request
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
    
    @IBAction func requestHelpPressed(_ sender: Any) {
        performSegue(withIdentifier: "CreateRequestSegue", sender: nil)
    }
    
    @IBAction func activeRequestPressed(_ sender: Any) {
        if request_uid == nil {
            let controller = UIAlertController(
                title: "There is no current active request",
                message: "Request help to get On the Moov!",
                preferredStyle: .alert)
            
            controller.addAction(UIAlertAction(title: "OK", style: .default))
            present(controller, animated: true)
        } else {
            let helpReqRef = firestore.collection("requests").document(request_uid!)
            helpReqRef.getDocument(as: HelpRequest.self) { result in
                switch result {
                case .success(let request):
                    if request.status == "Pending" {
                        self.performSegue(withIdentifier: "DetailedRequestSegue", sender: request)
                    } else if request.status == "Accepted" {
                        self.performSegue(withIdentifier: "AcceptedRequestSegue", sender: request)
                    } else {
                        print("Error illegal status of request: \(request.status)")
                    }

                case .failure(let error):
                    print("Error decoding team: \(error)")
                }
            }
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "DetailedRequestSegue" {
            let nextVC = segue.destination as! RequestDisabledViewController
            let request = sender as! HelpRequest
            nextVC.helpRequest = request
        } else if segue.identifier == "AcceptedRequestSegue" {
            let nextVC = segue.destination as! RequestAcceptedDisabledViewController
            let request = sender as! HelpRequest
            nextVC.helpRequest = request
        }
    }
}
