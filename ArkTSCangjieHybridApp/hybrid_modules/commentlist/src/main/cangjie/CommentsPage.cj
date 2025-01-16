package ohos_app_cangjie_commentlist

import ohos.base.*
import ohos.component.*
import ohos.state_macro_manage.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.hybrid_base.CJPageEntry
import ohos.hybrid_base.HybridComponentBase
import cj_res_commentlist.app
import ohos_app_cangjie_commentlist.data.BaseDataSource
import ohos_app_cangjie_commentlist.data.CommentData
import ohos_app_cangjie_commentlist.data.FAKE_COMMENTS
import ohos.prompt_action.PromptAction
import std.collection.ArrayList
import std.random.*
import std.sort.*

@HybridComponentEntry
@Component
class CommentsPage {
    @State
    var msg: String = "Hello"

    @State
    var showFireworks: Bool = false

    // 用于礼花效果的图标
    let icons: Array<String> = [
        "/resources/base/media/flower.png",
        "/resources/base/media/face_smiling.png",
        "/resources/base/media/star.png",
        "/resources/base/media/label.png"
    ]

    let image = Image("/resource/base/media/flower.png").height(10).width(10)

    @State
    var hotCommentsData: BaseDataSource<CommentData> = BaseDataSource<CommentData>([])

    @State
    var showLatest: Bool = true

    @State
    var showDetail: Bool = false

    @State
    var selectItem: CommentData = CommentData()

    let controller: TabsController = TabsController()

    @State
    var allCommentsData: BaseDataSource<CommentData> = BaseDataSource<CommentData>(sortAllCommonts(false))

    var dialogController: CustomDialogController = CustomDialogController(
        CustomDialogControllerOptions(builder: MyDialog(), alignment: DialogAlignment.Bottom))

    @Builder
    func hotCommentsHeader() {
        Row() {
            Text("热门段评(${hotCommentsData.totalCount()}条)").fontSize(18).fontWeight(FontWeight.Bold)
        }.width(100.percent).height(40).align(Alignment.Center).justifyContent(FlexAlign.Start)
    }

    @Builder
    func allCommentsHeader() {
        Row() {
            Text("全部评论(${FAKE_COMMENTS.size}条)").fontSize(18).fontWeight(FontWeight.Bold)

            SwitchComponent(leftName: "最新", rightName: "最早", selectLeft: showLatest)
        }.width(100.percent).height(40).align(Alignment.Center).justifyContent(FlexAlign.SpaceBetween)
    }

