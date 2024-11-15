package ohos_app_cangjie_entry

import ohos.hybrid_base.HybridComponentBase
import cj_res_entry.app
import ohos.state_macro_manage_ndk.*

var singlePoi = Poi()

@HybridComponentEntry
@Component
class PoiInfoPage {
    let msg = "POI 详情页面\n\n该页面用 Cangjie 实现，显示一个 POI 的详细信息\nname: ${singlePoi.name};\nlocation: ${singlePoi.lng}, ${singlePoi.lat}"

    public func build() {
        Column {
            Text(msg)
        }.height(100.percent)
        .justifyContent(FlexAlign.Center)
    }
}
