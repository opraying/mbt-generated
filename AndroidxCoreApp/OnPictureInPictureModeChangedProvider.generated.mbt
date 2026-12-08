///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnPictureInPictureModeChangedProvider>
/// java: androidx.core.app.OnPictureInPictureModeChangedProvider
pub struct OnPictureInPictureModeChangedProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnPictureInPictureModeChangedProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnPictureInPictureModeChangedProvider with fn from_jobject(
  obj,
) {
  OnPictureInPictureModeChangedProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnPictureInPictureModeChangedProvider with fn static_class_name() {
  Some(b"androidx/core/app/OnPictureInPictureModeChangedProvider")
}

///|
pub impl Eq for OnPictureInPictureModeChangedProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnPictureInPictureModeChangedProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnPictureInPictureModeChangedProvider with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnPictureInPictureModeChangedProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnPictureInPictureModeChangedProvider with Eq::{equal, not_equal}

///|
pub extend OnPictureInPictureModeChangedProvider with Hash::{hash_combine, hash}

///|
pub extend OnPictureInPictureModeChangedProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for OnPictureInPictureModeChangedProvider with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "OnPictureInPictureModeChangedProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnPictureInPictureModeChangedProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnPictureInPictureModeChangedProvider {
  fn as_on_picture_in_picture_mode_changed_provider(Self) -> OnPictureInPictureModeChangedProvider
}

///|
pub impl IsOnPictureInPictureModeChangedProvider for OnPictureInPictureModeChangedProvider with fn as_on_picture_in_picture_mode_changed_provider(
  self,
) {
  self
}

///|
pub extend OnPictureInPictureModeChangedProvider with IsOnPictureInPictureModeChangedProvider::{
  as_on_picture_in_picture_mode_changed_provider,
}

///|
pub impl @JavaLang.IsObject for OnPictureInPictureModeChangedProvider with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnPictureInPictureModeChangedProvider with @JavaLang.IsObject::{
  as_object,
}

///|
let m_on_picture_in_picture_mode_changed_provider__add_on_picture_in_picture_mode_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/OnPictureInPictureModeChangedProvider", b"addOnPictureInPictureModeChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnPictureInPictureModeChangedProvider#addOnPictureInPictureModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnPictureInPictureModeChangedProvider::add_on_picture_in_picture_mode_changed_listener(
  self : OnPictureInPictureModeChangedProvider,
  listener : T,
) -> Unit {
  m_on_picture_in_picture_mode_changed_provider__add_on_picture_in_picture_mode_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
let m_on_picture_in_picture_mode_changed_provider__remove_on_picture_in_picture_mode_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/OnPictureInPictureModeChangedProvider", b"removeOnPictureInPictureModeChangedListener",
  b"(Landroidx/core/util/Consumer;)V", false,
)

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnPictureInPictureModeChangedProvider#removeOnPictureInPictureModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] OnPictureInPictureModeChangedProvider::remove_on_picture_in_picture_mode_changed_listener(
  self : OnPictureInPictureModeChangedProvider,
  listener : T,
) -> Unit {
  m_on_picture_in_picture_mode_changed_provider__remove_on_picture_in_picture_mode_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OnPictureInPictureModeChangedProvider::cast(
  obj : T,
) -> OnPictureInPictureModeChangedProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
