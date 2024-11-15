package ohos_app_cangjie_entry

internal import ohos.component_ndk.*
internal import ohos.state_manage_ndk.*
import ohos.state_macro_manage_ndk.*
internal import ohos.base.*
import ohos.hilog.*
import ohos.hybrid_base.HybridComponentBase
import cj_res_entry.app

internal import net.http.*
internal import net.tls.*

var mainPage: ?MainPage = None
let hilog = HilogChannel(0, 0, "Cangjie")

@HybridComponentEntry
@Component
class MainPage {
    var placeDialogController: CustomDialogController = CustomDialogController(CustomDialogControllerOptions(builder: PlaceDialog()))
    var distanceDialogController: CustomDialogController = CustomDialogController(CustomDialogControllerOptions(builder: DistanceDialog()))
    var _client: ?Client = None
    let pois = ArrayList<Poi>()
    let poisDS = DataSource<Poi>([])

    prop client: Client {
        get() {
            match (_client) {
                case Some(c) => c
                case None =>
                    var tlsConfig = TlsClientConfig()
                    tlsConfig.verifyMode = TrustAll
                    let c = ClientBuilder().tlsConfig(tlsConfig).build()
                    _client = c
                    c
            }
        }
    }

    protected func aboutToAppear() {
        mainPage = this
        getAroundPois(center, client, pois)
        poisDS.data = pois.toArray()
    }

    public func build() {
        Column() {
            Row() {
                Column() {
                    Button("场所类型").onClick({ =>
                        placeDialogController.`open`()
                    })
                }.width(50.percent)
                Column() {
                    Button("距离").onClick({ =>
                        distanceDialogController.`open`()
                    })
                }.width(50.percent)
            }
            Scroll() {
                List() {
                    LazyForEach(poisDS, itemGeneratorFunc: { poi: Poi, idx: Int64 =>
                        ListItem() {
                            Row() {
                                Text(poi.name)
                                    .textAlign(TextAlign.Start)
                                    .width(70.percent)
                                    .onClick{ _ =>
                                        singlePoi = poi
                                        cjRouterCb("pages/PoiInfo")
                                    }.height(50)
                                Button("导航")
                                    .size(width: 60, height: 30)
                                    .fontSize(12)
                                    .position(x: 300, y: 20)
                                    .onClick{ _ =>
                                        cjRouterCb("pages/Navi")
                                    }
                            }.height(50)
                        }.height(50)
                    })
                }
            }.height(100.percent)
            .width(100.percent)
        }
    }
}
