///|
/// The algorithm used for finding the next focusable view in a given direction from a view that currently has focus.
/// Docs: <https://developer.android.com/reference/android/view/FocusFinder>
/// java: android.view.FocusFinder
pub struct FocusFinder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FocusFinder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FocusFinder with fn from_jobject(obj) {
  FocusFinder(obj)
}

///|
pub impl @JniRuntime.JavaObject for FocusFinder with fn static_class_name() {
  Some(b"android/view/FocusFinder")
}

///|
pub impl Eq for FocusFinder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FocusFinder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FocusFinder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FocusFinder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FocusFinder with Eq::{equal, not_equal}

///|
pub extend FocusFinder with Hash::{hash_combine, hash}

///|
pub extend FocusFinder with Show::{output, to_string}

///|
pub impl @debug.Debug for FocusFinder with fn to_repr(self) {
  @debug.Repr::opaque_("FocusFinder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FocusFinder with @debug.Debug::{to_repr}

///|
pub(open) trait IsFocusFinder {
  fn as_focus_finder(Self) -> FocusFinder
}

///|
pub impl IsFocusFinder for FocusFinder with fn as_focus_finder(self) {
  self
}

///|
pub extend FocusFinder with IsFocusFinder::{as_focus_finder}

///|
pub impl @JavaLang.IsObject for FocusFinder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FocusFinder with @JavaLang.IsObject::{as_object}

///|
let m_focus_finder__find_nearest_touchable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FocusFinder", b"findNearestTouchable", b"(Landroid/view/ViewGroup;III[I)Landroid/view/View;",
  false,
)

///|
/// Find the nearest touchable view to the specified view.
/// Docs: <https://developer.android.com/reference/android/view/FocusFinder#findNearestTouchable(android.view.ViewGroup,%20int,%20int,%20int,%20int[])>
pub fn[T : IsViewGroup] FocusFinder::find_nearest_touchable(
  self : FocusFinder,
  root : T,
  x : Int32,
  y : Int32,
  direction : Int32,
  deltas : @JniRuntime.JIntArray,
) -> View? {
  let args = m_focus_finder__find_nearest_touchable.borrow_args(5)
  let held0 = root.as_view_group().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, x)
  args.set_i32(2, y)
  args.set_i32(3, direction)
  let held4 = deltas.as_jobject()
  args.set_obj(4, held4)
  let value = m_focus_finder__find_nearest_touchable.invoke_obj(self.0, args)
  m_focus_finder__find_nearest_touchable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_focus_finder__find_next_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FocusFinder", b"findNextFocus", b"(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;",
  false,
)

///|
/// Find the next view to take focus in root's descendants, starting from the view that currently is focused.
/// Docs: <https://developer.android.com/reference/android/view/FocusFinder#findNextFocus(android.view.ViewGroup,%20android.view.View,%20int)>
pub fn[T0 : IsViewGroup, T1 : IsView] FocusFinder::find_next_focus(
  self : FocusFinder,
  root : T0,
  focused : T1,
  direction : Int32,
) -> View? {
  let args = m_focus_finder__find_next_focus.borrow_args(3)
  let held0 = root.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = focused.as_view().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, direction)
  let value = m_focus_finder__find_next_focus.invoke_obj(self.0, args)
  m_focus_finder__find_next_focus.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_focus_finder__find_next_focus_from_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FocusFinder", b"findNextFocusFromRect", b"(Landroid/view/ViewGroup;Landroid/graphics/Rect;I)Landroid/view/View;",
  false,
)

///|
/// Find the next view to take focus in root's descendants, searching from a particular rectangle in root's coordinates.
/// Docs: <https://developer.android.com/reference/android/view/FocusFinder#findNextFocusFromRect(android.view.ViewGroup,%20android.graphics.Rect,%20int)>
pub fn[T0 : IsViewGroup, T1 : @AndroidGraphics.IsRect] FocusFinder::find_next_focus_from_rect(
  self : FocusFinder,
  root : T0,
  focused_rect : T1,
  direction : Int32,
) -> View? {
  let args = m_focus_finder__find_next_focus_from_rect.borrow_args(3)
  let held0 = root.as_view_group().as_jobject()
  args.set_obj(0, held0)
  let held1 = focused_rect.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, direction)
  let value = m_focus_finder__find_next_focus_from_rect.invoke_obj(self.0, args)
  m_focus_finder__find_next_focus_from_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_focus_finder__find_next_keyboard_navigation_cluster : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FocusFinder", b"findNextKeyboardNavigationCluster", b"(Landroid/view/View;Landroid/view/View;I)Landroid/view/View;",
  false,
)

///|
/// Find the root of the next keyboard navigation cluster after the current one.
/// Docs: <https://developer.android.com/reference/android/view/FocusFinder#findNextKeyboardNavigationCluster(android.view.View,%20android.view.View,%20int)>
pub fn[T0 : IsView, T1 : IsView] FocusFinder::find_next_keyboard_navigation_cluster(
  self : FocusFinder,
  root : T0,
  current_cluster : T1?,
  direction : Int32,
) -> View? {
  let args = m_focus_finder__find_next_keyboard_navigation_cluster.borrow_args(
    3,
  )
  let held0 = root.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match current_cluster {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, direction)
  let value = m_focus_finder__find_next_keyboard_navigation_cluster.invoke_obj(
    self.0,
    args,
  )
  m_focus_finder__find_next_keyboard_navigation_cluster.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(View::from_jobject(obj))
  }
}

///|
let m_focus_finder__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/FocusFinder", b"getInstance", b"()Landroid/view/FocusFinder;", true,
)

///|
/// Get the focus finder for this thread.
/// Docs: <https://developer.android.com/reference/android/view/FocusFinder#getInstance()>
pub fn FocusFinder::instance() -> FocusFinder? {
  let value = m_focus_finder__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(FocusFinder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FocusFinder::cast(obj : T) -> FocusFinder? {
  @JniRuntime.cast(obj.as_jobject())
}
