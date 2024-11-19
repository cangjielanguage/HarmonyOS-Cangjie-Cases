
@Builder
export function ShortVideoPageBuilder() {
  ShortVideoPage()
}

@Component
export struct ShortVideoPage {
  pageInfos: NavPathStack = new NavPathStack();

  build() {
    NavDestination() {
      Text("TODO")
    }
    .title("短视频 Demo (Cangjie版本)")
    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack
      console.info('current page config info is ' + JSON.stringify(context.getConfigInRouteMap()));
    })
  }
}