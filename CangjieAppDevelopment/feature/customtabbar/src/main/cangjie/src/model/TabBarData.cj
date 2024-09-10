/**
 * Created on 2024/9/9
 */
package customtabbar.model

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.*
internal import cj_res_customtabbar.*

public let TABINFO: Array<TabBarDataType> = [
    TabBarDataType(0, "首页", @r(app.media.custom_tab_home_selected), @r(app.media.custom_tab_home)),
    TabBarDataType(1, "新品", @r(app.media.custom_tab_new_selected), @r(app.media.custom_tab_new)),
    TabBarDataType(2, "社区", @r(app.media.custom_tab_community_selected), @r(app.media.custom_tab_community)),
    TabBarDataType(3, "购物车", @r(app.media.custom_tab_cart_selected), @r(app.media.custom_tab_cart)),
    TabBarDataType(4, "我的", @r(app.media.custom_tab_user_selected), @r(app.media.custom_tab_user))
]