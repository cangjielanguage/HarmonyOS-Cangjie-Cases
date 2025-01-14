import { CJHybridComponentV2 } from "cjhybridview";
import { cjapis } from "./cangjie_api";

@Builder
export function VideoSwiperPageBuilder(name: string, param: Object) {
  VideoSwiperPage()
}

@Component
export struct VideoSwiperPage {
  pageInfos: NavPathStack = new NavPathStack();

  aboutToAppear(): void {
    // 将arkts方法注册给仓颉侧
    cjapis.registerJSFunction("RouterBack", () => {
      this.pageInfos.pop()
    })
  }

  build() {
    NavDestination() {
      CJHybridComponentV2({
        library: "ohos_app_cangjie_shortvideo.view",
        component: "VideoSwiperComponent"
      })
    }
    .title("视频播放页")
    .hideTitleBar(true)
    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack
      console.info('current page config info is ' + JSON.stringify(context.getConfigInRouteMap()));
      console.info('current page param is ' + JSON.stringify(this.pageInfos.getParamByName('VideoSwiperPage')));
    })
  }
}