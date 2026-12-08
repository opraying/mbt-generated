///|
/// This class can be used to record and return data about per-frame durations.
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator>
/// java: androidx.core.app.FrameMetricsAggregator
pub struct FrameMetricsAggregator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FrameMetricsAggregator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FrameMetricsAggregator with fn from_jobject(
  obj,
) {
  FrameMetricsAggregator(obj)
}

///|
pub impl @JniRuntime.JavaObject for FrameMetricsAggregator with fn static_class_name() {
  Some(b"androidx/core/app/FrameMetricsAggregator")
}

///|
pub impl Eq for FrameMetricsAggregator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FrameMetricsAggregator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FrameMetricsAggregator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FrameMetricsAggregator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FrameMetricsAggregator with Eq::{equal, not_equal}

///|
pub extend FrameMetricsAggregator with Hash::{hash_combine, hash}

///|
pub extend FrameMetricsAggregator with Show::{output, to_string}

///|
pub impl @debug.Debug for FrameMetricsAggregator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FrameMetricsAggregator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FrameMetricsAggregator with @debug.Debug::{to_repr}

///|
pub(open) trait IsFrameMetricsAggregator {
  fn as_frame_metrics_aggregator(Self) -> FrameMetricsAggregator
}

///|
pub impl IsFrameMetricsAggregator for FrameMetricsAggregator with fn as_frame_metrics_aggregator(
  self,
) {
  self
}

///|
pub extend FrameMetricsAggregator with IsFrameMetricsAggregator::{
  as_frame_metrics_aggregator,
}

///|
pub impl @JavaLang.IsObject for FrameMetricsAggregator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FrameMetricsAggregator with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#ANIMATION_DURATION>
pub const FrameMetricsAggregator_ANIMATION_DURATION : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#ANIMATION_INDEX>
pub const FrameMetricsAggregator_ANIMATION_INDEX : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#COMMAND_DURATION>
pub const FrameMetricsAggregator_COMMAND_DURATION : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#COMMAND_INDEX>
pub const FrameMetricsAggregator_COMMAND_INDEX : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#DELAY_DURATION>
pub const FrameMetricsAggregator_DELAY_DURATION : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#DELAY_INDEX>
pub const FrameMetricsAggregator_DELAY_INDEX : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#DRAW_DURATION>
pub const FrameMetricsAggregator_DRAW_DURATION : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#DRAW_INDEX>
pub const FrameMetricsAggregator_DRAW_INDEX : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#EVERY_DURATION>
pub const FrameMetricsAggregator_EVERY_DURATION : Int32 = 511

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#INPUT_DURATION>
pub const FrameMetricsAggregator_INPUT_DURATION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#INPUT_INDEX>
pub const FrameMetricsAggregator_INPUT_INDEX : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#LAYOUT_MEASURE_DURATION>
pub const FrameMetricsAggregator_LAYOUT_MEASURE_DURATION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#LAYOUT_MEASURE_INDEX>
pub const FrameMetricsAggregator_LAYOUT_MEASURE_INDEX : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#SWAP_DURATION>
pub const FrameMetricsAggregator_SWAP_DURATION : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#SWAP_INDEX>
pub const FrameMetricsAggregator_SWAP_INDEX : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#SYNC_DURATION>
pub const FrameMetricsAggregator_SYNC_DURATION : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#SYNC_INDEX>
pub const FrameMetricsAggregator_SYNC_INDEX : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#TOTAL_DURATION>
pub const FrameMetricsAggregator_TOTAL_DURATION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#TOTAL_INDEX>
pub const FrameMetricsAggregator_TOTAL_INDEX : Int32 = 0

///|
let m_frame_metrics_aggregator__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/FrameMetricsAggregator", b"add", b"(Landroid/app/Activity;)V",
  false,
)

///|
/// Starts recording frame metrics for the given activity.
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#add(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] FrameMetricsAggregator::add(
  self : FrameMetricsAggregator,
  activity : T,
) -> Unit {
  m_frame_metrics_aggregator__add.invoke_void_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
}

///|
let m_frame_metrics_aggregator__metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/FrameMetricsAggregator", b"getMetrics", b"()[Landroid/util/SparseIntArray;",
  false,
)

///|
/// Returns the currently-collected metrics in an array of SparseIntArray objects.
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#getMetrics()>
pub fn FrameMetricsAggregator::metrics(
  self : FrameMetricsAggregator,
) -> @JniRuntime.JObjectArray[@AndroidUtil.SparseIntArray]? {
  let value = m_frame_metrics_aggregator__metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_frame_metrics_aggregator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/FrameMetricsAggregator", b"<init>", b"()V", false,
)

///|
/// Constructs a FrameMetricsAggregator object that will track `#TOTAL_DURATION` metrics.
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#FrameMetricsAggregator()>
pub fn FrameMetricsAggregator::new() -> FrameMetricsAggregator {
  let made = m_frame_metrics_aggregator__new.invoke_new_0()
  match made {
    Some(obj) => FrameMetricsAggregator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FrameMetricsAggregator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_frame_metrics_aggregator__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/FrameMetricsAggregator", b"<init>", b"(I)V", false,
)

///|
/// Constructs a FrameMetricsAggregator object that will track the metrics specified bty `metricTypeFlags`, which is a value derived by OR'ing together metrics constants such as `#TOTAL_DURATION`
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#FrameMetricsAggregator(int)>
pub fn FrameMetricsAggregator::new_int(
  metric_type_flags : Int32,
) -> FrameMetricsAggregator {
  let made = m_frame_metrics_aggregator__new_int.invoke_new_i32(
    metric_type_flags,
  )
  match made {
    Some(obj) => FrameMetricsAggregator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FrameMetricsAggregator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_frame_metrics_aggregator__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/FrameMetricsAggregator", b"remove", b"(Landroid/app/Activity;)[Landroid/util/SparseIntArray;",
  false,
)

///|
/// Stops recording metrics for `activity` and returns the collected metrics so far.
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#remove(android.app.Activity)>
pub fn[T : @AndroidApp.IsActivity] FrameMetricsAggregator::remove(
  self : FrameMetricsAggregator,
  activity : T,
) -> @JniRuntime.JObjectArray[@AndroidUtil.SparseIntArray]? {
  let value = m_frame_metrics_aggregator__remove.invoke_obj_obj(
    self.0,
    activity.as_activity().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_frame_metrics_aggregator__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/FrameMetricsAggregator", b"reset", b"()[Landroid/util/SparseIntArray;",
  false,
)

///|
/// Resets the metrics data and returns the currently-collected metrics.
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#reset()>
pub fn FrameMetricsAggregator::reset(
  self : FrameMetricsAggregator,
) -> @JniRuntime.JObjectArray[@AndroidUtil.SparseIntArray]? {
  let value = m_frame_metrics_aggregator__reset.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_frame_metrics_aggregator__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/FrameMetricsAggregator", b"stop", b"()[Landroid/util/SparseIntArray;",
  false,
)

///|
/// Stops recording metrics for all Activities currently being tracked.
/// Docs: <https://developer.android.com/reference/androidx/core/app/FrameMetricsAggregator#stop()>
pub fn FrameMetricsAggregator::stop(
  self : FrameMetricsAggregator,
) -> @JniRuntime.JObjectArray[@AndroidUtil.SparseIntArray]? {
  let value = m_frame_metrics_aggregator__stop.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FrameMetricsAggregator::cast(
  obj : T,
) -> FrameMetricsAggregator? {
  @JniRuntime.cast(obj.as_jobject())
}
