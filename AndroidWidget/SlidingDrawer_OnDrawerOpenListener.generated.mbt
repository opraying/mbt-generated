///|
/// Callback invoked when the drawer is opened.
/// Docs: <https://developer.android.com/reference/android/widget/SlidingDrawer.OnDrawerOpenListener>
/// java: android.widget.SlidingDrawer$OnDrawerOpenListener
pub struct SlidingDrawer_OnDrawerOpenListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SlidingDrawer_OnDrawerOpenListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SlidingDrawer_OnDrawerOpenListener with fn from_jobject(
  obj,
) {
  SlidingDrawer_OnDrawerOpenListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SlidingDrawer_OnDrawerOpenListener with fn static_class_name() {
  Some(b"android/widget/SlidingDrawer$OnDrawerOpenListener")
}

///|
pub impl Eq for SlidingDrawer_OnDrawerOpenListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SlidingDrawer_OnDrawerOpenListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SlidingDrawer_OnDrawerOpenListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SlidingDrawer_OnDrawerOpenListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SlidingDrawer_OnDrawerOpenListener with Eq::{equal, not_equal}

///|
pub extend SlidingDrawer_OnDrawerOpenListener with Hash::{hash_combine, hash}

///|
pub extend SlidingDrawer_OnDrawerOpenListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SlidingDrawer_OnDrawerOpenListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SlidingDrawer_OnDrawerOpenListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SlidingDrawer_OnDrawerOpenListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSlidingDrawer_OnDrawerOpenListener {
  fn as_sliding_drawer_on_drawer_open_listener(Self) -> SlidingDrawer_OnDrawerOpenListener
}

///|
pub impl IsSlidingDrawer_OnDrawerOpenListener for SlidingDrawer_OnDrawerOpenListener with fn as_sliding_drawer_on_drawer_open_listener(
  self,
) {
  self
}

///|
pub extend SlidingDrawer_OnDrawerOpenListener with IsSlidingDrawer_OnDrawerOpenListener::{
  as_sliding_drawer_on_drawer_open_listener,
}

///|
pub impl @JavaLang.IsObject for SlidingDrawer_OnDrawerOpenListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SlidingDrawer_OnDrawerOpenListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_sliding_drawer_on_drawer_open_listener__on_drawer_opened : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SlidingDrawer$OnDrawerOpenListener", b"onDrawerOpened", b"()V",
  false,
)

///|
/// Invoked when the drawer becomes fully open.
/// Docs: <https://developer.android.com/reference/android/widget/SlidingDrawer.OnDrawerOpenListener#onDrawerOpened()>
pub fn SlidingDrawer_OnDrawerOpenListener::on_drawer_opened(
  self : SlidingDrawer_OnDrawerOpenListener,
) -> Unit {
  m_sliding_drawer_on_drawer_open_listener__on_drawer_opened.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SlidingDrawer_OnDrawerOpenListener::cast(
  obj : T,
) -> SlidingDrawer_OnDrawerOpenListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.SlidingDrawer$OnDrawerOpenListener.onDrawerOpened`.
pub fn SlidingDrawer_OnDrawerOpenListener::implement(
  on_drawer_opened : () -> Unit raise?,
) -> SlidingDrawer_OnDrawerOpenListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/SlidingDrawer$OnDrawerOpenListener"],
    (__sig, _args) => {
      if __sig == "onDrawerOpened()V" {
        on_drawer_opened()
        None
      } else {
        None
      }
    },
  )
  SlidingDrawer_OnDrawerOpenListener::from_jobject(__proxy)
}
