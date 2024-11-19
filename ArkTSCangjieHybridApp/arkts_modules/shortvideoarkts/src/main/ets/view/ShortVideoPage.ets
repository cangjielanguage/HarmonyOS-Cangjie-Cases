import { videoDramaList } from "../data/VideoDramaList";
import { BaseDataSource } from "../model/BaseDataSource";
import { VideoDrama } from "../model/VideoDrama";

@Builder
export function ShortVideoPageBuilder() {
  ShortVideoPage()
}

@Component
export struct ShortVideoPage {
  pageInfos: NavPathStack = new NavPathStack();
  dataSource: BaseDataSource<VideoDrama> = new BaseDataSource(videoDramaList)

  build() {
    NavDestination() {
      Grid() {
        LazyForEach(
          this.dataSource,
          (item: VideoDrama, index: number) => {
            GridItem() {
              Column({space: 5}) {
                Image(item.cover)
                  .width('100%')
                  .height('100%')
                  .borderRadius(10)
                  .objectFit(ImageFit.Contain)

                Text(item.title)
                  .fontSize(14)
                  .fontColor(Color.Black)
                  .fontWeight(FontWeight.Medium)
                  .textOverflow({overflow: TextOverflow.Ellipsis})
                  .maxLines(1)

                Row({space: 10}) {
                  Text(item.category)
                    .fontSize(12)
                    .fontColor(Color.Gray)
                  Text(`${item.videoList.length}集`)
                    .fontSize(12)
                    .fontColor(Color.Gray)
                }.justifyContent(FlexAlign.Start)
              }
              .alignItems(HorizontalAlign.Start)
              .padding(10)
            }
            .onClick(() => {
              this.pageInfos.pushPath({name: 'shortvideoarkts/VideoSwiperPage', param: item})
            })
          },
          (item: VideoDrama) => item.title + item.videoList.length)
      }
      .columnsTemplate('1fr 1fr 1fr')
      .rowsTemplate('1fr 1fr 1fr 1fr')
      .width('100%')
      .height('100%')
    }
    .title("短视频 Demo (ArkTS版本)")
    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack
      console.info('current page config info is ' + JSON.stringify(context.getConfigInRouteMap()));
    })
  }
}