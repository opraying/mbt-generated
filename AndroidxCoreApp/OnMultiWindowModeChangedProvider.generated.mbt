///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnMultiWindowModeChangedProvider>
/// java: androidx.core.app.OnMultiWindowModeChangedProvider
pub struct OnMultiWindowModeChangedProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnMultiWindowModeChangedProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnMultiWindowModeChangedProvider with fn from_jobject(
  obj,
) {
  OnMultiWindowModeChangedProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnMultiWindowModeChangedProvider with fn static_class_name() {
  Some(b"androidx/core/app/OnMultiWindowModeChangedProvider")
}

///|
pub impl Eq for OnMultiWindowModeChangedProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnMultiWindowModeChangedProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnMultiWindowModeChangedProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnMultiWindowModeChangedProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnMultiWindowModeChangedProvider with Eq::{equal, not_equal}

///|
pub extend OnMultiWindowModeChangedProvider with Hash::{hash_combine, hash}

///|
pub extend OnMultiWindowModeChangedProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for OnMultiWindowModeChangedProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnMultiWindowModeChangedProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnMultiWindowModeChangedProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnMultiWindowModeChangedProvider {
  fn as_on_multi_window_mode_changed_provider(Self) -> OnMultiWindowModeChangedProvider
}

///|
pub impl IsOnMultiWindowModeChangedProvider for OnMultiWindowModeChangedProvider with fn as_on_multi_window_mode_changed_provider(
  self,
) {
  self
}

///|
pub extend OnMultiWindowModeChangedProvider with IsOnMultiWindowModeChangedProvider::{
  as_on_multi_window_mode_changed_provider,
}

///|
pub impl @JavaLang.IsObject for OnMultiWindowModeChangedProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnMultiWindowModeChangedProvider with @JavaLang.IsObject::{as_object}

///|
let m_on_multi_window_mode_changed_provider__add_on_multi_window_mode_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/OnMultiWindowModeChangedProvider", b"addOnMultiWindowModeChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/MultiWindowModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnMultiWindowModeChangedProvider#addOnMultiWindowModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnMultiWindowModeChangedProvider::add_on_multi_window_mode_changed_listener(
  self : OnMultiWindowModeChangedProvider,
  listener : T,
) -> Unit {
  m_on_multi_window_mode_changed_provider__add_on_multi_window_mode_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_on_multi_window_mode_changed_provider__remove_on_multi_window_mode_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/OnMultiWindowModeChangedProvider", b"removeOnMultiWindowModeChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/MultiWindowModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnMultiWindowModeChangedProvider#removeOnMultiWindowModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnMultiWindowModeChangedProvider::remove_on_multi_window_mode_changed_listener(
  self : OnMultiWindowModeChangedProvider,
  listener : T,
) -> Unit {
  m_on_multi_window_mode_changed_provider__remove_on_multi_window_mode_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OnMultiWindowModeChangedProvider::cast(
  obj : T,
) -> OnMultiWindowModeChangedProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
