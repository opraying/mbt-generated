///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewTreeLifecycleOwner>
/// java: androidx.lifecycle.ViewTreeLifecycleOwner
pub struct ViewTreeLifecycleOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeLifecycleOwner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeLifecycleOwner with fn from_jobject(
  obj,
) {
  ViewTreeLifecycleOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeLifecycleOwner with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewTreeLifecycleOwner")
}

///|
pub impl Eq for ViewTreeLifecycleOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeLifecycleOwner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeLifecycleOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeLifecycleOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeLifecycleOwner with Eq::{equal, not_equal}

///|
pub extend ViewTreeLifecycleOwner with Hash::{hash_combine, hash}

///|
pub extend ViewTreeLifecycleOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewTreeLifecycleOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewTreeLifecycleOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeLifecycleOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTreeLifecycleOwner {
  fn as_view_tree_lifecycle_owner(Self) -> ViewTreeLifecycleOwner
}

///|
pub impl IsViewTreeLifecycleOwner for ViewTreeLifecycleOwner with fn as_view_tree_lifecycle_owner(
  self,
) {
  self
}

///|
pub extend ViewTreeLifecycleOwner with IsViewTreeLifecycleOwner::{
  as_view_tree_lifecycle_owner,
}

///|
pub impl @JavaLang.IsObject for ViewTreeLifecycleOwner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeLifecycleOwner with @JavaLang.IsObject::{as_object}

///|
let m_view_tree_lifecycle_owner__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewTreeLifecycleOwner", b"get", b"(Landroid/view/View;)Landroidx/lifecycle/LifecycleOwner;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewTreeLifecycleOwner#get(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewTreeLifecycleOwner::get(
  receiver : T,
) -> LifecycleOwner? {
  let value = m_view_tree_lifecycle_owner__get.invoke_static_obj_obj(
    receiver.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LifecycleOwner::from_jobject(obj))
  }
}

///|
let m_view_tree_lifecycle_owner__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewTreeLifecycleOwner", b"set", b"(Landroid/view/View;Landroidx/lifecycle/LifecycleOwner;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewTreeLifecycleOwner#set(android.view.View,%20androidx.lifecycle.LifecycleOwner)>
pub fn[T0 : @AndroidView.IsView, T1 : IsLifecycleOwner] ViewTreeLifecycleOwner::set(
  receiver : T0,
  lifecycle_owner : T1?,
) -> Unit {
  let args = m_view_tree_lifecycle_owner__set.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match lifecycle_owner {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_lifecycle_owner().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_tree_lifecycle_owner__set.invoke_static_void(args)
  m_view_tree_lifecycle_owner__set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeLifecycleOwner::cast(
  obj : T,
) -> ViewTreeLifecycleOwner? {
  @JniRuntime.cast(obj.as_jobject())
}
