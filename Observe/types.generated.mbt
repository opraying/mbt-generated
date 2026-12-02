// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Observe. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type AnyValue

///|
/// Read the `stringValue` field of `AnyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.AnyValue.stringValue`
/// - **TS Signature**: `stringValue?: string | null | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#AnyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L262
pub fn AnyValue::string_value(self : AnyValue) -> String? {
  let _jo0 = ffi_get_any_value_string_value(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `boolValue` field of `AnyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.AnyValue.boolValue`
/// - **TS Signature**: `boolValue?: boolean | null | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#AnyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L264
pub fn AnyValue::bool_value(self : AnyValue) -> Bool? {
  let _jb0 = ffi_get_any_value_bool_value(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `doubleValue` field of `AnyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.AnyValue.doubleValue`
/// - **TS Signature**: `doubleValue?: number | null | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#AnyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L268
pub fn AnyValue::double_value(self : AnyValue) -> Double? {
  let _jo0 = ffi_get_any_value_double_value(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `bytesValue` field of `AnyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.AnyValue.bytesValue`
/// - **TS Signature**: `bytesValue?: Uint8Array<ArrayBufferLike> | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#AnyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L274
pub fn AnyValue::bytes_value(self : AnyValue) -> Bytes? {
  let _jo0 = ffi_get_any_value_bytes_value(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Attributes

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type ExternalSpan

///|
/// Read the `_tag` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan._tag`
/// - **TS Signature**: `_tag: "ExternalSpan"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L216
pub fn ExternalSpan::tag(self : ExternalSpan) -> String {
  ffi_get_external_span_tag(self)
}

///|
/// Read the `spanId` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.spanId`
/// - **TS Signature**: `spanId: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L217
pub fn ExternalSpan::span_id(self : ExternalSpan) -> String {
  ffi_get_external_span_span_id(self)
}

///|
/// Read the `traceId` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.traceId`
/// - **TS Signature**: `traceId: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L218
pub fn ExternalSpan::trace_id(self : ExternalSpan) -> String {
  ffi_get_external_span_trace_id(self)
}

///|
/// Read the `sampled` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.sampled`
/// - **TS Signature**: `sampled: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L219
pub fn ExternalSpan::sampled(self : ExternalSpan) -> Bool {
  @ffi.ffi_to_bool(ffi_get_external_span_sampled(self))
}

///|
/// Read the `annotations` field of `ExternalSpan`.
///
/// - **Upstream**: `effect/Tracer.ExternalSpan.annotations`
/// - **TS Signature**: `annotations: Context<never>`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/Tracer#ExternalSpan
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/Tracer.ts#L220
pub fn ExternalSpan::annotations(self : ExternalSpan) -> @Effect.Context {
  ffi_get_external_span_annotations(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type KeyValue

///|
/// Read the `key` field of `KeyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.KeyValue.key`
/// - **TS Signature**: `key: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#KeyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L248
pub fn KeyValue::key(self : KeyValue) -> String {
  ffi_get_key_value_key(self)
}

///|
/// Read the `value` field of `KeyValue`.
///
/// - **Upstream**: `effect/observability/OtlpResource.KeyValue.value`
/// - **TS Signature**: `value: AnyValue`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#KeyValue
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L250
pub fn KeyValue::value(self : KeyValue) -> AnyValue {
  ffi_get_key_value_value(self)
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type LogsData

///|
/// Construct a `LogsData` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn LogsData::from_json(json : Json) -> LogsData {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Metric

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type MetricsData

///|
/// Construct a `MetricsData` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn MetricsData::from_json(json : Json) -> MetricsData {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpExporterMakeResult

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpExporterOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpOptions

///|
/// Construct a `OtlpOptions` option/configuration handle.
///
/// - **Allowed `compression`**: `"gzip"` | `"none"`
///
/// - **Extension**: Generated typed constructor for opaque handle `OtlpOptions`.
pub fn OtlpOptions::make(
  base_url~ : String,
  resource? : Json,
  headers? : @Http.Headers,
  compression? : String,
  max_batch_size? : Double,
  max_queue_size? : Double,
  concurrency? : @Effect.Concurrency,
  on_drop? : (Double) -> Unit,
  logger_export_interval? : @Effect.Duration,
  logger_exclude_log_spans? : Bool,
  logger_merge_with_existing? : Bool,
  metrics_export_interval? : @Effect.Duration,
  metrics_temporality? : AggregationTemporality,
  tracer_export_interval? : @Effect.Duration,
  tracer_sampler? : Json,
  shutdown_timeout? : @Effect.Duration,
) -> OtlpOptions {
  ffi_make_otlp_options(
    @ffi.js(base_url),
    match resource {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match headers {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match compression {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match max_batch_size {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match max_queue_size {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match concurrency {
      Some(_ov) =>
        match _ov {
          @Effect.Concurrency::Bounded(_cn) => @ffi.js(_cn)
          @Effect.Concurrency::Unbounded => @ffi.js("unbounded")
          @Effect.Concurrency::Inherit => @ffi.js("inherit")
        }
      None => @ffi.ffi_undefined()
    },
    match on_drop {
      Some(_cb) =>
        @ffi.js(fn(_fx : @ffi.Js) -> @ffi.Js {
          _cb(_fx.cast())
          @ffi.ffi_undefined()
        })
      None => @ffi.ffi_undefined()
    },
    match logger_export_interval {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match logger_exclude_log_spans {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match logger_merge_with_existing {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match metrics_export_interval {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match metrics_temporality {
      Some(_ov) => @ffi.js(_ov.to_string())
      None => @ffi.ffi_undefined()
    },
    match tracer_export_interval {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match tracer_sampler {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match shutdown_timeout {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `OtlpOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OtlpOptions::from_json(json : Json) -> OtlpOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type OtlpProxyMakeResult

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Registration

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Resource

///|
/// Read the `attributes` field of `Resource`.
///
/// - **Upstream**: `effect/observability/OtlpResource.Resource.attributes`
/// - **TS Signature**: `attributes: KeyValue[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#Resource
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L27
pub fn Resource::attributes(self : Resource) -> Array[KeyValue] {
  let _ja0 : FixedArray[KeyValue] = ffi_get_resource_attributes(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `droppedAttributesCount` field of `Resource`.
///
/// - **Upstream**: `effect/observability/OtlpResource.Resource.droppedAttributesCount`
/// - **TS Signature**: `droppedAttributesCount: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/observability/OtlpResource#Resource
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/observability/OtlpResource.ts#L29
pub fn Resource::dropped_attributes_count(self : Resource) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_resource_dropped_attributes_count(self))
}

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Snapshot

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type Summary

///|
/// - **Extension**: Generated opaque handle for `Observe`.
#external
pub type TraceData

///|
/// Construct a `TraceData` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn TraceData::from_json(json : Json) -> TraceData {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// String-literal union `AggregationTemporality` from `effect/observability/OtlpMetrics`.
///
/// - **Extension**: Generated named string-union enum for `Observe`.
#derive(Eq, @debug.Debug)
pub(all) enum AggregationTemporality {
  Cumulative
  Delta
}

///|
pub extend AggregationTemporality with Eq::{equal, not_equal}

///|
pub extend AggregationTemporality with @debug.Debug::{to_repr}

///|
pub impl Show for AggregationTemporality with fn output(self, logger) {
  let s = match self {
    Cumulative => "cumulative"
    Delta => "delta"
  }
  logger.write_string(s)
}

///|
pub extend AggregationTemporality with Show::{to_string, output}

///|
/// Parse an upstream string literal into `AggregationTemporality`.
///
/// - **Extension**: Generated enum string parser.
pub fn AggregationTemporality::from_string(
  s : String,
) -> AggregationTemporality? {
  match s {
    "cumulative" => Some(Cumulative)
    "delta" => Some(Delta)
    _ => None
  }
}
