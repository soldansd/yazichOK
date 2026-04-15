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

                VStack(spacing: ProfileUI.Spacing.large) {
                    Image(systemName: ProfileUI.Symbol.avatar)
                        .resizable()
                        .scaledToFit()
                        .frame(width: ProfileUI.Size.avatar, height: ProfileUI.Size.avatar)
                        .foregroundStyle(colorPaletteManager.palette.primary)
                        .padding()

                    if let user = authManager.currentUser {
                        VStack(spacing: ProfileUI.Spacing.xSmall) {
                            Text(user.fullName)
                                .font(.title2)
                                .bold()

                            Text(user.email)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }

                    Text(ProfileUI.Text.manageAccount)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                        .padding(.bottom, ProfileUI.Spacing.medium)

                    VStack(spacing: 0) {
                        ProfileThemePickerRow()
                        Divider().padding(.leading, ProfileUI.Layout.dividerLeadingInset)
                        ProfileSettingRow(icon: ProfileUI.Symbol.account, title: ProfileUI.Text.accountSettings)
                        Divider().padding(.leading, ProfileUI.Layout.dividerLeadingInset)
                        ProfileSettingRow(icon: ProfileUI.Symbol.notifications, title: ProfileUI.Text.notifications)
                        Divider().padding(.leading, ProfileUI.Layout.dividerLeadingInset)
                        ProfileSettingRow(icon: ProfileUI.Symbol.privacy, title: ProfileUI.Text.privacy)
                        Divider().padding(.leading, ProfileUI.Layout.dividerLeadingInset)
                        ProfileSettingRow(icon: ProfileUI.Symbol.help, title: ProfileUI.Text.helpSupport)
                    }
                    .background(colorPaletteManager.palette.foreground)
                    .clipShape(RoundedRectangle(cornerRadius: ProfileUI.Radius.card))
                    .padding(.horizontal)

                    Button {
                        authManager.signOut()
                    } label: {
                        Text(ProfileUI.Text.signOut)
                            .font(.headline)
                            .foregroundStyle(.red)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(colorPaletteManager.palette.foreground)
                            .clipShape(RoundedRectangle(cornerRadius: ProfileUI.Radius.card))
                    }
                    .padding(.horizontal)

                    Spacer()
                }
                .padding(.top, ProfileUI.Spacing.topInset)
            }
        }
    }
}

#Preview {
    ProfileView()
}
