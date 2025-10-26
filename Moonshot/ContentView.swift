//
//  ContentView.swift
//  Moonshot
//
//  Created by Rayyan Dirie on 9/8/25.
//

import SwiftUI

struct MissionGridItem: View {
    let mission: Mission

    var body: some View {
        VStack {
            Image(mission.image)
                .resizable()
                .scaledToFit()
                .frame(width: 110, height: 130)
                .padding()

            VStack {
                Text(mission.displayName)
                    .font(.title)
                    .foregroundStyle(.white)

                if mission.launchDate != nil {
                    Text(mission.formattedLaunchDate)
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.5))
                }
                else {
                    Text("N/A")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.5))
                }
            }
            .padding(.vertical)
            .frame(maxWidth: .infinity)
            .background(.lightBackground)
        }
        .clipShape(.rect(cornerRadius: 10))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(.lightBackground)
        )
    }
}

struct MissionListItem: View {
    let mission: Mission

    var body: some View {
        HStack {
            Image(mission.image)
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)

            VStack(alignment: .leading) {
                Text(mission.displayName)
                    .font(.headline)
                    .foregroundStyle(.white)

                if mission.launchDate != nil {
                    Text(mission.formattedLaunchDate)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.6))
                }
            }
        }
    }
}


struct ContentView: View {
    let astronauts: [String: Astronaut] = Bundle.main.decode("astronauts.json")
    let missions: [Mission] = Bundle.main.decode("missions.json")
    
    @State private var isGridView = true
    
    let columns = [
        GridItem(.adaptive(minimum: 150))
    ]
    
    var body: some View {
        NavigationStack {
            Group {
                if isGridView {
                    ScrollView {
                        LazyVGrid(columns: columns) {
                            ForEach(missions) { mission in
                                NavigationLink {
                                    MissionView(mission: mission, astronauts: astronauts)
                                } label: {
                                    MissionGridItem(mission: mission)
                                }
                            }
                        }
                        .padding([.horizontal, .bottom])
                    }
                } else {
                    List(missions) { mission in
                        NavigationLink {
                            MissionView(mission: mission, astronauts: astronauts)
                        } label: {
                            MissionListItem(mission: mission)
                        }
                        .listRowBackground(Color.darkBackground)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Moonshot")
            .background(.darkBackground)
            .preferredColorScheme(.dark)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        isGridView.toggle()
                    } label: {
                        Image(systemName: isGridView ? "list.bullet" : "square.grid.2x2")
                            .foregroundColor(.white)
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
