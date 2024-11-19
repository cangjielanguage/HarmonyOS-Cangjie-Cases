/**
 * Created on 2024/11/20
 */
package ohos_app_cangjie_shortvideo.view

import ohos.base.*
import ohos.hybrid_base.*
import ohos.component_ndk.* //FIXME: UI合一之后，需要修改为非 _ndk 的包
import ohos.state_manage_ndk.*
import ohos.state_macro_manage_ndk.*
import ohos.concurrency.*

import std.time.*
import std.sync.*

import cj_res_shortvideo.*
import ohos_app_cangjie_shortvideo.model.*

@Component
public class VideoPlayer {
    @Prop @Watch[onIndexChange] var curIndex: Int64 // FIXME：差异点，ArkTS 的 @Prop 变量可以有默认值，仓颉不能有
    var index: Int64
    let item: VideoData
    @State var isPlaying: Bool = true
    @State var isOpacity: Bool = false
    @State var isPrepared: Bool = false
    @State var isSeeking: Bool = false
    @State var currentTime: Int64 = 0
    @State var currentTimeString: String = "00:00"
    @State var durationTime: Int64 = 0
    @State var durationTimeString: String = "00:00"
    @State var seekTimeString: String = "00:00"
    private var duration: Int64 = 0
    private var surfaceID: String = ""
//    private let xComponentController = XComponentController()   // FIXME：仓颉需要支持 XComponentController 类型
//    private let avPlayer: ?AVPlayer = Option.None   // FIXME：仓颉需要支持 AVPlayer 类型
    @Link var firstFlag: Bool
    let title: String

    //倍数设置相关
    @State var isShowSpeedSheet: Bool = false;
    @State var speedIndex: Int64 = 1
//    @State var speedValue: PlaybackSpeed = PlaybackSpeed.SPEED_FORWARD_1_00_X   //FIXME：仓颉需要支持 PlaybackSpeed 枚举
    @State var speedStr: String = "倍数"

    //简介相关
    @State var showMore: Bool = false

    //收藏相关
    @State var isStar: Bool = false

    //长按相关
    @State var isLongPress: Bool = false

    //定时器
    var timer: ?Timer = Option.None

    func onIndexChange(): Unit {
        if (curIndex != index) {
            pause()
            isOpacity = false
            isPlaying = false
        } else {
            timer?.cancel()
            timer = Timer.repeat(
                0 * Duration.millisecond,
                100 * Duration.millisecond,
                { =>
                    launch{
                        if (isPrepared) {
                            timer?.cancel()
                            isPlaying = true
                            isOpacity = true
                            play()
                        }
                    }
                })
        }
    }

    // FIXME：混合模式下还不支持 aboutToDisappear
//    protected override func aboutToDisappear(): Unit {
//        AppLog.info("[VidePlayer-CJ] aboutDisappear: this.curIndex = ${curIndex}, this.index = ${index}")
//        if (let Some(player) <- avPlayer) {
//            player.offTimeUpdate()
//            player.offSeekDone()
//            player.offSpeedDone()
//            player.offError()
//            player.offStateChange()
//            player.release()
//        }
//    }

    func build() {
        Column() {
            Stack(Alignment.TopEnd) {
                Stack(Alignment.Bottom) {
                    Stack() {
                        if (!isPlaying) {
                            // Image(@r(app.media.shortvideo_pause)) //FIXME：仓颉混合模式暂不支持 @r 访问资源
                            Image("/resources/base/media/shortvideo_pause.png")
                                .width(50)
                                .height(50)
                                .zIndex(2)
                                .onClick({ event =>
                                    iconOnClick()
                                })
                        }
                        Column() {
                            //FIXME：仓颉需要支持 XComponent 组件，此处用 Column 占位
                            Column() {

                            }
                            .width(100.percent)
                            .height(100.percent)
//                            XComponent(
//                                id: "",
//                                `type`: XComponentType.SURFACE,
//                                controller: xComponentController
//                            )
//                            .onLoad({ =>
//                                surfaceID = xComponentController.getXComponentSurfaceId()
//                                initAVPlayer()
//                            })
//                            .width(100.percent)
//                            .height(100.percent)
                        }
                        .zIndex(1)
                        .onClick({ event =>
                            iconOnClick()
                        })
                    }

                    // 视频简介
                    this.buildDescriptionSwiper()

                    // 进度条拖动
                    this.buildSlider()
                }
                .width(100.percent)
                .height(100.percent)
                .backgroundColor(Color.BLACK)

                if(!isLongPress) {
                    Row(5) {
                        // Image(@r(app.media.shortvideo_speed))   //FIXME：仓颉混合模式暂不支持@r访问资源
                        Image("/resources/base/media/shortvideo_speed.png")
                            .width(18)
                            .height(18)
                        Text(this.speedStr)
                            .fontColor(Color.WHITE)
                            .fontSize(16)
                    }
                    .onClick({ event =>
                        isShowSpeedSheet = true
                    })
//                    .bindSheet( //FIXME：仓颉需要支持 bindSheet
//                        isShowSpeedSheet,
//                        buildSpeedSheet,
//                        options: SheetOptions(
//                            height: 260,
//                            backgroundColor: Color.WHITE
//                        )
//                    )
                    .margin(top: 40, right: 10)
                }
            }
        }
        .width(100.percent)
        .height(100.percent)
    }

