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
    var videoDrama: VideoDrama = VideoDrama()
    let datasource: VideoDataSource = VideoDataSource([])
    
    protected override func aboutToAppear() {
        videoDrama = videoDramaList[index]
        datasource.pushData(videoDrama.videoList)
    }

    public func build() {
        Column {
            Text("index = ${index}")
                .fontSize(20)
                .fontColor(Color.BLACK)
                .backgroundColor(Color.GREEN)
            LazyForEach(
                this.datasource,
                itemGeneratorFunc: {item: VideoData, index: Int64 =>
                    Text("${videoDrama.title}")
                },
                keyGeneratorFunc: {item: VideoData, index: Int64 =>
                    return item.url
                })
        }
        .width(100.percent)
        .height(100.percent)
    }
}
