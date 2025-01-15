/**
 * Created on 2025/1/15
 */
package ohos_app_cangjie_commentlist

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*

//@Component
//class giftOne {
//    let resource: String
//    let x: Int64
//    let y: Int64
//
////    init(str: String, posx: Int64, pos: Int64) {
////        resource = str
////        x = posx
////        y = posy
////    }
//
//    func buid() {
//
//    }
//}

let animateOpt1 = AnimateParam(
    duration: 1200,
    curve: Curve.FastOutSlowIn, // 暂时不清楚作用
    delay: 20, // 延迟ms
    iterations: 1, // 循环一次
    playMode: PlayMode.Normal,
    onFinish: {
        => AppLog.info("onfinish")
    },
    expectedFrameRateRange: ExpectedFrameRateRange(
        min: 20,
        max: 120,
        expected: 90
    )
)