    @Builder
    func buildDescriptionSwiper() {
        Swiper() {
            Column() {}
            Column() {
                if (!isSeeking && !isLongPress) {
                    Row() {
                        Column(10) {
                            Text(title)
                                .fontColor(Color.WHITE)
                                .fontSize(18)
                                .fontWeight(FontWeight.Bold)
                            Text("第${item.index}集 | ${item.description}")
                                .fontColor(Color.WHITE)
                                .maxLines(if (showMore) { 10 } else { 2 })
                                .textOverflow(TextOverflow.Ellipsis)
                            Row() {
                                if (showMore) {
                                    Text("收起")
                                        .fontColor(Color.WHITE)
                                        .onClick({ event =>
                                            showMore = false
                                        })
                                } else {
                                    Text("展开")
                                        .fontColor(Color.WHITE)
                                        .onClick({ event =>
                                            showMore = true
                                        })
                                }
                            }
                            .width(100.percent)
                            .justifyContent(FlexAlign.End)
                        }
                        .alignItems(HorizontalAlign.Start)
                        .width(75.percent)

                        Blank().width(5.percent)

                        Column(60) {
                            Column(10) {
                                Image(
                                    if (isStar) {
                                        // @r(app.media.shortvideo_star_yellow)    //FIXME：仓颉混合模式暂不支持@r访问资源
                                        "/resources/base/media/shortvideo_star_yellow.png"
                                    } else {
                                        // @r(app.media.shortvideo_star)   //FIXME：仓颉混合模式暂不支持@r访问资源
                                        "/resources/base/media/shortvideo_star.png"
                                    })
                                    .width(36)
                                    .height(36)
                                Text(if (isStar) { "已追剧" } else { "追剧" })
                                    .fontColor(Color.WHITE)
                                    .fontSize(14)
                            }
                            .onClick({event =>
                                isStar = !isStar
                            })

                            Row() {
                                Text("选集")
                                    .fontColor(Color.WHITE)
                                    .fontSize(14)

                                // Image(@r(app.media.shortvideo_top_arrow))    //FIXME：仓颉混合模式暂不支持@r访问资源
                                Image("/resources/base/media/shortvideo_top_arrow.png")
                                    .width(14)
                                    .height(14)
                            }
                            .backgroundColor(Color.GRAY)
                            .padding(top: 10, bottom: 10, left: 20, right: 20)
                            .borderRadius(20)
                        }
                        .width(20.percent)
                    }
                    .alignItems(VerticalAlign.Bottom)
                }
            }
            .padding(bottom: 40)
            .width(100.percent)
            .height(100.percent)
            .justifyContent(FlexAlign.End)
//            .linearGradient(angle: 180, colors: [(Color.TRANSPARENT, 0.5), (Color(0x4D000000), 1.0)]) // FIXME：仓颉混合模式需要支持渐变色

        }
        .vertical(false)
        .indicator(false)
        .autoPlay(false)
        .loop(false)
        .index(1)
        .onClick({ event =>
            iconOnClick()
        })
//        .gesture( //FIXME：仓颉需要支持手势处理
//            LongPressGesture(duration: 200)
//                .onAction({event: GestureEvent =>
//                    isLongPress = true
//                    setSpeed(PlaybackSpeed.SPEED_FORWARD_2_00_X)
//                })
//                .onAcitonEnd({event: GestureEvent =>
//                    isLongPress = true
//                    setSpeed(speedValue)
//                })
//                .onActionCancel({ =>
//                    isLongPress = true
//                    setSpeed(speedValue)
//                })
//        )
    }

