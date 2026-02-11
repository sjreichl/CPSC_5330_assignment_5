//
//  MazeState.swift
//  assignment_5
//
//  Created by Troy David on 2/10/26.
//

// ^ just noticed the name in the header
// I've been borrowing a computer. That's not my name

import Foundation

func flip_dir(_ dir : Int) -> Int {
    return (dir + 1) % 2
}

class MazeState {
    // tried working with enums, but this was easier
    let OUTWARD = 0
    let INWARD = 1
    let LEFT = 0
    let RIGHT = 1
    
    var correct_path : [Int]
    var current_path : [Int]
    var facing : Int
    var steps_taken : Int
    
    init(_ path: [Int]) {
        correct_path = path
        current_path = []
        facing = OUTWARD
        steps_taken = 0
    }
    
    
    func step(_ dir : Int) -> Bool {
        if (is_facing_edge()) {
            return false
        }
        if (facing == OUTWARD) {
            current_path.append(dir)
        } else {
            if (dir != current_path.last) {
                current_path.removeLast()
            } else {
                current_path.removeLast()
                current_path.append(flip_dir(dir))
                turn_around()
            }
        }
        steps_taken += 1
        return true
    }
    
    func turn_around () {
        facing = flip_dir(facing)
    }
    
    func is_facing_edge() -> Bool {
        return current_path.count >= correct_path.count && facing == OUTWARD ||
               facing == INWARD && current_path.count == 0
    }
    
    func is_solved() -> Bool {
        return current_path == correct_path && facing == OUTWARD
    }
}