    @Builder
    func buildCommentList(dataSource: BaseDataSource<CommentData>) {
        List(space: 20) {
            ForEach(
                dataSource._dataList,
                itemGeneratorFunc: {
                    item: CommentData, _: Int64 => ListItem() {
                        Row() {
                            // 头像
                            Row() {
                                Image("/resources/base/media/profile_picture.png")
                                    .width(35)
                                    .borderRadius(50)
                                    .height(35)
                            //.onClick() // TODO: 点击跳转到书友主页
                            }.width(15.percent)

                            Column(5) {
                                // 姓名 + level + ...
                                Row() {
                                    Row(2) {
                                        Text(item.name).fontSize(16).fontColor(0x9C9C9C)

                                        Text("Lv${item.level}")
                                            .fontSize(10)
                                            .backgroundColor(0xDE79FF)
                                            .borderRadius(10)
                                            .padding(6)
                                            .fontColor(Color.WHITE)
                                    }

                                    Image("/resources/base/media/more.png")
                                        .width(20)
                                        .height(20)
                                        .onClick({
                                            evt => dialogController.`open`()
                                        })
                                    //.onClick() TODO
                                }
                                    .width(100.percent)
                                    .height(30)
                                    .justifyContent(FlexAlign.SpaceBetween)
                                    .alignItems(VerticalAlign.Center)

                                // 评论内容
                                Column(5) {
                                    Text(item.content)
                                        .width(100.percent)
                                        .fontSize(16)
                                        .maxLines(3)
                                        .textOverflow(TextOverflow.Ellipsis)

                                    // 年月 + 位置 + 回复 + 点赞
                                    Row() {
                                        Row(2) {
                                            Text("${item.time.year}-${item.time.monthValue}")
                                                .fontSize(14)
                                                .fontColor(0xB2B2B2)

                                            Text(" 回复").fontSize(14).fontColor(0x9C9C9C)
                                        } //.width(85.percent) // TODO

                                        // 点赞 + 点赞数量
                                        Row(2) {
                                            Image("/resources/base/media/hand_thumbsup_fill.png")
                                                .height(20)
                                                .width(20)
                                                .onClick(
                                                    {
                                                        event => // 点赞和取消点赞
                                                        AppLog.info("点赞 ${event.windowX} ${event.windowY}")
                                                        Image("/resources/base/media/flower.png")
                                                            .width(15)
                                                            .height(15)
                                                            .position(x: event.windowX, y: event.windowY)
                                                        //.position(x: this.x, y: this.y)
                                                        //.animationStart(animateOpt1)
                                                        //.animationEnd()
                                                    }
                                                )

                                            Text("${item.upvote}").fontSize(14).fontColor(0x9C9C9C).height(14)
                                        } //.width(15.percent) // TODO

                                    }
                                        .height(24)
                                        .width(100.percent)
                                        .align(Alignment.Start) // 明确布局方向为水平
                                        .alignItems(VerticalAlign.Bottom)
                                        .justifyContent(FlexAlign.SpaceBetween)
                                }.align(Alignment.Start) // 明确布局方向为水平
                                    //.onClick() // TODO: 点击此区域可以回复本条评论， 点击点赞图标除外
                                    .width(100.percent)

                                // 回复列表
                                Column() {
                                    List() {
                                        // TODO 如果没有回复或者回复数量超过3个需要另行处理
                                        ForEach(
                                            ArrayList<CommentData>(item.replyList ?? []),
                                            itemGeneratorFunc: {
                                                replay: CommentData, _: Int64 => ListItem() {
                                                    Text() {
                                                        Span(replay.name).fontColor(Color.GRAY)
                                                        //.onClick() // TODO 点击跳转到书友主页
                                                        if (let Some(to) <- replay.to) {
                                                            Span(" 回复 ").fontColor(Color.BLACK)

                                                            Span(to).fontColor(Color.GRAY)
                                                            //.onClick() // TODO 点击跳转到书友主页
                                                        }
                                                        Span(":").fontColor(Color.GRAY)
                                                        Span(replay.content) // 回复内容
                                                            .fontColor(Color.BLACK)
                                                    }
                                                        .width(100.percent)
                                                        .maxLines(2)
                                                        .fontSize(12)
                                                        .lineHeight(16)
                                                        .lineHeight(20)
                                                        .textOverflow(TextOverflow.Ellipsis)
                                                }
                                            }
                                        )
                                    }.scrollBar(BarState.Off) // List                                    )
                                } // Column
                                    .backgroundColor(0xEFEFEF)
                                    .width(100.percent)
                                    .borderRadius(10)
                                    .onClick(
                                        {
                                            _ =>
                                            // 修改ID
                                            selectItem = item
                                            controller.changeIndex(1)
                                        }
                                    )
                            //.bindSheet(this.showDetail, buildDetailComment, options: SheetOptions(onDisappear: {=> this.showDetail = false}) )
                            //.bindSheet(this.showDetail, CommentsDetailPage(),)
                            }.backgroundColor(Color.TRANSPARENT).width(85.percent)
                        }.alignItems(VerticalAlign.Top)
                    }
                }
            )
        }.scrollBar(BarState.Off) // 不显示滚动条
    }

