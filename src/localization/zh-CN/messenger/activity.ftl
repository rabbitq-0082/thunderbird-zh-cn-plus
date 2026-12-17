pop3-event-status-text = 已下载 { $count } 条消息
deleted-messages-from-folder = 已从 { $folderName } 文件夹删除 { $count } 条消息
moved-messages-from-folder = 已将 { $count } 条消息从 { $source } 移动至 { $destination }
copied-messages-from-folder = 已将 { $count } 条消息从 { $source } 复制到 { $destination }
gloda-indexing-status-exact = 正在建立 { $msgNumber }/{ $count } 封邮件的索引（已完成 { $percentComplete }%）
gloda-indexing-folder-status-exact = 正在建立 { $folder } 文件夹中 { $msgNumber }/{ $count } 封邮件的索引（已完成 { $percentComplete }%）
gloda-indexed-folder = 已建立 { $folder } 文件夹中 { $count } 封邮件的索引
gloda-indexed-folder-status = 耗时 { $count } 秒
extension-send-activity-live = 扩展“{ $extensionName }”正在发送自动邮件。
extension-send-activity-progress = 已发送 { $count } 封邮件
extension-send-activity-event =
    { $count ->
        [one] 扩展“{ $extensionName }”发送了一封自动邮件
       *[other] 扩展“{ $extensionName }”发送了多封自动邮件
    }

## 简体中文补充译文 (MPL-2.0)

extension-sent-activity-event-status =
    { $count ->
       *[other] { $count } 封邮件（用时：{ $time }）
    }
