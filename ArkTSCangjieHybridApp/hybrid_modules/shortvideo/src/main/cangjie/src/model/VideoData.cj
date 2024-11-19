/**
 * Created on 2024/11/19
 */
package ohos_app_cangjie_shortvideo.model

import std.collection.*

public class VideoData {
    public VideoData(
        public let index!: Int64 = 0,
        public let url!: String = '',
        public let description!: String = ''
    ) {}
}

public class VideoDataSource <: BaseDataSource<VideoData> {
    public init(list: Array<VideoData>) {
        super(ArrayList<VideoData>(list))
    }
}