//
//  SelectedTeamDetailViewController.swift
//  OnTheMoov
//
//  Created by alisha rawal on 10/31/22.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore
import FirebaseFirestoreSwift

class TeamsDisabledViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    @IBOutlet weak var teamLabel: UILabel!
    @IBOutlet weak var teamMembers: UITableView!
    @IBOutlet weak var profilePic: UIImageView!
    
    let textCellIdentifier = "TextCell"
    
    var memberList: [HelperStudent] = []
    
    override func viewWillAppear(_ animated: Bool) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let firestore = Firestore.firestore()
        let userRef = firestore.collection("disabled").document(uid)
        userRef.getDocument(as: Team.self) { result in
         switch result {
            case .success(let team):
             self.teamLabel.text = team.team_name
//             teamImage.setImage(team.)
             
            case .failure(let error):
                print("Error decoding team: \(error)")
            }
        }
        if memberList.isEmpty{
            getMembers()
            print(memberList)
        }
        teamMembers.reloadData()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        teamMembers.delegate = self
        teamMembers.dataSource = self
        // Do any additional setup after loading the view.
    }
    
    func getMembers(){
        let firestore = Firestore.firestore()
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let teamRef = firestore.collection("disabled").document(uid)

        teamRef.getDocument(as: Team.self) { result in
         switch result {
            case .success(let team):
             print("Team: \(team)")
             
             for member in team.team {
                 print(member)
                 self.memberList.append(member)
                 self.teamMembers.reloadData()
             }

             
            case .failure(let error):
                print("Error decoding team: \(error)")
            }
        }
    }
    
    
    // Count
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return memberList.count
    }
    
    // Cell selection
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = teamMembers.dequeueReusableCell(withIdentifier: textCellIdentifier, for: indexPath as IndexPath)
        let row = indexPath.row
        let name = memberList[row].name
        cell.textLabel?.text = name
        return cell
    }
    
    // Post selection animation
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        teamMembers.deselectRow(at: indexPath, animated: true)
    }
    
}
