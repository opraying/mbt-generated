///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegateImpl.PanelFeatureState>
/// java: androidx.appcompat.app.AppCompatDelegateImpl$PanelFeatureState
pub struct AppCompatDelegateImpl_PanelFeatureState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppCompatDelegateImpl_PanelFeatureState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppCompatDelegateImpl_PanelFeatureState with fn from_jobject(
  obj,
) {
  AppCompatDelegateImpl_PanelFeatureState(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppCompatDelegateImpl_PanelFeatureState with fn static_class_name() {
  Some(b"androidx/appcompat/app/AppCompatDelegateImpl$PanelFeatureState")
}

///|
pub impl Eq for AppCompatDelegateImpl_PanelFeatureState with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AppCompatDelegateImpl_PanelFeatureState with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppCompatDelegateImpl_PanelFeatureState with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppCompatDelegateImpl_PanelFeatureState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppCompatDelegateImpl_PanelFeatureState with Eq::{equal, not_equal}

///|
pub extend AppCompatDelegateImpl_PanelFeatureState with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AppCompatDelegateImpl_PanelFeatureState with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AppCompatDelegateImpl_PanelFeatureState with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AppCompatDelegateImpl_PanelFeatureState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppCompatDelegateImpl_PanelFeatureState with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppCompatDelegateImpl_PanelFeatureState {
  fn as_app_compat_delegate_impl_panel_feature_state(Self) -> AppCompatDelegateImpl_PanelFeatureState
}

///|
pub impl IsAppCompatDelegateImpl_PanelFeatureState for AppCompatDelegateImpl_PanelFeatureState with fn as_app_compat_delegate_impl_panel_feature_state(
  self,
) {
  self
}

///|
pub extend AppCompatDelegateImpl_PanelFeatureState with IsAppCompatDelegateImpl_PanelFeatureState::{
  as_app_compat_delegate_impl_panel_feature_state,
}

///|
pub impl @JavaLang.IsObject for AppCompatDelegateImpl_PanelFeatureState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppCompatDelegateImpl_PanelFeatureState with @JavaLang.IsObject::{
  as_object,
}

///|
let f_app_compat_delegate_impl_panel_feature_state__qwerty_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/app/AppCompatDelegateImpl$PanelFeatureState", b"qwertyMode",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegateImpl.PanelFeatureState#qwertyMode>
pub fn AppCompatDelegateImpl_PanelFeatureState::get_qwerty_mode(
  self : AppCompatDelegateImpl_PanelFeatureState,
) -> Bool {
  f_app_compat_delegate_impl_panel_feature_state__qwerty_mode.get_bool(self.0)
}

///|
pub fn AppCompatDelegateImpl_PanelFeatureState::set_qwerty_mode(
  self : AppCompatDelegateImpl_PanelFeatureState,
  value : Bool,
) -> Unit {
  f_app_compat_delegate_impl_panel_feature_state__qwerty_mode.set_bool(
    self.0,
    value,
  )
}

///|
let m_app_compat_delegate_impl_panel_feature_state__clear_menu_presenters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegateImpl$PanelFeatureState", b"clearMenuPresenters",
  b"()V", false,
)

///|
/// Unregister and free attached MenuPresenters.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegateImpl.PanelFeatureState#clearMenuPresenters()>
pub fn AppCompatDelegateImpl_PanelFeatureState::clear_menu_presenters(
  self : AppCompatDelegateImpl_PanelFeatureState,
) -> Unit {
  m_app_compat_delegate_impl_panel_feature_state__clear_menu_presenters.invoke_void_0(
    self.0,
  )
}

///|
let m_app_compat_delegate_impl_panel_feature_state__has_panel_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/app/AppCompatDelegateImpl$PanelFeatureState", b"hasPanelItems",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatDelegateImpl.PanelFeatureState#hasPanelItems()>
pub fn AppCompatDelegateImpl_PanelFeatureState::has_panel_items(
  self : AppCompatDelegateImpl_PanelFeatureState,
) -> Bool {
  let value = m_app_compat_delegate_impl_panel_feature_state__has_panel_items.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AppCompatDelegateImpl_PanelFeatureState::cast(
  obj : T,
) -> AppCompatDelegateImpl_PanelFeatureState? {
  @JniRuntime.cast(obj.as_jobject())
}
