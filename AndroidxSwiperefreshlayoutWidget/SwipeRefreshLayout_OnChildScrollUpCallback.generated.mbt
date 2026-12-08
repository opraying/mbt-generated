///|
/// Classes that wish to override `SwipeRefreshLayout#canChildScrollUp()` method behavior should implement this interface.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/SwipeRefreshLayout.OnChildScrollUpCallback>
/// java: androidx.swiperefreshlayout.widget.SwipeRefreshLayout$OnChildScrollUpCallback
pub struct SwipeRefreshLayout_OnChildScrollUpCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SwipeRefreshLayout_OnChildScrollUpCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SwipeRefreshLayout_OnChildScrollUpCallback with fn from_jobject(
  obj,
) {
  SwipeRefreshLayout_OnChildScrollUpCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for SwipeRefreshLayout_OnChildScrollUpCallback with fn static_class_name() {
  Some(
    b"androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnChildScrollUpCallback",
  )
}

///|
pub impl Eq for SwipeRefreshLayout_OnChildScrollUpCallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for SwipeRefreshLayout_OnChildScrollUpCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SwipeRefreshLayout_OnChildScrollUpCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SwipeRefreshLayout_OnChildScrollUpCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SwipeRefreshLayout_OnChildScrollUpCallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend SwipeRefreshLayout_OnChildScrollUpCallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend SwipeRefreshLayout_OnChildScrollUpCallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for SwipeRefreshLayout_OnChildScrollUpCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SwipeRefreshLayout_OnChildScrollUpCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SwipeRefreshLayout_OnChildScrollUpCallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsSwipeRefreshLayout_OnChildScrollUpCallback {
  fn as_swipe_refresh_layout_on_child_scroll_up_callback(Self) -> SwipeRefreshLayout_OnChildScrollUpCallback
}

///|
pub impl IsSwipeRefreshLayout_OnChildScrollUpCallback for SwipeRefreshLayout_OnChildScrollUpCallback with fn as_swipe_refresh_layout_on_child_scroll_up_callback(
  self,
) {
  self
}

///|
pub extend SwipeRefreshLayout_OnChildScrollUpCallback with IsSwipeRefreshLayout_OnChildScrollUpCallback::{
  as_swipe_refresh_layout_on_child_scroll_up_callback,
}

///|
pub impl @JavaLang.IsObject for SwipeRefreshLayout_OnChildScrollUpCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SwipeRefreshLayout_OnChildScrollUpCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_swipe_refresh_layout_on_child_scroll_up_callback__can_child_scroll_up : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnChildScrollUpCallback",
  b"canChildScrollUp", b"(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;Landroid/view/View;)Z",
  false,
)

///|
/// Callback that will be called when `SwipeRefreshLayout#canChildScrollUp()` method is called to allow the implementer to override its behavior.
/// Docs: <https://developer.android.com/reference/androidx/swiperefreshlayout/widget/SwipeRefreshLayout.OnChildScrollUpCallback#canChildScrollUp(androidx.swiperefreshlayout.widget.SwipeRefreshLayout,%20android.view.View)>
pub fn[T0 : IsSwipeRefreshLayout, T1 : @AndroidView.IsView] SwipeRefreshLayout_OnChildScrollUpCallback::can_child_scroll_up(
  self : SwipeRefreshLayout_OnChildScrollUpCallback,
  parent : T0,
  child : T1,
) -> Bool {
  let args = m_swipe_refresh_layout_on_child_scroll_up_callback__can_child_scroll_up.borrow_args(
    2,
  )
  let held0 = parent.as_swipe_refresh_layout().as_jobject()
  args.set_obj(0, held0)
  let held1 = child.as_view().as_jobject()
  args.set_obj(1, held1)
  let value = m_swipe_refresh_layout_on_child_scroll_up_callback__can_child_scroll_up.invoke_bool(
    self.0,
    args,
  )
  m_swipe_refresh_layout_on_child_scroll_up_callback__can_child_scroll_up.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SwipeRefreshLayout_OnChildScrollUpCallback::cast(
  obj : T,
) -> SwipeRefreshLayout_OnChildScrollUpCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.swiperefreshlayout.widget.SwipeRefreshLayout$OnChildScrollUpCallback.canChildScrollUp`.
pub fn SwipeRefreshLayout_OnChildScrollUpCallback::implement(
  can_child_scroll_up : (SwipeRefreshLayout?, @AndroidView.View?) -> Bool raise?,
) -> SwipeRefreshLayout_OnChildScrollUpCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnChildScrollUpCallback",
    ],
    (__sig, __args) => {
      if __sig ==
        "canChildScrollUp(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;Landroid/view/View;)Z" &&
        __args.length() >= 2 {
        let __a0 : SwipeRefreshLayout? = match __args[0] {
          None => None
          Some(obj) => Some(SwipeRefreshLayout::from_jobject(obj))
        }
        let __a1 : @AndroidView.View? = match __args[1] {
          None => None
          Some(obj) => Some(@AndroidView.View::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(can_child_scroll_up(__a0, __a1)))
      } else {
        None
      }
    },
  )
  SwipeRefreshLayout_OnChildScrollUpCallback::from_jobject(__proxy)
}
