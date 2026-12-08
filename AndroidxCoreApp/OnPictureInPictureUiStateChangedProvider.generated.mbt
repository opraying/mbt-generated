///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnPictureInPictureUiStateChangedProvider>
/// java: androidx.core.app.OnPictureInPictureUiStateChangedProvider
pub struct OnPictureInPictureUiStateChangedProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnPictureInPictureUiStateChangedProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnPictureInPictureUiStateChangedProvider with fn from_jobject(
  obj,
) {
  OnPictureInPictureUiStateChangedProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnPictureInPictureUiStateChangedProvider with fn static_class_name() {
  Some(b"androidx/core/app/OnPictureInPictureUiStateChangedProvider")
}

///|
pub impl Eq for OnPictureInPictureUiStateChangedProvider with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for OnPictureInPictureUiStateChangedProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnPictureInPictureUiStateChangedProvider with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnPictureInPictureUiStateChangedProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnPictureInPictureUiStateChangedProvider with Eq::{equal, not_equal}

///|
pub extend OnPictureInPictureUiStateChangedProvider with Hash::{
  hash_combine,
  hash,
}

///|
pub extend OnPictureInPictureUiStateChangedProvider with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for OnPictureInPictureUiStateChangedProvider with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "OnPictureInPictureUiStateChangedProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnPictureInPictureUiStateChangedProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnPictureInPictureUiStateChangedProvider {
  fn as_on_picture_in_picture_ui_state_changed_provider(Self) -> OnPictureInPictureUiStateChangedProvider
}

///|
pub impl IsOnPictureInPictureUiStateChangedProvider for OnPictureInPictureUiStateChangedProvider with fn as_on_picture_in_picture_ui_state_changed_provider(
  self,
) {
  self
}

///|
pub extend OnPictureInPictureUiStateChangedProvider with IsOnPictureInPictureUiStateChangedProvider::{
  as_on_picture_in_picture_ui_state_changed_provider,
}

///|
pub impl @JavaLang.IsObject for OnPictureInPictureUiStateChangedProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnPictureInPictureUiStateChangedProvider with @JavaLang.IsObject::{
  as_object,
}

///|
let m_on_picture_in_picture_ui_state_changed_provider__add_on_picture_in_picture_ui_state_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/OnPictureInPictureUiStateChangedProvider", b"addOnPictureInPictureUiStateChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureUiStateCompat;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnPictureInPictureUiStateChangedProvider#addOnPictureInPictureUiStateChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnPictureInPictureUiStateChangedProvider::add_on_picture_in_picture_ui_state_changed_listener(
  self : OnPictureInPictureUiStateChangedProvider,
  listener : T,
) -> Unit {
  m_on_picture_in_picture_ui_state_changed_provider__add_on_picture_in_picture_ui_state_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_on_picture_in_picture_ui_state_changed_provider__remove_on_picture_in_picture_ui_state_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/OnPictureInPictureUiStateChangedProvider", b"removeOnPictureInPictureUiStateChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureUiStateCompat;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnPictureInPictureUiStateChangedProvider#removeOnPictureInPictureUiStateChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnPictureInPictureUiStateChangedProvider::remove_on_picture_in_picture_ui_state_changed_listener(
  self : OnPictureInPictureUiStateChangedProvider,
  listener : T,
) -> Unit {
  m_on_picture_in_picture_ui_state_changed_provider__remove_on_picture_in_picture_ui_state_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OnPictureInPictureUiStateChangedProvider::cast(
  obj : T,
) -> OnPictureInPictureUiStateChangedProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
