import { arktsModeulData } from '../data/ArkTSModuleData';
import { hybridModeulData } from '../data/HybridModuleData';
import { ModuleInfo } from '../model/ModuleInfo';
import { ModuleList } from '../model/ModuleList';

// 将 LocalStorage 的 getShared() 方法注册到 globalThis
// 备注：主要用于和仓颉模块交互。
globalThis.localStorageGetShared = LocalStorage.getShared

// 通过 getShared 接口获取 stage 共享的 LocalStorage 实例
// 备注：主要用于和仓颉模块交互。
let storage = LocalStorage.getShared()

// 将 storage 关联到 UI 页面
@Entry(storage)
@Component
struct Index {
  @State currentIndex: number = 0
  private controller: TabsController = new TabsController()
  @State pageStack : NavPathStack = new NavPathStack();

  @State arktsModuleList: ModuleInfo[] = arktsModeulData
  @State hybridModuleList: ModuleInfo[] = hybridModeulData

  @Builder tabBuilder(title: string,targetIndex: number) {
    Column(){
      Text(title).fontColor(this.currentIndex === targetIndex ? '#1698CE' : '#6B6B6B')
    }
    .width('100%')
    .height(50)
    .justifyContent(FlexAlign.Center)
  }

  build() {
    Navigation(this.pageStack) {
      Column() {
        Tabs({ barPosition: BarPosition.End, controller: this.controller, index: this.currentIndex }) {
          // ArkTS 模块列表
          TabContent() {
            ModuleList({pageStack: this.pageStack, listData: this.arktsModuleList})
          }
          .tabBar(this.tabBuilder('ArkTS模块',0))

          // Cangjie 混合模块列表
          TabContent() {
            Column() {
              ModuleList({pageStack: this.pageStack, listData: this.hybridModuleList})
            }
          }
          .tabBar(this.tabBuilder('Cangjie混合模块',1))
        }
        .vertical(false)
        .barMode(BarMode.Fixed)
        .barWidth(360)
        .barHeight(60)
        .animationDuration(0)
        .onChange((index: number) => {
          this.currentIndex = index
        })
        .backgroundColor(Color.White)
        .scrollable(true)
      }
      .height('100%')
      .width('100%')
      .backgroundColor('#F1F1F1')
    }
    .hideTitleBar(true)
  }
}