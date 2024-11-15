import { requireCJLib } from "libark_interop_loader.so";
import { Poi } from './Utils'

export interface CangjieInterface {
  registerCjRouterCb: (fn: (path: string) => void) => void
  registerResetPoisCb: (fn: (pois: Array<Poi>) => void) => void
}

export class CangjieLib {
  private static libInstance: CangjieInterface;

  static getLibInstance(): CangjieInterface {
    if (!CangjieLib.libInstance) {
      CangjieLib.libInstance = requireCJLib("libohos_app_cangjie_entry.so") as CangjieInterface;
    }
    if (!CangjieLib.libInstance) {
      console.error("CangjieLib: requireCJLib failed.")
    }
    return CangjieLib.libInstance;
  }
}