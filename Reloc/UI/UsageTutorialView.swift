import SwiftUI

struct UsageTutorialView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    Image("UsageTutorial")
                        .resizable()
                        .interpolation(.none)
                        .scaledToFit()
                        .padding(14)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                        .overlay {
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .strokeBorder(Color.black.opacity(0.08), lineWidth: 1)
                        }
                        .accessibilityLabel("使用教程二维码，微信长按识别二维码获取文件")
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 28)
            }
            .background(Color.white.ignoresSafeArea())
            .navigationTitle("使用教程")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完成") {
                        RelocTheme.hapticLight()
                        dismiss()
                    }
                    .foregroundStyle(LazyLocationPalette.blue)
                }
            }
        }
    }
}
