package ohos_app_cangjie_entry

internal import ohos.ark_interop.JSModule
internal import ohos.ark_interop.JSContext
internal import ohos.ark_interop.JSCallInfo
internal import ohos.ark_interop.JSValue
internal import cj_res_entry.app

func registerResetPoisCb(context: JSContext, callInfo: JSCallInfo): JSValue {
    let cb = callInfo[0].asFunction(context)
    setMarkersCb = { pois =>
        let poisJS = ArrayList<JSValue>()
        for (i in 0..pois.size) {
            let poi = pois[i]
            let obj = context.object()
            obj["name"] = context.string(poi.name).toJSValue()
            obj["lat"] = context.number(poi.lat).toJSValue()
            obj["lng"] = context.number(poi.lng).toJSValue()
            poisJS.append(obj.toJSValue())
        }
        cb.call(context.array(poisJS.toArray()).toJSValue())
    }
    context.undefined().toJSValue()
}

func registerCjRouterCb(context: JSContext, callInfo: JSCallInfo): JSValue {
    let cb = callInfo[0].asFunction(context)
    cjRouterCb = { path => cb.call(context.string(path).toJSValue()) }
    return context.undefined().toJSValue()
}

let EXPORT_MODULE = JSModule.registerModule { runtime, exports =>
    exports["registerResetPoisCb"] = runtime.function(registerResetPoisCb).toJSValue()
    exports["registerCjRouterCb"] = runtime.function(registerCjRouterCb).toJSValue()
}
