///|
/// This class contains window animation frame statistics.
/// Docs: <https://developer.android.com/reference/android/view/WindowAnimationFrameStats>
/// java: android.view.WindowAnimationFrameStats
pub struct WindowAnimationFrameStats(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowAnimationFrameStats with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowAnimationFrameStats with fn from_jobject(
  obj,
) {
  WindowAnimationFrameStats(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowAnimationFrameStats with fn static_class_name() {
  Some(b"android/view/WindowAnimationFrameStats")
}

///|
pub impl Eq for WindowAnimationFrameStats with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowAnimationFrameStats with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowAnimationFrameStats with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowAnimationFrameStats with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowAnimationFrameStats with Eq::{equal, not_equal}

///|
pub extend WindowAnimationFrameStats with Hash::{hash_combine, hash}

///|
pub extend WindowAnimationFrameStats with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowAnimationFrameStats with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowAnimationFrameStats",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowAnimationFrameStats with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowAnimationFrameStats {
  fn as_window_animation_frame_stats(Self) -> WindowAnimationFrameStats
}

///|
pub impl IsWindowAnimationFrameStats for WindowAnimationFrameStats with fn as_window_animation_frame_stats(
  self,
) {
  self
}

///|
pub extend WindowAnimationFrameStats with IsWindowAnimationFrameStats::{
  as_window_animation_frame_stats,
}

///|
pub impl @AndroidOs.IsParcelable for WindowAnimationFrameStats with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend WindowAnimationFrameStats with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl IsFrameStats for WindowAnimationFrameStats with fn as_frame_stats(self) {
  FrameStats::from_jobject(self.0)
}

///|
pub extend WindowAnimationFrameStats with IsFrameStats::{as_frame_stats}

///|
pub impl @JavaLang.IsObject for WindowAnimationFrameStats with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowAnimationFrameStats with @JavaLang.IsObject::{as_object}

///|
let f_window_animation_frame_stats__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/WindowAnimationFrameStats", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/WindowAnimationFrameStats;>;
/// Docs: <https://developer.android.com/reference/android/view/WindowAnimationFrameStats#CREATOR>
pub fn WindowAnimationFrameStats::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_window_animation_frame_stats__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_window_animation_frame_stats__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowAnimationFrameStats", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowAnimationFrameStats#describeContents()>
pub fn WindowAnimationFrameStats::describe_contents(
  self : WindowAnimationFrameStats,
) -> Int32 {
  let value = m_window_animation_frame_stats__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_window_animation_frame_stats__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowAnimationFrameStats", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowAnimationFrameStats#toString()>
pub fn WindowAnimationFrameStats::to_string_(
  self : WindowAnimationFrameStats,
) -> String? {
  let value = m_window_animation_frame_stats__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_window_animation_frame_stats__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowAnimationFrameStats", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowAnimationFrameStats#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] WindowAnimationFrameStats::write_to_parcel(
  self : WindowAnimationFrameStats,
  parcel : T,
  flags : Int32,
) -> Unit {
  m_window_animation_frame_stats__write_to_parcel.invoke_void_obj_i32(
    self.0,
    parcel.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowAnimationFrameStats::cast(
  obj : T,
) -> WindowAnimationFrameStats? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the refresh period of the display hosting the window(s) for which these statistics apply.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getRefreshPeriodNano()>
pub fn WindowAnimationFrameStats::refresh_period_nano(
  self : WindowAnimationFrameStats,
) -> Int64 {
  self.as_frame_stats().refresh_period_nano()
}

///|
/// Gets the number of frames for which there is data.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getFrameCount()>
pub fn WindowAnimationFrameStats::frame_count(
  self : WindowAnimationFrameStats,
) -> Int32 {
  self.as_frame_stats().frame_count()
}

///|
/// Gets the start time of the interval for which these statistics apply.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getStartTimeNano()>
pub fn WindowAnimationFrameStats::start_time_nano(
  self : WindowAnimationFrameStats,
) -> Int64 {
  self.as_frame_stats().start_time_nano()
}

///|
/// Gets the end time of the interval for which these statistics apply.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getEndTimeNano()>
pub fn WindowAnimationFrameStats::end_time_nano(
  self : WindowAnimationFrameStats,
) -> Int64 {
  self.as_frame_stats().end_time_nano()
}

///|
/// Get the time a frame at a given index was presented.
/// Docs: <https://developer.android.com/reference/android/view/FrameStats#getFramePresentedTimeNano(int)>
pub fn WindowAnimationFrameStats::get_frame_presented_time_nano(
  self : WindowAnimationFrameStats,
  index : Int32,
) -> Int64 {
  self.as_frame_stats().get_frame_presented_time_nano(index)
}
