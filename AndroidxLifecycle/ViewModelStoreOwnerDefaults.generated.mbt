///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStoreOwnerDefaults>
/// java: androidx.lifecycle.ViewModelStoreOwnerDefaults
pub struct ViewModelStoreOwnerDefaults(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModelStoreOwnerDefaults with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelStoreOwnerDefaults with fn from_jobject(
  obj,
) {
  ViewModelStoreOwnerDefaults(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelStoreOwnerDefaults with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewModelStoreOwnerDefaults")
}

///|
pub impl Eq for ViewModelStoreOwnerDefaults with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelStoreOwnerDefaults with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelStoreOwnerDefaults with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelStoreOwnerDefaults with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelStoreOwnerDefaults with Eq::{equal, not_equal}

///|
pub extend ViewModelStoreOwnerDefaults with Hash::{hash_combine, hash}

///|
pub extend ViewModelStoreOwnerDefaults with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewModelStoreOwnerDefaults with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewModelStoreOwnerDefaults",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelStoreOwnerDefaults with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModelStoreOwnerDefaults {
  fn as_view_model_store_owner_defaults(Self) -> ViewModelStoreOwnerDefaults
}

///|
pub impl IsViewModelStoreOwnerDefaults for ViewModelStoreOwnerDefaults with fn as_view_model_store_owner_defaults(
  self,
) {
  self
}

///|
pub extend ViewModelStoreOwnerDefaults with IsViewModelStoreOwnerDefaults::{
  as_view_model_store_owner_defaults,
}

///|
pub impl @JavaLang.IsObject for ViewModelStoreOwnerDefaults with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModelStoreOwnerDefaults with @JavaLang.IsObject::{as_object}

///|
let m_view_model_store_owner_defaults__get_view_model_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelStoreOwnerDefaults", b"getViewModelCreationExtras",
  b"(Landroidx/lifecycle/ViewModelStoreOwner;)Landroidx/lifecycle/viewmodel/CreationExtras;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStoreOwnerDefaults#getViewModelCreationExtras(androidx.lifecycle.ViewModelStoreOwner)>
pub fn[T : IsViewModelStoreOwner] ViewModelStoreOwnerDefaults::get_view_model_creation_extras(
  receiver : T?,
) -> @AndroidxLifecycleViewmodel.CreationExtras {
  let held0 = match receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_model_store_owner().as_jobject()
  }
  let value = m_view_model_store_owner_defaults__get_view_model_creation_extras.invoke_static_obj_obj(
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxLifecycleViewmodel.CreationExtras::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxLifecycleViewmodel.CreationExtras::from_jobject(obj)
  }
}

///|
let m_view_model_store_owner_defaults__get_view_model_provider_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelStoreOwnerDefaults", b"getViewModelProviderFactory",
  b"(Landroidx/lifecycle/ViewModelStoreOwner;)Landroidx/lifecycle/ViewModelProvider$Factory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelStoreOwnerDefaults#getViewModelProviderFactory(androidx.lifecycle.ViewModelStoreOwner)>
pub fn[T : IsViewModelStoreOwner] ViewModelStoreOwnerDefaults::get_view_model_provider_factory(
  receiver : T?,
) -> ViewModelProvider_Factory {
  let held0 = match receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_model_store_owner().as_jobject()
  }
  let value = m_view_model_store_owner_defaults__get_view_model_provider_factory.invoke_static_obj_obj(
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_Factory::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewModelProvider_Factory::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewModelStoreOwnerDefaults::cast(
  obj : T,
) -> ViewModelStoreOwnerDefaults? {
  @JniRuntime.cast(obj.as_jobject())
}
