/**
 * Created on 2024/11/14
 */
package ohos_app_cangjie_entry

internal import std.collection.ArrayList

struct Poi {
    Poi(var name!: String = "", var lat!: Float64 = 0.0, var lng!: Float64 = 0.0) {}
}

let WEB_KEY = "**************高德开放平台上申请 web key****************"
let PLACES: Array<(String, String)> = [("超市", "060400"), ("学校", "141200"), ("政府机构", "130100")]
let RADIUS: Array<String> = ["10000", "50000", "100000"]
var searchType: String = "130100"
var searchRadius: String = "10000"

var center = Poi(name: "", lat: 31.961027, lng: 118.759428);

var setMarkersCb: (ArrayList<Poi>)->Unit = { _ => () }
var cjRouterCb: (String)->Unit = { _ => () }
