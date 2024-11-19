/**
 * Created on 2024/11/19
 */
package ohos_app_cangjie_shortvideo.model
import ohos.base.*
import ohos.state_macro_manage_ndk.*

import std.collection.*

import cj_res_shortvideo.*

public class VideoDrama {
    public VideoDrama(
        public let title!: String = '',
        //public let cover!: CJResource = @r(app.media.drama_cover1),   //FIXME:混合模式下暂时只能通过绝对路径访问资源
        public let cover!: String = '',
        public let category!: String = '',
        public let videoList!: Array<VideoData> = Array()
    ) {}
}

public class VideoDramaSource <: BaseDataSource<VideoDrama> {
    public init(list: Array<VideoDrama>) {
        super(ArrayList<VideoDrama>(list))
    }
}