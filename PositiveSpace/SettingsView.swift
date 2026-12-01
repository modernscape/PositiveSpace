import SwiftUI

struct SettingsView: View {
    let onRequestReset: () -> Void
    @Environment(\.dismiss) private var dismiss
    
    private let appStoreReviewURL = URL(string: "https://apps.apple.com/jp/app/positive-space/id6830131576?action=write-review")!
    
    var body: some View {
        NavigationStack {
            List {
                Section("サポート・評価") {
                    Link(destination: appStoreReviewURL) {
                        Label("AppStoreでアプリを評価する", systemImage: "star.bubble")
                    }
                }
                
                Section("データ管理") {
                    Button(role: .destructive) {
                        dismiss()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                            onRequestReset()
                        }
                    } label: {
                        Label("ポイントのリセット", systemImage: "arrow.counterclockwise")
                    }
                }
            }
            .navigationTitle("設定")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("閉じる") {
                        dismiss()
                    }
                }
            }
        }
    }
}
