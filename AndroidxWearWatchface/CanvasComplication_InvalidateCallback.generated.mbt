///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasComplication.InvalidateCallback>
/// java: androidx.wear.watchface.CanvasComplication$InvalidateCallback
pub struct CanvasComplication_InvalidateCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CanvasComplication_InvalidateCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CanvasComplication_InvalidateCallback with fn from_jobject(
  obj,
) {
  CanvasComplication_InvalidateCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CanvasComplication_InvalidateCallback with fn static_class_name() {
  Some(b"androidx/wear/watchface/CanvasComplication$InvalidateCallback")
}

///|
pub impl Eq for CanvasComplication_InvalidateCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CanvasComplication_InvalidateCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CanvasComplication_InvalidateCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CanvasComplication_InvalidateCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CanvasComplication_InvalidateCallback with Eq::{equal, not_equal}

///|
pub extend CanvasComplication_InvalidateCallback with Hash::{hash_combine, hash}

///|
pub extend CanvasComplication_InvalidateCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for CanvasComplication_InvalidateCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CanvasComplication_InvalidateCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CanvasComplication_InvalidateCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsCanvasComplication_InvalidateCallback {
  fn as_canvas_complication_invalidate_callback(Self) -> CanvasComplication_InvalidateCallback
}

///|
pub impl IsCanvasComplication_InvalidateCallback for CanvasComplication_InvalidateCallback with fn as_canvas_complication_invalidate_callback(
  self,
) {
  self
}

///|
pub extend CanvasComplication_InvalidateCallback with IsCanvasComplication_InvalidateCallback::{
  as_canvas_complication_invalidate_callback,
}

///|
pub impl @JavaLang.IsObject for CanvasComplication_InvalidateCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CanvasComplication_InvalidateCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_canvas_complication_invalidate_callback__on_invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/CanvasComplication$InvalidateCallback", b"onInvalidate",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasComplication.InvalidateCallback#onInvalidate()>
pub fn CanvasComplication_InvalidateCallback::on_invalidate(
  self : CanvasComplication_InvalidateCallback,
) -> Unit {
  m_canvas_complication_invalidate_callback__on_invalidate.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] CanvasComplication_InvalidateCallback::cast(
  obj : T,
) -> CanvasComplication_InvalidateCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.CanvasComplication$InvalidateCallback.onInvalidate`.
pub fn CanvasComplication_InvalidateCallback::implement(
  on_invalidate : () -> Unit raise?,
) -> CanvasComplication_InvalidateCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/CanvasComplication$InvalidateCallback"],
    (__sig, _args) => {
      if __sig == "onInvalidate()V" {
        on_invalidate()
        None
      } else {
        None
      }
    },
  )
  CanvasComplication_InvalidateCallback::from_jobject(__proxy)
}
