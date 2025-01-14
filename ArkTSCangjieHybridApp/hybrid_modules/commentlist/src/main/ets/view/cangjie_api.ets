import { requireCJLib } from "libark_interop_loader.so";

export interface CangjieApi {
  registerJSFunction(name: string, fn: Function): void
}

export const cjapis = requireCJLib("libohos_app_cangjie_commentlist.so") as CangjieApi