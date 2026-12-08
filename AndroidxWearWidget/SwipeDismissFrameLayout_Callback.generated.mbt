///|
/// Implement this callback to act on particular stages of the dismissal.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SwipeDismissFrameLayout.Callback>
/// java: androidx.wear.widget.SwipeDismissFrameLayout$Callback
pub struct SwipeDismissFrameLayout_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SwipeDismissFrameLayout_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SwipeDismissFrameLayout_Callback with fn from_jobject(
  obj,
) {
  SwipeDismissFrameLayout_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for SwipeDismissFrameLayout_Callback with fn static_class_name() {
  Some(b"androidx/wear/widget/SwipeDismissFrameLayout$Callback")
}

///|
pub impl Eq for SwipeDismissFrameLayout_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SwipeDismissFrameLayout_Callback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SwipeDismissFrameLayout_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SwipeDismissFrameLayout_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SwipeDismissFrameLayout_Callback with Eq::{equal, not_equal}

///|
pub extend SwipeDismissFrameLayout_Callback with Hash::{hash_combine, hash}

///|
pub extend SwipeDismissFrameLayout_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for SwipeDismissFrameLayout_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SwipeDismissFrameLayout_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SwipeDismissFrameLayout_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsSwipeDismissFrameLayout_Callback {
  fn as_swipe_dismiss_frame_layout_callback(Self) -> SwipeDismissFrameLayout_Callback
}

///|
pub impl IsSwipeDismissFrameLayout_Callback for SwipeDismissFrameLayout_Callback with fn as_swipe_dismiss_frame_layout_callback(
  self,
) {
  self
}

///|
pub extend SwipeDismissFrameLayout_Callback with IsSwipeDismissFrameLayout_Callback::{
  as_swipe_dismiss_frame_layout_callback,
}

///|
pub impl @JavaLang.IsObject for SwipeDismissFrameLayout_Callback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SwipeDismissFrameLayout_Callback with @JavaLang.IsObject::{as_object}

///|
let m_swipe_dismiss_frame_layout_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/SwipeDismissFrameLayout$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SwipeDismissFrameLayout.Callback#Callback()>
pub fn SwipeDismissFrameLayout_Callback::new() -> SwipeDismissFrameLayout_Callback {
  let made = m_swipe_dismiss_frame_layout_callback__new.invoke_new_0()
  match made {
    Some(obj) => SwipeDismissFrameLayout_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SwipeDismissFrameLayout_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_swipe_dismiss_frame_layout_callback__on_dismissed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/SwipeDismissFrameLayout$Callback", b"onDismissed", b"(Landroidx/wear/widget/SwipeDismissFrameLayout;)V",
  false,
)

///|
/// Notifies listeners that the dismissal is complete and the view is now off screen.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SwipeDismissFrameLayout.Callback#onDismissed(androidx.wear.widget.SwipeDismissFrameLayout)>
pub fn[T : IsSwipeDismissFrameLayout] SwipeDismissFrameLayout_Callback::on_dismissed(
  self : SwipeDismissFrameLayout_Callback,
  layout : T,
) -> Unit {
  m_swipe_dismiss_frame_layout_callback__on_dismissed.invoke_void_obj(
    self.0,
    layout.as_swipe_dismiss_frame_layout().as_jobject(),
  )
}

///|
let m_swipe_dismiss_frame_layout_callback__on_swipe_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/SwipeDismissFrameLayout$Callback", b"onSwipeCanceled", b"(Landroidx/wear/widget/SwipeDismissFrameLayout;)V",
  false,
)

///|
/// Notifies listeners that the swipe gesture has ended without a dismissal.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SwipeDismissFrameLayout.Callback#onSwipeCanceled(androidx.wear.widget.SwipeDismissFrameLayout)>
pub fn[T : IsSwipeDismissFrameLayout] SwipeDismissFrameLayout_Callback::on_swipe_canceled(
  self : SwipeDismissFrameLayout_Callback,
  layout : T,
) -> Unit {
  m_swipe_dismiss_frame_layout_callback__on_swipe_canceled.invoke_void_obj(
    self.0,
    layout.as_swipe_dismiss_frame_layout().as_jobject(),
  )
}

///|
let m_swipe_dismiss_frame_layout_callback__on_swipe_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/SwipeDismissFrameLayout$Callback", b"onSwipeStarted", b"(Landroidx/wear/widget/SwipeDismissFrameLayout;)V",
  false,
)

///|
/// Notifies listeners that the view is now being dragged as part of a dismiss gesture.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/SwipeDismissFrameLayout.Callback#onSwipeStarted(androidx.wear.widget.SwipeDismissFrameLayout)>
pub fn[T : IsSwipeDismissFrameLayout] SwipeDismissFrameLayout_Callback::on_swipe_started(
  self : SwipeDismissFrameLayout_Callback,
  layout : T,
) -> Unit {
  m_swipe_dismiss_frame_layout_callback__on_swipe_started.invoke_void_obj(
    self.0,
    layout.as_swipe_dismiss_frame_layout().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SwipeDismissFrameLayout_Callback::cast(
  obj : T,
) -> SwipeDismissFrameLayout_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
