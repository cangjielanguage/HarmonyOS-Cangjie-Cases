import { VideoData } from "./VideoData";

// 视频数据结构
export interface VideoDrama {
  title: string;
  cover: Resource;
  category: string;
  videoList: VideoData[];
}

export function emptyVideoDrama() {
  let data: VideoDrama = {
    title: '',
    cover: $r('app.media.drama_cover1'),
    category: '',
    videoList: []
  }
  return data
}