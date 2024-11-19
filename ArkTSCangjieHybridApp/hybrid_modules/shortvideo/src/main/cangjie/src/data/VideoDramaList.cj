/**
 * Created on 2024/11/19
 */
package ohos_app_cangjie_shortvideo.data
import ohos.base.*
import ohos.component_ndk.*
import ohos.state_manage_ndk.*
import ohos.state_macro_manage_ndk.*

import std.collection.*

import ohos_app_cangjie_shortvideo.model.*
import cj_res_shortvideo.*

public let videoDramaList: Array<VideoDrama> = [
    VideoDrama(
        title: "二十九",
        // cover: @r(app.media.drama_cover1),   //FIXME:混合模式下暂时只能通过绝对路径访问资源
        cover: "/resources/base/media/drama_cover1.jpg",
        category: "言情",
        videoList: [
            VideoData(
                index: 1,
                url: "https://cdn-vod-playlet.wtzw.com/asset/722fc06d21b38137346b3becb69dc77a/play_video/915013be94a102ebce7b108c934bcec4.m3u8",
                description: "详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述"
            ),
            VideoData(
                index: 2,
                url: "https://cdn-vod-playlet.wtzw.com/asset/c0127835e4ed22e0f763b2261311b998/play_video/9087e7364cae6dfb3e2e9cd9190c3544.m3u8",
                description: "啊手动阀手动阀手动阀手动阀手动阀手动阀按时灯笼裤飞机啊螺丝钉咖啡碱埃里克大家奥兰多开始放假啊螺丝钉咖啡碱埃里克阿联迪斯科飞机啊螺丝钉咖啡碱埃里克森的"
            ),
            VideoData(
                index: 3,
                url: "http://pic.jxxw.com.cn/v4/group6/M00/46/78/rBAVFGX7n8-AV-eqALs6PYM30QU262.mp4",
                description: "按时灯笼裤发觉上当了看风景阿拉山口大家案例的是会计法律手段会计法埃里克的时间法律上雕刻技法拉卡拉但是看房间阿里山的空间法律卡里克的时间发了深刻搭街坊拉开圣诞节阿里斯顿看风景阿拉山口大家发了深刻的金发拉萨看得见伐啦上课的技法卢卡斯的机阿里山打开房间阿里山的看风景阿拉山口案例的是会计法律手段会计法螺丝扣搭街坊"
            )
        ]
    ),
    VideoDrama(
        title: "超级战神",
        // cover: @r(app.media.drama_cover2),   //FIXME:混合模式下暂时只能通过绝对路径访问资源
        cover: "/resources/base/media/drama_cover2.jpg",
        category: "都市",
        videoList: [
            VideoData(
                index: 1,
                url: "https://cdn-vod-playlet.wtzw.com/asset/722fc06d21b38137346b3becb69dc77a/play_video/915013be94a102ebce7b108c934bcec4.m3u8",
                description: "详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述详细描述"
            ),
            VideoData(
                index: 2,
                url: "https://cdn-vod-playlet.wtzw.com/asset/c0127835e4ed22e0f763b2261311b998/play_video/9087e7364cae6dfb3e2e9cd9190c3544.m3u8",
                description: "啊手动阀手动阀手动阀手动阀手动阀手动阀按时灯笼裤飞机啊螺丝钉咖啡碱埃里克大家奥兰多开始放假啊螺丝钉咖啡碱埃里克阿联迪斯科飞机啊螺丝钉咖啡碱埃里克森的"
            ),
            VideoData(
                index: 3,
                url: "http://pic.jxxw.com.cn/v4/group6/M00/46/78/rBAVFGX7n8-AV-eqALs6PYM30QU262.mp4",
                description: "按时灯笼裤发觉上当了看风景阿拉山口大家案例的是会计法律手段会计法埃里克的时间法律上雕刻技法拉卡拉但是看房间阿里山的空间法律卡里克的时间发了深刻搭街坊拉开圣诞节阿里斯顿看风景阿拉山口大家发了深刻的金发拉萨看得见伐啦上课的技法卢卡斯的机阿里山打开房间阿里山的看风景阿拉山口案例的是会计法律手段会计法螺丝扣搭街坊"
            )
        ]
    )
]