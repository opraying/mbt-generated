///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/HasDefaultViewModelProviderFactory>
/// java: androidx.lifecycle.HasDefaultViewModelProviderFactory
pub struct HasDefaultViewModelProviderFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HasDefaultViewModelProviderFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HasDefaultViewModelProviderFactory with fn from_jobject(
  obj,
) {
  HasDefaultViewModelProviderFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for HasDefaultViewModelProviderFactory with fn static_class_name() {
  Some(b"androidx/lifecycle/HasDefaultViewModelProviderFactory")
}

///|
pub impl Eq for HasDefaultViewModelProviderFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HasDefaultViewModelProviderFactory with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HasDefaultViewModelProviderFactory with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HasDefaultViewModelProviderFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HasDefaultViewModelProviderFactory with Eq::{equal, not_equal}

///|
pub extend HasDefaultViewModelProviderFactory with Hash::{hash_combine, hash}

///|
pub extend HasDefaultViewModelProviderFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for HasDefaultViewModelProviderFactory with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "HasDefaultViewModelProviderFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HasDefaultViewModelProviderFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsHasDefaultViewModelProviderFactory {
  fn as_has_default_view_model_provider_factory(Self) -> HasDefaultViewModelProviderFactory
}

///|
pub impl IsHasDefaultViewModelProviderFactory for HasDefaultViewModelProviderFactory with fn as_has_default_view_model_provider_factory(
  self,
) {
  self
}

///|
pub extend HasDefaultViewModelProviderFactory with IsHasDefaultViewModelProviderFactory::{
  as_has_default_view_model_provider_factory,
}

///|
pub impl @JavaLang.IsObject for HasDefaultViewModelProviderFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HasDefaultViewModelProviderFactory with @JavaLang.IsObject::{
  as_object,
}

///|
let m_has_default_view_model_provider_factory__default_view_model_creation_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/HasDefaultViewModelProviderFactory", b"getDefaultViewModelCreationExtras",
  b"()Landroidx/lifecycle/viewmodel/CreationExtras;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/HasDefaultViewModelProviderFactory#getDefaultViewModelCreationExtras()>
pub fn HasDefaultViewModelProviderFactory::default_view_model_creation_extras(
  self : HasDefaultViewModelProviderFactory,
) -> @AndroidxLifecycleViewmodel.CreationExtras {
  let value = m_has_default_view_model_provider_factory__default_view_model_creation_extras.invoke_obj_0(
    self.0,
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
let m_has_default_view_model_provider_factory__default_view_model_provider_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/HasDefaultViewModelProviderFactory", b"getDefaultViewModelProviderFactory",
  b"()Landroidx/lifecycle/ViewModelProvider$Factory;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/HasDefaultViewModelProviderFactory#getDefaultViewModelProviderFactory()>
pub fn HasDefaultViewModelProviderFactory::default_view_model_provider_factory(
  self : HasDefaultViewModelProviderFactory,
) -> ViewModelProvider_Factory {
  let value = m_has_default_view_model_provider_factory__default_view_model_provider_factory.invoke_obj_0(
    self.0,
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
pub fn[T : @JniRuntime.JavaObject] HasDefaultViewModelProviderFactory::cast(
  obj : T,
) -> HasDefaultViewModelProviderFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
