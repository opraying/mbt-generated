// Generated FFI declarations by scripts/gen-effect.mjs for Observe. Do not edit.

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_order(self_ : @ffi.Js, that : @ffi.Js) -> @ffi.Js = "Order"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_equivalence(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "Equivalence"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_get_ordinal(self_ : @ffi.Js) -> Double = "getOrdinal"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_greater_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isGreaterThan"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_greater_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isGreaterThanOrEqualTo"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_less_than(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isLessThan"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_less_than_or_equal_to(
  self_ : @ffi.Js,
  that : @ffi.Js,
) -> Bool = "isLessThanOrEqualTo"

///|
#module("effect/LogLevel")
extern "js" fn ffi_log_level_is_enabled(self_ : @ffi.Js) -> @ffi.Js = "isEnabled"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_is_logger(u : @ffi.Js) -> Bool = "isLogger"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_map(
  self_ : Logger,
  f : (@ffi.Js) -> @ffi.Js,
) -> Logger = "map"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_console_log(self_ : Logger) -> Logger = "withConsoleLog"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_console_error(self_ : Logger) -> Logger = "withConsoleError"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_with_leveled_console(self_ : Logger) -> Logger = "withLeveledConsole"

///|
extern "js" fn ffi_opts_logger_options(
  format_date : @ffi.Js,
  mode : @ffi.Js,
) -> @ffi.Js =
  #| (formatDate, mode) => {
  #|   const _o = {};
  #|   if (formatDate !== undefined) _o["formatDate"] = formatDate;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty(options : @ffi.Js) -> Logger = "consolePretty"

///|
extern "js" fn ffi_opts_logger_options_2(
  colors : @ffi.Js,
  format_date : @ffi.Js,
) -> @ffi.Js =
  #| (colors, formatDate) => {
  #|   const _o = {};
  #|   if (colors !== undefined) _o["colors"] = colors;
  #|   if (formatDate !== undefined) _o["formatDate"] = formatDate;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty_browser(options : @ffi.Js) -> Logger = "consolePrettyBrowser"

///|
#module("effect/Logger")
extern "js" fn ffi_logger_console_pretty_tty(options : @ffi.Js) -> Logger = "consolePrettyTty"

///|
extern "js" fn ffi_opts_logger_options_3(
  flag : @ffi.Js,
  mode : @ffi.Js,
  batch_window : @ffi.Js,
) -> @ffi.Js =
  #| (flag, mode, batchWindow) => {
  #|   const _o = {};
  #|   if (flag !== undefined) _o["flag"] = flag;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (batchWindow !== undefined) _o["batchWindow"] = batchWindow;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Logger")
extern "js" fn ffi_logger_to_file(
  self_ : Logger,
  path : String,
  options : @ffi.Js,
) -> @ffi.Js = "toFile"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_is_metric(u : @ffi.Js) -> Bool = "isMetric"

///|
extern "js" fn ffi_opts_metric_options(
  description : @ffi.Js,
  max_age : @ffi.Js,
  max_size : @ffi.Js,
  quantiles : @ffi.Js,
) -> @ffi.Js =
  #| (description, maxAge, maxSize, quantiles) => {
  #|   const _o = {};
  #|   if (description !== undefined) _o["description"] = description;
  #|   if (maxAge !== undefined) _o["maxAge"] = maxAge;
  #|   if (maxSize !== undefined) _o["maxSize"] = maxSize;
  #|   if (quantiles !== undefined) _o["quantiles"] = quantiles;
  #|   return _o;
  #| }

///|
#module("effect/Metric")
extern "js" fn ffi_metric_summary_with_timestamp(
  name : String,
  options : @ffi.Js,
) -> Summary = "summaryWithTimestamp"

///|
extern "js" fn ffi_opts_metric_options_2(
  description : @ffi.Js,
  boundaries : @ffi.Js,
) -> @ffi.Js =
  #| (description, boundaries) => {
  #|   const _o = {};
  #|   if (description !== undefined) _o["description"] = description;
  #|   if (boundaries !== undefined) _o["boundaries"] = boundaries;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/Metric")
extern "js" fn ffi_metric_timer(name : String, options : @ffi.Js) -> Histogram = "timer"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_remove(self_ : Metric) -> @ffi.Js = "remove"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_remove_unsafe(
  self_ : Metric,
  context : @ffi.Js,
) -> Unit = "removeUnsafe"

///|
extern "js" fn ffi_opts_metric_hooks(
  get : (@ffi.Js) -> @ffi.Js,
  update : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  modify : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (get, update, modify) => {
  #|   const _o = {};
  #|   if (get !== undefined) _o["get"] = get;
  #|   if (update !== undefined) _o["update"] = update;
  #|   if (modify !== undefined) _o["modify"] = modify;
  #|   return _o;
  #| }

///|
#module("effect/Metric")
extern "js" fn ffi_metric_register_unsafe(
  self_ : Metric,
  context : @ffi.Js,
  hooks : @ffi.Js,
) -> Registration = "registerUnsafe"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_map_input(
  self_ : Metric,
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> Metric = "mapInput"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_with_constant_input(
  self_ : Metric,
  input : @ffi.Js,
) -> Metric = "withConstantInput"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_with_attributes(
  self_ : Metric,
  attributes : Attributes,
) -> Metric = "withAttributes"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_snapshot_unsafe(context : @ffi.Js) -> @ffi.Js = "snapshotUnsafe"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_boundaries_from_iterable(
  iterable : @ffi.Js,
) -> @ffi.Js = "boundariesFromIterable"

///|
extern "js" fn ffi_opts_metric_options_3(
  start : @ffi.Js,
  width : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (start, width, count) => {
  #|   const _o = {};
  #|   if (start !== undefined) _o["start"] = start;
  #|   if (width !== undefined) _o["width"] = width;
  #|   if (count !== undefined) _o["count"] = count;
  #|   return _o;
  #| }

///|
#module("effect/Metric")
extern "js" fn ffi_metric_linear_boundaries(options : @ffi.Js) -> @ffi.Js = "linearBoundaries"

///|
extern "js" fn ffi_opts_metric_options_4(
  start : @ffi.Js,
  factor : @ffi.Js,
  count : @ffi.Js,
) -> @ffi.Js =
  #| (start, factor, count) => {
  #|   const _o = {};
  #|   if (start !== undefined) _o["start"] = start;
  #|   if (factor !== undefined) _o["factor"] = factor;
  #|   if (count !== undefined) _o["count"] = count;
  #|   return _o;
  #| }

///|
#module("effect/Metric")
extern "js" fn ffi_metric_exponential_boundaries(options : @ffi.Js) -> @ffi.Js = "exponentialBoundaries"

///|
extern "js" fn ffi_metric_enable_runtime_metrics_layer() -> @ffi.Js =
  #| () => import("effect/Metric").then((m) => m.enableRuntimeMetricsLayer)

///|
extern "js" fn ffi_metric_disable_runtime_metrics_layer() -> @ffi.Js =
  #| () => import("effect/Metric").then((m) => m.disableRuntimeMetricsLayer)

///|
#module("effect/Metric")
extern "js" fn ffi_metric_enable_runtime_metrics(self_ : @ffi.Js) -> @ffi.Js = "enableRuntimeMetrics"

///|
#module("effect/Metric")
extern "js" fn ffi_metric_disable_runtime_metrics(self_ : @ffi.Js) -> @ffi.Js = "disableRuntimeMetrics"

///|
extern "js" fn ffi_opts_tracer_options(
  span_id : @ffi.Js,
  trace_id : @ffi.Js,
  sampled : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js =
  #| (spanId, traceId, sampled, annotations) => {
  #|   const _o = {};
  #|   if (spanId !== undefined) _o["spanId"] = spanId;
  #|   if (traceId !== undefined) _o["traceId"] = traceId;
  #|   if (sampled !== undefined) _o["sampled"] = sampled;
  #|   if (annotations !== undefined) _o["annotations"] = annotations;
  #|   return _o;
  #| }

///|
#module("effect/Tracer")
extern "js" fn ffi_tracer_external_span(options : @ffi.Js) -> ExternalSpan = "externalSpan"

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer(options : OtlpOptions) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_options(
  resource : @ffi.Js,
  headers : @ffi.Js,
  concurrency : @ffi.Js,
  on_drop : @ffi.Js,
  logger_exclude_log_spans : @ffi.Js,
  logger_merge_with_existing : @ffi.Js,
) -> @ffi.Js =
  #| (resource, headers, concurrency, onDrop, loggerExcludeLogSpans, loggerMergeWithExisting) => {
  #|   const _o = {};
  #|   if (resource !== undefined) _o["resource"] = resource;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (onDrop !== undefined) _o["onDrop"] = onDrop;
  #|   if (loggerExcludeLogSpans !== undefined) _o["loggerExcludeLogSpans"] = loggerExcludeLogSpans;
  #|   if (loggerMergeWithExisting !== undefined) _o["loggerMergeWithExisting"] = loggerMergeWithExisting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
#module("effect/observability/Otlp")
extern "js" fn ffi_otlp_layer_protobuf(options : OtlpOptions) -> @ffi.Js = "layerProtobuf"

///|
extern "js" fn ffi_svc_flusher_register(
  self_ : Flusher,
  run : @ffi.Js,
) -> @ffi.Js =
  #| (self_, run) => self_.register(run)

///|
extern "js" fn ffi_otlp_exporter_layer_flusher() -> @ffi.Js =
  #| () => import("effect/observability/OtlpExporter").then((m) => m.layerFlusher)

///|
#module("effect/observability/OtlpExporter")
extern "js" fn ffi_otlp_exporter_make(
  options : OtlpExporterOptionsHandle,
) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_otlp_logger_options(
  url : @ffi.Js,
  resource : @ffi.Js,
  headers : @ffi.Js,
  compression : @ffi.Js,
  export_interval : @ffi.Js,
  max_batch_size : @ffi.Js,
  max_queue_size : @ffi.Js,
  concurrency : @ffi.Js,
  on_drop : @ffi.Js,
  shutdown_timeout : @ffi.Js,
  exclude_log_spans : @ffi.Js,
) -> @ffi.Js =
  #| (url, resource, headers, compression, exportInterval, maxBatchSize, maxQueueSize, concurrency, onDrop, shutdownTimeout, excludeLogSpans) => {
  #|   const _o = {};
  #|   if (url !== undefined) _o["url"] = url;
  #|   if (resource !== undefined) _o["resource"] = resource;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (compression !== undefined) _o["compression"] = compression;
  #|   if (exportInterval !== undefined) _o["exportInterval"] = exportInterval;
  #|   if (maxBatchSize !== undefined) _o["maxBatchSize"] = maxBatchSize;
  #|   if (maxQueueSize !== undefined) _o["maxQueueSize"] = maxQueueSize;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (onDrop !== undefined) _o["onDrop"] = onDrop;
  #|   if (shutdownTimeout !== undefined) _o["shutdownTimeout"] = shutdownTimeout;
  #|   if (excludeLogSpans !== undefined) _o["excludeLogSpans"] = excludeLogSpans;
  #|   return _o;
  #| }

///|
#module("effect/observability/OtlpLogger")
extern "js" fn ffi_otlp_logger_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_otlp_logger_options_2(
  url : @ffi.Js,
  resource : @ffi.Js,
  headers : @ffi.Js,
  compression : @ffi.Js,
  export_interval : @ffi.Js,
  max_batch_size : @ffi.Js,
  max_queue_size : @ffi.Js,
  concurrency : @ffi.Js,
  on_drop : @ffi.Js,
  shutdown_timeout : @ffi.Js,
  exclude_log_spans : @ffi.Js,
  merge_with_existing : @ffi.Js,
) -> @ffi.Js =
  #| (url, resource, headers, compression, exportInterval, maxBatchSize, maxQueueSize, concurrency, onDrop, shutdownTimeout, excludeLogSpans, mergeWithExisting) => {
  #|   const _o = {};
  #|   if (url !== undefined) _o["url"] = url;
  #|   if (resource !== undefined) _o["resource"] = resource;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (compression !== undefined) _o["compression"] = compression;
  #|   if (exportInterval !== undefined) _o["exportInterval"] = exportInterval;
  #|   if (maxBatchSize !== undefined) _o["maxBatchSize"] = maxBatchSize;
  #|   if (maxQueueSize !== undefined) _o["maxQueueSize"] = maxQueueSize;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (onDrop !== undefined) _o["onDrop"] = onDrop;
  #|   if (shutdownTimeout !== undefined) _o["shutdownTimeout"] = shutdownTimeout;
  #|   if (excludeLogSpans !== undefined) _o["excludeLogSpans"] = excludeLogSpans;
  #|   if (mergeWithExisting !== undefined) _o["mergeWithExisting"] = mergeWithExisting;
  #|   return _o;
  #| }

///|
#module("effect/observability/OtlpLogger")
extern "js" fn ffi_otlp_logger_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_logger_options_3(
  resource : @ffi.Js,
  headers : @ffi.Js,
  concurrency : @ffi.Js,
  on_drop : @ffi.Js,
  exclude_log_spans : @ffi.Js,
  merge_with_existing : @ffi.Js,
) -> @ffi.Js =
  #| (resource, headers, concurrency, onDrop, excludeLogSpans, mergeWithExisting) => {
  #|   const _o = {};
  #|   if (resource !== undefined) _o["resource"] = resource;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (onDrop !== undefined) _o["onDrop"] = onDrop;
  #|   if (excludeLogSpans !== undefined) _o["excludeLogSpans"] = excludeLogSpans;
  #|   if (mergeWithExisting !== undefined) _o["mergeWithExisting"] = mergeWithExisting;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpLogger")
extern "js" fn ffi_otlp_logger_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
extern "js" fn ffi_opts_otlp_metrics_options(
  url : @ffi.Js,
  resource : @ffi.Js,
  headers : @ffi.Js,
  compression : @ffi.Js,
  export_interval : @ffi.Js,
  shutdown_timeout : @ffi.Js,
  temporality : @ffi.Js,
) -> @ffi.Js =
  #| (url, resource, headers, compression, exportInterval, shutdownTimeout, temporality) => {
  #|   const _o = {};
  #|   if (url !== undefined) _o["url"] = url;
  #|   if (resource !== undefined) _o["resource"] = resource;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (compression !== undefined) _o["compression"] = compression;
  #|   if (exportInterval !== undefined) _o["exportInterval"] = exportInterval;
  #|   if (shutdownTimeout !== undefined) _o["shutdownTimeout"] = shutdownTimeout;
  #|   if (temporality !== undefined) _o["temporality"] = temporality;
  #|   return _o;
  #| }

///|
#module("effect/observability/OtlpMetrics")
extern "js" fn ffi_otlp_metrics_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpMetrics")
extern "js" fn ffi_otlp_metrics_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_metrics_options_2(
  resource : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (resource, headers) => {
  #|   const _o = {};
  #|   if (resource !== undefined) _o["resource"] = resource;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpMetrics")
extern "js" fn ffi_otlp_metrics_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
extern "js" fn ffi_opts_otlp_proxy_options(
  base_url : @ffi.Js,
  urls : @ffi.Js,
  headers : @ffi.Js,
  max_body_size : @ffi.Js,
  timeout : @ffi.Js,
) -> @ffi.Js =
  #| (baseUrl, urls, headers, maxBodySize, timeout) => {
  #|   const _o = {};
  #|   if (baseUrl !== undefined) _o["baseUrl"] = baseUrl;
  #|   if (urls !== undefined) _o["urls"] = urls;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (maxBodySize !== undefined) _o["maxBodySize"] = maxBodySize;
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   return _o;
  #| }

///|
#module("effect/observability/OtlpProxy")
extern "js" fn ffi_otlp_proxy_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_otlp_resource_options(
  service_name : @ffi.Js,
  service_version : @ffi.Js,
  attributes : @ffi.Js,
) -> @ffi.Js =
  #| (serviceName, serviceVersion, attributes) => {
  #|   const _o = {};
  #|   if (serviceName !== undefined) _o["serviceName"] = serviceName;
  #|   if (serviceVersion !== undefined) _o["serviceVersion"] = serviceVersion;
  #|   if (attributes !== undefined) _o["attributes"] = attributes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_resource_make(options : @ffi.Js) -> Resource = "make"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_from_config(options : @ffi.Js) -> @ffi.Js = "fromConfig"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_service_name_unsafe(
  resource : Resource,
) -> String = "serviceNameUnsafe"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_entries_to_attributes(
  entries : @ffi.Js,
) -> @ffi.Js = "entriesToAttributes"

///|
#module("effect/observability/OtlpResource")
extern "js" fn ffi_otlp_resource_unknown_to_attribute_value(
  value : @ffi.Js,
) -> AnyValue = "unknownToAttributeValue"

///|
extern "js" fn ffi_svc_otlp_serialization_traces(
  self_ : OtlpSerialization,
  data : TraceData,
) -> @ffi.Js =
  #| (self_, data) => self_.traces(data)

///|
extern "js" fn ffi_svc_otlp_serialization_metrics(
  self_ : OtlpSerialization,
  data : MetricsData,
) -> @ffi.Js =
  #| (self_, data) => self_.metrics(data)

///|
extern "js" fn ffi_svc_otlp_serialization_logs(
  self_ : OtlpSerialization,
  data : LogsData,
) -> @ffi.Js =
  #| (self_, data) => self_.logs(data)

///|
extern "js" fn ffi_otlp_serialization_layer_json() -> @ffi.Js =
  #| () => import("effect/observability/OtlpSerialization").then((m) => m.layerJson)

///|
extern "js" fn ffi_otlp_serialization_layer_protobuf() -> @ffi.Js =
  #| () => import("effect/observability/OtlpSerialization").then((m) => m.layerProtobuf)

///|
extern "js" fn ffi_opts_otlp_tracer_options(
  url : @ffi.Js,
  resource : @ffi.Js,
  headers : @ffi.Js,
  compression : @ffi.Js,
  export_interval : @ffi.Js,
  max_batch_size : @ffi.Js,
  max_queue_size : @ffi.Js,
  concurrency : @ffi.Js,
  on_drop : @ffi.Js,
  shutdown_timeout : @ffi.Js,
  sampler : @ffi.Js,
) -> @ffi.Js =
  #| (url, resource, headers, compression, exportInterval, maxBatchSize, maxQueueSize, concurrency, onDrop, shutdownTimeout, sampler) => {
  #|   const _o = {};
  #|   if (url !== undefined) _o["url"] = url;
  #|   if (resource !== undefined) _o["resource"] = resource;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (compression !== undefined) _o["compression"] = compression;
  #|   if (exportInterval !== undefined) _o["exportInterval"] = exportInterval;
  #|   if (maxBatchSize !== undefined) _o["maxBatchSize"] = maxBatchSize;
  #|   if (maxQueueSize !== undefined) _o["maxQueueSize"] = maxQueueSize;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (onDrop !== undefined) _o["onDrop"] = onDrop;
  #|   if (shutdownTimeout !== undefined) _o["shutdownTimeout"] = shutdownTimeout;
  #|   if (sampler !== undefined) _o["sampler"] = sampler;
  #|   return _o;
  #| }

///|
#module("effect/observability/OtlpTracer")
extern "js" fn ffi_otlp_tracer_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/observability/OtlpTracer")
extern "js" fn ffi_otlp_tracer_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_otlp_tracer_options_2(
  resource : @ffi.Js,
  headers : @ffi.Js,
  concurrency : @ffi.Js,
  on_drop : @ffi.Js,
) -> @ffi.Js =
  #| (resource, headers, concurrency, onDrop) => {
  #|   const _o = {};
  #|   if (resource !== undefined) _o["resource"] = resource;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (onDrop !== undefined) _o["onDrop"] = onDrop;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/OtlpTracer")
extern "js" fn ffi_otlp_tracer_layer_from_config(options : @ffi.Js) -> @ffi.Js = "layerFromConfig"

///|
extern "js" fn ffi_opts_prometheus_metrics_options(
  prefix : @ffi.Js,
  metric_name_mapper : @ffi.Js,
) -> @ffi.Js =
  #| (prefix, metricNameMapper) => {
  #|   const _o = {};
  #|   if (prefix !== undefined) _o["prefix"] = prefix;
  #|   if (metricNameMapper !== undefined) _o["metricNameMapper"] = metricNameMapper;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/observability/PrometheusMetrics")
extern "js" fn ffi_prometheus_metrics_format_unsafe(
  context : @ffi.Js,
  options : @ffi.Js,
) -> String = "formatUnsafe"

///|
extern "js" fn ffi_make_otlp_options(
  base_url : @ffi.Js,
  resource : @ffi.Js,
  headers : @ffi.Js,
  compression : @ffi.Js,
  max_batch_size : @ffi.Js,
  max_queue_size : @ffi.Js,
  concurrency : @ffi.Js,
  on_drop : @ffi.Js,
  logger_export_interval : @ffi.Js,
  logger_exclude_log_spans : @ffi.Js,
  logger_merge_with_existing : @ffi.Js,
  metrics_export_interval : @ffi.Js,
  metrics_temporality : @ffi.Js,
  tracer_export_interval : @ffi.Js,
  tracer_sampler : @ffi.Js,
  shutdown_timeout : @ffi.Js,
) -> @ffi.Js =
  #| (baseUrl, resource, headers, compression, maxBatchSize, maxQueueSize, concurrency, onDrop, loggerExportInterval, loggerExcludeLogSpans, loggerMergeWithExisting, metricsExportInterval, metricsTemporality, tracerExportInterval, tracerSampler, shutdownTimeout) => {
  #|   const _o = {};
  #|   if (baseUrl !== undefined) _o["baseUrl"] = baseUrl;
  #|   if (resource !== undefined) _o["resource"] = resource;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (compression !== undefined) _o["compression"] = compression;
  #|   if (maxBatchSize !== undefined) _o["maxBatchSize"] = maxBatchSize;
  #|   if (maxQueueSize !== undefined) _o["maxQueueSize"] = maxQueueSize;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (onDrop !== undefined) _o["onDrop"] = onDrop;
  #|   if (loggerExportInterval !== undefined) _o["loggerExportInterval"] = loggerExportInterval;
  #|   if (loggerExcludeLogSpans !== undefined) _o["loggerExcludeLogSpans"] = loggerExcludeLogSpans;
  #|   if (loggerMergeWithExisting !== undefined) _o["loggerMergeWithExisting"] = loggerMergeWithExisting;
  #|   if (metricsExportInterval !== undefined) _o["metricsExportInterval"] = metricsExportInterval;
  #|   if (metricsTemporality !== undefined) _o["metricsTemporality"] = metricsTemporality;
  #|   if (tracerExportInterval !== undefined) _o["tracerExportInterval"] = tracerExportInterval;
  #|   if (tracerSampler !== undefined) _o["tracerSampler"] = tracerSampler;
  #|   if (shutdownTimeout !== undefined) _o["shutdownTimeout"] = shutdownTimeout;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_get_any_value_string_value(self_ : AnyValue) -> @ffi.Js =
  #| (self_) => self_.stringValue

///|
extern "js" fn ffi_get_any_value_bool_value(self_ : AnyValue) -> @ffi.Js =
  #| (self_) => self_.boolValue

///|
extern "js" fn ffi_get_any_value_double_value(self_ : AnyValue) -> @ffi.Js =
  #| (self_) => self_.doubleValue

///|
extern "js" fn ffi_get_any_value_bytes_value(self_ : AnyValue) -> @ffi.Js =
  #| (self_) => self_.bytesValue

///|
extern "js" fn ffi_get_external_span_tag(self_ : ExternalSpan) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_external_span_span_id(self_ : ExternalSpan) -> String =
  #| (self_) => self_.spanId

///|
extern "js" fn ffi_get_external_span_trace_id(self_ : ExternalSpan) -> String =
  #| (self_) => self_.traceId

///|
extern "js" fn ffi_get_external_span_sampled(self_ : ExternalSpan) -> @ffi.Js =
  #| (self_) => self_.sampled

///|
extern "js" fn ffi_get_external_span_annotations(
  self_ : ExternalSpan,
) -> @ffi.Js =
  #| (self_) => self_.annotations

///|
extern "js" fn ffi_get_key_value_key(self_ : KeyValue) -> String =
  #| (self_) => self_.key

///|
extern "js" fn ffi_get_key_value_value(self_ : KeyValue) -> AnyValue =
  #| (self_) => self_.value

///|
extern "js" fn ffi_get_resource_attributes(self_ : Resource) -> @ffi.Js =
  #| (self_) => self_.attributes

///|
extern "js" fn ffi_get_resource_dropped_attributes_count(
  self_ : Resource,
) -> @ffi.Js =
  #| (self_) => self_.droppedAttributesCount
