import { CJHybridComponentV2 } from "cjhybridview";
import { cjapis } from "./cangjie_api";

@Builder
export function ShortVideoPageBuilder() {
  ShortVideoPage()
}

@Component
export struct ShortVideoPage {
  pageInfos: NavPathStack = new NavPathStack();

  aboutToAppear(): void {
    // 将arkts方法注册给仓颉侧
    cjapis.registerJSFunction("RouterToVideoSwiperPage", () => {
      this.pageInfos.pushPath({name: 'shortvideo/VideoSwiperPage'})
    })
  }

  build() {
    NavDestination() {
      CJHybridComponentV2({
        library: "ohos_app_cangjie_shortvideo.view",
        component: "ShortVideoComponent"
      })
    }
    .title("短视频 Demo (Cangjie版本)")
    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack
      console.info('current page config info is ' + JSON.stringify(context.getConfigInRouteMap()));
    })
  }
}