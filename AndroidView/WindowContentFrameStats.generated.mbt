///|
/// This class contains window content frame statistics.
/// Docs: <https://developer.android.com/reference/android/view/WindowContentFrameStats>
/// java: android.view.WindowContentFrameStats
pub struct WindowContentFrameStats(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowContentFrameStats with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowContentFrameStats with fn from_jobject(
  obj,
) {
  WindowContentFrameStats(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowContentFrameStats with fn static_class_name() {
  Some(b"android/view/WindowContentFrameStats")
}

///|
pub impl Eq for WindowContentFrameStats with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowContentFrameStats with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowContentFrameStats with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowContentFrameStats with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowContentFrameStats with Eq::{equal, not_equal}

///|
pub extend WindowContentFrameStats with Hash::{hash_combine, hash}

///|
pub extend WindowContentFrameStats with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowContentFrameStats with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowContentFrameStats",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowContentFrameStats with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowContentFrameStats {
  fn as_window_content_frame_stats(Self) -> WindowContentFrameStats
}

///|
pub impl IsWindowContentFrameStats for WindowContentFrameStats with fn as_window_content_frame_stats(
  self,
) {
  self
}

///|
pub extend WindowContentFrameStats with IsWindowContentFrameStats::{
  as_window_content_frame_stats,
}

///|
pub impl @AndroidOs.IsParcelable for WindowContentFrameStats with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend WindowContentFrameStats with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsFrameStats for WindowContentFrameStats with fn as_frame_stats(self) {
  FrameStats::from_jobject(self.0)
}

///|
pub extend WindowContentFrameStats with IsFrameStats::{as_frame_stats}

///|
pub impl @JavaLang.IsObject for WindowContentFrameStats with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowContentFrameStats with @JavaLang.IsObject::{as_object}

///|
let f_window_content_frame_stats__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowContentFrameStats", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/WindowContentFrameStats;>;
/// Docs: <https://developer.android.com/reference/android/view/WindowContentFrameStats#CREATOR>
pub fn WindowContentFrameStats::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_window_content_frame_stats__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_window_content_frame_stats__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowContentFrameStats", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowContentFrameStats#describeContents()>
pub fn WindowContentFrameStats::describe_contents(
  self : WindowContentFrameStats,
) -> Int32 {
  let value = m_window_content_frame_stats__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_window_content_frame_stats__get_frame_posted_time_nano : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowContentFrameStats", b"getFramePostedTimeNano", b"(I)J", false,
)

///|
/// Get the time a frame at a given index was posted by the producer (e.g.
/// Docs: <https://developer.android.com/reference/android/view/WindowContentFrameStats#getFramePostedTimeNano(int)>
pub fn WindowContentFrameStats::get_frame_posted_time_nano(
  self : WindowContentFrameStats,
  index : Int32,
) -> Int64 {
  let value = m_window_content_frame_stats__get_frame_posted_time_nano.invoke_i64_i32(
    self.0,
    index,
  )
  value
}

///|
let m_window_content_frame_stats__get_frame_ready_time_nano : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowContentFrameStats", b"getFrameReadyTimeNano", b"(I)J", false,
)

///|
/// Get the time a frame at a given index was ready for presentation.
/// Docs: <https://developer.android.com/reference/android/view/WindowContentFrameStats#getFrameReadyTimeNano(int)>
pub fn WindowContentFrameStats::get_frame_ready_time_nano(
  self : WindowContentFrameStats,
  index : Int32,
) -> Int64 {
  let value = m_window_content_frame_stats__get_frame_ready_time_nano.invoke_i64_i32(
    self.0,
    index,
  )
  value
}

///|
let m_window_content_frame_stats__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowContentFrameStats", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowContentFrameStats#toString()>
pub fn WindowContentFrameStats::to_string_(
  self : WindowContentFrameStats,
) -> String? {
  let value = m_window_content_frame_stats__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_window_content_frame_stats__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowContentFrameStats", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowContentFrameStats#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] WindowContentFrameStats::write_to_parcel(
  self : WindowContentFrameStats,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_window_content_frame_stats__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowContentFrameStats::cast(
  obj : T,
) -> WindowContentFrameStats? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the refresh period of the display hosting the window(s) for which these statistics apply.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getRefreshPeriodNano()>
pub fn WindowContentFrameStats::refresh_period_nano(
  self : WindowContentFrameStats,
) -> Int64 {
  self.as_frame_stats().refresh_period_nano()
}

///|
/// Gets the number of frames for which there is data.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getFrameCount()>
pub fn WindowContentFrameStats::frame_count(
  self : WindowContentFrameStats,
) -> Int32 {
  self.as_frame_stats().frame_count()
}

///|
/// Gets the start time of the interval for which these statistics apply.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getStartTimeNano()>
pub fn WindowContentFrameStats::start_time_nano(
  self : WindowContentFrameStats,
) -> Int64 {
  self.as_frame_stats().start_time_nano()
}

///|
/// Gets the end time of the interval for which these statistics apply.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getEndTimeNano()>
pub fn WindowContentFrameStats::end_time_nano(
  self : WindowContentFrameStats,
) -> Int64 {
  self.as_frame_stats().end_time_nano()
}

///|
/// Get the time a frame at a given index was presented.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getFramePresentedTimeNano(int)>
pub fn WindowContentFrameStats::get_frame_presented_time_nano(
  self : WindowContentFrameStats,
  index : Int32,
) -> Int64 {
  self.as_frame_stats().get_frame_presented_time_nano(index)
}
