import { media } from "@kit.MediaKit";
import { BusinessError } from "@kit.BasicServicesKit";
import { emptyVideoData, VideoData } from "../model/VideoData";

const TAG = '[VideoPlayer]'

@Component
export struct VideoPlayer {
  @Prop @Watch('onIndexChange') curIndex: number = -1;
  private index: number = 0
  private item: VideoData = emptyVideoData();
  @State isPlaying: boolean = true;
  @State isOpacity: boolean = false;
  @State isPrepared: boolean = false;
  @State isSeeking: boolean = false;
  @State currentTime: number = 0;
  @State currentTimeString: string = '00:00';
  @State durationTime: number = 0;
  @State durationTimeString: string = '00:00';
  @State seekTimeString: string = '00:00';
  private duration: number = 0;
  private surfaceID: string = '';
  private xComponentController = new XComponentController();
  private avPlayer: media.AVPlayer | undefined = undefined;
  @Link firstFlag: boolean;
  title: string = '';

  //倍数设置相关
  @State isShowSpeedSheet: boolean = false;
  @State speedIndex: number = 1
  @State speedValue: media.PlaybackSpeed = media.PlaybackSpeed.SPEED_FORWARD_1_00_X
  @State speedStr: string = '倍数'

  //简介相关
  @State showMore: boolean = false

  //收藏相关
  @State isStart: boolean = false

  //长按相关
  @State isLongPress: boolean = false

  onIndexChange() {
    if (this.curIndex !== this.index) {
      this.pause();
      this.isOpacity = false;
      this.isPlaying = false;
    } else {
      if (this.isPrepared === true) {
        this.isPlaying = true;
        this.isOpacity = true;
        this.play();
      } else {
        // 用于判断 video 是否加载完成
        let intervalFlag = setInterval(() => {
          if (this.isPrepared === true) {
            this.isPlaying = true;
            this.isOpacity = true;
            this.play();
            clearInterval(intervalFlag);
          }
        }, 100);
      }
    }
  }

  aboutToDisappear(): void {
    console.info(TAG, `aboutToDisappear: this.curIndex = ${this.curIndex}, this.index = ${this.index}`)
    if (this.avPlayer) {
      this.avPlayer.off('timeUpdate');
      this.avPlayer.off('seekDone');
      this.avPlayer.off('speedDone');
      this.avPlayer.off('error');
      this.avPlayer.off('stateChange');
      this.avPlayer.release();
    }
  }

  build() {
    Column() {
        Stack({alignContent: Alignment.TopEnd}) {
          Stack({alignContent: Alignment.Bottom}) {
            Stack() {
              if(!this.isPlaying) {
                Image($r("app.media.shortvideo_pause"))
                  .width(50)
                  .height(50)
                  .zIndex(2)
                  .onClick(() => {
                    this.iconOnClick();
                  })
              }
              Column() {
                XComponent({
                  id: '',
                  type: XComponentType.SURFACE,
                  controller: this.xComponentController
                })
                  .onLoad(() => {
                    this.surfaceID = this.xComponentController.getXComponentSurfaceId();
                    this.initAVPlayer();
                  })
                  .width('100%')
                  .height('100%')
              }
              .zIndex(1)
              .onClick(() => {
                this.iconOnClick();
              })
            }

            // 视频简介
            this.buildDescriptionSwiper()

            // 进度条拖动
            this.buildSlider()
          }
          .width('100%')
          .height('100%')
          .backgroundColor(Color.Black)

          if (!this.isLongPress) {
            Row({space: 5}) {
              Image($r('app.media.shortvideo_speed'))
                .width(18)
                .height(18)
              Text(this.speedStr)
                .fontColor(Color.White)
                .fontSize(16)
            }.onClick(() => {
              console.log(TAG, `click the speed button`);
              this.isShowSpeedSheet = true
            })
            .bindSheet($$this.isShowSpeedSheet, this.buildSpeedSheet, {
              height: 260,
              backgroundColor: Color.White,
            })
            .margin({top: 40, right: 10})
          }
        }
    }
    .width('100%')
    .height('100%')
  }

