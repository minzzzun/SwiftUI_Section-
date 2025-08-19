//
//  MenuListView.swift
//  SectionPR
//
//  Created by 김민준 on 8/19/25.
//

import SwiftUI

struct MenuListView: View {
    let const = Constants()
    
    @StateObject var viewModel = SectionViewModel()
    
    let gridItems = [
        GridItem(.flexible(), alignment: .leading),
        GridItem(.flexible(), alignment: .leading)
    ]
    
    var body: some View {
        ScrollView {
            VStack {
                Group {
                    VStack {
                        SectionHeaderView(title: const.staff, viewModel: viewModel)
                        if viewModel.isOpen(title: const.staff){
                            LazyVGrid(columns: gridItems, spacing: 16) {
                                Button(action: {
                                    print("동작")
                                }){
                                    Text(const.dummy6)
                                        .font(.body)
                                        .foregroundColor(Color.gray)
                                }
                            }
                        }
                    }
                    .padding(.vertical, 24)
                    
                    Divider()
                    
                    
                    
                }
                .padding(.horizontal, 20)
            }
            .background(Color.white)
            .cornerRadius(16)
            .animation(.linear(duration: 0.1), value: self.viewModel.sections)

        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}


