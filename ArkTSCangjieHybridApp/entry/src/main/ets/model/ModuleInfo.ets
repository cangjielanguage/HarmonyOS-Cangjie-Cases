export class ModuleInfo {
  // 首页列表图片
  imageSrc: ResourceStr;

  // 模块标题
  title: string;

  // 详细描述
  descritpion: string;

  // 路由信息，自动生成路由时，在自定义装饰器中AppRouter中配置的参数，使用新版本自动路由时需要添加此参数，用于动态路由的跳转。使用规则：模块名/需要加载的自定义组件名，如addressexchange/AddressExchangeView
  appUri: string;

  constructor(imageSrc: ResourceStr, title: string, descritpion: string, appUri: string) {
    this.imageSrc = imageSrc
    this.title = title
    this.descritpion = descritpion
    this.appUri = appUri
  }

  static default() {
    return new ModuleInfo($r("app.media.startIcon"), '', '', '')
  }
}