    @Builder
    func buildSlider() {
        Column() {
            if (isSeeking) {
                Row(10) {
                    Text(seekTimeString)
                        .fontSize(20.vp)
                        .fontColor(Color.WHITE)
                        .margin(left: 2.vp)
                    Text("/")
                        .fontColor(Color.GRAY)
                    Text(durationTimeString)
                        .fontSize(20.vp)
                        .fontColor(Color.GRAY)
                        .margin(left: 2.vp)
                }
            }

            if (isLongPress) {
                Row(10) {
                    Text("2倍数快进中 >>")
                        .fontSize(20)
                        .fontColor(Color.WHITE)
                }.padding(bottom: 30)
            }
//            Slider(   //FIXME：仓颉需要支持 Slider
//                value: Float64(currentTime),
//                step: 1.0,
//                min: 0.0,
//                max: Float64(durationTime),
//                style: SliderStyle.OutSet
//            )
//                .blockColor(Color.WHITE)
//                .width(95.percent)
//                .trackColor(Color.GRAY)
//                .selectedColor(Color.WHITE)
//                .showSteps(false)
//                .showTips(false)
//                .trackThickness(if (isSeeking) { 10 } else { 4 })
//                .blockSize(
//                    width: if (isSeeking) { 16 } else { 8 },
//                    height: if (isSeeking) { 16 } else { 8 }
//                )
//                .onChange({value: Int64, mode: SliderChangeMode =>
//                    sliderOnChange(value, mode)
//                })
        }
        .zIndex(2)
        .width(100.percent)
    }

    @Builder
    func buildSpeedSheet() {
        Flex(FlexParams(direction: FlexDirection.Column, justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center)) {
            Text("倍数设置")
                .fontColor(Color.BLACK)
                .fontSize(20)
                .fontWeight(FontWeight.Bold)

            Column(10) {
//                Slider( //FIXME：仓颉需要支持 Slider
//                    value: this.speedIndex,
//                    step: 1.0,
//                    min: 0.0,
//                    max: 4.0,
//                    styel: SliderStyle.InSet
//                )
//                    .showSteps(true)
//                    .blockColor(Color.WHITE)
//                    .trackColor(Color(0xF1F1F1))
//                    .selectedColor(Color(0xFFC000))
//                    .stepColor(Color.GRAY)
//                    .trackThickness(40)
//                    .onChange({ value: Int64, mode: SliderChangeMode =>
//                        this.changeSpeed(value, mode)
//                    })
                Flex(FlexParams(justifyContent: FlexAlign.SpaceBetween)) {
                    Text("0.75x").fontSize(14).fontColor(Color.GRAY)
                    Text("1.0x").fontSize(14).fontColor(Color.GRAY)
                    Text("1.5x").fontSize(14).fontColor(Color.GRAY)
                    Text("1.75x").fontSize(14).fontColor(Color.GRAY)
                    Text("2.0x").fontSize(14).fontColor(Color.GRAY)
                }
            }
            .width(90.percent)

            Divider()
                .width(100.percent)

            Text("关闭")
                .fontColor(Color.BLACK)
                .fontSize(20)
                .onClick({event =>
                    isShowSpeedSheet = false
                })
        }
        .padding(top: 30, bottom: 30)
        .width(100.percent)
        .height(100.percent)
    }

    func iconOnClick(): Unit {
        if (isPlaying) {
            pause()
            isPlaying = false
            isOpacity = false
            return
        }
        if (isPrepared) {
            timer?.cancel()
            timer = Timer.repeat(
                0 * Duration.millisecond,
                100 * Duration.millisecond,
                { =>
                    launch{
                        if (isPrepared) {
                            timer?.cancel()
                            isPlaying = true
                            isOpacity = true
                            play()
                        }
                    }
                })
        }
    }

    func changeSpeed(value: Int64, mode: SliderChangeMode) {
        AppLog.info("[VideoPlayer-CJ] changeSpeed value = ${value}")
        speedIndex = value
//        match(value) {    //FIXME：仓颉需要支持 PlaybackSpeed 枚举
//            case 0 =>
//                speedValue = PlaybackSpeed.SPEED_FORWARD_0_75_X
//                speedStr = "0.75x"
//            case 1 =>
//                speedValue = PlaybackSpeed.SPEED_FORWARD_1_00_X
//                speedStr = "倍数"
//            case 2 =>
//                speedValue = PlaybackSpeed.SPEED_FORWARD_1_50_X
//                speedStr = "0.75x"
//            case 3 =>
//                speedValue = PlaybackSpeed.SPEED_FORWARD_1_75_X
//                speedStr = "0.75x"
//            case 4 =>
//                speedValue = PlaybackSpeed.SPEED_FORWARD_2_00_X
//                speedStr = "0.75x"
//            case _ =>
//                AppLog.error("[VideoPlayer-CJ] unknown speed value = ${value}")
//        }
//        setSpeed(speedValue)
    }

