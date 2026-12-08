///|
/// A data parcel that carries the instructions to draw the RemoteViews, as an alternative to XML layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.DrawInstructions>
/// java: android.widget.RemoteViews$DrawInstructions
pub struct RemoteViews_DrawInstructions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteViews_DrawInstructions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_DrawInstructions with fn from_jobject(
  obj,
) {
  RemoteViews_DrawInstructions(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_DrawInstructions with fn static_class_name() {
  Some(b"android/widget/RemoteViews$DrawInstructions")
}

///|
pub impl Eq for RemoteViews_DrawInstructions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteViews_DrawInstructions with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteViews_DrawInstructions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteViews_DrawInstructions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteViews_DrawInstructions with Eq::{equal, not_equal}

///|
pub extend RemoteViews_DrawInstructions with Hash::{hash_combine, hash}

///|
pub extend RemoteViews_DrawInstructions with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteViews_DrawInstructions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteViews_DrawInstructions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteViews_DrawInstructions with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteViews_DrawInstructions {
  fn as_remote_views_draw_instructions(Self) -> RemoteViews_DrawInstructions
}

///|
pub impl IsRemoteViews_DrawInstructions for RemoteViews_DrawInstructions with fn as_remote_views_draw_instructions(
  self,
) {
  self
}

///|
pub extend RemoteViews_DrawInstructions with IsRemoteViews_DrawInstructions::{
  as_remote_views_draw_instructions,
}

///|
pub impl @JavaLang.IsObject for RemoteViews_DrawInstructions with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteViews_DrawInstructions with @JavaLang.IsObject::{as_object}

///|
let m_remote_views_draw_instructions__supported_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$DrawInstructions", b"getSupportedVersion", b"()J",
  true,
)

///|
/// Version number of `DrawInstructions` currently supported.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.DrawInstructions#getSupportedVersion()>
pub fn RemoteViews_DrawInstructions::supported_version() -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_remote_views_draw_instructions__supported_version.invoke_static_i64_0()
  value
}

///|
pub fn RemoteViews_DrawInstructions::supported_version_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteViews_DrawInstructions::cast(
  obj : T,
) -> RemoteViews_DrawInstructions? {
  @JniRuntime.cast(obj.as_jobject())
}
