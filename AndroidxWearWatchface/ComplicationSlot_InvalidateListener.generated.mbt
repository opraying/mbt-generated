///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.InvalidateListener>
/// java: androidx.wear.watchface.ComplicationSlot$InvalidateListener
pub struct ComplicationSlot_InvalidateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_InvalidateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_InvalidateListener with fn from_jobject(
  obj,
) {
  ComplicationSlot_InvalidateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlot_InvalidateListener with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlot$InvalidateListener")
}

///|
pub impl Eq for ComplicationSlot_InvalidateListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlot_InvalidateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlot_InvalidateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlot_InvalidateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlot_InvalidateListener with Eq::{equal, not_equal}

///|
pub extend ComplicationSlot_InvalidateListener with Hash::{hash_combine, hash}

///|
pub extend ComplicationSlot_InvalidateListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationSlot_InvalidateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ComplicationSlot_InvalidateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlot_InvalidateListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationSlot_InvalidateListener {
  fn as_complication_slot_invalidate_listener(Self) -> ComplicationSlot_InvalidateListener
}

///|
pub impl IsComplicationSlot_InvalidateListener for ComplicationSlot_InvalidateListener with fn as_complication_slot_invalidate_listener(
  self,
) {
  self
}

///|
pub extend ComplicationSlot_InvalidateListener with IsComplicationSlot_InvalidateListener::{
  as_complication_slot_invalidate_listener,
}

///|
pub impl @JavaLang.IsObject for ComplicationSlot_InvalidateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationSlot_InvalidateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_complication_slot_invalidate_listener__on_invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlot$InvalidateListener", b"onInvalidate",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlot.InvalidateListener#onInvalidate()>
pub fn ComplicationSlot_InvalidateListener::on_invalidate(
  self : ComplicationSlot_InvalidateListener,
) -> Unit {
  m_complication_slot_invalidate_listener__on_invalidate.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationSlot_InvalidateListener::cast(
  obj : T,
) -> ComplicationSlot_InvalidateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.ComplicationSlot$InvalidateListener.onInvalidate`.
pub fn ComplicationSlot_InvalidateListener::implement(
  on_invalidate : () -> Unit raise?,
) -> ComplicationSlot_InvalidateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/ComplicationSlot$InvalidateListener"],
    (__sig, _args) => {
      if __sig == "onInvalidate()V" {
        on_invalidate()
        None
      } else {
        None
      }
    },
  )
  ComplicationSlot_InvalidateListener::from_jobject(__proxy)
}