    func sliderOnChange(value: Int64, mode: SliderChangeMode) {
        AppLog.info("[VideoPlayer-CJ] sliderOnChange: value is ${value}")
        seekTimeString = secondToTime(value)
        currentTime = value
        match (mode) {
            case SliderChangeMode.Begin | SliderChangeMode.Moving =>
                isOpacity = false
                isSeeking = true
            case SliderChangeMode.End =>
                isSeeking = false;
                let seekTime = value * this.duration / this.durationTime;
                currentTimeString = this.secondToTime(seekTime/1000);
                AppLog.info("[VideoPlayer-CJ] sliderOnChange: time is ${seekTime}, currentTime is ${currentTime}")
                setSeek(seekTime);
                isOpacity = true;
            case SliderChangeMode.Click => () // do nothing
        }
    }

    func secondToTime(seconds: Int64): String {
        const hourUnit = 60 * 60
        let hour = seconds / hourUnit
        let minute = (seconds - hour * hourUnit) / 60
        let second = seconds - hour * hourUnit - minute * 60
        let hourStr = if (hour < 10) { "0${hour}" } else { "${hour} "}
        let minuteStr = if (minute < 10) { "0${minute}" } else { "${minute}" }
        let secondStr = if (second < 10) { "0${second}" } else { "${second}" }
        if (hour > 0) {
            return hourStr + ":" + minuteStr + ":" + secondStr
        } else {
            return minuteStr + ":" + secondStr
        }
    }

    func initAVPlayer() {
        // FIXME: 仓颉需要提供接口创建 AVPlayer
//        createAVPlayer(
//            onSuccess: { player: AVPlayer =>
//                this.avPlayer = player
//                this.setAVPlayerCallback(player)
//                // 设置播放元，使其进入 initialized 状态
//                player.url = item.url
//                AppLog.info("[VideoPlayer-CJ] createAVPlayer succeed")
//            },
//            onError: { error: BusinessError =>
//                AppLog.error("[VideoPlayer-CJ] createAVPlayer failed, error = ${error.message}")
//            }
//        )
    }

    // 注册 avplayer 回调函数
//    func setAVPlayerCallback(player: AVPlayer) {  //FIXME：仓颉需要支持 AVPlayer 接口
//        player.onTimeUpdate({ time: Int64 =>
//            currentTime = time * durationTime / duration
//            currentTimeStr = secondToTime(time / 1000)
//        })
//
//        //seek 操作结果回调函数
//        player.onSeekDone({seekDoneTime: Int64 =>
//            AppLog.info("[VideoPlayer-CJ] AVPlayer seekDone succeed, seek time is ${seekDoneTime}")
//        })
//
//        //监听setSpeed生效的事件
//        player.onSpeedDone({ speed: number =>
//          AppLog.info("[VideoPlayer-CJ] AVPlayer speedDone succeed, speed is ${speed}")
//        })
//
//        // error 回调监听含糊，当 AVPlayer 在操作过程中出现错误时调用 reset 接口触发重置流程
//        player.onError({ err: BusinessError =>
//          AppLog.error("[VideoPlayer-CJ] Invoke AVPlayer failed, code is ${err.code}, message is ${err.message}");
//          player.reset(); //调用 reest 重置资源，触发 idle 状态
//        })
//
//        //状态机变化回调函数
//        player.onStateChange({ state: String, reason: StateChangeReason =>
//            match (state) {
//                case "idle" => // 成功调用reset接口后触发该状态机上报
//                    AppLog.info("[VideoPlayer-CJ] AVPlayer state idle called.")
//                    // 设置播放源，使其进入 initialized 状态
//                    player.url = this.item.url
//                case "initialized" => // avplayer 设置播放源后触发该状态上报
//                    AppLog.info("[VideoPlayer-CJ] AVPlayer state initialized called.")
//                    player.surfaceId = this.surfaceID // 设置显示画面，当播放的资源为纯音频时无需设置
//                    player.prepare()
//                case "prepared" => // prepare调用成功后上报该状态机
//                    AppLog.info("[VideoPlayer-CJ] AVPlayer state prepared called. width = ${player.width}, height = ${player.height}")
//                    player.videoScaleType = VideoScaleType.VIDEO_SCALE_TYPE_FIT_CROP
//                    if (player.width > 1080) {
//                        xComponentController.setXComponentSurfaceRect(surfaceHeight: player.height, surfaceWidth:player.width)
//                    }
//                    this.isPrepared = true
//                    this.duration = player.duration
//                    this.durationTime = this.duration / 1000
//                    this.durationTimeString = this.secondToTime(this.durationTime)
//                    if (this.index == 0 && this.firstFlag) {
//                        player.play()
//                        this.firstFlag = false
//                    }
//                case "playing" => // play成功调用后触发该状态机上报
//                    AppLog.info("[VideoPlayer-CJ] AVPlayer state playing called.");
//                    this.isPlaying = true
//                case "paused" => // pause成功调用后触发该状态机上报
//                    AppLog.info("[VideoPlayer-CJ] AVPlayer state paused called.");
//                    // avPlayer.play(); // 再次播放接口开始播放
//                case "completed" => // 播放结束后触发该状态机上报
//                    AppLog.info("[VideoPlayer-CJ] AVPlayer state completed called.");
//                    this.isPlaying = false
//                case "stopped" => // stop接口成功调用后触发该状态机上报
//                    AppLog.info("[VideoPlayer-CJ] AVPlayer state stopped called.");
//                    player.reset(); // 调用reset接口初始化avplayer状态
//                case "released" =>
//                    AppLog.info("[VideoPlayer-CJ] AVPlayer state released called.");
//                case _ =>
//                    AppLog.error("[VideoPlayer-CJ] AVPlayer state unknown called.");
//              }
//        })
//    }
    
