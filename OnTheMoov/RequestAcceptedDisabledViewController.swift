//
//  RequestAcceptedDisabledViewController.swift
//  OnTheMoov
//
//  Created by David Tang on 11/24/22.
//

import UIKit
import FirebaseFirestore

class RequestAcceptedDisabledViewController: UIViewController {

    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var helperNameLabel: UILabel!
    @IBOutlet weak var helperPronounsLabel: UILabel!
    @IBOutlet weak var teamNameLabel: UILabel!
    @IBOutlet weak var requestTypeLabel: UILabel!
    @IBOutlet weak var meetupLocLabel: UILabel!
    @IBOutlet weak var destLocLabel: UILabel!
    
    var helpRequest:HelpRequest? = nil
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        guard let helpReq = helpRequest else {
            return
        }
        
        helperNameLabel.text = helpReq.acceptedBy
        helperPronounsLabel.text = helpReq.accPronouns
        teamNameLabel.text = helpReq.teamName
        requestTypeLabel.text = helpReq.requestType
        meetupLocLabel.text = helpReq.meetupLoc
        destLocLabel.text = helpReq.dropoffLoc
        statusLabel.text = "Status: " + helpReq.status
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        guard let helpReq = helpRequest else {
            return
        }
        if helpReq.status == "Completed" {
            self.performSegue(withIdentifier: "CompletedRequestSegue", sender: helpReq)
        } else {
            let firestore = Firestore.firestore()
            firestore.collection("requests").document(helpReq.uid!).addSnapshotListener {
                documentSnapshot, error in
                guard let document = documentSnapshot else {
                    print("Error fetching document: \(error!)")
                    return
                }
                if document.exists {
                    let helpRequestDoc = HelpRequest(snapshot: document)
                    if helpRequestDoc.status == "Completed" {
                        self.performSegue(withIdentifier: "CompletedRequestSegue", sender: helpRequestDoc)
                    }
                }
            }
        }
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "CompletedRequestSegue" {
            let nextVC = segue.destination as! RequestCompleteDisabledViewController
            let request = sender as! HelpRequest
            nextVC.helpRequest = request
        }
    }
    
}
