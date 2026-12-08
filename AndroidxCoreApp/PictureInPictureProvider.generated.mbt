///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureProvider>
/// java: androidx.core.app.PictureInPictureProvider
pub struct PictureInPictureProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PictureInPictureProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureProvider with fn from_jobject(
  obj,
) {
  PictureInPictureProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureProvider with fn static_class_name() {
  Some(b"androidx/core/app/PictureInPictureProvider")
}

///|
pub impl Eq for PictureInPictureProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PictureInPictureProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PictureInPictureProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PictureInPictureProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PictureInPictureProvider with Eq::{equal, not_equal}

///|
pub extend PictureInPictureProvider with Hash::{hash_combine, hash}

///|
pub extend PictureInPictureProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for PictureInPictureProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PictureInPictureProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PictureInPictureProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsPictureInPictureProvider {
  fn as_picture_in_picture_provider(Self) -> PictureInPictureProvider
}

///|
pub impl IsPictureInPictureProvider for PictureInPictureProvider with fn as_picture_in_picture_provider(
  self,
) {
  self
}

///|
pub extend PictureInPictureProvider with IsPictureInPictureProvider::{
  as_picture_in_picture_provider,
}

///|
pub impl IsOnPictureInPictureModeChangedProvider for PictureInPictureProvider with fn as_on_picture_in_picture_mode_changed_provider(
  self,
) {
  OnPictureInPictureModeChangedProvider::from_jobject(self.0)
}

///|
pub extend PictureInPictureProvider with IsOnPictureInPictureModeChangedProvider::{
  as_on_picture_in_picture_mode_changed_provider,
}

///|
pub impl IsOnPictureInPictureUiStateChangedProvider for PictureInPictureProvider with fn as_on_picture_in_picture_ui_state_changed_provider(
  self,
) {
  OnPictureInPictureUiStateChangedProvider::from_jobject(self.0)
}

///|
pub extend PictureInPictureProvider with IsOnPictureInPictureUiStateChangedProvider::{
  as_on_picture_in_picture_ui_state_changed_provider,
}

///|
pub impl IsOnUserLeaveHintProvider for PictureInPictureProvider with fn as_on_user_leave_hint_provider(
  self,
) {
  OnUserLeaveHintProvider::from_jobject(self.0)
}

///|
pub extend PictureInPictureProvider with IsOnUserLeaveHintProvider::{
  as_on_user_leave_hint_provider,
}

///|
pub impl @JavaLang.IsObject for PictureInPictureProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PictureInPictureProvider with @JavaLang.IsObject::{as_object}

///|
let m_picture_in_picture_provider__enter_picture_in_picture_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureProvider", b"enterPictureInPictureMode", b"(Landroidx/core/app/PictureInPictureParamsCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureProvider#enterPictureInPictureMode(androidx.core.app.PictureInPictureParamsCompat)>
pub fn[T : IsPictureInPictureParamsCompat] PictureInPictureProvider::enter_picture_in_picture_mode(
  self : PictureInPictureProvider,
  params : T,
) -> Unit {
  m_picture_in_picture_provider__enter_picture_in_picture_mode.invoke_void_obj(
    self.0,
    params.as_picture_in_picture_params_compat().as_jobject(),
  )
}

///|
let m_picture_in_picture_provider__set_picture_in_picture_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureProvider", b"setPictureInPictureParams", b"(Landroidx/core/app/PictureInPictureParamsCompat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureProvider#setPictureInPictureParams(androidx.core.app.PictureInPictureParamsCompat)>
pub fn[T : IsPictureInPictureParamsCompat] PictureInPictureProvider::set_picture_in_picture_params(
  self : PictureInPictureProvider,
  params : T,
) -> Unit {
  m_picture_in_picture_provider__set_picture_in_picture_params.invoke_void_obj(
    self.0,
    params.as_picture_in_picture_params_compat().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PictureInPictureProvider::cast(
  obj : T,
) -> PictureInPictureProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnPictureInPictureModeChangedProvider#addOnPictureInPictureModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] PictureInPictureProvider::add_on_picture_in_picture_mode_changed_listener(
  self : PictureInPictureProvider,
  listener : T,
) -> Unit {
  self
  .as_on_picture_in_picture_mode_changed_provider()
  .add_on_picture_in_picture_mode_changed_listener(listener)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureModeChangedInfo;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnPictureInPictureModeChangedProvider#removeOnPictureInPictureModeChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] PictureInPictureProvider::remove_on_picture_in_picture_mode_changed_listener(
  self : PictureInPictureProvider,
  listener : T,
) -> Unit {
  self
  .as_on_picture_in_picture_mode_changed_provider()
  .remove_on_picture_in_picture_mode_changed_listener(listener)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureUiStateCompat;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnPictureInPictureUiStateChangedProvider#addOnPictureInPictureUiStateChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] PictureInPictureProvider::add_on_picture_in_picture_ui_state_changed_listener(
  self : PictureInPictureProvider,
  listener : T,
) -> Unit {
  self
  .as_on_picture_in_picture_ui_state_changed_provider()
  .add_on_picture_in_picture_ui_state_changed_listener(listener)
}

///|
/// signature: (Landroidx/core/util/Consumer<Landroidx/core/app/PictureInPictureUiStateCompat;>;)V
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnPictureInPictureUiStateChangedProvider#removeOnPictureInPictureUiStateChangedListener(androidx.core.util.Consumer)>
pub fn[T : @AndroidxCoreUtil.IsConsumer] PictureInPictureProvider::remove_on_picture_in_picture_ui_state_changed_listener(
  self : PictureInPictureProvider,
  listener : T,
) -> Unit {
  self
  .as_on_picture_in_picture_ui_state_changed_provider()
  .remove_on_picture_in_picture_ui_state_changed_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnUserLeaveHintProvider#addOnUserLeaveHintListener(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] PictureInPictureProvider::add_on_user_leave_hint_listener(
  self : PictureInPictureProvider,
  listener : T,
) -> Unit {
  self
  .as_on_user_leave_hint_provider()
  .add_on_user_leave_hint_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/OnUserLeaveHintProvider#removeOnUserLeaveHintListener(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] PictureInPictureProvider::remove_on_user_leave_hint_listener(
  self : PictureInPictureProvider,
  listener : T,
) -> Unit {
  self
  .as_on_user_leave_hint_provider()
  .remove_on_user_leave_hint_listener(listener)
}
