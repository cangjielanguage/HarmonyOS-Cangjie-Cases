// 表示地图上的一个 POI（point of interest）
// 可根据需要扩展其中包含的信息
import { abilityAccessCtrl, PermissionRequestResult, Permissions } from "@kit.AbilityKit";
import common from '@ohos.app.ability.common';
import { BusinessError } from "@kit.BasicServicesKit";

export class Poi {
  name: string;
  lat: number; // TODO：ArkTS 是否有类似元组的数据类型把 lat 和 lng 组合起来
  lng: number;

  constructor(name: string, lat: number, lng: number) {
    this.name = name;
    this.lat = lat;
    this.lng = lng;
  }
}

// 申请权限
export function reqPermissionsFromUser(component: Object, permissions: Array<Permissions>): void {
  console.info("in function permission")
  let context: Context = getContext(component) as common.UIAbilityContext;
  let atManager: abilityAccessCtrl.AtManager = abilityAccessCtrl.createAtManager();
  atManager.requestPermissionsFromUser(context, permissions).then((data: PermissionRequestResult) => {
    let grantStatus: Array<number> = data.authResults;
    let length: number = grantStatus.length;
    for (let i = 0; i < length; i++) {
      if (grantStatus[i] === 0) {
        // 用户授权，可以继续访问目标操作
      } else {
        // 用户拒绝授权，可在此提示用户必须授权才能访问当前页面，并引导用户到系统设置中打开相应权限
        return;
      }
    }
  }).catch((err: BusinessError) => {
    console.error(`Failed to request permissions from user. Code is ${err.code}, message is ${err.message}.`)
  })
}