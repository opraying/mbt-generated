///|
/// The payload for `VsyncCallback` which includes frame information such as when the frame started being rendered, and multiple possible frame timelines and their information including
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.FrameData>
/// java: android.view.Choreographer$FrameData
pub struct Choreographer_FrameData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Choreographer_FrameData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Choreographer_FrameData with fn from_jobject(
  obj,
) {
  Choreographer_FrameData(obj)
}

///|
pub impl @JniRuntime.JavaObject for Choreographer_FrameData with fn static_class_name() {
  Some(b"android/view/Choreographer$FrameData")
}

///|
pub impl Eq for Choreographer_FrameData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Choreographer_FrameData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Choreographer_FrameData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Choreographer_FrameData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Choreographer_FrameData with Eq::{equal, not_equal}

///|
pub extend Choreographer_FrameData with Hash::{hash_combine, hash}

///|
pub extend Choreographer_FrameData with Show::{output, to_string}

///|
pub impl @debug.Debug for Choreographer_FrameData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Choreographer_FrameData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Choreographer_FrameData with @debug.Debug::{to_repr}

///|
pub(open) trait IsChoreographer_FrameData {
  fn as_choreographer_frame_data(Self) -> Choreographer_FrameData
}

///|
pub impl IsChoreographer_FrameData for Choreographer_FrameData with fn as_choreographer_frame_data(
  self,
) {
  self
}

///|
pub extend Choreographer_FrameData with IsChoreographer_FrameData::{
  as_choreographer_frame_data,
}

///|
pub impl @JavaLang.IsObject for Choreographer_FrameData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Choreographer_FrameData with @JavaLang.IsObject::{as_object}

///|
let m_choreographer_frame_data__frame_time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer$FrameData", b"getFrameTimeNanos", b"()J", false,
)

///|
/// The time in nanoseconds when the frame started being rendered.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.FrameData#getFrameTimeNanos()>
pub fn Choreographer_FrameData::frame_time_nanos(
  self : Choreographer_FrameData,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_choreographer_frame_data__frame_time_nanos.invoke_i64_0(self.0)
  value
}

///|
pub fn Choreographer_FrameData::frame_time_nanos_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_choreographer_frame_data__frame_timelines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer$FrameData", b"getFrameTimelines", b"()[Landroid/view/Choreographer$FrameTimeline;",
  false,
)

///|
/// The possible frame timelines, sorted chronologically.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.FrameData#getFrameTimelines()>
pub fn Choreographer_FrameData::frame_timelines(
  self : Choreographer_FrameData,
) -> @JniRuntime.JObjectArray[Choreographer_FrameTimeline] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_choreographer_frame_data__frame_timelines.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn Choreographer_FrameData::frame_timelines_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_choreographer_frame_data__preferred_frame_timeline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer$FrameData", b"getPreferredFrameTimeline", b"()Landroid/view/Choreographer$FrameTimeline;",
  false,
)

///|
/// The platform-preferred frame timeline.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.FrameData#getPreferredFrameTimeline()>
pub fn Choreographer_FrameData::preferred_frame_timeline(
  self : Choreographer_FrameData,
) -> Choreographer_FrameTimeline raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_choreographer_frame_data__preferred_frame_timeline.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Choreographer_FrameTimeline::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Choreographer_FrameTimeline::from_jobject(obj)
  }
}

///|
pub fn Choreographer_FrameData::preferred_frame_timeline_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] Choreographer_FrameData::cast(
  obj : T,
) -> Choreographer_FrameData? {
  @JniRuntime.cast(obj.as_jobject())
}
