import { CJHybridComponent } from 'cjhybridview';

@Entry
@Component
struct PoiInfo {
  @State message: string = 'Hello World';

  build() {
    RelativeContainer() {
      CJHybridComponent({
        library: "ohos_app_cangjie_entry",
        component: "PoiInfoPage"
      })
        .width('100%')
        .height('50%')
    }
    .height('100%')
    .width('100%')
  }
}