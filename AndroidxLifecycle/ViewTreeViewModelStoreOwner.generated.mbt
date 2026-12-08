///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewTreeViewModelStoreOwner>
/// java: androidx.lifecycle.ViewTreeViewModelStoreOwner
pub struct ViewTreeViewModelStoreOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeViewModelStoreOwner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeViewModelStoreOwner with fn from_jobject(
  obj,
) {
  ViewTreeViewModelStoreOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeViewModelStoreOwner with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewTreeViewModelStoreOwner")
}

///|
pub impl Eq for ViewTreeViewModelStoreOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeViewModelStoreOwner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeViewModelStoreOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeViewModelStoreOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeViewModelStoreOwner with Eq::{equal, not_equal}

///|
pub extend ViewTreeViewModelStoreOwner with Hash::{hash_combine, hash}

///|
pub extend ViewTreeViewModelStoreOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewTreeViewModelStoreOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewTreeViewModelStoreOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeViewModelStoreOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTreeViewModelStoreOwner {
  fn as_view_tree_view_model_store_owner(Self) -> ViewTreeViewModelStoreOwner
}

///|
pub impl IsViewTreeViewModelStoreOwner for ViewTreeViewModelStoreOwner with fn as_view_tree_view_model_store_owner(
  self,
) {
  self
}

///|
pub extend ViewTreeViewModelStoreOwner with IsViewTreeViewModelStoreOwner::{
  as_view_tree_view_model_store_owner,
}

///|
pub impl @JavaLang.IsObject for ViewTreeViewModelStoreOwner with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeViewModelStoreOwner with @JavaLang.IsObject::{as_object}

///|
let m_view_tree_view_model_store_owner__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewTreeViewModelStoreOwner", b"get", b"(Landroid/view/View;)Landroidx/lifecycle/ViewModelStoreOwner;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewTreeViewModelStoreOwner#get(android.view.View)>
pub fn[T : @AndroidView.IsView] ViewTreeViewModelStoreOwner::get(
  receiver : T,
) -> ViewModelStoreOwner? {
  let value = m_view_tree_view_model_store_owner__get.invoke_static_obj_obj(
    receiver.as_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ViewModelStoreOwner::from_jobject(obj))
  }
}

///|
let m_view_tree_view_model_store_owner__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewTreeViewModelStoreOwner", b"set", b"(Landroid/view/View;Landroidx/lifecycle/ViewModelStoreOwner;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewTreeViewModelStoreOwner#set(android.view.View,%20androidx.lifecycle.ViewModelStoreOwner)>
pub fn[T0 : @AndroidView.IsView, T1 : IsViewModelStoreOwner] ViewTreeViewModelStoreOwner::set(
  receiver : T0,
  view_model_store_owner : T1?,
) -> Unit {
  let args = m_view_tree_view_model_store_owner__set.borrow_args(2)
  let held0 = receiver.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match view_model_store_owner {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_model_store_owner().as_jobject()
  }
  args.set_obj(1, held1)
  m_view_tree_view_model_store_owner__set.invoke_static_void(args)
  m_view_tree_view_model_store_owner__set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeViewModelStoreOwner::cast(
  obj : T,
) -> ViewTreeViewModelStoreOwner? {
  @JniRuntime.cast(obj.as_jobject())
}