  @Builder
  buildDescriptionSwiper() {
    Swiper() {
      Column() {}
      Column() {
        if (!this.isSeeking && !this.isLongPress) {
          Row() {
            Column({space: 10}) {
              Text(this.title)
                .fontColor(Color.White)
                .fontSize(18)
                .fontWeight(FontWeight.Bold)
              Text(`第${this.item.index}集 | ` + this.item.description)
                .fontColor(Color.White)
                .maxLines(this.showMore ? 10 : 2)
                .textOverflow({overflow: TextOverflow.Ellipsis})
              Row() {
                if (this.showMore) {
                  Text('收起')
                    .fontColor(Color.White)
                    .onClick(() => {
                      this.showMore = false
                    })
                } else {
                  Text('展开')
                    .fontColor(Color.White)
                    .onClick(() => {
                      this.showMore = true
                    })
                }
              }
              .width('100%')
              .justifyContent(FlexAlign.End)
            }
            .alignItems(HorizontalAlign.Start)
            .width('75%')

            Blank().width('5%')

            Column({space: 60}) {
              Column({space: 10}) {
                Image(this.isStart ? $r('app.media.shortvideo_star_yellow') : $r('app.media.shortvideo_star'))
                  .width(36)
                  .height(36)
                Text(this.isStart ? '已追剧' : '追剧')
                  .fontColor(Color.White)
                  .fontSize(14)
              }.onClick(() => {
                this.isStart = !this.isStart
              })

              Row() {
                Text('选集')
                  .fontColor(Color.White)
                  .fontSize(14)

                Image($r('app.media.shortvideo_top_arrow'))
                  .width(14)
                  .height(14)
              }
              .backgroundColor(Color.Gray)
              .padding({top: 10, bottom: 10, left: 20, right: 20})
              .borderRadius(20)
            }.width('20%')
          }
          .alignItems(VerticalAlign.Bottom)
        }
      }
      .padding({bottom: 40})
      .width('100%')
      .height('100%')
      .justifyContent(FlexAlign.End)
      .linearGradient({
        angle: 180,
        colors: [[Color.Transparent, 0.5], ['#4d000000', 1.0]]
      })
    }
    .vertical(false)
    .indicator(false)
    .autoPlay(false)
    .loop(false)
    .index(1)
    .onClick(() => {
      this.iconOnClick()
    })
    .gesture(
      LongPressGesture({duration: 200})
        .onAction((event: GestureEvent) => {
          this.isLongPress = true
          this.setSpeed(media.PlaybackSpeed.SPEED_FORWARD_2_00_X)
        })
        .onActionEnd((event: GestureEvent) => {
          this.isLongPress = false
          this.setSpeed(this.speedValue)
        })
        .onActionCancel(() => {
          this.isLongPress = false
          this.setSpeed(this.speedValue)
        })
    )
  }

  @Builder
  buildSlider() {
    Column() {
      if (this.isSeeking) {
        Row({space: 10}) {
          Text(this.seekTimeString)
            .fontSize('20vp')
            .fontColor(Color.White)
            .margin({left: '2vp'})

          Text('/')
            .fontColor(Color.Gray)

          Text(this.durationTimeString)
            .fontSize('20vp')
            .fontColor(Color.Gray)
            .margin({left: '2vp'})
        }
      }
      if (this.isLongPress) {
        Row({space: 10}) {
          Text('2倍速快进中 >>')
            .fontSize(20)
            .fontColor(Color.White)
        }.padding({bottom: 30})
      }
      Slider({
        value: this.currentTime,
        step: 1,
        min: 0,
        max: this.durationTime,
        style: SliderStyle.OutSet
      })
        .blockColor(Color.White)
        .width('95%')
        .trackColor(Color.Gray)
        .selectedColor(Color.White)
        .showSteps(false)
        .showTips(false)
        .trackThickness(this.isSeeking ? 10 : 4)
        .blockSize({width: this.isSeeking? 16 : 8, height: this.isSeeking ? 16: 8})
        .onChange((value: number, mode: SliderChangeMode) => {
          this.sliderOnChange(value, mode)
        })

    }
    .zIndex(2)
    .width('100%')
  }

