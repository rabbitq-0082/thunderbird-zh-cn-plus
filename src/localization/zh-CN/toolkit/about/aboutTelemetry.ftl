about-telemetry-ping-data-source = Ping 数据源：
about-telemetry-show-current-data = 当前数据
about-telemetry-show-archived-ping-data = 已存档的 Ping 数据
about-telemetry-show-subsession-data = 显示提交数据
about-telemetry-choose-ping = 选择 ping：
about-telemetry-archive-ping-type = Ping 类型
about-telemetry-archive-ping-header = Ping
about-telemetry-option-group-today = 今天
about-telemetry-option-group-yesterday = 昨天
about-telemetry-option-group-older = 更早
about-telemetry-previous-ping = <<
about-telemetry-next-ping = >>
about-telemetry-page-title = 遥测数据
about-telemetry-current-store = 当前存储：
about-telemetry-more-information = 想详细了解吗？
about-telemetry-firefox-data-doc = <a data-l10n-name="data-doc-link">Firefox 数据文档</a>介绍了使用我们的数据工具的方式。
about-telemetry-telemetry-client-doc = <a data-l10n-name="client-doc-link">Firefox 遥测客户端文档</a>涵盖了数据收集的概念、API 文档以及数据格式的定义。
about-telemetry-telemetry-dashboard = <a data-l10n-name="dashboard-link">遥测面板</a>用图形化展示了 Mozilla 通过遥测服务收集的数据。
about-telemetry-telemetry-probe-dictionary = <a data-l10n-name="probe-dictionary-link">Probe Dictionary</a> 中提供遥测服务收集所探测资料的详细信息与说明。
about-telemetry-show-in-Firefox-json-viewer = 用 JSON 查看器打开
about-telemetry-home-section = 主页
about-telemetry-general-data-section = 常规数据
about-telemetry-environment-data-section = 环境数据
about-telemetry-session-info-section = 会话信息
about-telemetry-scalar-section = 数值
about-telemetry-keyed-scalar-section = 分组数值
about-telemetry-histograms-section = 直方图
about-telemetry-keyed-histogram-section = 分组直方图
about-telemetry-events-section = 事件
about-telemetry-simple-measurements-section = 简单指标
about-telemetry-addon-details-section = 附加组件详情
about-telemetry-late-writes-section = 过慢写入
about-telemetry-raw-payload-section = 原始载荷
about-telemetry-raw = 原始 JSON
about-telemetry-fetch-stack-symbols = 从堆栈获取函数名称
about-telemetry-hide-stack-symbols = 显示原始堆栈数据
about-telemetry-data-type =
    { $channel ->
        [release] 正式版的数据
       *[prerelease] 预先发行版的数据
    }
about-telemetry-upload-type =
    { $uploadcase ->
        [enabled] 已启用
       *[disabled] 已禁用
    }
about-telemetry-histogram-stats =
    { $sampleCount ->
       *[other] { $sampleCount } 个样本，平均 = { $prettyAverage }，合计 = { $sum }
    }
about-telemetry-page-subtitle = 本页展示遥测服务收集的有关性能、硬件、使用和定制情况的信息，这些信息被提交到 { $telemetryServerOwner } 以帮助改进 { -brand-full-name }。
about-telemetry-settings-explanation = 遥测服务正在收集{ about-telemetry-data-type }，并且<a data-l10n-name="upload-link">{ about-telemetry-upload-type }</a>上传。
about-telemetry-ping-details = 每组信息都将打包成“<a data-l10n-name="ping-link">ping</a>”上传。您正在查看 { $name } 于 { $timestamp } 的 Ping。
about-telemetry-data-details-current = 每组信息都会打包成“<a data-l10n-name="ping-link">Ping</a>”上传。您正在看的是当前数据。
about-telemetry-filter-placeholder =
    .placeholder = 在“{ $selectedTitle }”中查找
about-telemetry-filter-all-placeholder =
    .placeholder = 在所有版块中查找
about-telemetry-results-for-search = “{ $searchTerms }“的搜索结果
about-telemetry-no-search-results = 很抱歉，没有在 { $sectionName } 中找到有关“{ $currentSearchText }”的选项
about-telemetry-no-search-results-all = 很抱歉，所有版块中都没有找到“{ $searchTerms }”
about-telemetry-no-data-to-display = 很抱歉，“{ $sectionName }”中没有可用的数据
about-telemetry-current-data-sidebar = 当前数据
about-telemetry-telemetry-ping-type-all = 所有
about-telemetry-histogram-copy = 复制
about-telemetry-addon-table-id = 附加组件 ID
about-telemetry-addon-table-details = 详细信息
about-telemetry-addon-provider = 实现方式：{ $addonProvider }
about-telemetry-keys-header = 属性
about-telemetry-names-header = 名称
about-telemetry-values-header = 值
about-telemetry-late-writes-title = 过慢写入 #{ $lateWriteCount }
about-telemetry-stack-title = 堆栈:
about-telemetry-memory-map-title = 内存映射:
about-telemetry-error-fetching-symbols = 获取符号信息时发生错误。请确定您连接到了互联网并再试一次。
about-telemetry-time-stamp-header = 时间戳
about-telemetry-category-header = 分类
about-telemetry-method-header = 方法
about-telemetry-object-header = 对象
about-telemetry-extra-header = 额外
about-telemetry-process = { $process } 进程
