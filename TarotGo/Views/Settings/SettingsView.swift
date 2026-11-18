//
//  SettingsView.swift
//  TarotGo
//
//  Created by Sebastian Strus on 4/12/26.
//

import SwiftUI
import StoreKit

struct SettingsView: View {
    private let soundService = SoundService.shared
    @StateObject private var subscriptionService = SubscriptionService.shared
    @Environment(LanguageManager.self) private var languageManager
    @AppStorage("isSoundEnabled") private var isSoundEnabled: Bool = true

    @State private var hasAppeared: Bool = false
    @State private var showBirthDateInput: Bool = false
    @State private var userBirthDate: Date? = BirthDateStore.shared.userBirthDate
    @State private var showManageSubscriptions: Bool = false
    @State private var showPaywall: Bool = false
    
    var body: some View {
        @Bindable var languageManager = languageManager

        ZStack {
            Color.clear
                .background(AnimatedBackgroundView().ignoresSafeArea())
            
            List {
                // Premium Section
                Section {
                    if subscriptionService.isPremium {
                        VStack(alignment: .leading, spacing: 14) {
                            HStack(spacing: 12) {
                                ZStack {
                                    Circle()
                                        .fill(AppTheme.gold.opacity(0.15))
                                        .frame(width: 40, height: 40)
                                    Image(systemName: "crown.fill")
                                        .foregroundStyle(AppTheme.goldGradient)
                                        .font(.system(size: 18, weight: .semibold))
                                }

                                VStack(alignment: .leading, spacing: 2) {
                                    Text(L10n.settingsPremiumActive)
                                        .foregroundColor(AppTheme.textPrimary)
                                        .font(.system(size: 16, weight: .semibold))
                                    if let planName = activePlanName {
                                        Text(planName)
                                            .foregroundColor(AppTheme.gold.opacity(0.8))
                                            .font(.system(size: 13))
                                    }
                                }
                                Spacer()
                            }

//                            Button {
//                                soundService.play(.click)
//                                HapticService.shared.impact(.light)
//                                showManageSubscriptions = true
//                            } label: {
//                                HStack {
//                                    Text(L10n.settingsPremiumManage)
//                                        .foregroundColor(AppTheme.textPrimary)
//                                    Spacer()
//                                    Image(systemName: "chevron.right")
//                                        .font(.system(size: 14))
//                                        .foregroundColor(AppTheme.gold.opacity(0.6))
//                                }
//                            }
//                            .buttonStyle(.plain)
                        }
                        .padding(.vertical, 4)
                        .listRowSeparator(.hidden)
                    } else {
                        Button {
                            soundService.play(.click)
                            HapticService.shared.impact(.light)
                            showPaywall = true
                        } label: {
                            HStack(spacing: 12) {
                                ZStack {
                                    Circle()
                                        .fill(AppTheme.gold.opacity(0.15))
                                        .frame(width: 40, height: 40)
                                    Image(systemName: "crown.fill")
                                        .foregroundStyle(AppTheme.goldGradient)
                                        .font(.system(size: 18, weight: .semibold))
                                }

                                VStack(alignment: .leading, spacing: 2) {
                                    Text(L10n.paywallTitle)
                                        .foregroundColor(AppTheme.textPrimary)
                                        .font(.system(size: 16, weight: .semibold))
                                    Text(L10n.paywallSubtitle)
                                        .foregroundColor(AppTheme.textSecondary)
                                        .font(.system(size: 12))
                                        .lineLimit(2)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.system(size: 14))
                                    .foregroundColor(AppTheme.gold.opacity(0.6))
                            }
                            .padding(.vertical, 4)
                        }
                        .buttonStyle(.plain)
                        .listRowSeparator(.hidden)
                    }
                } header: {
                    Text(L10n.settingsPremiumHeader)
                        .foregroundColor(AppTheme.gold)
                }
                .listRowBackground(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(AppTheme.darkNavy.opacity(0.6))
                        .shadow(color: AppTheme.gold.opacity(0.1), radius: 2, x: 0, y: 1)
                )
                .listSectionSeparator(.hidden)
                .padding(.vertical, 4)

                // Birth Date Section (at the top)
                Section {
                    if let birthDate = userBirthDate {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text(L10n.settingsBirthDate)
                                    .foregroundColor(AppTheme.textPrimary)
                                Spacer()
                                Button(L10n.settingsChange) {
                                    showBirthDateInput = true
                                }
                                .foregroundStyle(AppTheme.goldGradient)
                                .font(.system(size: 14))
                            }
                            
                            Text(birthDate.formatted(date: .long, time: .omitted))
                                .foregroundColor(AppTheme.gold.opacity(0.8))
                                .font(.system(size: 15))
                        }
                        .listRowSeparator(.hidden)
                    } else {
                        Button {
                            showBirthDateInput = true
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(L10n.settingsAddBirthDate)
                                        .foregroundColor(AppTheme.textPrimary)
                                    Text(L10n.settingsAddBirthDateDesc)
                                        .font(.system(size: 12))
                                        .foregroundColor(AppTheme.textSecondary)
                                }
                                Spacer()
                                Image(systemName: "plus.circle.fill")
                                    .foregroundStyle(AppTheme.goldGradient)
                                    .font(.system(size: 24))
                            }
                        }
                        .listRowSeparator(.hidden)
                    }
                } header: {
                    Text(L10n.settingsPersonalization)
                        .foregroundColor(AppTheme.gold)
                } footer: {
                    Text(L10n.settingsBirthDateFooter)
                        .foregroundColor(AppTheme.textSecondary)
                }
                .listRowBackground(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(AppTheme.darkNavy.opacity(0.6))
                        .shadow(color: AppTheme.gold.opacity(0.1), radius: 2, x: 0, y: 1)
                )
                .listSectionSeparator(.hidden)
                .padding(.vertical, 4)
                
                // Sound Section
                Section {
                    Toggle(L10n.settingsSoundEnabled, isOn: $isSoundEnabled)
                        .listRowSeparator(.hidden)
                        .onChange(of: isSoundEnabled) { oldValue, newValue in
                            if hasAppeared && oldValue != newValue {
                                soundService.isSoundEnabled = newValue
                                if newValue {
                                    soundService.play(.toggle)
                                }
                            }
                        }
                        .tint(AppTheme.gold)
                } header: {
                    Text(L10n.settingsSound)
                        .foregroundColor(AppTheme.gold)
                } footer: {
                    Text(L10n.settingsSoundEnabledDesc)
                        .foregroundColor(AppTheme.textSecondary)
                }
                .listRowBackground(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(AppTheme.darkNavy.opacity(0.6))
                        .shadow(color: AppTheme.gold.opacity(0.1), radius: 2, x: 0, y: 1)
                )
                .listSectionSeparator(.hidden)
                .padding(.vertical, 4)
                
                // Language Section
                Section {
                    Picker(selection: $languageManager.language) {
                        ForEach(AppLanguage.allCases) { language in
                            Text("\(language.flag)  \(language.displayName)")
                                .tag(language)
                        }
                    } label: {
                        Text(L10n.settingsLanguage)
                            .foregroundColor(AppTheme.textPrimary)
                    }
                    .pickerStyle(.navigationLink)
                    .tint(AppTheme.gold)
                    .listRowSeparator(.hidden)
                } header: {
                    Text(L10n.settingsLanguageSelection)
                        .foregroundColor(AppTheme.gold)
                }
                .listRowBackground(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(AppTheme.darkNavy.opacity(0.6))
                        .shadow(color: AppTheme.gold.opacity(0.1), radius: 2, x: 0, y: 1)
                )
                .listSectionSeparator(.hidden)
                .padding(.vertical, 4)
                
                // Legal Section - Privacy Policy
                Section {
                    Button {
                        openURL("https://tarot-go.com/privacy.html")
                    } label: {
                        HStack {
                            Text(L10n.settingsPrivacyPolicy)
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.system(size: 12))
                                .foregroundColor(AppTheme.gold.opacity(0.6))
                        }
                        .foregroundColor(AppTheme.textPrimary)
                    }
                    .listRowSeparator(.hidden)
                } header: {
                    Text(L10n.settingsLegal)
                        .foregroundColor(AppTheme.gold)
                }
                .buttonStyle(.plain)
                .listRowBackground(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(AppTheme.darkNavy.opacity(0.6))
                        .shadow(color: AppTheme.gold.opacity(0.1), radius: 2, x: 0, y: 1)
                )
                .listSectionSeparator(.hidden)
                .listSectionSpacing(8)
                .padding(.top, 4)

                // Legal Section - Terms of Service
                Section {
                    Button {
                        openURL("https://www.apple.com/legal/internet-services/itunes/dev/stdeula")
                    } label: {
                        HStack {
                            Text(L10n.settingsTermsOfService)
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.system(size: 12))
                                .foregroundColor(AppTheme.gold.opacity(0.6))
                        }
                        .foregroundColor(AppTheme.textPrimary)
                    }
                    .listRowSeparator(.hidden)
                }
                .buttonStyle(.plain)
                .listRowBackground(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(AppTheme.darkNavy.opacity(0.6))
                        .shadow(color: AppTheme.gold.opacity(0.1), radius: 2, x: 0, y: 1)
                )
                .listSectionSeparator(.hidden)
                .padding(.bottom, 4)
                
                // Rate App Section
                Section {
                    Button {
                        soundService.play(.click)
                        HapticService.shared.impact(.light)
                        ReviewService.shared.openWriteReviewPage()
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: "star.fill")
                                .foregroundStyle(AppTheme.goldGradient)
                                .font(.system(size: 16))
                            Text(L10n.settingsRateApp)
                                .foregroundColor(AppTheme.textPrimary)
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.system(size: 12))
                                .foregroundColor(AppTheme.gold.opacity(0.6))
                        }
                    }
                    .listRowSeparator(.hidden)
                } header: {
                    Text(L10n.settingsRateAppHeader)
                        .foregroundColor(AppTheme.gold)
                } footer: {
                    Text(L10n.settingsRateAppDesc)
                        .foregroundColor(AppTheme.textSecondary)
                }
                .buttonStyle(.plain)
                .listRowBackground(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(AppTheme.darkNavy.opacity(0.6))
                        .shadow(color: AppTheme.gold.opacity(0.1), radius: 2, x: 0, y: 1)
                )
                .listSectionSeparator(.hidden)
                .padding(.vertical, 4)

                // About Section
                Section {
                    HStack {
                        Text(L10n.settingsVersion)
                        Spacer()
                        Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "?")
                            .foregroundColor(AppTheme.gold.opacity(0.8))
                    }
                    .listRowSeparator(.hidden)
                } header: {
                    Text(L10n.settingsAbout)
                        .foregroundColor(AppTheme.gold)
                }
                .listRowBackground(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(AppTheme.darkNavy.opacity(0.6))
                        .shadow(color: AppTheme.gold.opacity(0.1), radius: 2, x: 0, y: 1)
                )
                .listSectionSeparator(.hidden)
                .padding(.vertical, 4)
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .foregroundColor(AppTheme.textPrimary)
            .environment(\.defaultMinListRowHeight, 50)
        }
        .navigationTitle(L10n.settingsTitle)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .onAppear {
            soundService.isSoundEnabled = isSoundEnabled
            userBirthDate = BirthDateStore.shared.userBirthDate

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                hasAppeared = true
            }
        }
        .fullScreenCover(isPresented: $showBirthDateInput) {
            BirthDateInputView(isPresented: $showBirthDateInput) { date in
                userBirthDate = date
            }
        }
        .manageSubscriptionsSheet(isPresented: $showManageSubscriptions)
        .fullScreenCover(isPresented: $showPaywall) {
            PaywallView()
        }
    }
    
    private var activePlanName: String? {
        let purchased = subscriptionService.purchasedProductIDs
        if purchased.contains(SubscriptionProduct.yearly.rawValue) {
            return L10n.settingsPremiumPlanYearly
        }
        if purchased.contains(SubscriptionProduct.monthly.rawValue) {
            return L10n.settingsPremiumPlanMonthly
        }
        return nil
    }

    private func openURL(_ urlString: String) {
        if let url = URL(string: urlString) {
            UIApplication.shared.open(url)
        }
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
    .environment(LanguageManager.shared)
}
