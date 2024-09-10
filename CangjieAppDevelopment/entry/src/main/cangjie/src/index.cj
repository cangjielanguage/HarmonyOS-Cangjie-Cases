package ohos_app_cangjie_entry

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.prompt_action.*
import ohos.display.*

import std.sync.*
import std.time.*
import std.collection.*

import searchcomponent.SearchComponent
import functionalscenes.model.*
import functionalscenes.FunctionalScenes

import ohos_app_cangjie_entry.view.*
import ohos_app_cangjie_entry.data.*

@Entry
@Component
class MyView {
    private var isSecondPressBack: AtomicBool = AtomicBool(false) //侧滑退出应用时，用于判断是否第二次滑动
    let listData: Array<SceneModuleInfo> = waterFlowData

    protected override func aboutToAppear(): Unit {
        AppStorage.setOrCreate<Array<SceneModuleInfo>>("listData", listData)
        // 存储折叠屏设备信息
        let isFoldable = isFoldable()
        AppStorage.setOrCreate<Bool>("isFoldable", isFoldable)
    }

    // 侧滑返回拦截功能，用于首页侧滑返回时，需在 1 秒内侧滑两次才能退出应用
    protected override func onBackPress(): Bool {
        if (isSecondPressBack.load()) {
            return false
        } else {
            isSecondPressBack.store(true)
            Timer.after(1 * Duration.second) {
                isSecondPressBack.store(false)
                return None
            }
            PromptAction.showToast(message: "再滑一次退出")
        }
        return true
    }

    @State
    var message: String = "Hello Cangjie"
    func build() {
        Stack() {
            Column () { // FIXME: 仓颉暂不支持 Navigation 组件，当前只能先用 Column 代替
                Column() {
                    SearchComponent()
                    Scroll() {
                        Column() {
                            // 首页轮播图组件
                            HomePageSwiper()
                            // 首页列表组件
                            FunctionalScenes(listData: waterFlowData)
                        }
                    }
                    .width(100.percent)
                    .height(100.percent)
                    .scrollBar(BarState.Off)
                    .scrollable(ScrollDirection.Vertical)
                }
            }
            .backgroundColor(0xF1F1F1)

            // TODO: 全局状态保留能力弹窗
        }
        .align(Alignment.BottomEnd) // FIXME: 差异点：ArkTS 为 alignContent，仓颉为 align
        .height(100.percent)
        .backgroundColor(0xF1F1F1)
    }
}
