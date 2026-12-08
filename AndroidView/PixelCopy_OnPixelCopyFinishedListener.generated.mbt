///|
/// Listener for observing the completion of a PixelCopy request.
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.OnPixelCopyFinishedListener>
/// java: android.view.PixelCopy$OnPixelCopyFinishedListener
pub struct PixelCopy_OnPixelCopyFinishedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PixelCopy_OnPixelCopyFinishedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PixelCopy_OnPixelCopyFinishedListener with fn from_jobject(
  obj,
) {
  PixelCopy_OnPixelCopyFinishedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for PixelCopy_OnPixelCopyFinishedListener with fn static_class_name() {
  Some(b"android/view/PixelCopy$OnPixelCopyFinishedListener")
}

///|
pub impl Eq for PixelCopy_OnPixelCopyFinishedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PixelCopy_OnPixelCopyFinishedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PixelCopy_OnPixelCopyFinishedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PixelCopy_OnPixelCopyFinishedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PixelCopy_OnPixelCopyFinishedListener with Eq::{equal, not_equal}

///|
pub extend PixelCopy_OnPixelCopyFinishedListener with Hash::{hash_combine, hash}

///|
pub extend PixelCopy_OnPixelCopyFinishedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for PixelCopy_OnPixelCopyFinishedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PixelCopy_OnPixelCopyFinishedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PixelCopy_OnPixelCopyFinishedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsPixelCopy_OnPixelCopyFinishedListener {
  fn as_pixel_copy_on_pixel_copy_finished_listener(Self) -> PixelCopy_OnPixelCopyFinishedListener
}

///|
pub impl IsPixelCopy_OnPixelCopyFinishedListener for PixelCopy_OnPixelCopyFinishedListener with fn as_pixel_copy_on_pixel_copy_finished_listener(
  self,
) {
  self
}

///|
pub extend PixelCopy_OnPixelCopyFinishedListener with IsPixelCopy_OnPixelCopyFinishedListener::{
  as_pixel_copy_on_pixel_copy_finished_listener,
}

///|
pub impl @JavaLang.IsObject for PixelCopy_OnPixelCopyFinishedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PixelCopy_OnPixelCopyFinishedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_pixel_copy_on_pixel_copy_finished_listener__on_pixel_copy_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/PixelCopy$OnPixelCopyFinishedListener", b"onPixelCopyFinished",
  b"(I)V", false,
)

///|
/// Callback for when a pixel copy request has completed.
/// Docs: <https://developer.android.com/reference/android/view/PixelCopy.OnPixelCopyFinishedListener#onPixelCopyFinished(int)>
pub fn PixelCopy_OnPixelCopyFinishedListener::on_pixel_copy_finished(
  self : PixelCopy_OnPixelCopyFinishedListener,
  copy_result : Int32,
) -> Unit {
  m_pixel_copy_on_pixel_copy_finished_listener__on_pixel_copy_finished.invoke_void_i32(
    self.0,
    copy_result,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PixelCopy_OnPixelCopyFinishedListener::cast(
  obj : T,
) -> PixelCopy_OnPixelCopyFinishedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.PixelCopy$OnPixelCopyFinishedListener.onPixelCopyFinished`.
pub fn PixelCopy_OnPixelCopyFinishedListener::implement(
  on_pixel_copy_finished : (Int32) -> Unit raise?,
) -> PixelCopy_OnPixelCopyFinishedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/PixelCopy$OnPixelCopyFinishedListener"],
    (__sig, __args) => {
      if __sig == "onPixelCopyFinished(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_pixel_copy_finished(__a0)
        None
      } else {
        None
      }
    },
  )
  PixelCopy_OnPixelCopyFinishedListener::from_jobject(__proxy)
}
