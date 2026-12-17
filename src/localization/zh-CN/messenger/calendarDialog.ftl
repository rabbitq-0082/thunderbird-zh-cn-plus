calendar-dialog-close-button =
    .aria-label = 关闭
    .title = 关闭
calendar-dialog-menu-button =
    .aria-label = 打开菜单
    .title = 打开菜单
calendar-dialog-back-button =
    .aria-label = 返回
    .title = 返回
calendar-dialog-date-row-icon =
    .alt = 日期和时间
calendar-dialog-date-row-recurring-icon =
    .alt = 重复发生
calendar-dialog-location-row-icon =
    .alt = 位置
calendar-dialog-description-row-icon =
    .alt = 说明
calendar-dialog-reminders-row-icon =
    .alt = 提醒
calendar-dialog-attendees-row-icon =
    .alt = 来宾
calendar-dialog-attendee-count = { $count } 位来宾
calendar-dialog-attendee-summary-going = { $count } 位参加
calendar-dialog-attendee-summary-maybe = { $count } 位暂定
calendar-dialog-attendee-summary-declined = { $count } 位拒绝
calendar-dialog-attendee-summary-pending = { $count } 位待定
calendar-dialog-attendee-organizer = 组织者
calendar-dialog-attendee-optional = 可选
calendar-dialog-icon-attending =
    .alt = 参加
calendar-dialog-icon-declined =
    .alt = 已拒绝
calendar-dialog-icon-maybe =
    .alt = 暂定
calendar-dialog-attendees-expand-icon =
    .alt = 显示所有来宾
calendar-dialog-description-label = 说明
calendar-dialog-description-expand-icon =
    .alt = 显示完整说明
calendar-dialog-menu-duplicate =
    .label = 克隆事件
calendar-dialog-menu-delete =
    .label = 删除事件
calendar-dialog-menu-print =
    .label = 打印
calendar-dialog-menu =
    .aria-label = 更多操作菜单
    .title = 更多操作菜单
calendar-dialog-more-categories = +还有 { $additionalCategories } 个
    .title = { $categories }
calendar-dialog-delete-reminder-button =
    .alt = 删除提醒
calendar-dialog-reminder-count = { $count } 个提醒
calendar-dialog-accept = 参加
    .title = 参加
calendar-dialog-accept-tentative = 暂定
    .title = 暂定
calendar-dialog-decline = 不参加
    .title = 不参加
calendar-dialog-join-meeting-button = 加入会议
calendar-dialog-join-meeting-row-icon =
    .alt = 加入会议
calendar-dialog-attachments-row-icon =
    .alt = 附件
calendar-dialog-attachments-label = 附件
calendar-dialog-attachment-link-icon =
    .alt = 已链接附件
calendar-dialog-attachments-expand-icon =
    .alt = 显示所有附件
calendar-dialog-attachments-summary-label = { $count } 个附件

## 简体中文补充译文 (MPL-2.0)

calendar-event-create-edit-dialog =
    .aria-label = 事件
calendar-event-title-input-new =
    .aria-label = 事件标题
    .placeholder = 新建事件
calendar-event-title-input-untitled =
    .aria-label = 事件标题
    .placeholder = 未命名事件
calendar-event-title-required = 必填
calendar-event-title-too-long = 标题长度不得超过 180 个字符
calendar-event-create-edit-dialog-back-button = 返回
calendar-dialog-add-reminder-button = 添加提醒
calendar-dialog-reminder-select =
    .aria-label = 选择提前多久提醒
calendar-dialog-save-reminder-button = 保存
calendar-dialog-reminder-event-start = 事件开始时
calendar-dialog-reminder-minutes-before =
    { $count ->
       *[other] 提前 { $count } 分钟
    }
calendar-dialog-reminder-hours-before =
    { $count ->
       *[other] 提前 { $count } 小时
    }
calendar-dialog-reminder-days-before =
    { $count ->
       *[other] 提前 { $count } 天
    }
calendar-dialog-reminder-week-before = 提前 1 周
calendar-event-prompt-delete-title = 删除事件
calendar-event-prompt-delete-header = 确定要永久删除下列事件吗？
calendar-single-event-prompt-delete-header = 确定要永久删除此事件吗？
calendar-prompt-this-event =
    .label = 此事件
calendar-prompt-all-events =
    .label = 所有事件
calendar-prompt-delete-button = 删除
calendar-dialog-edit-button = 编辑
calendar-event-create-edit-save-button = 保存
calendar-event-calendar-selector =
    .aria-label = 日历
calendar-event-save = 保存
calendar-event-saving = 正在保存…
calendar-event-save-failed = 无法保存事件，请重试。
calendar-event-calendar-unavailable = 此日历不允许添加新事件。请选择其他日历后重试。
calendar-event-save-idle = { "" }
calendar-event-availability-selector =
    .aria-label = 忙闲状态
calendar-event-availability-default = 默认
calendar-event-availability-busy = 忙碌
calendar-event-availability-free = 空闲
calendar-event-prompt-edit-header = 仅编辑本次事件，还是编辑此系列的所有事件？
calendar-prompt-edit-confirm-button = 确认
calendar-event-prompt-edit-title = 编辑事件
calendar-event-categories = 分类
calendar-event-add-category = 添加分类
calendar-event-category-choices =
    .aria-label = 可用分类
calendar-event-selected-categories =
    .aria-label = 已选分类
calendar-event-remaining-categories =
    .aria-label = 剩余分类
calendar-event-remove-category =
    .aria-label = 移除分类 { $category }
    .title = 移除分类 { $category }
calendar-event-more-categories = +{ $count }
    .aria-label =
        { $count ->
           *[other] 还有 { $count } 个分类
        }
