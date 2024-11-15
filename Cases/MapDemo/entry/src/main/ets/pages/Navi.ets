@Entry
@Component
struct Navi {
  message: string = '导航页面\n\n导航页面用 ArkTS 实现，因为高德导航 sdk 当前只有 ArkTS 版本\n仓颉支持 MapKit 后可替代高德地图实现该页面'

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('NaviHelloWorld')
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
    }
    .height('100%')
    .width('100%')
  }
}