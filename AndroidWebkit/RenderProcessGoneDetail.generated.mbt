///|
/// This class provides more specific information about why the render process exited.
/// Docs: <https://developer.android.com/reference/android/webkit/RenderProcessGoneDetail>
/// java: android.webkit.RenderProcessGoneDetail
pub struct RenderProcessGoneDetail(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RenderProcessGoneDetail with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RenderProcessGoneDetail with fn from_jobject(
  obj,
) {
  RenderProcessGoneDetail(obj)
}

///|
pub impl @JniRuntime.JavaObject for RenderProcessGoneDetail with fn static_class_name() {
  Some(b"android/webkit/RenderProcessGoneDetail")
}

///|
pub impl Eq for RenderProcessGoneDetail with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RenderProcessGoneDetail with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RenderProcessGoneDetail with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RenderProcessGoneDetail with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RenderProcessGoneDetail with Eq::{equal, not_equal}

///|
pub extend RenderProcessGoneDetail with Hash::{hash_combine, hash}

///|
pub extend RenderProcessGoneDetail with Show::{output, to_string}

///|
pub impl @debug.Debug for RenderProcessGoneDetail with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RenderProcessGoneDetail",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RenderProcessGoneDetail with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderProcessGoneDetail {
  fn as_render_process_gone_detail(Self) -> RenderProcessGoneDetail
}

///|
pub impl IsRenderProcessGoneDetail for RenderProcessGoneDetail with fn as_render_process_gone_detail(
  self,
) {
  self
}

///|
pub extend RenderProcessGoneDetail with IsRenderProcessGoneDetail::{
  as_render_process_gone_detail,
}

///|
pub impl @JavaLang.IsObject for RenderProcessGoneDetail with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RenderProcessGoneDetail with @JavaLang.IsObject::{as_object}

///|
let m_render_process_gone_detail__did_crash : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/RenderProcessGoneDetail", b"didCrash", b"()Z", false,
)

///|
/// Indicates whether the render process was observed to crash, or whether it was killed by the system.
/// Docs: <https://developer.android.com/reference/android/webkit/RenderProcessGoneDetail#didCrash()>
pub fn RenderProcessGoneDetail::did_crash(
  self : RenderProcessGoneDetail,
) -> Bool {
  let value = m_render_process_gone_detail__did_crash.invoke_bool_0(self.0)
  value
}

///|
let m_render_process_gone_detail__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/RenderProcessGoneDetail", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/RenderProcessGoneDetail#RenderProcessGoneDetail()>
pub fn RenderProcessGoneDetail::new() -> RenderProcessGoneDetail {
  let made = m_render_process_gone_detail__new.invoke_new_0()
  match made {
    Some(obj) => RenderProcessGoneDetail::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RenderProcessGoneDetail::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_render_process_gone_detail__renderer_priority_at_exit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/RenderProcessGoneDetail", b"rendererPriorityAtExit", b"()I", false,
)

///|
/// Returns the renderer priority that was set at the time that the renderer exited.
/// Docs: <https://developer.android.com/reference/android/webkit/RenderProcessGoneDetail#rendererPriorityAtExit()>
pub fn RenderProcessGoneDetail::renderer_priority_at_exit(
  self : RenderProcessGoneDetail,
) -> Int32 {
  let value = m_render_process_gone_detail__renderer_priority_at_exit.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] RenderProcessGoneDetail::cast(
  obj : T,
) -> RenderProcessGoneDetail? {
  @JniRuntime.cast(obj.as_jobject())
}
