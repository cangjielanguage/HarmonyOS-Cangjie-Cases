/**
 * Created on 2025/1/13
 */
package ohos_app_cangjie_commentlist.data

import std.time.DateTime

public class CommentData {
    public CommentData(
        public let avater!: String,
        public let name!: String,
        public let level!: Int64,
        public let content!: String,
        public let time!: DateTime,
        public let addr!: String,
        public let replyTo!: ?CommentData,
        public let replyList!: ?Array<CommentData>,
        public let upvote!: Int64
    ) {}
}

public let FAKE_COMMENTS: Array<CommentData> = [
    CommentData(
        avater: "",
        name: "七猫用户",
        level: 5,
        content: "1234567890"*50,
        time: DateTime.now(),
        addr: "黑龙江",
        replyTo: Option.None,
        replyList: [
            CommentData(
                avater: "",
                name: "七猫用户111",
                level: 1,
                content: "哈哈哈" * 5,
                time: DateTime.now(),
                addr: "黑龙江",
                replyTo: Option.None,
                replyList: Option.None,
                upvote: 5
            ),
            CommentData(
                avater: "",
                name: "七猫用户222",
                level: 1,
                content: "哈哈哈",
                time: DateTime.now(),
                addr: "黑龙江",
                replyTo: Option.None,
                replyList: Option.None,
                upvote: 5
            ),
            CommentData(
                avater: "",
                name: "七猫用户222",
                level: 1,
                content: "哈哈哈",
                time: DateTime.now(),
                addr: "黑龙江",
                replyTo: Option.None,
                replyList: Option.None,
                upvote: 5
            ),
            CommentData(
                avater: "",
                name: "七猫用户333",
                level: 1,
                content: "哈哈哈",
                time: DateTime.now(),
                addr: "黑龙江",
                replyTo: Option.None,
                replyList: Option.None,
                upvote: 5
            )
        ],
        upvote: 10
    )
]
