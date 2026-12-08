///|
/// Class containing timing data for various milestones in a frame lifecycle reported by the rendering subsystem.
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics>
/// java: android.view.FrameMetrics
pub struct FrameMetrics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FrameMetrics with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FrameMetrics with fn from_jobject(obj) {
  FrameMetrics(obj)
}

///|
pub impl @JniRuntime.JavaObject for FrameMetrics with fn static_class_name() {
  Some(b"android/view/FrameMetrics")
}

///|
pub impl Eq for FrameMetrics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FrameMetrics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FrameMetrics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FrameMetrics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FrameMetrics with Eq::{equal, not_equal}

///|
pub extend FrameMetrics with Hash::{hash_combine, hash}

///|
pub extend FrameMetrics with Show::{output, to_string}

///|
pub impl @debug.Debug for FrameMetrics with fn to_repr(self) {
  @debug.Repr::opaque_("FrameMetrics", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FrameMetrics with @debug.Debug::{to_repr}

///|
pub(open) trait IsFrameMetrics {
  fn as_frame_metrics(Self) -> FrameMetrics
}

///|
pub impl IsFrameMetrics for FrameMetrics with fn as_frame_metrics(self) {
  self
}

///|
pub extend FrameMetrics with IsFrameMetrics::{as_frame_metrics}

///|
pub impl @JavaLang.IsObject for FrameMetrics with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FrameMetrics with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#ANIMATION_DURATION>
pub const FrameMetrics_ANIMATION_DURATION : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#COMMAND_ISSUE_DURATION>
pub const FrameMetrics_COMMAND_ISSUE_DURATION : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#DEADLINE>
pub const FrameMetrics_DEADLINE : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#DRAW_DURATION>
pub const FrameMetrics_DRAW_DURATION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#FIRST_DRAW_FRAME>
pub const FrameMetrics_FIRST_DRAW_FRAME : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#GPU_DURATION>
pub const FrameMetrics_GPU_DURATION : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#INPUT_HANDLING_DURATION>
pub const FrameMetrics_INPUT_HANDLING_DURATION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#INTENDED_VSYNC_TIMESTAMP>
pub const FrameMetrics_INTENDED_VSYNC_TIMESTAMP : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#LAYOUT_MEASURE_DURATION>
pub const FrameMetrics_LAYOUT_MEASURE_DURATION : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#SWAP_BUFFERS_DURATION>
pub const FrameMetrics_SWAP_BUFFERS_DURATION : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#SYNC_DURATION>
pub const FrameMetrics_SYNC_DURATION : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#TOTAL_DURATION>
pub const FrameMetrics_TOTAL_DURATION : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#UNKNOWN_DELAY_DURATION>
pub const FrameMetrics_UNKNOWN_DELAY_DURATION : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#VSYNC_TIMESTAMP>
pub const FrameMetrics_VSYNC_TIMESTAMP : Int32 = 11

///|
let m_frame_metrics__get_metric : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FrameMetrics", b"getMetric", b"(I)J", false,
)

///|
/// Retrieves the value associated with Metric identifier `id` for this frame.
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#getMetric(int)>
pub fn FrameMetrics::get_metric(self : FrameMetrics, id : Int32) -> Int64 {
  let value = m_frame_metrics__get_metric.invoke_i64_i32(self.0, id)
  value
}

///|
let m_frame_metrics__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FrameMetrics", b"<init>", b"(Landroid/view/FrameMetrics;)V", false,
)

///|
/// Constructs a FrameMetrics object as a copy.
/// Docs: <https://developer.android.com/reference/android/view/FrameMetrics#FrameMetrics(android.view.FrameMetrics)>
pub fn[T : IsFrameMetrics] FrameMetrics::new(other : T) -> FrameMetrics {
  let made = m_frame_metrics__new.invoke_new_obj(
    other.as_frame_metrics().as_jobject(),
  )
  match made {
    Some(obj) => FrameMetrics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FrameMetrics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FrameMetrics::cast(obj : T) -> FrameMetrics? {
  @JniRuntime.cast(obj.as_jobject())
}
