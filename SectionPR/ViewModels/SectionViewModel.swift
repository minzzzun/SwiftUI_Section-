//
//  SectionViewModel.swift
//  SectionPR
//
//  Created by 김민준 on 8/19/25.
//

import Foundation
import SwiftUI
import Combine


class SectionViewModel: ObservableObject {
    @Published var sections: [String: Bool]
    
    let const = Constants()
    
    init(){
        self.sections = [
            const.outfield: true,
            const.staff: true,
            const.infield: true,
            const.peacher: true
        ]
    }
    
    func isOpen(title: String) -> Bool {
        return sections[title] ?? false
    }
    
    func toggle(title: String){
        let current = sections[title] ?? false
        sections[title] = !current
    }
    
}



