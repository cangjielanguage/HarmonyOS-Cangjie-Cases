/**
 * Created on 2025/1/13
 */
package ohos_app_cangjie_commentlist.data

import std.time.*
import std.sort.*

public class CommentData {
    public CommentData(
        public let avater!: String,
        public let name!: String,
        public let to!: ?String,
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
        to: Option<String>.None,
        level: 5,
        content: "太感人了",
        time: DateTime.of(year: 2024, month: May, dayOfMonth: 12, hour: 8),
        addr: "黑龙江",
        replyTo: Option.None,
        replyList: [
            CommentData(
                avater: "",
                name: "七猫用户111",
                to: Option<String>.None,
                level: 1,
                content: "哈哈哈" * 52,
                time: DateTime.now(),
                addr: "黑龙江",
                replyTo: Option.None,
                replyList: Option.None,
                upvote: 5
            ),
            CommentData(
                avater: "",
                name: "七猫用户222",
                to: "七猫用户111",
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
                to: "七猫用户111",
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
                to: "七猫用户222",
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
    ),
    CommentData(
        avater: "",
        name: "七猫用户2",
        to: Option<String>.None,
        level: 5,
        content: "剧情精彩",
        time: DateTime.of(year: 2024, month: July, dayOfMonth: 20, hour: 8),
        addr: "黑龙江",
        replyTo: Option.None,
        replyList: [
            CommentData(
                avater: "",
                name: "七猫用户111",
                to: Option<String>.None,
                level: 1,
                content: "哈哈哈" * 52,
                time: DateTime.now(),
                addr: "黑龙江",
                replyTo: Option.None,
                replyList: Option.None,
                upvote: 5
            ),
            CommentData(
                avater: "",
                name: "七猫用户222",
                to: "七猫用户111",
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
                to: "七猫用户111",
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
                to: "七猫用户222",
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
    ),
    CommentData(
        avater: "",
        name: "七猫用户3",
        to: Option<String>.None,
        level: 8,
        content: "哈哈哈"*50,
        time: DateTime.of(year: 2024, month: October, dayOfMonth: 25, hour: 8),
        addr: "黑龙江",
        replyTo: Option.None,
        replyList: [
            CommentData(
                avater: "",
                name: "七猫用户111",
                to: Option<String>.None,
                level: 1,
                content: "哈哈哈" * 52,
                time: DateTime.now(),
                addr: "黑龙江",
                replyTo: Option.None,
                replyList: Option.None,
                upvote: 5
            ),
            CommentData(
                avater: "",
                name: "七猫用户222",
                to: "七猫用户111",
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
                to: "七猫用户111",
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
                to: "七猫用户222",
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