    @Builder
    func buildDetailComment() {
        Column() {
            // 标题
            Row() {
                Image("/resources/base/media/icon_left.png")
                    .width(20)
                    .height(20)
                    .onClick({
                        _ => controller.changeIndex(0)
                    })

                Text('评论详情').fontSize(16)

                Image("/resources/base/media/more.png")
                    .width(20)
                    .height(20)
                    .onClick({
                        evt => dialogController.`open`()
                    })
            }.width(100.percent).justifyContent(FlexAlign.SpaceBetween).padding(top: 16, bottom: 16, left: 20, right: 20
            )
            Scroll() {
                Column() {
                    // 主评论
                    Column(5) {
                        // 头像 id level 关注
                        Row() {
                            Row() {
                                Row(){
                                Image("/resources/base/media/profile_picture.png")
                                    .width(30)
                                    .height(30)
                                    .borderRadius(50)
                                    }.width(40).height(40)
                                Text(selectItem.name).fontSize(14).fontColor(0x9C9C9C)

                                Text("Lv${selectItem.level}")
                                    .fontSize(10)
                                    .backgroundColor(0xDE79FF)
                                    .borderRadius(10)
                                    .padding(6)
                                    .fontColor(Color.WHITE)
                            }
                            Row() {
                                Text(" + 关注 ").fontSize(10).fontColor(0xFA8C53)
                            }
                                .borderRadius(10)
                                .borderWidth(1)
                                .backgroundColor(Color.TRANSPARENT)
                                .borderColor(0xFA8C53)
                                .height(16)
                        }.height(40).width(90.percent).justifyContent(FlexAlign.SpaceBetween).align(Alignment.Start)
                        // 详细评论内容
                        Text(selectItem.content).fontSize(16).width(90.percent)

                        // 时间 + 点赞
                        Row() {
                            Row() {
                                Text("${selectItem.time.year}-${selectItem.time.monthValue}")
                                    .fontSize(14)
                                    .fontColor(0xB2B2B2)
                            } //.width(85.percent) // TODO

                            // 点赞 + 点赞数量
                            Row(2) {
                                Image("/resources/base/media/hand_thumbsup_fill.png")
                                    .height(20)
                                    .width(20)
                                    .onClick(
                                        {
                                            event => // 点赞和取消点赞
                                            AppLog.info("点赞 ${event.windowX} ${event.windowY}")
                                            Image("/resources/base/media/flower.png")
                                                .width(15)
                                                .height(15)
                                                .position(x: event.windowX, y: event.windowY)
                                            //.position(x: this.x, y: this.y)
                                            //.animationStart(animateOpt1)
                                            //.animationEnd()
                                        }
                                    )

                                Text("${selectItem.upvote}").fontSize(14).fontColor(0x9C9C9C).height(14)
                            } //.width(15.percent) // TODO

                        }
                            .height(30)
                            .width(90.percent)
                            .align(Alignment.Start) // 明确布局方向为水平
                            .alignItems(VerticalAlign.Center)
                            .justifyContent(FlexAlign.SpaceBetween)
                    }.width(90.percent)
                    //分割线
                    Divider().strokeWidth(8).color(0xF8F8F8).width(100.percent)

                    // 回复列表
                    // title
                    Row() {
                        Text("回复(${(selectItem.replyList ?? []).size}条)")
                            .fontSize(16)
                            .fontColor(Color.BLACK)
                            .height(40)
                        //Row(){}
                    }
                        .height(40)
                        .width(90.percent)
                        .align(Alignment.Start)
                        .alignItems(VerticalAlign.Bottom)
                        .justifyContent(FlexAlign.SpaceBetween)

                    List(space: 10) {
                        ForEach(
                            ArrayList<CommentData>(selectItem.replyList ?? []),
                            itemGeneratorFunc: {
                                replay: CommentData, _: Int64 => ListItem() {
                                    Row() {
                                        // 头像
                                        Row() {
                                            Image("/resources/base/media/profile_picture.png")
                                                .width(35)
                                                .height(35)
                                                .borderRadius(50)
                                        //.onClick() // TODO: 点击跳转到书友主页
                                        }.width(15.percent)
                                        Column(6) {
                                            Row() {
                                                Row() {
                                                    // id + level + more
                                                    Text(replay.name).fontSize(14).fontColor(0x9C9C9C)

                                                    Text("Lv${replay.level}")
                                                        .fontSize(10)
                                                        .backgroundColor(0xDE79FF)
                                                        .borderRadius(10)
                                                        .padding(6)
                                                        .fontColor(Color.WHITE)
                                                }

                                                Image("/resources/base/media/more.png") // 举报
                                                    .width(20)
                                                    .height(20)
                                                    .onClick({
                                                        evt => dialogController.`open`()
                                                    })
                                            }
                                                .width(100.percent)
                                                .align(Alignment.Start)
                                                .alignItems(VerticalAlign.Bottom)
                                                .justifyContent(FlexAlign.SpaceBetween)

                                            // 内容
                                            Text() {
                                                if (replay.to.isSome() && replay.to != selectItem.name) {
                                                    Span("@${replay.to.getOrThrow()}").fontColor(Color.BLUE)
                                                }
                                                Span(replay.content).fontColor(Color.BLACK)
                                            }.width(100.percent).fontSize(14).lineHeight(20)

                                            // 年月 + 位置 + 回复 + 点赞
                                            Row() {
                                                Row(2) {
                                                    Text("${replay.time.year}-${replay.time.monthValue}")
                                                        .fontSize(14)
                                                        .fontColor(0xB2B2B2)

                                                    Text(" 回复").fontSize(14).fontColor(0x9C9C9C)
                                                } //.width(85.percent) // TODO

                                                // 点赞 + 点赞数量
                                                Row(2) {
                                                    Image("/resources/base/media/hand_thumbsup_fill.png")
                                                        .height(20)
                                                        .width(20)
                                                        .onClick(
                                                            {
                                                                event => // 点赞和取消点赞
                                                                AppLog.info("点赞 ${event.windowX} ${event.windowY}")
                                                                Image("/resources/base/media/flower.png")
                                                                    .width(15)
                                                                    .height(15)
                                                                    .position(x: event.windowX, y: event.windowY)
                                                                //.position(x: this.x, y: this.y)
                                                                //.animationStart(animateOpt1)
                                                                //.animationEnd()
                                                            }
                                                        )

                                                    Text("${replay.upvote}")
                                                        .fontSize(14)
                                                        .fontColor(0x9C9C9C)
                                                        .height(14)
                                                } //.width(15.percent) // TODO

                                            }
                                                .height(24)
                                                .width(100.percent)
                                                .align(Alignment.Start) // 明确布局方向为水平
                                                .alignItems(VerticalAlign.Bottom)
                                                .justifyContent(FlexAlign.SpaceBetween)
                                        }.width(85.percent)
                                    }.alignItems(VerticalAlign.Top)
                                }
                            }
                        )
                    }.width(90.percent)
                }
            }.height(80.percent).scrollBar(BarState.Off)
            // 评论输入框
            Row() {
                Image("/resources/base/media/pencil_line_1.png").width(10.percent)

                TextArea(placeholder: "回复${selectItem.name}")
                    .width(80.percent)
                    .placeholderColor(Color.GRAY)
                    .onBlur({
                        =>
                    // TODO： 键盘消失
                    })

                Image("/resources/base/media/face_smiling.png").width(10.percent)
            }.height(60).alignItems(VerticalAlign.Center).justifyContent(FlexAlign.Center)
        }.width(100.percent).height(100.percent).backgroundColor(Color.WHITE).onClick(
            {evt =>
                // Image("/resource/base/media/flower.png").height(10).width(10)
            }
        )
    }

