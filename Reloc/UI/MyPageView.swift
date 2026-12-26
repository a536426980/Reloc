import SwiftUI

struct MyPageView: View {
    private enum ActiveSheet: String, Identifiable {
        case userNotice
        case usageTutorial

        var id: String { rawValue }
    }

    @State private var activeSheet: ActiveSheet?

    private let versionText = "1.0.1"

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    VStack(spacing: 12) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 22, style: .continuous)
                                .fill(LazyLocationPalette.blue)
                                .frame(width: 76, height: 76)

                            Image(systemName: "location.fill")
                                .font(.system(size: 34, weight: .semibold))
                                .foregroundStyle(Color.white)
                        }

                        Text("懒懒定位")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundStyle(LazyLocationPalette.text)

                        Text("懒羊部落")
                            .font(.system(size: 14))
                            .foregroundStyle(LazyLocationPalette.secondaryText)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 28)
                    .background(LazyLocationPalette.yellow)
                    .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))

                    VStack(spacing: 0) {
                        Button {
                            RelocTheme.hapticLight()
                            activeSheet = .usageTutorial
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: "book.fill")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundStyle(LazyLocationPalette.blue)
                                    .frame(width: 28)

                                Text("使用教程")
                                    .font(.system(size: 17))
                                    .foregroundStyle(LazyLocationPalette.text)

                                Spacer()

                                Image(systemName: "chevron.forward")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundStyle(LazyLocationPalette.secondaryText)
                            }
                            .padding(.horizontal, 18)
                            .frame(height: 58)
                        }
                        .buttonStyle(.plain)

                        Rectangle()
                            .fill(Color.black.opacity(0.07))
                            .frame(height: 1)
                            .padding(.leading, 58)

                        Button {
                            RelocTheme.hapticLight()
                            activeSheet = .userNotice
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: "doc.text.fill")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundStyle(LazyLocationPalette.blue)
                                    .frame(width: 28)

                                Text("用户须知")
                                    .font(.system(size: 17))
                                    .foregroundStyle(LazyLocationPalette.text)

                                Spacer()

                                Image(systemName: "chevron.forward")
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundStyle(LazyLocationPalette.secondaryText)
                            }
                            .padding(.horizontal, 18)
                            .frame(height: 58)
                        }
                        .buttonStyle(.plain)

                        Rectangle()
                            .fill(Color.black.opacity(0.07))
                            .frame(height: 1)
                            .padding(.leading, 58)

                        HStack(spacing: 12) {
                            Image(systemName: "info.circle.fill")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(LazyLocationPalette.blue)
                                .frame(width: 28)

                            Text("版本信息")
                                .font(.system(size: 17))
                                .foregroundStyle(LazyLocationPalette.text)

                            Spacer()

                            Text(versionText)
                                .font(.system(size: 15))
                                .foregroundStyle(LazyLocationPalette.secondaryText)
                        }
                        .padding(.horizontal, 18)
                        .frame(height: 58)
                    }
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(Color.black.opacity(0.08), lineWidth: 1)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .padding(.bottom, 28)
            }
            .background(Color.white.ignoresSafeArea())
            .navigationTitle("我的")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $activeSheet) { sheet in
                switch sheet {
                case .userNotice:
                    UserNoticeReadOnlyView()
                case .usageTutorial:
                    UsageTutorialView()
                }
            }
        }
    }
}
