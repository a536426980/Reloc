import SwiftUI

private struct UsageTutorialStep: Identifiable {
    let id: Int
    let title: String
    let detail: String
}

private let usageTutorialSteps = [
    UsageTutorialStep(
        id: 1,
        title: "选择位置",
        detail: "打开“定位”页，在地图中选点、搜索地址或输入坐标，然后点击“开始定位”。"
    ),
    UsageTutorialStep(
        id: 2,
        title: "刷新定位",
        detail: "如果位置没有立即切换，点击“一键刷新定位服务”，按提示关闭定位服务，等待 7 秒后重新开启。"
    ),
    UsageTutorialStep(
        id: 3,
        title: "开始使用",
        detail: "首页显示“外设定位已生效”后，即可切换到其他 App 使用。"
    ),
    UsageTutorialStep(
        id: 4,
        title: "停止并恢复",
        detail: "使用结束后点击“停止并恢复”。如果仍显示旧位置，请按页面提示刷新并恢复真实定位。"
    ),
]

struct UsageTutorialView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    VStack(spacing: 16) {
                        ForEach(usageTutorialSteps) { step in
                            HStack(alignment: .top, spacing: 14) {
                                Text("\(step.id)")
                                    .font(.system(size: 15, weight: .bold))
                                    .foregroundStyle(Color.white)
                                    .frame(width: 30, height: 30)
                                    .background(LazyLocationPalette.blue)
                                    .clipShape(Circle())

                                VStack(alignment: .leading, spacing: 5) {
                                    Text(step.title)
                                        .font(.system(size: 17, weight: .semibold))
                                        .foregroundStyle(LazyLocationPalette.text)

                                    Text(step.detail)
                                        .font(.system(size: 15))
                                        .foregroundStyle(LazyLocationPalette.secondaryText)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }
                    .padding(18)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .strokeBorder(Color.black.opacity(0.08), lineWidth: 1)
                    }

                    VStack(alignment: .leading, spacing: 10) {
                        Text("温馨提示")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(LazyLocationPalette.text)

                        Text("定位是否生效，请以首页状态或“实测与日志”中的实测结果为准。")
                        Text("模拟位置与真实位置相距超过 15 km 时，建议在“设置”中开启“防回弹代理规则”，或开启飞行模式并在系统设置中彻底关闭 Wi-Fi。")
                    }
                    .font(.system(size: 15))
                    .foregroundStyle(LazyLocationPalette.text)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(18)
                    .background(LazyLocationPalette.yellow)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
                .padding(.horizontal, 18)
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
