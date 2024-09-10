/**
 * Created on 2024/9/10
 */
package modalwindow.model

import ohos.state_macro_manage.*
import ohos.prompt_action.*
import ohos.concurrency.*

import std.sync.*
import std.time.*

import cj_res_modalwindow.*

const PHONE_NUMBER_LENGTH: UInt32 = 11;
const SPACE_TWENTY = 20;
const COUNTDOWN_SECONDS = 30; // 倒计时总秒数
const SEND_AGAIN_IN_SECONDS = "s后可再次发送";

/**
 * 其他账号登录：主要提供短信验证码登录方式，以及其他三方应用登录方式
 */
@Component
public class OtherWaysToLogin {
    var effect: TransitionEffect
    // 发送验证码按钮的颜色
    @State var buttonColor: Color = Color.GRAY
    // 发送验证码按钮的内容
    @State var buttonContent: String = "发送短信验证码"
    // 手机号是否可用
    var phoneNumberAvailable: Bool = false
    // 可发送验证码的倒计时秒数
    var countdownSeconds: Int64 = 0
    // 是否勾选阅读并同意服务协议及个人信息处理规则
    var isAgree: Bool = false
    var loginIcons: Array<CJResource> = [@r(app.media.app_logo1), @r(app.media.app_logo2), @r(app.media.app_logo3)]

    func build() {
        Column(SPACE_TWENTY) {
            Column(SPACE_TEN) {
                Row(SPACE_TEN) {
                    Image(@r(app.media.phone))
                        .width(40)
                        .borderRadius(16)

                    Text("手机号登录")
                        .fontSize(20)
                }
                .width(100.percent)

                Text("首次登录将产生新账号")
                    .width(100.percent)
            }
            .width(100.percent)
            .alignItems(HorizontalAlign.Start)

            Row() {
                Text("+86")

                Image(@r(app.media.arrow_right))
                    .size(width: 16, height: 16)
                    .margin(10)

                TextInput(placeholder: "请输入手机号")
                    .inputFilter(value: "[0-9]")    // 正则表达式，输入的是数字0-9则允许显示，不是则被过滤
                    .backgroundColor(Color.TRANSPARENT)
                    .caretColor(Color.GRAY)
                    .width(100.percent)
                    .maxLength(PHONE_NUMBER_LENGTH) // 设置最大输入字符数
                    // 当输入字符数为11位时，发送验证码按钮变为蓝色，否则置灰
                    .onChange({ value: String =>
                        if (value.size == Int64(PHONE_NUMBER_LENGTH)) {
                            this.phoneNumberAvailable = true
                            this.buttonColor = Color.BLUE
                        } else {
                            this.phoneNumberAvailable = false;
                            this.buttonColor = Color.GRAY
                        }
                    })
            }

            Button(this.buttonContent)
                .shape(ShapeType.Normal)
                .borderRadius(8)
                .width(100.percent)
                .backgroundColor(this.buttonColor)
                .onClick({ event =>
                    if (this.countdownSeconds > 0) {    // 处于可再次发送的读秒倒计时状态下，点击按钮不响应
                        return
                    }
                    // 输入输入字符数为11位，并同意服务协议及个人信息处理规则，才能发送验证码
                    if (!this.phoneNumberAvailable) {
                        PromptAction.showToast(message: "请输入正确的手机号")
                    } else if (!this.isAgree) {
                        PromptAction.showToast(message: "请先阅读并同意服务协议及个人信息处理规则")
                    } else {
                        // 点击发送短信验证码按钮后，按钮置灰，开始读秒倒计时，按钮内容改变
                        PromptAction.showToast(message: "验证码已发送")
                        this.buttonColor = Color.GRAY
                        this.countdownSeconds = COUNTDOWN_SECONDS

                        Timer.after(Duration.second) {
                            this.countdownSeconds--
                            if (this.countdownSeconds <= 0) {
                                // 计时结束，根据手机号位数是否正确，重置按钮状态
                                launch {
                                    this.buttonContent = "发送短信验证码"
                                    this.buttonColor = if (this.phoneNumberAvailable) {Color.BLUE} else {Color.GRAY}
                                }

                                return Option.None
                            }
                            launch {
                                this.buttonContent = "${this.countdownSeconds}" + SEND_AGAIN_IN_SECONDS
                            }
                            return Duration.second
                        }
                    }
                })

            Row() {
                Checkbox(name: "agreement")
                    .select(this.isAgree)
                    .onChange({ value => this.isAgree = value})
                ReadAgreement()
            }
            .width(100.percent)
            .justifyContent(FlexAlign.Start)

            Blank() // 在容器主轴方向上自动填充容器空余部分

            // 其他三方应用登录方式
            List(space: SPACE_TWENTY) {
                ForEach(this.loginIcons, itemGeneratorFunc: { item: CJResource, index: Int64 =>
                    ListItem() {
                        Image(item)
                            .width(32)
                            .borderRadius(16)
                            .onClick({event =>
                                PromptAction.showToast(message: "使用XX应用授权登录")
                            })
                    }

                })
            }
            .listDirection(Axis.Horizontal)
        }
        .width(100.percent)
        .height(100.percent)
        .justifyContent(FlexAlign.Center)
        .padding(bottom: 20, top: 200)
        .transition(this.effect)
    }
}