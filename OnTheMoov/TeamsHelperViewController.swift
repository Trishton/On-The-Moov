//
//  TeamsHelperViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore
import FirebaseFirestoreSwift

var teamList: [Team] = []
class TeamsHelperViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var availableTeams: UITableView!
    @IBOutlet weak var myTeam: UIButton!
    
    let textCellIdentifier2 = "TextCell2"
    var myTeamId = ""
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        getMyTeam()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        availableTeams.delegate = self
        availableTeams.dataSource = self
        self.myTeam.setTitle("No team yet, join a team below", for: .normal)
        if teamList.isEmpty{
            getAllTeams()
        }
        // Do any additional setup after loading the view.
    }
    
    @IBAction func teamButton(_ sender: Any) {
        if myTeam.titleLabel?.text == "No team yet, join a team below" {
            let controller = UIAlertController(
                title: "You are not in a team",
                message: "Browse the teams below to join one",
                preferredStyle: .alert)
            
            controller.addAction(UIAlertAction(title: "OK", style: .default))
            present(controller, animated: true)
        } else {
            performSegue(withIdentifier: "MyTeamSegue", sender: nil)
        }
    }
    
    func getMyTeam(){
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let firestore = Firestore.firestore()
        let userRef = firestore.collection("helper").document(uid)
        // Get my team
        userRef.getDocument(as: HelperStudent.self) { result in
             switch result {
                case .success(let helper):
                 if let teamUID = helper.myTeam, teamUID != "" {
                     self.myTeam.setTitle("View My Team", for: .normal)
                     self.myTeamId = helper.myTeam!
                 } else {
                     self.myTeam.setTitle("No team yet, join a team below", for: .normal)
                 }
                case .failure(let error):
                    print("Error decoding team: \(error)")
            }
        }
    }
    
    func getAllTeams(){
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let firestore = Firestore.firestore()
        let userRef = firestore.collection("disabled").document(uid)
        // Get all available teams
        firestore.collection("disabled").getDocuments() { (querySnapshot, err) in
            if let err = err {
                print("Error getting documents: \(err)")
            } else {
                for document in querySnapshot!.documents {
                    let data = document.data()
                    let uid = data["uid"] as? String ?? ""
                    let teamRef = firestore.collection("disabled").document(uid)
                    teamRef.getDocument(as: Team.self) { result in
                         switch result {
                            case .success(let team):
                                teamList.append(team)
                                self.availableTeams.reloadData()
                            case .failure(let error):
                                print("Error decoding team: \(error)")
                        }
                    }
                 }
            }
        }
    }
    
    // Count
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return teamList.count
    }
    
    // Cell selection
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = availableTeams.dequeueReusableCell(withIdentifier: textCellIdentifier2, for: indexPath as IndexPath)
        let row = indexPath.row
        let teamName = teamList[row].team_name
        cell.textLabel?.text = teamName
        return cell
    }
    
    // Post selection animation
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        availableTeams.deselectRow(at: indexPath, animated: true)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "TeamDetailedSegue",
            let nextVC = segue.destination as? SelectedTeamDetailViewController,
           let idx = availableTeams.indexPathForSelectedRow?.row {
            nextVC.teamUID = teamList[idx].uid
        } else if segue.identifier == "MyTeamSegue",
                  let nextVC = segue.destination as? SelectedTeamDetailViewController{
            nextVC.teamUID = myTeamId
        }
    }
}
