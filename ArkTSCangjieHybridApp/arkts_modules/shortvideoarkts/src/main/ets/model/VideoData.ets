// 视频数据结构
export interface VideoData {
  index: number;
  url: string;
  description: string;
}

export function emptyVideoData() {
  let data: VideoData = {
    index: -1,
    url: '',
    description: ''
  }
  return data
}

