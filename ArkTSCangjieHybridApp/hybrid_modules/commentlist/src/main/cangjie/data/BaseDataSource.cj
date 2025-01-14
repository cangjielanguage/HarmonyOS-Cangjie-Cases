/**
 * Created on 2025/1/13
 */
package ohos_app_cangjie_commentlist.data

import ohos.component.*
import std.collection.*

public open class BaseDataSource<T> <: IDataSource<T> {
    private let _listenerList: ArrayList<DataChangeListener> = ArrayList()
    private let _dataList: ArrayList<T>

    public init(list: Array<T>) {
        _dataList = ArrayList(list)
    }

    public init(list: ArrayList<T>) {
        _dataList = list
    }

    public override func totalCount(): Int64 {
        return _dataList.size
    }

    public override func getData(index: Int64): T {
        return _dataList[index]
    }

    // 该方法为框架侧调用，为LazyForEach组件向其数据源处添加listener监听
    public override func onRegisterDataChangeListener(listener: DataChangeListener): Unit {
        for (item in _listenerList) {
            if (refEq(item, listener)) {
                return
            }
        }
        this._listenerList.append(listener)
    }

    // 该方法为框架侧调用，为对应的LazyForEach组件在数据源处去除listener监听
    public override func onUnregisterDataChangeListener(listener: DataChangeListener): Unit {
        var index = 0
        while (index < _listenerList.size) {
            let item = _listenerList[index]
            if (refEq(item, listener)) {
                _listenerList.remove(index)
            } else {
                index++
            }
        }
    }

    // 通知LazyForEach组件需要重载所有子组件
    public func notifyDataReload(): Unit {
        for (item in _listenerList) {
            item.onDataReloaded()
        }
    }

    // 通知LazyForEach组件需要在index对应索引处添加子组件
    public func notifyDataAdd(index: Int64): Unit {
        for (item in _listenerList) {
            item.onDataAdd(index)
        }
    }

    // 通知LazyForEach组件在index对应索引处数据有变化，需要重建该子组件
    public func notifyDataChange(index: Int64): Unit {
        for (item in _listenerList) {
            item.onDataChange(index)
        }
    }

    // 通知LazyForEach组件需要在index对应索引处删除该子组件
    public func notifyDataDelete(index: Int64): Unit {
        for (item in _listenerList) {
            item.onDataDelete(index)
        }
    }

    // 通知LazyForEach组件将from索引和to索引处的子组件进行交换
    public func notifyDataMove(from: Int64, to: Int64): Unit {
        for (item in _listenerList) {
            item.onDataMove(from, to)
        }
    }

    public func insertData(index: Int64, data: T): Unit {
        _dataList.insert(index, data)
        notifyDataChange(index)
    }

    public func pushData(data: T): Unit {
        _dataList.append(data)
        notifyDataAdd(_dataList.size - 1)
    }

    public func pushData(list: Collection<T>): Unit {
        _dataList.appendAll(list)
        this.notifyDataReload()
    }

    public func clear(): Unit {
        _dataList.clear()
        this.notifyDataReload()
    }
}