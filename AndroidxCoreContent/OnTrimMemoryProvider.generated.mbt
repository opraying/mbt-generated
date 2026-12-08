///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/OnTrimMemoryProvider>
/// java: androidx.core.content.OnTrimMemoryProvider
pub struct OnTrimMemoryProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnTrimMemoryProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnTrimMemoryProvider with fn from_jobject(
  obj,
) {
  OnTrimMemoryProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnTrimMemoryProvider with fn static_class_name() {
  Some(b"androidx/core/content/OnTrimMemoryProvider")
}

///|
pub impl Eq for OnTrimMemoryProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnTrimMemoryProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnTrimMemoryProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnTrimMemoryProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnTrimMemoryProvider with Eq::{equal, not_equal}

///|
pub extend OnTrimMemoryProvider with Hash::{hash_combine, hash}

///|
pub extend OnTrimMemoryProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for OnTrimMemoryProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnTrimMemoryProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnTrimMemoryProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnTrimMemoryProvider {
  fn as_on_trim_memory_provider(Self) -> OnTrimMemoryProvider
}

///|
pub impl IsOnTrimMemoryProvider for OnTrimMemoryProvider with fn as_on_trim_memory_provider(
  self,
) {
  self
}

///|
pub extend OnTrimMemoryProvider with IsOnTrimMemoryProvider::{
  as_on_trim_memory_provider,
}

///|
pub impl @JavaLang.IsObject for OnTrimMemoryProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnTrimMemoryProvider with @JavaLang.IsObject::{as_object}

///|
let m_on_trim_memory_provider__add_on_trim_memory_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/OnTrimMemoryProvider", b"addOnTrimMemoryListener", b"(Landroidx/core/util/Consumer;)V",
  false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Ljava/lang/Integer;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/content/OnTrimMemoryProvider#addOnTrimMemoryListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnTrimMemoryProvider::add_on_trim_memory_listener(
  self : OnTrimMemoryProvider,
  listener : T,
) -> Unit {
  m_on_trim_memory_provider__add_on_trim_memory_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_on_trim_memory_provider__remove_on_trim_memory_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/OnTrimMemoryProvider", b"removeOnTrimMemoryListener", b"(Landroidx/core/util/Consumer;)V",
  false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Ljava/lang/Integer;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/content/OnTrimMemoryProvider#removeOnTrimMemoryListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnTrimMemoryProvider::remove_on_trim_memory_listener(
  self : OnTrimMemoryProvider,
  listener : T,
) -> Unit {
  m_on_trim_memory_provider__remove_on_trim_memory_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OnTrimMemoryProvider::cast(
  obj : T,
) -> OnTrimMemoryProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
