import { Poi } from './Utils'
import { Context } from '@kit.AbilityKit';

export let MAP_KEY: string = "**************高德开放平台上申请 map key****************";

// 该位置应使用高德地图定位功能获取，该功能使用受限，故在此用常量表示
export let CENTER: Poi = new Poi("", 31.961027, 118.759428);
export let ZOOM: number = 15;

export let GlobalContext: Context = getContext().getApplicationContext();
