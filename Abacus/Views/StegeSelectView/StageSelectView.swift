//
//  StageSelectView.swift
//  Abacus
//
//  Created by hasegawa on 2025/12/10.
//

import SwiftUI

struct StageSelectView: View {
    var body: some View {
        NavigationStack {
            ZStack{
                Image("StageSelectMap1")
                    .resizable()
                    .scaledToFill()
                
                VStack{
                    ForEach(0..<4){_ in
                        NavigationLink {
                            AbacusBoardView()
                        } label: {
                            Text("ステージ1")
                                .font(Font.largeTitle)
                                .foregroundStyle(Color(.systemBlue))
                        }
                    }
                    
                    StageCircleView(CircleActive: true)
                    StageCircleView(CircleActive: false)
                    
                }
            }
        }
    }
}

#Preview {
    StageSelectView()
}
