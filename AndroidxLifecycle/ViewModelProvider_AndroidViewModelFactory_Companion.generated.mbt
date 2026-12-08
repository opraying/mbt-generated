///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.AndroidViewModelFactory.Companion>
/// java: androidx.lifecycle.ViewModelProvider$AndroidViewModelFactory$Companion
pub struct ViewModelProvider_AndroidViewModelFactory_Companion(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_AndroidViewModelFactory_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_AndroidViewModelFactory_Companion with fn from_jobject(
  obj,
) {
  ViewModelProvider_AndroidViewModelFactory_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewModelProvider_AndroidViewModelFactory_Companion with fn static_class_name() {
  Some(
    b"androidx/lifecycle/ViewModelProvider$AndroidViewModelFactory$Companion",
  )
}

///|
pub impl Eq for ViewModelProvider_AndroidViewModelFactory_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewModelProvider_AndroidViewModelFactory_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewModelProvider_AndroidViewModelFactory_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory_Companion with Eq::{
  equal,
  not_equal,
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewModelProvider_AndroidViewModelFactory_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewModelProvider_AndroidViewModelFactory_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory_Companion with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsViewModelProvider_AndroidViewModelFactory_Companion {
  fn as_view_model_provider_android_view_model_factory_companion(Self) -> ViewModelProvider_AndroidViewModelFactory_Companion
}

///|
pub impl IsViewModelProvider_AndroidViewModelFactory_Companion for ViewModelProvider_AndroidViewModelFactory_Companion with fn as_view_model_provider_android_view_model_factory_companion(
  self,
) {
  self
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory_Companion with IsViewModelProvider_AndroidViewModelFactory_Companion::{
  as_view_model_provider_android_view_model_factory_companion,
}

///|
pub impl @JavaLang.IsObject for ViewModelProvider_AndroidViewModelFactory_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewModelProvider_AndroidViewModelFactory_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_model_provider_android_view_model_factory_companion__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/ViewModelProvider$AndroidViewModelFactory$Companion", b"getInstance",
  b"(Landroid/app/Application;)Landroidx/lifecycle/ViewModelProvider$AndroidViewModelFactory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/ViewModelProvider.AndroidViewModelFactory.Companion#getInstance(android.app.Application)>
pub fn[T : @AndroidApp.IsApplication] ViewModelProvider_AndroidViewModelFactory_Companion::get_instance(
  self : ViewModelProvider_AndroidViewModelFactory_Companion,
  application : T,
) -> ViewModelProvider_AndroidViewModelFactory {
  let value = m_view_model_provider_android_view_model_factory_companion__get_instance.invoke_obj_obj(
    self.0,
    application.as_application().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewModelProvider_AndroidViewModelFactory::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ViewModelProvider_AndroidViewModelFactory::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewModelProvider_AndroidViewModelFactory_Companion::cast(
  obj : T,
) -> ViewModelProvider_AndroidViewModelFactory_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