    @Builder
    func buildCommentListMain() {
        Column {
            // Header
            Row() {
                Image("/resources/base/media/icon_down.png")
                    .width(20)
                    .height(20)
                    .onClick(
                        {
                            evt =>
                            AppLog.info("tjl > onClick: hideCommentList")
                            let jsFunc = g_jsFunctionMap.get("hideCommentList")
                            jsFunc?.call()
                        }
                    )

                Row() {
                    Text('本书更多讨论 >')
                        .fontSize(12)
                        .onClick({
                            evt =>
                            // 跳转到小说的讨论页面
                            AppLog.info("tjl > TODO：跳转到小说的讨论页面")
                        })
                        .margin(8)
                }.backgroundColor(0xF6F6F6).borderRadius(20)
            }.width(100.percent).justifyContent(FlexAlign.SpaceBetween).padding(top: 16, bottom: 16, left: 20, right: 20
            )

            // Banner（TODO：换成图片）
            Row() {
                Text("2024 年度报告").fontSize(24).fontWeight(FontWeight.Bold).fontColor(0x33CEFF)
            }
                .height(40)
                .width(100.percent)
                .backgroundColor(0xFFD233)
                .alignItems(VerticalAlign.Center)
                .justifyContent(FlexAlign.Center)
                .margin(bottom: 20)

            List(space: 20) {
                if (hotCommentsData.totalCount() > 0) {
                    ListItemGroup(ListItemGroupParams(header: {=> bind(hotCommentsHeader, this)()})) {
                        buildCommentList(hotCommentsData)
                    }
                }

                ListItemGroup(ListItemGroupParams(header: {=> bind(allCommentsHeader, this)()})) {
                    if (showLatest) {
                        //sortAllCommonts(showLatest)
                        buildCommentList(BaseDataSource<CommentData>(sortAllCommonts(showLatest)))
                    } else {
                        //sortAllCommonts(showLatest)
                        buildCommentList(BaseDataSource<CommentData>(sortAllCommonts(showLatest)))
                    }
                }
            }.margin(left: 10, right: 10).layoutWeight(1).scrollBar(BarState.Off)

            // 评论输入框
            Row() {
                Image("/resources/base/media/pencil_line_1.png").width(10.percent)

                TextArea(placeholder: "发条评论吧~").width(80.percent).placeholderColor(Color.GRAY).onBlur({
                    =>
                // TODO： 键盘消失
                })

                Image("/resources/base/media/face_smiling.png").width(10.percent)
            }.height(60).alignItems(VerticalAlign.Center).justifyContent(FlexAlign.Center)
        }.width(100.percent).height(100.percent).backgroundColor(Color.WHITE)
    }

