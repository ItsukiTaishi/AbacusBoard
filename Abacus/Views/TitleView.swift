//
//StartView.swift
//  abacus
//
//  Created by student on 2025/12/11.
//

import SwiftUI

struct TitleView: View {
    var body: some View {
        NavigationStack{
            
            ZStack {
                Image("taitoruhaikei")
                    .resizable()
                    .scaledToFill()
                
                Image("yannki-")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 800, height: 400)
            
                VStack(spacing: 350) {
                    Text("ヤンキーそろばん")
                        .font(.system(size:100, weight: .black, design: .default))
                        .foregroundColor(Color.white)
                        
                    NavigationLink{
                        StageSelectView()
                    }label: {
                        ZStack{
                            Image("suta-tobotann")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 400, height: 100)
                            Text("START")
                                .font(.system(size:100, design: .default))
                                .foregroundColor(Color.white)
                        }
                        
                    }
                    
                }
            }
        }
    }
}
    
    #Preview {
        TitleView()
    }
    


