///|
/// A callback interface that must be implemented to set the text and styling of newly created tabs.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayoutMediator.TabConfigurationStrategy>
/// java: com.google.android.material.tabs.TabLayoutMediator$TabConfigurationStrategy
pub struct TabLayoutMediator_TabConfigurationStrategy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TabLayoutMediator_TabConfigurationStrategy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TabLayoutMediator_TabConfigurationStrategy with fn from_jobject(
  obj,
) {
  TabLayoutMediator_TabConfigurationStrategy(obj)
}

///|
pub impl @JniRuntime.JavaObject for TabLayoutMediator_TabConfigurationStrategy with fn static_class_name() {
  Some(
    b"com/google/android/material/tabs/TabLayoutMediator$TabConfigurationStrategy",
  )
}

///|
pub impl Eq for TabLayoutMediator_TabConfigurationStrategy with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for TabLayoutMediator_TabConfigurationStrategy with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TabLayoutMediator_TabConfigurationStrategy with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TabLayoutMediator_TabConfigurationStrategy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TabLayoutMediator_TabConfigurationStrategy with Eq::{
  equal,
  not_equal,
}

///|
pub extend TabLayoutMediator_TabConfigurationStrategy with Hash::{
  hash_combine,
  hash,
}

///|
pub extend TabLayoutMediator_TabConfigurationStrategy with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for TabLayoutMediator_TabConfigurationStrategy with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TabLayoutMediator_TabConfigurationStrategy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TabLayoutMediator_TabConfigurationStrategy with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsTabLayoutMediator_TabConfigurationStrategy {
  fn as_tab_layout_mediator_tab_configuration_strategy(Self) -> TabLayoutMediator_TabConfigurationStrategy
}

///|
pub impl IsTabLayoutMediator_TabConfigurationStrategy for TabLayoutMediator_TabConfigurationStrategy with fn as_tab_layout_mediator_tab_configuration_strategy(
  self,
) {
  self
}

///|
pub extend TabLayoutMediator_TabConfigurationStrategy with IsTabLayoutMediator_TabConfigurationStrategy::{
  as_tab_layout_mediator_tab_configuration_strategy,
}

///|
pub impl @JavaLang.IsObject for TabLayoutMediator_TabConfigurationStrategy with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TabLayoutMediator_TabConfigurationStrategy with @JavaLang.IsObject::{
  as_object,
}

///|
let m_tab_layout_mediator_tab_configuration_strategy__on_configure_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/tabs/TabLayoutMediator$TabConfigurationStrategy",
  b"onConfigureTab", b"(Lcom/google/android/material/tabs/TabLayout$Tab;I)V", false,
)

///|
/// Called to configure the tab for the page at the specified position.
/// Docs: <https://developer.android.com/reference/com/google/android/material/tabs/TabLayoutMediator.TabConfigurationStrategy#onConfigureTab(com.google.android.material.tabs.TabLayout.Tab,%20int)>
pub fn[T : IsTabLayout_Tab] TabLayoutMediator_TabConfigurationStrategy::on_configure_tab(
  self : TabLayoutMediator_TabConfigurationStrategy,
  tab : T,
  position : Int32,
) -> Unit {
  m_tab_layout_mediator_tab_configuration_strategy__on_configure_tab.invoke_void_obj_i32(
    self.0,
    tab.as_tab_layout_tab().as_jobject(),
    position,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TabLayoutMediator_TabConfigurationStrategy::cast(
  obj : T,
) -> TabLayoutMediator_TabConfigurationStrategy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.tabs.TabLayoutMediator$TabConfigurationStrategy.onConfigureTab`.
pub fn TabLayoutMediator_TabConfigurationStrategy::implement(
  on_configure_tab : (TabLayout_Tab, Int32) -> Unit raise?,
) -> TabLayoutMediator_TabConfigurationStrategy raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/tabs/TabLayoutMediator$TabConfigurationStrategy",
    ],
    (__sig, __args) => {
      if __sig ==
        "onConfigureTab(Lcom/google/android/material/tabs/TabLayout$Tab;I)V" &&
        __args.length() >= 2 {
        let __a0 : TabLayout_Tab = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            TabLayout_Tab::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => TabLayout_Tab::from_jobject(obj)
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_configure_tab(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  TabLayoutMediator_TabConfigurationStrategy::from_jobject(__proxy)
}
