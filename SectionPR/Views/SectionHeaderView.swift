//
//  SectionHeaderView.swift
//  SectionPR
//
//  Created by 김민준 on 8/19/25.
//

import SwiftUI

struct SectionHeaderView: View {
    var title: String
    @StateObject var viewModel: SectionViewModel
    
    var body: some View {
        HStack {
            Text(title)
                .font(.headline)
                .foregroundColor(.black)
            Spacer()
            Image(systemName: viewModel.isOpen(title: title) ? "chevron.up" : "chevron.down")
        }
        .contentShape(Rectangle())
        .onTapGesture {
            self.viewModel.toggle(title: self.title)
        }
    }
}
