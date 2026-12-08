///|
/// Callback invoked when the drawer is scrolled.
/// Docs: <https://developer.android.com/reference/android/widget/SlidingDrawer.OnDrawerScrollListener>
/// java: android.widget.SlidingDrawer$OnDrawerScrollListener
pub struct SlidingDrawer_OnDrawerScrollListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SlidingDrawer_OnDrawerScrollListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SlidingDrawer_OnDrawerScrollListener with fn from_jobject(
  obj,
) {
  SlidingDrawer_OnDrawerScrollListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SlidingDrawer_OnDrawerScrollListener with fn static_class_name() {
  Some(b"android/widget/SlidingDrawer$OnDrawerScrollListener")
}

///|
pub impl Eq for SlidingDrawer_OnDrawerScrollListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SlidingDrawer_OnDrawerScrollListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SlidingDrawer_OnDrawerScrollListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SlidingDrawer_OnDrawerScrollListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SlidingDrawer_OnDrawerScrollListener with Eq::{equal, not_equal}

///|
pub extend SlidingDrawer_OnDrawerScrollListener with Hash::{hash_combine, hash}

///|
pub extend SlidingDrawer_OnDrawerScrollListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SlidingDrawer_OnDrawerScrollListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SlidingDrawer_OnDrawerScrollListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SlidingDrawer_OnDrawerScrollListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSlidingDrawer_OnDrawerScrollListener {
  fn as_sliding_drawer_on_drawer_scroll_listener(Self) -> SlidingDrawer_OnDrawerScrollListener
}

///|
pub impl IsSlidingDrawer_OnDrawerScrollListener for SlidingDrawer_OnDrawerScrollListener with fn as_sliding_drawer_on_drawer_scroll_listener(
  self,
) {
  self
}

///|
pub extend SlidingDrawer_OnDrawerScrollListener with IsSlidingDrawer_OnDrawerScrollListener::{
  as_sliding_drawer_on_drawer_scroll_listener,
}

///|
pub impl @JavaLang.IsObject for SlidingDrawer_OnDrawerScrollListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SlidingDrawer_OnDrawerScrollListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_sliding_drawer_on_drawer_scroll_listener__on_scroll_ended : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SlidingDrawer$OnDrawerScrollListener", b"onScrollEnded", b"()V",
  false,
)

///|
/// Invoked when the user stops dragging/flinging the drawer's handle.
/// Docs: <https://developer.android.com/reference/android/widget/SlidingDrawer.OnDrawerScrollListener#onScrollEnded()>
pub fn SlidingDrawer_OnDrawerScrollListener::on_scroll_ended(
  self : SlidingDrawer_OnDrawerScrollListener,
) -> Unit {
  m_sliding_drawer_on_drawer_scroll_listener__on_scroll_ended.invoke_void_0(
    self.0,
  )
}

///|
let m_sliding_drawer_on_drawer_scroll_listener__on_scroll_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/SlidingDrawer$OnDrawerScrollListener", b"onScrollStarted", b"()V",
  false,
)

///|
/// Invoked when the user starts dragging/flinging the drawer's handle.
/// Docs: <https://developer.android.com/reference/android/widget/SlidingDrawer.OnDrawerScrollListener#onScrollStarted()>
pub fn SlidingDrawer_OnDrawerScrollListener::on_scroll_started(
  self : SlidingDrawer_OnDrawerScrollListener,
) -> Unit {
  m_sliding_drawer_on_drawer_scroll_listener__on_scroll_started.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SlidingDrawer_OnDrawerScrollListener::cast(
  obj : T,
) -> SlidingDrawer_OnDrawerScrollListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.widget.SlidingDrawer$OnDrawerScrollListener`.
pub fn SlidingDrawer_OnDrawerScrollListener::implement(
  on_scroll_started? : () -> Unit raise?,
  on_scroll_ended? : () -> Unit raise?,
) -> SlidingDrawer_OnDrawerScrollListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/widget/SlidingDrawer$OnDrawerScrollListener"],
    (__sig, _args) => {
      if __sig == "onScrollStarted()V" {
        match on_scroll_started {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onScrollEnded()V" {
        match on_scroll_ended {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else {
        None
      }
    },
  )
  SlidingDrawer_OnDrawerScrollListener::from_jobject(__proxy)
}
