/**
 * Created on 2024/11/14
 */
package ohos_app_cangjie_entry

import ohos.state_macro_manage_ndk.*
//import ohos.base.*

public class DataSource<T> <: IDataSource<T> {
    public var listenerOp: ?DataChangeListener = None
    var data: Array<T>

    public init(data: Array<T>) {
        this.data = data
    }
    public func totalCount(): Int64 {
        data.size
    }
    public func getData(index: Int64): T {
        data[index]
    }
    public func setDataAndNotify(data: Array<T>) {
        this.data = data
        notifyChange()
    }
    public func onRegisterDataChangeListener(listener: DataChangeListener): Unit {
        listenerOp = listener
    }
    public func onUnregisterDataChangeListener(listener: DataChangeListener): Unit {
        listenerOp = None
    }
    public func notifyChange(): Unit {
        listenerOp?.onDataReloaded() ?? throw Exception("Internal Error, DataSource listener is None.")
    }
}


@CustomDialog
class PlaceDialog {
    var controller: Option<CustomDialogController> = Option.None

    func build() {
        Column() {
            List() {
                LazyForEach(DataSource<(String, String)>(PLACES), itemGeneratorFunc: { place, idx =>
                    ListItem() {
                        Text(place[0])
                            .width(100.percent)
                            .height(50)
                            .textAlign(TextAlign.Center)
                    }.onClick{ _ =>
                        searchType = place[1]
                        spawn {
                            let page = mainPage ?? throw Exception("Internal Error, mainPage is None.")
                            getAroundPois(center, page.client, page.pois)
                            page.poisDS.setDataAndNotify(page.pois.toArray())
                            spawn(Main) {
                                setMarkersCb(page.pois)
                            }
                        }
                        controller?.close()
                     }
                })
            }
        }
    }
}

@CustomDialog
class DistanceDialog {
    var controller: Option<CustomDialogController> = Option.None

    func build() {
        Column() {
            List() {
                LazyForEach(DataSource<(String)>(RADIUS), itemGeneratorFunc: { radius, idx =>
                    ListItem() {
                        Text(radius)
                            .width(100.percent)
                            .height(50)
                            .textAlign(TextAlign.Center)
                    }.onClick{ _ =>
                        searchRadius = radius
                        spawn {
                            let page = mainPage ?? throw Exception("Internal Error, mainPage is None.")
                            getAroundPois(center, page.client, page.pois)
                            page.poisDS.setDataAndNotify(page.pois.toArray())
                            spawn(Main) {
                                setMarkersCb(page.pois)
                            }
                        }
                        controller?.close()
                    }
                })
            }
        }
    }
}