package ohos_app_cangjie_commentlist

internal import ohos.ark_interop.*
internal import cj_res_commentlist.app
import ohos.base.*
import std.collection.*

// 存储注册的 JS 函数
public let g_jsFunctionMap: HashMap<String, JSFunction> = HashMap()

func registerJSFunction(runtime: JSContext, callInfo: JSCallInfo): JSValue {
    let name = callInfo[0].toString(runtime)
    let arg1 = callInfo[1]

    if (!arg1.isFunction()) {
        AppLog.error("[ArkTS InterOp] '${name}' register function failed. reason: not a function")
        return runtime.undefined().toJSValue()
    }

    if (g_jsFunctionMap.contains(name)) {
        AppLog.error("[ArkTS InterOp] '${name}' register function failed. reason: name conflict")
        return runtime.undefined().toJSValue()
    }

    let fn = arg1.asFunction()
    g_jsFunctionMap.put(name, fn)

    AppLog.info("[ArkTS InterOp] '${name}' register function succeed")

    return runtime.undefined().toJSValue()
}

let EXPORT_MODULE = JSModule.registerModule {
    runtime, exports => exports["registerJSFunction"] = runtime.function(registerJSFunction).toJSValue()
}