  @Builder
  buildSpeedSheet() {
    Flex({direction: FlexDirection.Column, justifyContent: FlexAlign.SpaceBetween, alignItems: ItemAlign.Center}) {
      Text('倍数设置')
        .fontColor(Color.Black)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)

      Column({space: 10}) {
        Slider({
          value: $$this.speedIndex,
          step: 1,
          min: 0,
          max: 4,
          style: SliderStyle.InSet
        })
          .showSteps(true)
          .blockColor(Color.White)
          .trackColor('#F1F1F1')
          .selectedColor('#FFC000')
          .stepColor(Color.Gray)
          .trackThickness(40)
          .onChange((value: number, mode: SliderChangeMode) => {
            this.changeSpeed(value, mode)
          })
        Flex({justifyContent: FlexAlign.SpaceBetween}) {
          Text('0.75x').fontSize(14).fontColor(Color.Gray)
          Text('1.0x').fontSize(14).fontColor(Color.Gray)
          Text('1.5x').fontSize(14).fontColor(Color.Gray)
          Text('1.75x').fontSize(14).fontColor(Color.Gray)
          Text('2.0x').fontSize(14).fontColor(Color.Gray)
        }
      }
      .width('90%')

      Divider()
        .width('100%')
      Text('关闭')
        .fontColor(Color.Black)
        .fontSize(20)
        .onClick(() => {
          this.isShowSpeedSheet = false
        })
    }
    .padding({top: 30, bottom: 30})
    .width('100%')
    .height('100%')
  }

  iconOnClick() {
    if (this.isPlaying) {
      this.pause();
      this.isPlaying = false;
      this.isOpacity = false;
      return
    }

    if (this.isPrepared === true) {
      this.play();
      this.isPlaying = true;
      this.isOpacity = true;
    } else {
      let intervalFlag = setInterval(() => {
        if (this.isPrepared === true) {
          this.play();
          this.isPlaying = true;
          this.isOpacity = true;
          clearInterval(intervalFlag)
        }
      }, 100);
    }
  }

  changeSpeed(value: number, mode: SliderChangeMode) {
    console.info(TAG, `changeSpeed value = ${value}`)
    this.speedIndex = value
    if (value == 0) {
      this.speedValue = media.PlaybackSpeed.SPEED_FORWARD_0_75_X;
      this.speedStr = '0.75x'
    } else if (value == 1) {
      this.speedValue = media.PlaybackSpeed.SPEED_FORWARD_1_00_X;
      this.speedStr = '倍数'
    } else if (value == 2) {
      this.speedValue = media.PlaybackSpeed.SPEED_FORWARD_1_50_X;
      this.speedStr = '1.5x'
    } else if (value == 3) {
      this.speedValue = media.PlaybackSpeed.SPEED_FORWARD_1_75_X;
      this.speedStr = '1.75x'
    } else if (value == 4) {
      this.speedValue = media.PlaybackSpeed.SPEED_FORWARD_2_00_X;
      this.speedStr = '2.0x'
    } else {
      console.error(TAG, `unknown speed value = ${value}`)
    }

    this.setSpeed(this.speedValue);
  }

  sliderOnChange(value: number, mode: SliderChangeMode) {
    console.log(TAG, `sliderOnChange: value is ${value}`);
    this.seekTimeString = this.secondToTime(value)
    this.currentTime = value
    if (mode === SliderChangeMode.Begin || mode === SliderChangeMode.Moving) {
      this.isOpacity = false;
      this.isSeeking = true;
    }
    if (mode === SliderChangeMode.End) {
      this.isSeeking = false;
      let seekTime: number = value * this.duration / this.durationTime;
      this.currentTimeString = this.secondToTime(Math.floor(seekTime/1000));
      console.info(TAG, `sliderOnChange: time is ${seekTime}, currentTime is ${this.currentTime}`)
      this.setSeek(seekTime);
      this.isOpacity = true;
    }
  }

  secondToTime(seconds: number): string {
    let hourUnit = 60 * 60;
    let hour: number = Math.floor(seconds / hourUnit);
    let minute: number = Math.floor((seconds - hour * hourUnit) / 60);
    let second: number = seconds - hour * hourUnit - minute * 60;
    let hourStr: string = hour < 10 ? `0${hour}}` : `${hour}`
    let minuteStr: string = minute < 10 ? `0${minute}` : `${minute}`
    let secondStr: string = second < 10 ? `0${second}` : `${second}`
    if (hour > 0) {
      return `${hourStr}:${minuteStr}:${secondStr}`
    } else {
      return `${minuteStr}:${secondStr}`
    }
  }

  initAVPlayer() {
    media.createAVPlayer()
      .then((player: media.AVPlayer) => {
        if (player != null) {
          this.avPlayer = player;
          this.setAVPlayerCallback(player);
          // 设置播放源，使其进入 initialized 状态
          player.url = this.item.url
          console.info(TAG, 'createAVPlayer succeed');
        } else {
          console.error(TAG, 'createAVPlayer failed');
        }
      })
      .catch((error: BusinessError) => {
        console.error(TAG, `AVPlayer catchCallback, error message: ${error.message}`);
      })
  }

  // 注册avplayer 回调函数
  setAVPlayerCallback(player: media.AVPlayer) {
    player.on('timeUpdate', (time: number) => {
      this.currentTime = Math.floor(time * this.durationTime / this.duration)
      this.currentTimeString = this.secondToTime(Math.floor(time / 1000))
    })

    //seek 操作结果回调函数
    player.on('seekDone', (seekDoneTime: number) => {
      console.info(TAG, `AVPlayer seekDone succeed, seek time is ${seekDoneTime}`)
    })

    //监听setSpeed生效的事件
    player.on('speedDone', (speed: number) => {
      console.info(TAG, `AVPlayer speedDone succeed, speed is ${speed}`)
    })

    // error 回调监听含糊，当 AVPlayer 在操作过程中出现错误时调用 reset 接口触发重置流程
    player.on('error', (err: BusinessError) => {
      console.error(TAG, `Invoke AVPlayer failed, code is ${err.code}, message is ${err.message}`);
      player.reset(); //调用 reest 重置资源，触发 idle 状态
    })

    //状态机变化回调函数
    let that = this
    player.on('stateChange', async (state: string, reason: media.StateChangeReason) => {
      switch (state) {
        case 'idle': // 成功调用reset接口后触发该状态机上报
          console.info(TAG, 'AVPlayer state idle called.');
          // 设置播放源，使其进入 initialized 状态
          player.url = this.item.url
          break;
        case 'initialized': // avplayer 设置播放源后触发该状态上报
          console.info(TAG, 'AVPlayer state initialized called.');
          player.surfaceId = this.surfaceID; // 设置显示画面，当播放的资源为纯音频时无需设置
          player.prepare();
          break;
        case 'prepared': // prepare调用成功后上报该状态机
          console.info(TAG, `AVPlayer state prepared called. width = ${player.width}, height = ${player.height}`);
          player.videoScaleType = media.VideoScaleType.VIDEO_SCALE_TYPE_FIT_CROP
          if (player.width > 1080) {
            that.xComponentController.setXComponentSurfaceRect({surfaceHeight: player.height, surfaceWidth:player.width})
          }
          this.isPrepared = true
          this.duration = player.duration
          this.durationTime = Math.floor(this.duration / 1000);
          this.durationTimeString = this.secondToTime(this.durationTime)
          if (this.index == 0 && this.firstFlag) {
            player.play();
            this.firstFlag = false;
          }
          break;
        case 'playing': // play成功调用后触发该状态机上报
          console.info(TAG, 'AVPlayer state playing called.');
          this.isPlaying = true
          break;
        case 'paused': // pause成功调用后触发该状态机上报
          console.info(TAG, 'AVPlayer state paused called.');
          // avPlayer.play(); // 再次播放接口开始播放
          break;
        case 'completed': // 播放结束后触发该状态机上报
          console.info(TAG, 'AVPlayer state completed called.');
          this.isPlaying = false
          break;
        case 'stopped': // stop接口成功调用后触发该状态机上报
          console.info(TAG, 'AVPlayer state stopped called.');
          player.reset(); // 调用reset接口初始化avplayer状态
          break;
        case 'released':
          console.info(TAG, 'AVPlayer state released called.');
          break;
        default:
          console.info(TAG, 'AVPlayer state unknown called.');
          break;
      }
    })
  }

  setSpeed(speed: number) {
    try {
      if (!this.avPlayer) {
        console.error(TAG, 'setSpeed failed. avPlayer is undefined')
        return
      }
      let state = this.avPlayer.state
      if (state != 'prepared' && state != 'playing' && state != 'paused' && state != 'completed') {
        console.error(TAG, 'setSpeed failed, state is not prepared/playing/paused/completed')
        return;
      }
      this.avPlayer.setSpeed(speed);
    } catch (err) {
      console.error(TAG, `setSpeed failed, err is ${JSON.stringify(err)}`)
    }
  }

  setSeek(seek: number) {
    try {
      if (!this.avPlayer) {
        console.error(TAG, 'setSeek failed. avPlayer is undefined')
        return
      }
      let state = this.avPlayer.state
      if (state != 'prepared' && state != 'playing' && state != 'paused' && state != 'completed') {
        console.error(TAG, 'setSeek failed, state is not prepared/playing/paused/completed')
        return;
      }
      this.avPlayer.seek(seek, media.SeekMode.SEEK_PREV_SYNC);
    } catch (err) {
      console.error(TAG, `setSeek failed, err is ${JSON.stringify(err)}`)
    }
  }

  async play() {
    try {
      if (!this.avPlayer) {
        console.error(TAG, 'play failed. avPlayer is undefined')
        return
      }
      let state = this.avPlayer.state
      if (state != 'prepared' && state != 'paused' && state != 'completed') {
        console.error(TAG, 'play failed, state is not prepared/paused/completed')
        return;
      }
      await this.avPlayer.play();
      console.info(TAG, 'AVPlayer play succeed')
    } catch (err) {
      console.error(TAG, `play failed, err is ${JSON.stringify(err)}`)
    }
  }

  async pause() {
    try {
      if (!this.avPlayer) {
        console.error(TAG, 'pause failed. avPlayer is undefined')
        return
      }
      await this.avPlayer.pause();
      console.info(TAG, 'AVPlayer pause succeed')
    } catch (err) {
      console.error(TAG, `pause failed, err is ${JSON.stringify(err)}`)
    }
  }

  async stop() {
    try {
      if (!this.avPlayer) {
        console.error(TAG, 'stop failed. avPlayer is undefined')
        return
      }
      let state = this.avPlayer.state
      if (state != 'prepared' && state != 'playing' && state != 'paused' && state != 'completed') {
        console.error(TAG, 'play failed, state is not prepared/playing/paused/completed')
        return;
      }
      await this.avPlayer.stop();
      console.info(TAG, 'AVPlayer stop succeed')
    } catch (err) {
      console.error(TAG, `stop failed, err is ${JSON.stringify(err)}`)
    }
  }
}