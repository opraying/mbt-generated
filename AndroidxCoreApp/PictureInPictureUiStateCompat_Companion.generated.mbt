///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureUiStateCompat.Companion>
/// java: androidx.core.app.PictureInPictureUiStateCompat$Companion
pub struct PictureInPictureUiStateCompat_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PictureInPictureUiStateCompat_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureUiStateCompat_Companion with fn from_jobject(
  obj,
) {
  PictureInPictureUiStateCompat_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureUiStateCompat_Companion with fn static_class_name() {
  Some(b"androidx/core/app/PictureInPictureUiStateCompat$Companion")
}

///|
pub impl Eq for PictureInPictureUiStateCompat_Companion with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PictureInPictureUiStateCompat_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PictureInPictureUiStateCompat_Companion with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PictureInPictureUiStateCompat_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PictureInPictureUiStateCompat_Companion with Eq::{equal, not_equal}

///|
pub extend PictureInPictureUiStateCompat_Companion with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PictureInPictureUiStateCompat_Companion with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PictureInPictureUiStateCompat_Companion with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PictureInPictureUiStateCompat_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PictureInPictureUiStateCompat_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsPictureInPictureUiStateCompat_Companion {
  fn as_picture_in_picture_ui_state_compat_companion(Self) -> PictureInPictureUiStateCompat_Companion
}

///|
pub impl IsPictureInPictureUiStateCompat_Companion for PictureInPictureUiStateCompat_Companion with fn as_picture_in_picture_ui_state_compat_companion(
  self,
) {
  self
}

///|
pub extend PictureInPictureUiStateCompat_Companion with IsPictureInPictureUiStateCompat_Companion::{
  as_picture_in_picture_ui_state_compat_companion,
}

///|
pub impl @JavaLang.IsObject for PictureInPictureUiStateCompat_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PictureInPictureUiStateCompat_Companion with @JavaLang.IsObject::{
  as_object,
}

///|
let m_picture_in_picture_ui_state_compat_companion__from_picture_in_picture_ui_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureUiStateCompat$Companion", b"fromPictureInPictureUiState",
  b"(Landroid/app/PictureInPictureUiState;)Landroidx/core/app/PictureInPictureUiStateCompat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureUiStateCompat.Companion#fromPictureInPictureUiState(android.app.PictureInPictureUiState)>
pub fn[T : @AndroidApp.IsPictureInPictureUiState] PictureInPictureUiStateCompat_Companion::from_picture_in_picture_ui_state(
  self : PictureInPictureUiStateCompat_Companion,
  ui_state : T,
) -> PictureInPictureUiStateCompat {
  let value = m_picture_in_picture_ui_state_compat_companion__from_picture_in_picture_ui_state.invoke_obj_obj(
    self.0,
    ui_state.as_picture_in_picture_ui_state().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureUiStateCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PictureInPictureUiStateCompat::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PictureInPictureUiStateCompat_Companion::cast(
  obj : T,
) -> PictureInPictureUiStateCompat_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
