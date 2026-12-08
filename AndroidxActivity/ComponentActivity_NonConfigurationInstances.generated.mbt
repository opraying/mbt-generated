///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity.NonConfigurationInstances>
/// java: androidx.activity.ComponentActivity$NonConfigurationInstances
pub struct ComponentActivity_NonConfigurationInstances(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComponentActivity_NonConfigurationInstances with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComponentActivity_NonConfigurationInstances with fn from_jobject(
  obj,
) {
  ComponentActivity_NonConfigurationInstances(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComponentActivity_NonConfigurationInstances with fn static_class_name() {
  Some(b"androidx/activity/ComponentActivity$NonConfigurationInstances")
}

///|
pub impl Eq for ComponentActivity_NonConfigurationInstances with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ComponentActivity_NonConfigurationInstances with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComponentActivity_NonConfigurationInstances with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComponentActivity_NonConfigurationInstances with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComponentActivity_NonConfigurationInstances with Eq::{
  equal,
  not_equal,
}

///|
pub extend ComponentActivity_NonConfigurationInstances with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ComponentActivity_NonConfigurationInstances with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ComponentActivity_NonConfigurationInstances with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ComponentActivity_NonConfigurationInstances",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComponentActivity_NonConfigurationInstances with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsComponentActivity_NonConfigurationInstances {
  fn as_component_activity_non_configuration_instances(Self) -> ComponentActivity_NonConfigurationInstances
}

///|
pub impl IsComponentActivity_NonConfigurationInstances for ComponentActivity_NonConfigurationInstances with fn as_component_activity_non_configuration_instances(
  self,
) {
  self
}

///|
pub extend ComponentActivity_NonConfigurationInstances with IsComponentActivity_NonConfigurationInstances::{
  as_component_activity_non_configuration_instances,
}

///|
pub impl @JavaLang.IsObject for ComponentActivity_NonConfigurationInstances with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComponentActivity_NonConfigurationInstances with @JavaLang.IsObject::{
  as_object,
}

///|
let m_component_activity_non_configuration_instances__custom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity$NonConfigurationInstances", b"getCustom",
  b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity.NonConfigurationInstances#getCustom()>
pub fn ComponentActivity_NonConfigurationInstances::custom(
  self : ComponentActivity_NonConfigurationInstances,
) -> @JavaLang.Object? {
  let value = m_component_activity_non_configuration_instances__custom.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_component_activity_non_configuration_instances__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity$NonConfigurationInstances", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity.NonConfigurationInstances#NonConfigurationInstances()>
pub fn ComponentActivity_NonConfigurationInstances::new() -> ComponentActivity_NonConfigurationInstances {
  let made = m_component_activity_non_configuration_instances__new.invoke_new_0()
  match made {
    Some(obj) => ComponentActivity_NonConfigurationInstances::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComponentActivity_NonConfigurationInstances::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_component_activity_non_configuration_instances__set_custom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity$NonConfigurationInstances", b"setCustom",
  b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity.NonConfigurationInstances#setCustom(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ComponentActivity_NonConfigurationInstances::set_custom(
  self : ComponentActivity_NonConfigurationInstances,
  arg0 : T?,
) -> Unit {
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  m_component_activity_non_configuration_instances__set_custom.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_component_activity_non_configuration_instances__set_view_model_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity$NonConfigurationInstances", b"setViewModelStore",
  b"(Landroidx/lifecycle/ViewModelStore;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity.NonConfigurationInstances#setViewModelStore(androidx.lifecycle.ViewModelStore)>
pub fn[T : @AndroidxLifecycle.IsViewModelStore] ComponentActivity_NonConfigurationInstances::set_view_model_store(
  self : ComponentActivity_NonConfigurationInstances,
  arg0 : T?,
) -> Unit {
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_model_store().as_jobject()
  }
  m_component_activity_non_configuration_instances__set_view_model_store.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_component_activity_non_configuration_instances__view_model_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/ComponentActivity$NonConfigurationInstances", b"getViewModelStore",
  b"()Landroidx/lifecycle/ViewModelStore;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ComponentActivity.NonConfigurationInstances#getViewModelStore()>
pub fn ComponentActivity_NonConfigurationInstances::view_model_store(
  self : ComponentActivity_NonConfigurationInstances,
) -> @AndroidxLifecycle.ViewModelStore? {
  let value = m_component_activity_non_configuration_instances__view_model_store.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxLifecycle.ViewModelStore::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComponentActivity_NonConfigurationInstances::cast(
  obj : T,
) -> ComponentActivity_NonConfigurationInstances? {
  @JniRuntime.cast(obj.as_jobject())
}
