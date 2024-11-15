import {
  MapsInitializer,
  MapViewManager,
  MapView,
  AMap,
  CameraUpdateFactory,
  LatLng,
  MapViewComponent,
  MarkerOptions,
  BitmapDescriptor,
  BitmapDescriptorFactory
  // Bitmap
} from '@amap/amap_lbs_map3d'

import { ArrayList } from '@kit.ArkTS';
import { CJHybridComponent } from 'cjhybridview';
import { router } from '@kit.ArkUI';
// import { bundleManager } from '@kit.AbilityKit';

import { MAP_KEY, CENTER, ZOOM, GlobalContext } from '../utils/Constants'
import { Poi, reqPermissionsFromUser } from '../utils/Utils'
import { CangjieLib } from '../utils/CangjieLib'

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  private aMap?: AMap;
  // pois 由仓颉侧调用 arkts 函数修改，每次修改后更新地图上 markers 显示
  @State @Watch("onPoisChanged") pois: Array<Poi> = []

  // 获取并存储 aMap 实例，用来修改地图组件的显示内容
  // 该 aMap 实例是名为 “map_demo" 的 MapView 对应的地图，在 build 中创建 MapViewComponent 时可指定名称
  getMap(): void {
    MapViewManager.getInstance().registerMapViewCreatedCallback(this.mapViewCreateCallback);
  }

  private mapViewCreateCallback = (mapview?: MapView, mapViewName?: string) => {
    if (!mapview) {
      return;
    }
    if (mapViewName != "map_demo") {
      return;
    }
    mapview.getMapAsync(async (map) => {
      this.aMap = map;
      map.moveCamera(CameraUpdateFactory.newLatLngZoom(new LatLng(CENTER.lat, CENTER.lng), ZOOM))
    })
  }

  async onPoisChanged(newPois: Array<string>, oldPois: Array<string>) {
    this.setMarker()
  }

  async setMarker() {
    // 删除 markers
    this.aMap?.clear(true);
    // 设置新的 markers
    let markerOptionList: ArrayList<MarkerOptions> = new ArrayList<MarkerOptions>()
    let bitMapDes = await BitmapDescriptorFactory.fromRawfilePath(GlobalContext, "common/marker_default.png");
    for (let i = 0; i < this.pois.length; i++) {
      let poi: Poi = this.pois[i];
      let options = new MarkerOptions();
      if (bitMapDes) {
        options.setIcon(bitMapDes);
      }
      options.setPosition(new LatLng(poi.lat, poi.lng));
      options.setSnippet(poi.name);
      markerOptionList.add(options);
    }
    this.aMap?.addMarkers(markerOptionList, false);
  }

  aboutToAppear(): void {
    // 获取 appId，用该 id 到高德开放平台申请 key。
    // let flag = bundleManager.BundleFlag.GET_BUNDLE_INFO_WITH_SIGNATURE_INFO;
    // let bundleInfo = bundleManager.getBundleInfoForSelfSync(flag);
    // let appId = bundleInfo.signatureInfo.appId;
    // console.info(`addId: ${appId}`);
    MapsInitializer.setApiKey(MAP_KEY);
    reqPermissionsFromUser(this, [
      'ohos.permission.APPROXIMATELY_LOCATION',
      'ohos.permission.LOCATION'
    ]);
    this.getMap();

    // 注册回调函数到 Cangjie
    CangjieLib.getLibInstance().registerCjRouterCb((path: string) =>
      router.pushUrl({ url: path })
    )
    CangjieLib.getLibInstance().registerResetPoisCb((pois) =>
      this.pois = pois
    )
  }

  build() {
    Column() {
      // ArkTS 组件，地图显示
      Stack() {
        MapViewComponent({
          mapViewName: "map_demo"
        })
          .zIndex(0)
          .width('100%')
          .height('100%')
      }
      .width('100%')
      .height('50%')

      // Cangjie 组件，信息栏
      CJHybridComponent({
        library: "ohos_app_cangjie_entry",
        component: "MainPage"
      })
        .width('100%')
        .height('50%')
    }
  }
}