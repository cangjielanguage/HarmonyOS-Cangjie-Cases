
export class BaseDataSource<T> implements IDataSource {
  private _listenerList: DataChangeListener[] = [];
  private _dataList: T[]

  constructor(list: T[]) {
    this._dataList = list
  }

  totalCount(): number {
    return this._dataList.length
  }

  getData(index: number): T {
    return this._dataList[index]
  }

  // 该方法为框架侧调用，为LazyForEach组件向其数据源处添加listener监听
  registerDataChangeListener(listener: DataChangeListener): void {
    if (this._listenerList.indexOf(listener) < 0) {
      console.info('add listener');
      this._listenerList.push(listener);
    }
  }

  // 该方法为框架侧调用，为对应的LazyForEach组件在数据源处去除listener监听
  unregisterDataChangeListener(listener: DataChangeListener): void {
    const pos = this._listenerList.indexOf(listener);
    if (pos >= 0) {
      console.info('remove listener');
      this._listenerList.splice(pos, 1);
    }
  }

  // 通知LazyForEach组件需要重载所有子组件
  notifyDataReload(): void {
    this._listenerList.forEach(listener => {
      listener.onDataReloaded();
    })
  }

  // 通知LazyForEach组件需要在index对应索引处添加子组件
  notifyDataAdd(index: number): void {
    this._listenerList.forEach(listener => {
      listener.onDataAdd(index);
    })
  }

  // 通知LazyForEach组件在index对应索引处数据有变化，需要重建该子组件
  notifyDataChange(index: number): void {
    this._listenerList.forEach(listener => {
      listener.onDataChange(index);
    })
  }

  // 通知LazyForEach组件需要在index对应索引处删除该子组件
  notifyDataDelete(index: number): void {
    this._listenerList.forEach(listener => {
      listener.onDataDelete(index);
    })
  }

  // 通知LazyForEach组件将from索引和to索引处的子组件进行交换
  notifyDataMove(from: number, to: number): void {
    this._listenerList.forEach(listener => {
      listener.onDataMove(from, to);
    })
  }

  public insertData(index: number, data: T): void {
    this._dataList.splice(index, 0, data);
    this.notifyDataAdd(index);
  }

  public pushData(data: T): void {
    this._dataList.push(data);
    this.notifyDataAdd(this._dataList.length - 1);
  }

  public pushList(data: T[]): void {
    this._dataList.push(...data);
    this.notifyDataReload();
  }

  public clear(): void {
    this._dataList = []
    this.notifyDataReload()
  }
}
