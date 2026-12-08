///|
/// Holds data that describes one possible VSync frame event to render at.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.FrameTimeline>
/// java: android.view.Choreographer$FrameTimeline
pub struct Choreographer_FrameTimeline(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Choreographer_FrameTimeline with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Choreographer_FrameTimeline with fn from_jobject(
  obj,
) {
  Choreographer_FrameTimeline(obj)
}

///|
pub impl @JniRuntime.JavaObject for Choreographer_FrameTimeline with fn static_class_name() {
  Some(b"android/view/Choreographer$FrameTimeline")
}

///|
pub impl Eq for Choreographer_FrameTimeline with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Choreographer_FrameTimeline with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Choreographer_FrameTimeline with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Choreographer_FrameTimeline with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Choreographer_FrameTimeline with Eq::{equal, not_equal}

///|
pub extend Choreographer_FrameTimeline with Hash::{hash_combine, hash}

///|
pub extend Choreographer_FrameTimeline with Show::{output, to_string}

///|
pub impl @debug.Debug for Choreographer_FrameTimeline with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Choreographer_FrameTimeline",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Choreographer_FrameTimeline with @debug.Debug::{to_repr}

///|
pub(open) trait IsChoreographer_FrameTimeline {
  fn as_choreographer_frame_timeline(Self) -> Choreographer_FrameTimeline
}

///|
pub impl IsChoreographer_FrameTimeline for Choreographer_FrameTimeline with fn as_choreographer_frame_timeline(
  self,
) {
  self
}

///|
pub extend Choreographer_FrameTimeline with IsChoreographer_FrameTimeline::{
  as_choreographer_frame_timeline,
}

///|
pub impl @JavaLang.IsObject for Choreographer_FrameTimeline with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Choreographer_FrameTimeline with @JavaLang.IsObject::{as_object}

///|
let m_choreographer_frame_timeline__deadline_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer$FrameTimeline", b"getDeadlineNanos", b"()J", false,
)

///|
/// The time in `System#nanoTime()` timebase which this frame needs to be ready by.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.FrameTimeline#getDeadlineNanos()>
pub fn Choreographer_FrameTimeline::deadline_nanos(
  self : Choreographer_FrameTimeline,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_choreographer_frame_timeline__deadline_nanos.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn Choreographer_FrameTimeline::deadline_nanos_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_choreographer_frame_timeline__expected_presentation_time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer$FrameTimeline", b"getExpectedPresentationTimeNanos",
  b"()J", false,
)

///|
/// The time in `System#nanoTime()` timebase which this frame is expected to be presented.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.FrameTimeline#getExpectedPresentationTimeNanos()>
pub fn Choreographer_FrameTimeline::expected_presentation_time_nanos(
  self : Choreographer_FrameTimeline,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_choreographer_frame_timeline__expected_presentation_time_nanos.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn Choreographer_FrameTimeline::expected_presentation_time_nanos_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_choreographer_frame_timeline__vsync_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Choreographer$FrameTimeline", b"getVsyncId", b"()J", false,
)

///|
/// The id that corresponds to this frame timeline, used to correlate a frame produced by HWUI with the timeline data stored in Surface Flinger.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Choreographer.FrameTimeline#getVsyncId()>
pub fn Choreographer_FrameTimeline::vsync_id(
  self : Choreographer_FrameTimeline,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_choreographer_frame_timeline__vsync_id.invoke_i64_0(self.0)
  value
}

///|
pub fn Choreographer_FrameTimeline::vsync_id_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] Choreographer_FrameTimeline::cast(
  obj : T,
) -> Choreographer_FrameTimeline? {
  @JniRuntime.cast(obj.as_jobject())
}
