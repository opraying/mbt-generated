///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/OnConfigurationChangedProvider>
/// java: androidx.core.content.OnConfigurationChangedProvider
pub struct OnConfigurationChangedProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnConfigurationChangedProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnConfigurationChangedProvider with fn from_jobject(
  obj,
) {
  OnConfigurationChangedProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnConfigurationChangedProvider with fn static_class_name() {
  Some(b"androidx/core/content/OnConfigurationChangedProvider")
}

///|
pub impl Eq for OnConfigurationChangedProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnConfigurationChangedProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnConfigurationChangedProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnConfigurationChangedProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnConfigurationChangedProvider with Eq::{equal, not_equal}

///|
pub extend OnConfigurationChangedProvider with Hash::{hash_combine, hash}

///|
pub extend OnConfigurationChangedProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for OnConfigurationChangedProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnConfigurationChangedProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnConfigurationChangedProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnConfigurationChangedProvider {
  fn as_on_configuration_changed_provider(Self) -> OnConfigurationChangedProvider
}

///|
pub impl IsOnConfigurationChangedProvider for OnConfigurationChangedProvider with fn as_on_configuration_changed_provider(
  self,
) {
  self
}

///|
pub extend OnConfigurationChangedProvider with IsOnConfigurationChangedProvider::{
  as_on_configuration_changed_provider,
}

///|
pub impl @JavaLang.IsObject for OnConfigurationChangedProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnConfigurationChangedProvider with @JavaLang.IsObject::{as_object}

///|
let m_on_configuration_changed_provider__add_on_configuration_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/OnConfigurationChangedProvider", b"addOnConfigurationChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/res/Configuration;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/content/OnConfigurationChangedProvider#addOnConfigurationChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnConfigurationChangedProvider::add_on_configuration_changed_listener(
  self : OnConfigurationChangedProvider,
  listener : T,
) -> Unit {
  m_on_configuration_changed_provider__add_on_configuration_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_on_configuration_changed_provider__remove_on_configuration_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/OnConfigurationChangedProvider", b"removeOnConfigurationChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/res/Configuration;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/content/OnConfigurationChangedProvider#removeOnConfigurationChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnConfigurationChangedProvider::remove_on_configuration_changed_listener(
  self : OnConfigurationChangedProvider,
  listener : T,
) -> Unit {
  m_on_configuration_changed_provider__remove_on_configuration_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OnConfigurationChangedProvider::cast(
  obj : T,
) -> OnConfigurationChangedProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
