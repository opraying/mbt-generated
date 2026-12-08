///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Factory.Companion>
/// java: androidx.lifecycle.ViewModelProvider$Factory$Companion
pub struct ViewModelProvider_Factory_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_Factory_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_Factory_Companion with fn from_jobject(
  obj,
) {
  ViewModelProvider_Factory_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_Factory_Companion with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewModelProvider$Factory$Companion")
}

///|
pub impl Eq for ViewModelProvider_Factory_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelProvider_Factory_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelProvider_Factory_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelProvider_Factory_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelProvider_Factory_Companion with Eq::{equal, not_equal}

///|
pub extend ViewModelProvider_Factory_Companion with Hash::{hash_combine, hash}

///|
pub extend ViewModelProvider_Factory_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewModelProvider_Factory_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewModelProvider_Factory_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelProvider_Factory_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewModelProvider_Factory_Companion {
  fn as_view_model_provider_factory_companion(Self) -> ViewModelProvider_Factory_Companion
}

///|
pub impl IsViewModelProvider_Factory_Companion for ViewModelProvider_Factory_Companion with fn as_view_model_provider_factory_companion(
  self,
) {
  self
}

///|
pub extend ViewModelProvider_Factory_Companion with IsViewModelProvider_Factory_Companion::{
  as_view_model_provider_factory_companion,
}

///|
pub impl @JavaLang.IsObject for ViewModelProvider_Factory_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModelProvider_Factory_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_model_provider_factory_companion__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$Factory$Companion", b"from", b"([Landroidx/lifecycle/viewmodel/ViewModelInitializer;)Landroidx/lifecycle/ViewModelProvider$Factory;",
  false,
)

///|
/// signature: ([Landroidx/lifecycle/viewmodel/ViewModelInitializer<*>;)Landroidx/lifecycle/ViewModelProvider$Factory;
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.Factory.Companion#from(androidx.lifecycle.viewmodel.ViewModelInitializer[])>
pub fn ViewModelProvider_Factory_Companion::from(
  self : ViewModelProvider_Factory_Companion,
  initializers : @JniRuntime.JObjectArray[
    @AndroidxLifecycleViewmodel.ViewModelInitializer[@JniRuntime.JObject],
  ],
) -> ViewModelProvider_Factory {
  let value = m_view_model_provider_factory_companion__from.invoke_obj_obj(
    self.0,
    initializers.as_jobject(),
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
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider_Factory_Companion::cast(
  obj : T,
) -> ViewModelProvider_Factory_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
