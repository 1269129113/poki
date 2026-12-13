#if HAND_ONLY
import SwiftUI

/// HandRunner (hand-only fork): the whole home screen. There is no chat or voice here; an outside
/// agent (Fish Pocket, Muse, ...) drives this phone over MCP. This page only shows whether the
/// hand is on, turns the automation session on or off, and leads to setup, the MCP address and
/// approvals. Approval rules stay exactly as upstream PokiCore defines them.
/// (Prototype build trigger after enabling Actions on the fork.)
struct HandHomeView: View {
    @Environment(AppModel.self) private var model
    var openSetup: () -> Void
    var openAgents: () -> Void
    var openApprovals: () -> Void
    var openConnection: () -> Void

    var body: some View {
        NavigationStack {
            List {
                Section("状态") {
                    LabeledContent("自动化会话", value: model.sessionOn ? "运行中" : (model.sessionStarting ? "启动中" : "已停止"))
                    LabeledContent("中继", value: model.relayStatus.text)
                    LabeledContent("当前活动", value: model.activityText)
                    LabeledContent("后台保活", value: model.handHoldOn ? "运行中" : "未运行")
                    if let problem = model.problem {
                        Text(problem).foregroundStyle(.red)
                    }
                    if model.sessionOn {
                        Button("停止会话", role: .destructive) { model.stopSession() }
                    } else {
                        Button("启动会话") { model.startSession() }
                        if model.handHoldOn {
                            Button("停止保活", role: .destructive) { model.stopSession() }
                        }
                    }
                }
                Section("配置") {
                    Button("首次设置 / 配对") { openSetup() }
                    Button("连接（中继地址）") { openConnection() }
                    Button("智能体与 MCP 地址") { openAgents() }
                    Button("审批规则") { openApprovals() }
                }
                Section {
                    Text("HandRunner 只当「手」：外部智能体经 MCP 地址调用 look / do 操作这台 iPhone。付款、删除、发消息等敏感动作仍会先等你批准。不要与原 Poki 同时开启会话。")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("HandRunner")
        }
    }
}
#endif
