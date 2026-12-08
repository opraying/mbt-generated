///|
/// Callback invoked when the drawer is closed.
/// Docs: <https://developer.android.com/reference/android/widget/SlidingDrawer.OnDrawerCloseListener>
/// java: android.widget.SlidingDrawer$OnDrawerCloseListener
pub struct SlidingDrawer_OnDrawerCloseListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SlidingDrawer_OnDrawerCloseListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SlidingDrawer_OnDrawerCloseListener with fn from_jobject(
  obj,
) {
  SlidingDrawer_OnDrawerCloseListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SlidingDrawer_OnDrawerCloseListener with fn static_class_name() {
  Some(b"android/widget/SlidingDrawer$OnDrawerCloseListener")
}

///|
pub impl Eq for SlidingDrawer_OnDrawerCloseListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SlidingDrawer_OnDrawerCloseListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SlidingDrawer_OnDrawerCloseListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SlidingDrawer_OnDrawerCloseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SlidingDrawer_OnDrawerCloseListener with Eq::{equal, not_equal}

///|
pub extend SlidingDrawer_OnDrawerCloseListener with Hash::{hash_combine, hash}

///|
pub extend SlidingDrawer_OnDrawerCloseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SlidingDrawer_OnDrawerCloseListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SlidingDrawer_OnDrawerCloseListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SlidingDrawer_OnDrawerCloseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSlidingDrawer_OnDrawerCloseListener {
  fn as_sliding_drawer_on_drawer_close_listener(Self) -> SlidingDrawer_OnDrawerCloseListener
}

///|
pub impl IsSlidingDrawer_OnDrawerCloseListener for SlidingDrawer_OnDrawerCloseListener with fn as_sliding_drawer_on_drawer_close_listener(
  self,
) {
  self
}

///|
pub extend SlidingDrawer_OnDrawerCloseListener with IsSlidingDrawer_OnDrawerCloseListener::{
  as_sliding_drawer_on_drawer_close_listener,
}

///|
pub impl @JavaLang.IsObject for SlidingDrawer_OnDrawerCloseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SlidingDrawer_OnDrawerCloseListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_sliding_drawer_on_drawer_close_listener__on_drawer_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SlidingDrawer$OnDrawerCloseListener", b"onDrawerClosed", b"()V",
  false,
)

///|
/// Invoked when the drawer becomes fully closed.
/// Docs: <https://developer.android.com/reference/android/widget/SlidingDrawer.OnDrawerCloseListener#onDrawerClosed()>
pub fn SlidingDrawer_OnDrawerCloseListener::on_drawer_closed(
  self : SlidingDrawer_OnDrawerCloseListener,
) -> Unit {
  m_sliding_drawer_on_drawer_close_listener__on_drawer_closed.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SlidingDrawer_OnDrawerCloseListener::cast(
  obj : T,
) -> SlidingDrawer_OnDrawerCloseListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.SlidingDrawer$OnDrawerCloseListener.onDrawerClosed`.
pub fn SlidingDrawer_OnDrawerCloseListener::implement(
  on_drawer_closed : () -> Unit raise?,
) -> SlidingDrawer_OnDrawerCloseListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/SlidingDrawer$OnDrawerCloseListener"],
    (__sig, _args) => {
      if __sig == "onDrawerClosed()V" {
        on_drawer_closed()
        None
      } else {
        None
      }
    },
  )
  SlidingDrawer_OnDrawerCloseListener::from_jobject(__proxy)
}
