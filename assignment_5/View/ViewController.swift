//
//  ViewController.swift
//  assignment_5
//
//  Created by Troy David on 2/9/26.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var title_label: UILabel!
    @IBOutlet weak var facing_label: UILabel!
    @IBOutlet weak var steps_label: UILabel!
    
    //  The solution, from start, is right, left, left, left, right, right, right, left
    var MyMaze : MazeState = MazeState([1,0,0,0,1,1,1,0])

    override func viewDidLoad() {
        super.viewDidLoad()
        update_UI()
    }

    func update_UI() {
        if (MyMaze.is_solved()) {
            title_label.text = "The maze has been solved!"
        }else if (MyMaze.is_facing_edge()) {
            title_label.text = "This is a dead end"
        } else {
            title_label.text = "Find the way out of a maze.\nWhich way do you go next?"
        }
        if(MyMaze.facing == MyMaze.OUTWARD){
            facing_label.text = "Facing: outward"
        } else {
            facing_label.text = "Facing: inward"
        }
        steps_label.text = "Steps Taken: " + String(MyMaze.steps_taken)
    }

    @IBAction func go_left(_ sender: Any) {
        MyMaze.step(MyMaze.LEFT)
        update_UI()
    }
    
    @IBAction func go_right(_ sender: Any) {
        MyMaze.step(MyMaze.RIGHT)
        update_UI()
    }
    
    @IBAction func turn_around(_ sender: Any) {
        MyMaze.turn_around()
        update_UI()
    }
    
}

