/**
 * Created on 2024/11/14
 */
package ohos_app_cangjie_entry

import encoding.json.stream.*
import std.convert.*
import std.io.*

func getAroundPois(center: Poi, client: Client, pois: ArrayList<Poi>): Unit {
    pois.clear()
    hilog.info("pois code: ${searchType}")
    let url = "https://restapi.amap.com/v5/place/around?location=${center.lat},${center.lng}&radius=${searchRadius}&types=${searchType}&key=${WEB_KEY}"
    let rsp = client.get(url)
    if (rsp.status != 200) {
        hilog.error("Get around pois failed, response status: ${rsp.status}.")
        return
    }
    hilog.info("pois rsp: ${rsp}")
    readBody(rsp.body, pois)
}

private func readBody(body: InputStream, pois: ArrayList<Poi>): Unit {
    let reader = JsonReader(body)
    reader.startObject()
    while (reader.peek() != EndObject) {
        let name = reader.readName()
        match (name) {
            case "pois" => readPois(reader, pois)
            case _ => reader.skip()
        }
    }
    reader.endObject()
}

private func readPois(reader: JsonReader, pois: ArrayList<Poi>): Unit {
    reader.startArray()
    while (reader.peek() != EndArray) {
        var poi = Poi()
        reader.startObject()
        while (reader.peek() != EndObject) {
            let name = reader.readName()
            match (name) {
                case "name" => poi.name = reader.readValue<String>()
                case "location" =>
                    let locationStr = reader.readValue<String>()
                    let mid = locationStr.indexOf(",") ?? throw Exception("Invalid location string!")
                    poi.lng = Float64.parse(locationStr[..mid])
                    poi.lat = Float64.parse(locationStr[mid + 1..])
                case _ => reader.skip()
            }
        }
        reader.endObject()
        pois.append(poi)
    }
    reader.endArray()
}
