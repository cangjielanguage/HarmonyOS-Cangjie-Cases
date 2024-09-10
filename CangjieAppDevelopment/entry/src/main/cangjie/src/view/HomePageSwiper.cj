/**
 * Created on 2024/9/6
 */
package ohos_app_cangjie_entry.view

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.prompt_action.*

import std.collection.*

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.*
import cj_res_entry.*

import functionalscenes.model.SceneModuleInfo

@Component
public class HomePageSwiper {
    @State var swiperData: Array<SceneModuleInfo> = [
        SceneModuleInfo(imageSrc: @r(app.media.swipercomponent_mp_chart), name: "MpChart图表实现案例", appUri: "", category: "三方库"),
        SceneModuleInfo(imageSrc: @r(app.media.swipercomponent_lottie), name: "Lottie动画", appUri: "", category: "三方库"),
        SceneModuleInfo(imageSrc: @r(app.media.swipercomponent_component_tack), name: "滚动吸顶效果实现案例", appUri: "", category: "UI")
    ]
    func build() {
        Swiper() {
            ForEach(swiperData, itemGeneratorFunc: {
                item: SceneModuleInfo, index: Int64 =>
                    Image(item.imageSrc)
                        .width(353)
                        .height(160)
                        .objectFit(ImageFit.Auto)
                        .borderRadius(16)
                        .onClick({ evt => PromptAction.showToast(message: "TODO") })
                        .padding(left: 0, right: 0)
            })
        }
        .autoPlay(true)
        .margin(top: 8, bottom: 8)
    }
}