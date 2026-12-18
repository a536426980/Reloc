import SwiftUI
import UIKit

struct UsageTutorialView: View {
    @Environment(\.dismiss) private var dismiss

    private var tutorialImage: UIImage? {
        if let url = Bundle.main.url(forResource: "UsageTutorial", withExtension: "png"),
           let image = UIImage(contentsOfFile: url.path) {
            return image
        }
        return UIImage(named: "UsageTutorial")
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    if let tutorialImage {
                        Image(uiImage: tutorialImage)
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
                    } else {
                        VStack(spacing: 12) {
                            Image(systemName: "qrcode")
                                .font(.system(size: 54, weight: .semibold))
                                .foregroundStyle(LazyLocationPalette.blue)

                            Text("教程图片未加载，请重新安装后重试")
                                .font(.system(size: 15))
                                .foregroundStyle(LazyLocationPalette.secondaryText)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.vertical, 48)
                    }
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
