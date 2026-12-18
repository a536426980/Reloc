import SwiftUI

enum LazyLocationPalette {
    static let blue = Color(red: 22.0 / 255.0, green: 93.0 / 255.0, blue: 1.0)
    static let yellow = Color(red: 1.0, green: 246.0 / 255.0, blue: 201.0 / 255.0)
    static let text = Color(red: 17.0 / 255.0, green: 17.0 / 255.0, blue: 17.0 / 255.0)
    static let secondaryText = Color(red: 136.0 / 255.0, green: 136.0 / 255.0, blue: 136.0 / 255.0)
}

private struct UserNoticeItem: Identifiable {
    let number: String
    let text: String

    var id: String { number }
}

private let userNoticeItems = [
    UserNoticeItem(
        number: "1.",
        text: "本服务由懒羊 二次打包 仅供合法用途，请遵守所在地法律法规。"
    ),
    UserNoticeItem(
        number: "2.",
        text: "请勿利用本服务从事违法、违规或侵犯他人权益的行为。"
    ),
    UserNoticeItem(
        number: "4.",
        text: "因系统更新、第三方平台调整、网络故障等不可抗力导致的服务异常，本平台不承担责任。"
    ),
    UserNoticeItem(
        number: "5.",
        text: "使用者须严格遵守所在地区法律法规及目标服务的使用条款，因滥用本软件产生的一切后果由使用者自行承担。"
    ),
]

private struct UserNoticeContent: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            ForEach(userNoticeItems) { item in
                HStack(alignment: .top, spacing: 7) {
                    Text(item.number)
                        .fontWeight(.semibold)
                    Text(item.text)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .font(.system(size: 16))
                .foregroundStyle(LazyLocationPalette.text)
                .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

struct UserNoticeConsentView: View {
    let onAccept: () -> Void

    @State private var confirmationText = ""
    @FocusState private var isConfirmationFocused: Bool

    private let requiredPhrase = "我已阅读并同意本用户须知"

    private var canConfirm: Bool {
        confirmationText.trimmingCharacters(in: .whitespacesAndNewlines) == requiredPhrase
    }

    var body: some View {
        ZStack {
            LazyLocationPalette.yellow
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: "megaphone.fill")
                            .font(.system(size: 24, weight: .semibold))
                            .foregroundStyle(LazyLocationPalette.blue)
                            .padding(.top, 2)

                        Text("使用本服务即表示您已阅读并同意以下内容：")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundStyle(LazyLocationPalette.text)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    UserNoticeContent()

                    Rectangle()
                        .fill(Color.black.opacity(0.08))
                        .frame(height: 1)

                    Text("继续使用本服务，即视为您已同意本用户须知，请输入：")
                        .font(.system(size: 15))
                        .foregroundStyle(LazyLocationPalette.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)

                    Text(requiredPhrase)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(LazyLocationPalette.text)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 14)
                        .background(LazyLocationPalette.yellow.opacity(0.72))
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

                    TextField("输入上方指定文字", text: $confirmationText)
                        .focused($isConfirmationFocused)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .foregroundStyle(LazyLocationPalette.text)
                        .padding(.horizontal, 14)
                        .frame(height: 48)
                        .background(Color.white)
                        .overlay {
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .strokeBorder(Color.black.opacity(0.16), lineWidth: 1)
                        }
                        .submitLabel(.done)
                        .onSubmit {
                            acceptIfPossible()
                        }

                    Button(action: acceptIfPossible) {
                        Text("确认并进入")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(canConfirm ? Color.white : LazyLocationPalette.secondaryText)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(
                                canConfirm
                                    ? LazyLocationPalette.blue
                                    : Color(red: 0.93, green: 0.93, blue: 0.93)
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)
                    .disabled(!canConfirm)
                }
                .padding(22)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                .padding(.horizontal, 18)
                .padding(.vertical, 24)
            }
            .scrollDismissesKeyboard(.interactively)
        }
    }

    private func acceptIfPossible() {
        guard canConfirm else { return }
        isConfirmationFocused = false
        RelocTheme.hapticSuccess()
        onAccept()
    }
}

struct UserNoticeReadOnlyView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("用户须知")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(LazyLocationPalette.text)

                    UserNoticeContent()

                    Button {
                        RelocTheme.hapticLight()
                        dismiss()
                    } label: {
                        Text("关闭")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(Color.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 50)
                            .background(LazyLocationPalette.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
                .padding(22)
            }
            .background(Color.white)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完成") {
                        dismiss()
                    }
                    .foregroundStyle(LazyLocationPalette.blue)
                }
            }
        }
    }
}
