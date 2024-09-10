/**
 * Created on 2024/9/10
 */
package modalwindow.model

import ohos.state_macro_manage.*
import ohos.prompt_action.*

@Component
public class ReadAgreement {
  func build() {
    Text() {
      Span("阅读并同意")
        .fontColor(0x999999)
      Span("服务协议及个人信息处理规则")
        .fontColor(0xFFA500)    // FIXME：仓颉缺少 Color.Orange 枚举值，此处直接手写颜色
        .onClick({ event =>
          // 调用Toast显示用户点击服务协议及个人信息处理规则的提示
          PromptAction.showToast(message: "服务协议及个人信息处理规则");
        })
    }
    .textAlign(TextAlign.Start)
  }
}