///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnNewIntentProvider>
/// java: androidx.core.app.OnNewIntentProvider
pub struct OnNewIntentProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnNewIntentProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnNewIntentProvider with fn from_jobject(
  obj,
) {
  OnNewIntentProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnNewIntentProvider with fn static_class_name() {
  Some(b"androidx/core/app/OnNewIntentProvider")
}

///|
pub impl Eq for OnNewIntentProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnNewIntentProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnNewIntentProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnNewIntentProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnNewIntentProvider with Eq::{equal, not_equal}

///|
pub extend OnNewIntentProvider with Hash::{hash_combine, hash}

///|
pub extend OnNewIntentProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for OnNewIntentProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnNewIntentProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnNewIntentProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnNewIntentProvider {
  fn as_on_new_intent_provider(Self) -> OnNewIntentProvider
}

///|
pub impl IsOnNewIntentProvider for OnNewIntentProvider with fn as_on_new_intent_provider(
  self,
) {
  self
}

///|
pub extend OnNewIntentProvider with IsOnNewIntentProvider::{
  as_on_new_intent_provider,
}

///|
pub impl @JavaLang.IsObject for OnNewIntentProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnNewIntentProvider with @JavaLang.IsObject::{as_object}

///|
let m_on_new_intent_provider__add_on_new_intent_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/OnNewIntentProvider", b"addOnNewIntentListener", b"(Landroidx/core/util/Consumer;)V",
  false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/Intent;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnNewIntentProvider#addOnNewIntentListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnNewIntentProvider::add_on_new_intent_listener(
  self : OnNewIntentProvider,
  listener : T,
) -> Unit {
  m_on_new_intent_provider__add_on_new_intent_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_on_new_intent_provider__remove_on_new_intent_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/OnNewIntentProvider", b"removeOnNewIntentListener", b"(Landroidx/core/util/Consumer;)V",
  false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroid/content/Intent;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnNewIntentProvider#removeOnNewIntentListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnNewIntentProvider::remove_on_new_intent_listener(
  self : OnNewIntentProvider,
  listener : T,
) -> Unit {
  m_on_new_intent_provider__remove_on_new_intent_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OnNewIntentProvider::cast(
  obj : T,
) -> OnNewIntentProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