    func setSpeed(speed: Int64) {
        // FIXME：仓颉需要支持 AVPlayer
//        if (let Some(player) <- this.avPlayer) {
//            let state = player.state
//            if (state != "prepared" && state != "playing" && state != "paused" && state != "completed") {
//                AppLog.error("[VideoPlayer-CJ] setSpeed failed, state is not prepared/playing/paused/completed")
//                return
//            }
//            player.setSpeed(speed)
//        } else {
//            AppLog.error("[VideoPlayer-CJ] setSpeed failed. avPlayer is undefined")
//        }
    }

    func setSeek(seek: Int64) {
        // FIXME：仓颉需要支持 AVPlayer
//        if (let Some(player) <- this.avPlayer) {
//            let state = player.state
//            if (state != "prepared" && state != "playing" && state != "paused" && state != "completed") {
//                AppLog.error("[VideoPlayer-CJ] setSeek failed, state is not prepared/playing/paused/completed")
//                return
//            }
//            player.seek(seek, SeekMode.SEEK_PREV_SYNC)
//        } else {
//            AppLog.error("[VideoPlayer-CJ] setSeek failed. avPlayer is undefined")
//        }
    }

    func play() {
        try {
            // FIXME：仓颉需要支持 AVPlayer
//            if (let Some(player) <- this.avPlayer) {
//                let state = player.state
//                if (state != "prepared" && state != "paused" && state != "completed") {
//                    AppLog.error("[VideoPlayer-CJ] play failed, state is not prepared/paused/completed")
//                    return
//                }
//                player.play()
//            } else {
//                AppLog.error("[VideoPlayer-CJ] play failed. avPlayer is undefined")
//            }
        } catch (e: Exception) {
            AppLog.error("[VideoPlayer-CJ] play failed, exception is ${e}")
        }
    }

    func pause() {
        try {
            // FIXME：仓颉需要支持 AVPlayer
//            if (let Some(player) <- this.avPlayer) {
//                player.pause()
//                console.info("[VideoPlayer-CJ] AVPlayer pause succeed")
//            } else {
//                AppLog.error("[VideoPlayer-CJ] pause failed. avPlayer is undefined")
//            }
        } catch (e: Exception) {
            AppLog.error("[VideoPlayer-CJ] pause failed, exception is ${e}")
        }
    }

    func stop() {
        try {
            // FIXME：仓颉需要支持 AVPlayer
//            if (let Some(player) <- this.avPlayer) {
//                let state = player.state
//                if (state != "prepared" && state != "playing" && state != "paused" && state != "completed") {
//                    AppLog.error("[VideoPlayer-CJ] stop failed, state is not prepared/playing/paused/completed")
//                    return
//                }
//                player.stop()
//            } else {
//                AppLog.error("[VideoPlayer-CJ] stop failed. avPlayer is undefined")
//            }
        } catch (e: Exception) {
            AppLog.error("[VideoPlayer-CJ] stop failed, exception is ${e}")
        }
    }
}