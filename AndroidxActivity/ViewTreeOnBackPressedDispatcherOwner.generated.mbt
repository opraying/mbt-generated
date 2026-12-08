///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ViewTreeOnBackPressedDispatcherOwner>
/// java: androidx.activity.ViewTreeOnBackPressedDispatcherOwner
pub struct ViewTreeOnBackPressedDispatcherOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeOnBackPressedDispatcherOwner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeOnBackPressedDispatcherOwner with fn from_jobject(
  obj,
) {
  ViewTreeOnBackPressedDispatcherOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeOnBackPressedDispatcherOwner with fn static_class_name() {
  Some(b"androidx/activity/ViewTreeOnBackPressedDispatcherOwner")
}

///|
pub impl Eq for ViewTreeOnBackPressedDispatcherOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeOnBackPressedDispatcherOwner with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeOnBackPressedDispatcherOwner with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeOnBackPressedDispatcherOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeOnBackPressedDispatcherOwner with Eq::{equal, not_equal}

///|
pub extend ViewTreeOnBackPressedDispatcherOwner with Hash::{hash_combine, hash}

///|
pub extend ViewTreeOnBackPressedDispatcherOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewTreeOnBackPressedDispatcherOwner with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewTreeOnBackPressedDispatcherOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeOnBackPressedDispatcherOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTreeOnBackPressedDispatcherOwner {
  fn as_view_tree_on_back_pressed_dispatcher_owner(Self) -> ViewTreeOnBackPressedDispatcherOwner
}

///|
pub impl IsViewTreeOnBackPressedDispatcherOwner for ViewTreeOnBackPressedDispatcherOwner with fn as_view_tree_on_back_pressed_dispatcher_owner(
  self,
) {
  self
}

///|
pub extend ViewTreeOnBackPressedDispatcherOwner with IsViewTreeOnBackPressedDispatcherOwner::{
  as_view_tree_on_back_pressed_dispatcher_owner,
}

///|
pub impl @JavaLang.IsObject for ViewTreeOnBackPressedDispatcherOwner with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeOnBackPressedDispatcherOwner with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_tree_on_back_pressed_dispatcher_owner__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ViewTreeOnBackPressedDispatcherOwner", b"get", b"(Landroid/view/View;)Landroidx/activity/OnBackPressedDispatcherOwner;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ViewTreeOnBackPressedDispatcherOwner#get(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewTreeOnBackPressedDispatcherOwner::get(
  receiver : T,
) -> OnBackPressedDispatcherOwner? {
  let value = m_view_tree_on_back_pressed_dispatcher_owner__get.invoke_static_obj_obj(
    receiver.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(OnBackPressedDispatcherOwner::from_jobject(obj))
  }
}

///|
let m_view_tree_on_back_pressed_dispatcher_owner__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ViewTreeOnBackPressedDispatcherOwner", b"set", b"(Landroid/view/View;Landroidx/activity/OnBackPressedDispatcherOwner;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ViewTreeOnBackPressedDispatcherOwner#set(android.view.View,%20androidx.activity.OnBackPressedDispatcherOwner)>
pub fn[T0 : @AndroidView.IsView, T1 : IsOnBackPressedDispatcherOwner] ViewTreeOnBackPressedDispatcherOwner::set(
  receiver : T0,
  on_back_pressed_dispatcher_owner : T1,
) -> Unit {
  let args = m_view_tree_on_back_pressed_dispatcher_owner__set.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = on_back_pressed_dispatcher_owner
    .as_on_back_pressed_dispatcher_owner()
    .as_jobject()
  args.set_obj(1, held1)
  m_view_tree_on_back_pressed_dispatcher_owner__set.invoke_static_void(args)
  m_view_tree_on_back_pressed_dispatcher_owner__set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeOnBackPressedDispatcherOwner::cast(
  obj : T,
) -> ViewTreeOnBackPressedDispatcherOwner? {
  @JniRuntime.cast(obj.as_jobject())
}
