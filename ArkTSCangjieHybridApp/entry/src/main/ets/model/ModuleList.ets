import { ModuleInfo } from "./ModuleInfo"
import { WaterFlowDataSource } from "./WaterFlowDataSource";

@Component
export struct ModuleList {
  @Link pageStack : NavPathStack

  @Link listData: ModuleInfo[];
  dataSource: WaterFlowDataSource = new WaterFlowDataSource(this.listData);

  build() {
    Column() {
      if (this.listData.length === 0) {
        Text("~~ 暂无数据 ~~")
          .fontSize(18)
          .fontColor(Color.Gray)
          .fontWeight(FontWeight.Bold)
          .width('100%')
          .textAlign(TextAlign.Center)
          .padding(20)
      }
      Scroll() {
        WaterFlow() {
          LazyForEach(this.dataSource, (waterFlowItem: ModuleInfo) => {
            FlowItem() {
              ModuleItem({pageStack: this.pageStack, module: waterFlowItem})
            }
            .padding(5)
          })
        }
        .nestedScroll({
          scrollForward: NestedScrollMode.PARENT_FIRST,
          scrollBackward: NestedScrollMode.SELF_FIRST,
        })
        .cachedCount(1)
        .columnsTemplate('1fr 1fr')
        .columnsGap(10)
        .width('100%')
        .height('100%')
      }
      .width('100%')
      .height('100%')
      .scrollBar(BarState.Off)
      .scrollable(ScrollDirection.Vertical)
    }
    .alignItems(HorizontalAlign.Start)
    .backgroundColor('#F1F1F1')
  }
}

@Component
export struct ModuleItem {
  @Link pageStack : NavPathStack
  @State module: ModuleInfo = ModuleInfo.default()

  build() {
    Column({space: 6}) {
      Text(this.module.title)
        .fontSize(14)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.Black)
        .textAlign(TextAlign.Start)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })

      Text(this.module.descritpion)
        .fontColor(Color.Gray)
        .fontSize(12)
        .maxLines(4)
        .textOverflow({ overflow: TextOverflow.Ellipsis})

      Image(this.module.imageSrc)
        .borderRadius(8)
        .objectFit(ImageFit.Contain)
    }
    .padding(4)
    .borderRadius(8)
    .backgroundColor(Color.White)
    .onClick(() => {
      console.log(`tjl > pageStack.pushPathByName: ${this.module.appUri}`)
      this.pageStack.pushPathByName(this.module.appUri, null, false)
    })
  }
}