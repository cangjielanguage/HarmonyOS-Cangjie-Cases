/**
 * Created on 2025/1/15
 */
package ohos_app_cangjie_commentlist

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*

@CustomDialog
class MyDialog {
    var controller: Option<CustomDialogController> = Option.None
    func build() {
        Column(){
            Button("举报").onClick { evt =>
                controller?.close()
            }.width(100.percent)
            .height(50.percent)
            .fontColor(Color.BLACK)
            .backgroundColor(Color.WHITE)

            Button("取消").onClick { evt =>
                controller?.close()
            }.width(100.percent)
            .height(50.percent)
            .fontColor(Color.GRAY)
            .backgroundColor(Color.WHITE)
        }.height(500.px)
        .width(100.percent)
    }
}