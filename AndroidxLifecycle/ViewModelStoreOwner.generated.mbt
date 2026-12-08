///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStoreOwner>
/// java: androidx.lifecycle.ViewModelStoreOwner
pub struct ViewModelStoreOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModelStoreOwner with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelStoreOwner with fn from_jobject(
  obj,
) {
  ViewModelStoreOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelStoreOwner with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewModelStoreOwner")
}

///|
pub impl Eq for ViewModelStoreOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelStoreOwner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelStoreOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelStoreOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelStoreOwner with Eq::{equal, not_equal}

///|
pub extend ViewModelStoreOwner with Hash::{hash_combine, hash}

///|
pub extend ViewModelStoreOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewModelStoreOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewModelStoreOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelStoreOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModelStoreOwner {
  fn as_view_model_store_owner(Self) -> ViewModelStoreOwner
}

///|
pub impl IsViewModelStoreOwner for ViewModelStoreOwner with fn as_view_model_store_owner(
  self,
) {
  self
}

///|
pub extend ViewModelStoreOwner with IsViewModelStoreOwner::{
  as_view_model_store_owner,
}

///|
pub impl @JavaLang.IsObject for ViewModelStoreOwner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModelStoreOwner with @JavaLang.IsObject::{as_object}

///|
let m_view_model_store_owner__view_model_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelStoreOwner", b"getViewModelStore", b"()Landroidx/lifecycle/ViewModelStore;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStoreOwner#getViewModelStore()>
pub fn ViewModelStoreOwner::view_model_store(
  self : ViewModelStoreOwner,
) -> ViewModelStore {
  let value = m_view_model_store_owner__view_model_store.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewModelStore::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewModelStore::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewModelStoreOwner::cast(
  obj : T,
) -> ViewModelStoreOwner? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.lifecycle.ViewModelStoreOwner.getViewModelStore`.
pub fn ViewModelStoreOwner::implement(
  view_model_store : () -> ViewModelStore raise?,
) -> ViewModelStoreOwner raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/lifecycle/ViewModelStoreOwner"],
    (__sig, _args) => {
      if __sig == "getViewModelStore()Landroidx/lifecycle/ViewModelStore;" {
        Some(view_model_store().as_jobject())
      } else {
        None
      }
    },
  )
  ViewModelStoreOwner::from_jobject(__proxy)
}
