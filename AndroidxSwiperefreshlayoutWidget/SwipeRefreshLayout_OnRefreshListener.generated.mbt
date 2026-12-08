///|
/// Classes that wish to be notified when the swipe gesture correctly triggers a refresh should implement this interface.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/SwipeRefreshLayout.OnRefreshListener>
/// java: androidx.swiperefreshlayout.widget.SwipeRefreshLayout$OnRefreshListener
pub struct SwipeRefreshLayout_OnRefreshListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SwipeRefreshLayout_OnRefreshListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SwipeRefreshLayout_OnRefreshListener with fn from_jobject(
  obj,
) {
  SwipeRefreshLayout_OnRefreshListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SwipeRefreshLayout_OnRefreshListener with fn static_class_name() {
  Some(
    b"androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener",
  )
}

///|
pub impl Eq for SwipeRefreshLayout_OnRefreshListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SwipeRefreshLayout_OnRefreshListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SwipeRefreshLayout_OnRefreshListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SwipeRefreshLayout_OnRefreshListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SwipeRefreshLayout_OnRefreshListener with Eq::{equal, not_equal}

///|
pub extend SwipeRefreshLayout_OnRefreshListener with Hash::{hash_combine, hash}

///|
pub extend SwipeRefreshLayout_OnRefreshListener with Show::{output, to_string}

///|
pub impl @debug.Debug for SwipeRefreshLayout_OnRefreshListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SwipeRefreshLayout_OnRefreshListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SwipeRefreshLayout_OnRefreshListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsSwipeRefreshLayout_OnRefreshListener {
  fn as_swipe_refresh_layout_on_refresh_listener(Self) -> SwipeRefreshLayout_OnRefreshListener
}

///|
pub impl IsSwipeRefreshLayout_OnRefreshListener for SwipeRefreshLayout_OnRefreshListener with fn as_swipe_refresh_layout_on_refresh_listener(
  self,
) {
  self
}

///|
pub extend SwipeRefreshLayout_OnRefreshListener with IsSwipeRefreshLayout_OnRefreshListener::{
  as_swipe_refresh_layout_on_refresh_listener,
}

///|
pub impl @JavaLang.IsObject for SwipeRefreshLayout_OnRefreshListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SwipeRefreshLayout_OnRefreshListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_swipe_refresh_layout_on_refresh_listener__on_refresh : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener", b"onRefresh",
  b"()V", false,
)

///|
/// Called when a swipe gesture triggers a refresh.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/SwipeRefreshLayout.OnRefreshListener#onRefresh()>
pub fn SwipeRefreshLayout_OnRefreshListener::on_refresh(
  self : SwipeRefreshLayout_OnRefreshListener,
) -> Unit {
  m_swipe_refresh_layout_on_refresh_listener__on_refresh.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] SwipeRefreshLayout_OnRefreshListener::cast(
  obj : T,
) -> SwipeRefreshLayout_OnRefreshListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.swiperefreshlayout.widget.SwipeRefreshLayout$OnRefreshListener.onRefresh`.
pub fn SwipeRefreshLayout_OnRefreshListener::implement(
  on_refresh : () -> Unit raise?,
) -> SwipeRefreshLayout_OnRefreshListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener"],
    (__sig, _args) => {
      if __sig == "onRefresh()V" {
        on_refresh()
        None
      } else {
        None
      }
    },
  )
  SwipeRefreshLayout_OnRefreshListener::from_jobject(__proxy)
}
