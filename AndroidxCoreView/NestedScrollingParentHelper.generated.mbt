///|
/// Helper class for implementing nested scrolling parent views compatible with Android platform versions earlier than Android 5.0 Lollipop (API 21).
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParentHelper>
/// java: androidx.core.view.NestedScrollingParentHelper
pub struct NestedScrollingParentHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NestedScrollingParentHelper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollingParentHelper with fn from_jobject(
  obj,
) {
  NestedScrollingParentHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for NestedScrollingParentHelper with fn static_class_name() {
  Some(b"androidx/core/view/NestedScrollingParentHelper")
}

///|
pub impl Eq for NestedScrollingParentHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NestedScrollingParentHelper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NestedScrollingParentHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NestedScrollingParentHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NestedScrollingParentHelper with Eq::{equal, not_equal}

///|
pub extend NestedScrollingParentHelper with Hash::{hash_combine, hash}

///|
pub extend NestedScrollingParentHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for NestedScrollingParentHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NestedScrollingParentHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NestedScrollingParentHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsNestedScrollingParentHelper {
  fn as_nested_scrolling_parent_helper(Self) -> NestedScrollingParentHelper
}

///|
pub impl IsNestedScrollingParentHelper for NestedScrollingParentHelper with fn as_nested_scrolling_parent_helper(
  self,
) {
  self
}

///|
pub extend NestedScrollingParentHelper with IsNestedScrollingParentHelper::{
  as_nested_scrolling_parent_helper,
}

///|
pub impl @JavaLang.IsObject for NestedScrollingParentHelper with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NestedScrollingParentHelper with @JavaLang.IsObject::{as_object}

///|
let m_nested_scrolling_parent_helper__nested_scroll_axes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParentHelper", b"getNestedScrollAxes", b"()I",
  false,
)

///|
/// Return the current axes of nested scrolling for this ViewGroup.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParentHelper#getNestedScrollAxes()>
pub fn NestedScrollingParentHelper::nested_scroll_axes(
  self : NestedScrollingParentHelper,
) -> Int32 {
  let value = m_nested_scrolling_parent_helper__nested_scroll_axes.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_nested_scrolling_parent_helper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParentHelper", b"<init>", b"(Landroid/view/ViewGroup;)V",
  false,
)

///|
/// Construct a new helper for a given ViewGroup
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParentHelper#NestedScrollingParentHelper(android.view.ViewGroup)>
pub fn[T : @AndroidView.IsViewGroup] NestedScrollingParentHelper::new(
  view_group : T,
) -> NestedScrollingParentHelper {
  let made = m_nested_scrolling_parent_helper__new.invoke_new_obj(
    view_group.as_view_group().as_jobject(),
  )
  match made {
    Some(obj) => NestedScrollingParentHelper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NestedScrollingParentHelper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nested_scrolling_parent_helper__on_nested_scroll_accepted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParentHelper", b"onNestedScrollAccepted", b"(Landroid/view/View;Landroid/view/View;I)V",
  false,
)

///|
/// Called when a nested scrolling operation initiated by a descendant view is accepted by this ViewGroup.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParentHelper#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParentHelper::on_nested_scroll_accepted(
  self : NestedScrollingParentHelper,
  child : T0,
  target : T1,
  axes : Int32,
) -> Unit {
  let args = m_nested_scrolling_parent_helper__on_nested_scroll_accepted.borrow_args(
    3,
  )
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, axes)
  m_nested_scrolling_parent_helper__on_nested_scroll_accepted.invoke_void(
    self.0,
    args,
  )
  m_nested_scrolling_parent_helper__on_nested_scroll_accepted.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_nested_scrolling_parent_helper__on_nested_scroll_accepted_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParentHelper", b"onNestedScrollAccepted", b"(Landroid/view/View;Landroid/view/View;II)V",
  false,
)

///|
/// Called when a nested scrolling operation initiated by a descendant view is accepted by this ViewGroup.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParentHelper#onNestedScrollAccepted(android.view.View,%20android.view.View,%20int,%20int)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsView] NestedScrollingParentHelper::on_nested_scroll_accepted_int(
  self : NestedScrollingParentHelper,
  child : T0,
  target : T1,
  axes : Int32,
  type_ : Int32,
) -> Unit {
  let args = m_nested_scrolling_parent_helper__on_nested_scroll_accepted_int.borrow_args(
    4,
  )
  let held0 = child.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, axes)
  args.set_i32(3, type_)
  m_nested_scrolling_parent_helper__on_nested_scroll_accepted_int.invoke_void(
    self.0,
    args,
  )
  m_nested_scrolling_parent_helper__on_nested_scroll_accepted_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_nested_scrolling_parent_helper__on_stop_nested_scroll : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParentHelper", b"onStopNestedScroll", b"(Landroid/view/View;)V",
  false,
)

///|
/// React to a nested scroll operation ending.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParentHelper#onStopNestedScroll(android.view.View)>
pub fn[T : @AndroidView.IsView] NestedScrollingParentHelper::on_stop_nested_scroll(
  self : NestedScrollingParentHelper,
  target : T,
) -> Unit {
  m_nested_scrolling_parent_helper__on_stop_nested_scroll.invoke_void_obj(
    self.0,
    target.as_view().as_jobject(),
  )
}

///|
let m_nested_scrolling_parent_helper__on_stop_nested_scroll_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/NestedScrollingParentHelper", b"onStopNestedScroll", b"(Landroid/view/View;I)V",
  false,
)

///|
/// React to a nested scroll operation ending.
/// Docs: <https://developer.android.com/reference/androidx/core/view/NestedScrollingParentHelper#onStopNestedScroll(android.view.View,%20int)>
pub fn[T : @AndroidView.IsView] NestedScrollingParentHelper::on_stop_nested_scroll_int(
  self : NestedScrollingParentHelper,
  target : T,
  type_ : Int32,
) -> Unit {
  m_nested_scrolling_parent_helper__on_stop_nested_scroll_int.invoke_void_obj_i32(
    self.0,
    target.as_view().as_jobject(),
    type_,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NestedScrollingParentHelper::cast(
  obj : T,
) -> NestedScrollingParentHelper? {
  @JniRuntime.cast(obj.as_jobject())
}
