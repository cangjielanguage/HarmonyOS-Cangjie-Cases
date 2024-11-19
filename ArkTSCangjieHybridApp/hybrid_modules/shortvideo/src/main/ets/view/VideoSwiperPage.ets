@Builder
export function VideoSwiperPageBuilder(name: string, param: Object) {
  VideoSwiperPage()
}

@Component
export struct VideoSwiperPage {
  pageInfos: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Text("TODO")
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