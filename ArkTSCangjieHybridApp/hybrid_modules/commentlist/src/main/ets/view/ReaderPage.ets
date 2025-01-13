import { CJHybridComponentV2 } from "cjhybridview";
import { cjapis } from "./cangjie_api";
import { promptAction } from "@kit.ArkUI";

@Builder
export function ReaderPageBuilder() {
  ReaderPage()
}

@Component
export struct ReaderPage {
  pageInfos: NavPathStack = new NavPathStack();
  @State showComments: boolean = false

  aboutToAppear(): void {
    cjapis.registerJSFunction("hideCommentList", () => {
      this.showComments = false
    })
  }

  @Builder
  commentListBuilder() {
    // // Header
    // Row() {
    //   Image($r('app.media.arrow_down'))
    //     .width(20)
    //     .height(20)
    //     .onClick(() => {
    //       this.showComments = false
    //     })
    //
    //   Text('本书更多讨论 >')
    //     .fontSize(14)
    //     .backgroundColor(Color.Gray)
    //     .borderRadius(10)
    // }
    // .width('100%')
    // .justifyContent(FlexAlign.SpaceBetween)
    // .margin(20)
    // .onClick(() => {
    //   // 跳转到小说的讨论页面
    //   promptAction.showToast({message: 'TODO：跳转到小说的讨论页面'})
    // })

    // 评论列表
    CJHybridComponentV2({
      library: 'ohos_app_cangjie_commentlist',
      component: 'CommentsPage'
    })
  }

  build() {
    NavDestination() {
      Column() {
        Button("评论")
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .onClick(() => {
            this.showComments = true
          })
          .bindSheet($$this.showComments, this.commentListBuilder(), {
            height: '85%',
            backgroundColor: Color.White,
            showClose: false,
            onWillAppear: () => {
              console.log("BindSheet onWillAppear.")
            },
            onAppear: () => {
              console.log("BindSheet onAppear.")
            },
            onWillDisappear: () => {
              console.log("BindSheet onWillDisappear.")
            },
            onDisappear: () => {
              console.log("BindSheet onDisappear.")
            }
          })
      }
      .alignItems(HorizontalAlign.Center)
      .justifyContent(FlexAlign.Center)
      .width('100%')
      .height('100%')
    }
    .title("评论列表 Demo")
    .onReady((context: NavDestinationContext) => {
      this.pageInfos = context.pathStack
      console.info('current page config info is ' + JSON.stringify(context.getConfigInRouteMap()));
    })
  }
}
