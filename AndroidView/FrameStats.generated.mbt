///|
/// This is the base class for frame statistics.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats>
/// java: android.view.FrameStats
pub struct FrameStats(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FrameStats with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FrameStats with fn from_jobject(obj) {
  FrameStats(obj)
}

///|
pub impl @JniRuntime.JavaObject for FrameStats with fn static_class_name() {
  Some(b"android/view/FrameStats")
}

///|
pub impl Eq for FrameStats with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FrameStats with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FrameStats with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FrameStats with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FrameStats with Eq::{equal, not_equal}

///|
pub extend FrameStats with Hash::{hash_combine, hash}

///|
pub extend FrameStats with Show::{output, to_string}

///|
pub impl @debug.Debug for FrameStats with fn to_repr(self) {
  @debug.Repr::opaque_("FrameStats", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FrameStats with @debug.Debug::{to_repr}

///|
pub(open) trait IsFrameStats {
  fn as_frame_stats(Self) -> FrameStats
}

///|
pub impl IsFrameStats for FrameStats with fn as_frame_stats(self) {
  self
}

///|
pub extend FrameStats with IsFrameStats::{as_frame_stats}

///|
pub impl @JavaLang.IsObject for FrameStats with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FrameStats with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#UNDEFINED_TIME_NANO>
pub const FrameStats_UNDEFINED_TIME_NANO : Int64 = -1L

///|
let m_frame_stats__end_time_nano : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FrameStats", b"getEndTimeNano", b"()J", false,
)

///|
/// Gets the end time of the interval for which these statistics apply.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getEndTimeNano()>
pub fn FrameStats::end_time_nano(self : FrameStats) -> Int64 {
  let value = m_frame_stats__end_time_nano.invoke_i64_0(self.0)
  value
}

///|
let m_frame_stats__frame_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FrameStats", b"getFrameCount", b"()I", false,
)

///|
/// Gets the number of frames for which there is data.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getFrameCount()>
pub fn FrameStats::frame_count(self : FrameStats) -> Int32 {
  let value = m_frame_stats__frame_count.invoke_i32_0(self.0)
  value
}

///|
let m_frame_stats__get_frame_presented_time_nano : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FrameStats", b"getFramePresentedTimeNano", b"(I)J", false,
)

///|
/// Get the time a frame at a given index was presented.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getFramePresentedTimeNano(int)>
pub fn FrameStats::get_frame_presented_time_nano(
  self : FrameStats,
  index : Int32,
) -> Int64 {
  let value = m_frame_stats__get_frame_presented_time_nano.invoke_i64_i32(
    self.0,
    index,
  )
  value
}

///|
let m_frame_stats__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FrameStats", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#FrameStats()>
pub fn FrameStats::new() -> FrameStats {
  let made = m_frame_stats__new.invoke_new_0()
  match made {
    Some(obj) => FrameStats::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FrameStats::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_frame_stats__refresh_period_nano : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FrameStats", b"getRefreshPeriodNano", b"()J", false,
)

///|
/// Gets the refresh period of the display hosting the window(s) for which these statistics apply.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getRefreshPeriodNano()>
pub fn FrameStats::refresh_period_nano(self : FrameStats) -> Int64 {
  let value = m_frame_stats__refresh_period_nano.invoke_i64_0(self.0)
  value
}

///|
let m_frame_stats__start_time_nano : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FrameStats", b"getStartTimeNano", b"()J", false,
)

///|
/// Gets the start time of the interval for which these statistics apply.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getStartTimeNano()>
pub fn FrameStats::start_time_nano(self : FrameStats) -> Int64 {
  let value = m_frame_stats__start_time_nano.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FrameStats::cast(obj : T) -> FrameStats? {
  @JniRuntime.cast(obj.as_jobject())
}
