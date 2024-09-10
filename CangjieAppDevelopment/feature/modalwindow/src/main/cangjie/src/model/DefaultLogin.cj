/**
 * Created on 2024/9/10
 */
package modalwindow.model

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.prompt_action.*

import cj_res_modalwindow.*

const EFFECT_DURATION: Int32 = 800;
const EFFECT_OPACITY = 0.4;
const SPACE_TEN = 10;

@Component
public class DefaultLogin {
    /**
    * isPresentInLoginView控制登录页面是否显示
    * 子组件中被@Link装饰的变量与其父组件中@State装饰的对应数据源建立双向数据绑定，详见：
    * https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-link-0000001820999565
    */
    @Link var isPresentInLoginView: Bool
    // 是否是默认一键登录方式
    @State var isDefaultLogin: Bool = true

    // 用户名
    var userName: String = "18888888888";
    // 判断是否同意协议
    var isConfirmed: Bool = false;
    private let effect: TransitionEffect = TransitionEffect.OPACITY
        .animation(AnimateParam(duration: EFFECT_DURATION))
        .combine(TransitionEffect.opacity(EFFECT_OPACITY))

    @Builder
    func DefaultLoginPage() {
        Column(SPACE_TEN) {
            Row(SPACE_TEN) {
                Image(@r(app.media.batman))
                    .width(40)
                    .height(40)
                Column(SPACE_TEN) {
                    Text("Hi，欢迎回来")
                        .fontWeight(FontWeight.Bold)
                        .fontSize(20)
                        .fontColor(Color.BLACK)
                    Text("登录后更精彩，美好生活即将开始")
                        .fontColor(0x333333)
                }
                .alignItems(HorizontalAlign.Start)
            }
            .alignItems(VerticalAlign.Center)
            .width(100.percent)

            Text(this.userName)
                .fontColor(0x333333)
                .fontWeight(FontWeight.Bold)
                .padding(left: 12)
                .height(40)
                .width(100.percent)
                .borderRadius(8)
                .backgroundColor(0xEEEEEE)

            Text("认证服务由橘子提供")
                .fontColor(0x666666)
                .width(100.percent)
                .textAlign(TextAlign.Start)

            Row() {
                Checkbox(name: "checkbox1")
                    .select(this.isConfirmed)
                    .onChange({value: Bool => this.isConfirmed = value})

                ReadAgreement()
            }
            .width(100.percent)
            .alignItems(VerticalAlign.Center)

            Button("手机号码一键登录")
                .fontColor(Color.WHITE)
                .borderRadius(8)
                .shape(ShapeType.Normal)
                .backgroundColor(0x222222)
                .onClick({ event =>
                    if (this.isConfirmed) {
                        PromptAction.showToast(message: "登录成功")
                    } else {
                        PromptAction.showToast(message: "请先阅读并同意协议")
                    }
                })
                .width(100.percent)
                .height(50)

            Row() {
                Text("其他登录方式")
                    .fontColor(0x777777)
                    .onClick({ event => this.isDefaultLogin = false})
                
                Blank() // 在容器主轴方向上自动填充容器空余部分

                Text("遇到问题")
                    .fontColor(0x777777)
                    .onClick({ event => PromptAction.showToast(message: "遇到问题")})
            }
            .width(100.percent)
        }
        .width(100.percent)
        .height(100.percent)
        .backgroundColor(Color.WHITE)
        .justifyContent(FlexAlign.Center)
    }

    func build() {
        Stack(Alignment.TopStart) {
            // 登录方式有两种(默认一键登录方式和其他方式登录)，需要在一个模态窗口中切换，使用if进行条件渲染
            if (this.isDefaultLogin) {
                this.DefaultLoginPage() // 默认一键登录方式
            } else {
                OtherWaysToLogin(effect: this.effect)  // 其他登录方式
                    //.transition(this.effect)  //FIXME:仓颉自定义组件不支持添加额外属性，只能通过传参的方式传递过去
            }

            Image(@r(app.media.arrow_back)) // 通过Stack组件，两个页面只实现一个back
                .width(25)
                .height(25)
                .margin(top: 20)
                .onClick({ event =>
                    if (this.isDefaultLogin) {
                        this.isPresentInLoginView = false
                    } else {
                        this.isDefaultLogin = true
                    }
                })
        }
        .size(width: 100.percent, height: 100.percent)
        .height(100.percent)
        .padding(top: 12, left: 12, right: 12)
        .backgroundColor(Color.WHITE)
    }
}