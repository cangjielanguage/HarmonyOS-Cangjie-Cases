package ohos_app_cangjie_shortvideo.view

import ohos.base.*
import ohos.hybrid_base.*
import ohos.component_ndk.*
import ohos.state_manage_ndk.*
import ohos.state_macro_manage_ndk.*

import cj_res_shortvideo.*
import ohos_app_cangjie_shortvideo.model.*
import ohos_app_cangjie_shortvideo.data.*
import ohos_app_cangjie_shortvideo.jsfuncs

@HybridComponentEntry
@Component
class VideoSwiperComponent {
    @LocalStorageLink["index", "InterOp"] var index: Int64 = 0

    private let swiperController: SwiperController = SwiperController()
    @State var curIndex: Int64 = 0
    @State var firstFlag: Bool = true;

    var videoDrama: VideoDrama = VideoDrama()
    let datasource: VideoDataSource = VideoDataSource([])
    
    protected override func aboutToAppear(): Unit {
        videoDrama = videoDramaList[index]
        datasource.clear()
        datasource.pushData(videoDrama.videoList)
    }

    public func build() {
        Column {
            if (this.datasource.totalCount() == 0) {
                Text("~~ 视频列表为空 ~~")
                    .fontSize(20)
                    .fontColor(Color.GRAY)
                    .fontWeight(FontWeight.Medium)
            }
            Stack(Alignment.TopStart) {
                Swiper(swiperController) {   // 使用Swiper组件实现滑动轮播显示的能力
                    LazyForEach(
                        this.datasource,
                        itemGeneratorFunc: {item: VideoData, index: Int64 =>
                            VideoPlayer(
                                item: item,
                                title: videoDrama.title,
                                curIndex: curIndex,
                                index: index,
                                firstFlag: firstFlag
                            )
                        },
                        keyGeneratorFunc: {item: VideoData, index: Int64 =>
                            return item.url
                        })
                }
                .index(UInt32(curIndex))   // 设置当前在容器中显示的子组件的索引值
                .displayCount(1)
                .width(100.percent)
                .height(100.percent)
                .autoPlay(false)
                .indicator(false)
                .loop(true)
                .duration(200)  // 子组件切换的动画时长
                .cachedCount(1)
                .vertical(true)
                .itemSpace(0)
                .onChange({value: Int32 =>  //FIXME:仓颉暂不支持类似ArKTS的 $$ 双向绑定，只能通过onChange来修改。
                    curIndex = Int64(value)
                })

                // 左箭头 + 第x集
                Row(10) {
                    //Image(@r(app.media.shortvideo_left_arrow))  //FIXME：混合模式下仓颉暂不支持@r访问资源
                    Image("/resources/base/media/shortvideo_left_arrow.png")
                        .width(30)
                        .height(30)
                        .onClick({event =>
                            AppLog.info("tjl > click back")
                            // 通过互操作调用 JS 注册的 RouterBack 方法，实现页面跳转
                            this.index = index  // FIXME：但由于 ArkTS 页面无法与仓颉组件进行传参，只能临时通过全局变量进行配置。
                            if (let Some(fn) <- jsfuncs.get("RouterBack")) {
                                AppLog.info("[CJ ShortVideoComponent] call jsfunction: RouterBack")
                                fn.call()
                            }
                        })
                    Text("第${this.curIndex + 1}集")
                        .fontColor(Color.WHITE)
                        .fontSize(20)
                }
                .margin(top: 30, left: 10)
            }
        }
    }
}
