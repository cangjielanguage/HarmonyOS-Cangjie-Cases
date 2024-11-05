/**
 * Created on 2024/9/9
 */
package ohos_app_cangjie_entry.data

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import cj_res_entry.*

import functionalscenes.model.SceneModuleInfo

// FIXME：仓颉暂不支持动态加载能力，需要提前import要加载的Page
import customtabbar.view.CustomTabBarPage
import addressexchange.view.AddressExchangeView
import modalwindow.ModalWindowView
import secondarylinkage.SecondaryLinkageExample
import pendingitems.pages.ToDoList

public let waterFlowData: Array<SceneModuleInfo> = [
    SceneModuleInfo(imageSrc: @r(app.media.custom_tabbar), name: "自定义TabBar页签", appUri: "CustomTabBarPage", category: "UI布局", ratingNumber: 1),
    SceneModuleInfo(imageSrc: @r(app.media.address_exchange), name: "地址交换动画", appUri: "AddressExchangeView", category: "动效", ratingNumber: 2),
    SceneModuleInfo(imageSrc: @r(app.media.modal_window), name: "全屏登录页面", appUri: "ModalWindowView", category: "UI布局", ratingNumber: 1),
    SceneModuleInfo(imageSrc: @r(app.media.secondary_linkage), name: "列表二级联动", appUri: "SecondaryLinkageExample", category: "UI布局", ratingNumber: 1),
    SceneModuleInfo(imageSrc: @r(app.media.todo_list), name: "列表编辑", appUri: "ToDoList", category: "UI布局", ratingNumber: 1)
]