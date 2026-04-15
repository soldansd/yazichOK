//
//  ProfileView.swift
//  EnglishApp
//
//  Created by Daniil Solovyev on 15/11/2025.
//

import SwiftUI

struct ProfileView: View {
    @StateObject private var authManager = MockAuthManager.shared
    @Environment(ColorPaletteManager.self) private var colorPaletteManager

    var body: some View {
        NavigationStack {
            ZStack {
                Rectangle()
                    .fill(colorPaletteManager.palette.background)
                    .ignoresSafeArea()

                VStack(spacing: 24) {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .foregroundStyle(colorPaletteManager.palette.primary)
                        .padding()

                    if let user = authManager.currentUser {
                        VStack(spacing: 8) {
                            Text(user.fullName)
                                .font(.title2)
                                .bold()

                            Text(user.email)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }

                    Text("Manage your account and settings")
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                        .padding(.bottom, 16)

                    // Settings sections
                    VStack(spacing: 0) {
                        
                        Picker(selection: Binding(
                            get: { colorPaletteManager.currentType },
                            set: { colorPaletteManager.setTypeWithAnimation($0) }
                        )) {
                            ForEach(PaletteType.allCases, id: \.self) { type in
                                Label {
                                    Text(type.rawValue)
                                } icon: {
                                    SegmentedColorCircle(colors: [type.palette.secondary, type.palette.primary])
                                        .frame(width: 18, height: 18)
                                }
                                .tag(type)
                            }
                        } label: {
                            settingRow(icon: "swatchpalette.fill", title: "App color palette", showChevron: false)
                        }
                        .tint(.primary)
                        .pickerStyle(.navigationLink)
                        .padding(.trailing)
                        
                        Divider().padding(.leading, 60)
                        settingRow(icon: "person.fill", title: "Account Settings")
                        Divider().padding(.leading, 60)
                        settingRow(icon: "bell.fill", title: "Notifications")
                        Divider().padding(.leading, 60)
                        settingRow(icon: "lock.fill", title: "Privacy")
                        Divider().padding(.leading, 60)
                        settingRow(icon: "questionmark.circle.fill", title: "Help & Support")
                    }
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal)

                    // Sign Out button
                    Button {
                        authManager.signOut()
                    } label: {
                        Text("Sign Out")
                            .font(.headline)
                            .foregroundStyle(.red)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .padding(.horizontal)

                    Spacer()
                }
                .padding(.top, 32)
            }
        }
    }

    private func settingRow(icon: String, title: String, showChevron: Bool = true) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(colorPaletteManager.palette.primary)
                .frame(width: 24)
                .padding(.leading)

            Text(title)
                .foregroundStyle(.primary)
                .padding(.vertical, 16)

            Spacer()
            
            if showChevron {
                Image(systemName: "chevron.right")
                    .foregroundStyle(.secondary)
                    .font(.caption)
            }
        }
        .padding(.trailing)
    }
}

#Preview {
    ProfileView()
}