    public func build() {

        Tabs(controller) { // 暂时不清楚怎么进行页面跳转，用Tabs 偷懒
            TabContent() {
                buildCommentListMain()
            }
            TabContent() {
                buildDetailComment()
            }
        }.barHeight(0).scrollable(false) // 不显示 bar
    }
}

@Component
public class SwitchComponent {
    var leftName: String
    var rightName: String

    @Link
    var selectLeft: Bool

    @State
    var translateX: Float64 = 0.0

    var totalWidth: Int64 = 100
    var totalHeight: Int64 = 26

    func build() {
        Stack(Alignment.Start) {
            // backgroud
            Row() {
                
            }.width(totalWidth).height(totalHeight).backgroundColor(0xF1F1F1).borderRadius(16)
            //            .borderWidth(1)
            //            .borderColor(Color.GRAY)

            // selected background
            Row() {
                
            }
                .backgroundColor(Color.WHITE)
                .borderRadius(16)
                .width(totalWidth / 2)
                .height(totalHeight)
                .translate(x: translateX)
                .borderWidth(1)
                .borderColor(0xEAEAEA)

            // Text
            Row() {
                Text(leftName)
                    .fontSize(13)
                    .fontColor(if (selectLeft) {
                        Color.BLACK
                    } else {
                        Color(0x5D5D5D)
                    })
                    .onClick(
                        {
                            evt =>
                            selectLeft = true
                            animateTo(AnimateParam(duration: 300, curve: Curve.EaseOut)) {
                                translateX = 0.0
                            }
                        }
                    )

                Text(rightName)
                    .fontSize(13)
                    .fontColor(if (!selectLeft) {
                        Color.BLACK
                    } else {
                        Color(0x5D5D5D)
                    })
                    .onClick(
                        {
                            evt =>
                            selectLeft = false
                            animateTo(AnimateParam(duration: 300, curve: Curve.EaseOut)) {
                                translateX = Float64(totalWidth) / 2.0
                            }
                        }
                    )
            }.width(totalWidth).justifyContent(FlexAlign.SpaceAround)
        }
    }
}

public func sortAllCommonts(latest: Bool): Array<CommentData> {
    if (latest) {
        let data = FAKE_COMMENTS
        stableSort<CommentData>(
            FAKE_COMMENTS,
            {
                a, b => if (a.time > b.time) {
                    return Ordering.GT
                } else if (a.time < b.time) {
                    return Ordering.LT
                } else {
                    return Ordering.EQ
                }
            }
        )
    } else {
        let data = FAKE_COMMENTS
        stableSort<CommentData>(
            FAKE_COMMENTS,
            {
                a, b => if (a.time > b.time) {
                    return Ordering.LT
                } else if (a.time < b.time) {
                    return Ordering.GT
                } else {
                    return Ordering.EQ
                }
            }
        )
    }
    FAKE_COMMENTS
}
