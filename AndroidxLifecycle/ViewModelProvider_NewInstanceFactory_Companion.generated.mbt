///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.NewInstanceFactory.Companion>
/// java: androidx.lifecycle.ViewModelProvider$NewInstanceFactory$Companion
pub struct ViewModelProvider_NewInstanceFactory_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_NewInstanceFactory_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_NewInstanceFactory_Companion with fn from_jobject(
  obj,
) {
  ViewModelProvider_NewInstanceFactory_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_NewInstanceFactory_Companion with fn static_class_name() {
  Some(b"androidx/lifecycle/ViewModelProvider$NewInstanceFactory$Companion")
}

///|
pub impl Eq for ViewModelProvider_NewInstanceFactory_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelProvider_NewInstanceFactory_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelProvider_NewInstanceFactory_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelProvider_NewInstanceFactory_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelProvider_NewInstanceFactory_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend ViewModelProvider_NewInstanceFactory_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewModelProvider_NewInstanceFactory_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewModelProvider_NewInstanceFactory_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewModelProvider_NewInstanceFactory_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelProvider_NewInstanceFactory_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsViewModelProvider_NewInstanceFactory_Companion {
  fn as_view_model_provider_new_instance_factory_companion(Self) -> ViewModelProvider_NewInstanceFactory_Companion
}

///|
pub impl IsViewModelProvider_NewInstanceFactory_Companion for ViewModelProvider_NewInstanceFactory_Companion with fn as_view_model_provider_new_instance_factory_companion(
  self,
) {
  self
}

///|
pub extend ViewModelProvider_NewInstanceFactory_Companion with IsViewModelProvider_NewInstanceFactory_Companion::{
  as_view_model_provider_new_instance_factory_companion,
}

///|
pub impl @JavaLang.IsObject for ViewModelProvider_NewInstanceFactory_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModelProvider_NewInstanceFactory_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_model_provider_new_instance_factory_companion__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$NewInstanceFactory$Companion", b"getInstance",
  b"()Landroidx/lifecycle/ViewModelProvider$NewInstanceFactory;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.NewInstanceFactory.Companion#getInstance()>
pub fn ViewModelProvider_NewInstanceFactory_Companion::instance(
  self : ViewModelProvider_NewInstanceFactory_Companion,
) -> ViewModelProvider_NewInstanceFactory {
  let value = m_view_model_provider_new_instance_factory_companion__instance.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_NewInstanceFactory::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ViewModelProvider_NewInstanceFactory::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider_NewInstanceFactory_Companion::cast(
  obj : T,
) -> ViewModelProvider_NewInstanceFactory_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
