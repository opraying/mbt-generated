///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator.MetricType>
/// java: androidx.core.app.FrameMetricsAggregator$MetricType
pub struct FrameMetricsAggregator_MetricType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FrameMetricsAggregator_MetricType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FrameMetricsAggregator_MetricType with fn from_jobject(
  obj,
) {
  FrameMetricsAggregator_MetricType(obj)
}

///|
pub impl @JniRuntime.JavaObject for FrameMetricsAggregator_MetricType with fn static_class_name() {
  Some(b"androidx/core/app/FrameMetricsAggregator$MetricType")
}

///|
pub impl Eq for FrameMetricsAggregator_MetricType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FrameMetricsAggregator_MetricType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FrameMetricsAggregator_MetricType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FrameMetricsAggregator_MetricType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FrameMetricsAggregator_MetricType with Eq::{equal, not_equal}

///|
pub extend FrameMetricsAggregator_MetricType with Hash::{hash_combine, hash}

///|
pub extend FrameMetricsAggregator_MetricType with Show::{output, to_string}

///|
pub impl @debug.Debug for FrameMetricsAggregator_MetricType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FrameMetricsAggregator_MetricType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FrameMetricsAggregator_MetricType with @debug.Debug::{to_repr}

///|
pub(open) trait IsFrameMetricsAggregator_MetricType {
  fn as_frame_metrics_aggregator_metric_type(Self) -> FrameMetricsAggregator_MetricType
}

///|
pub impl IsFrameMetricsAggregator_MetricType for FrameMetricsAggregator_MetricType with fn as_frame_metrics_aggregator_metric_type(
  self,
) {
  self
}

///|
pub extend FrameMetricsAggregator_MetricType with IsFrameMetricsAggregator_MetricType::{
  as_frame_metrics_aggregator_metric_type,
}

///|
pub impl @JavaLang.IsObject for FrameMetricsAggregator_MetricType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FrameMetricsAggregator_MetricType with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for FrameMetricsAggregator_MetricType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend FrameMetricsAggregator_MetricType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] FrameMetricsAggregator_MetricType::cast(
  obj : T,
) -> FrameMetricsAggregator_MetricType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.FrameMetricsAggregator$MetricType.annotationType`.
pub fn FrameMetricsAggregator_MetricType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> FrameMetricsAggregator_MetricType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/FrameMetricsAggregator$MetricType"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  FrameMetricsAggregator_MetricType::from_jobject(__proxy)
}
