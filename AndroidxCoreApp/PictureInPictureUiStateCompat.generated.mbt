///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureUiStateCompat>
/// java: androidx.core.app.PictureInPictureUiStateCompat
pub struct PictureInPictureUiStateCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PictureInPictureUiStateCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureUiStateCompat with fn from_jobject(
  obj,
) {
  PictureInPictureUiStateCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureUiStateCompat with fn static_class_name() {
  Some(b"androidx/core/app/PictureInPictureUiStateCompat")
}

///|
pub impl Eq for PictureInPictureUiStateCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PictureInPictureUiStateCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PictureInPictureUiStateCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PictureInPictureUiStateCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PictureInPictureUiStateCompat with Eq::{equal, not_equal}

///|
pub extend PictureInPictureUiStateCompat with Hash::{hash_combine, hash}

///|
pub extend PictureInPictureUiStateCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for PictureInPictureUiStateCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PictureInPictureUiStateCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PictureInPictureUiStateCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsPictureInPictureUiStateCompat {
  fn as_picture_in_picture_ui_state_compat(Self) -> PictureInPictureUiStateCompat
}

///|
pub impl IsPictureInPictureUiStateCompat for PictureInPictureUiStateCompat with fn as_picture_in_picture_ui_state_compat(
  self,
) {
  self
}

///|
pub extend PictureInPictureUiStateCompat with IsPictureInPictureUiStateCompat::{
  as_picture_in_picture_ui_state_compat,
}

///|
pub impl @JavaLang.IsObject for PictureInPictureUiStateCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PictureInPictureUiStateCompat with @JavaLang.IsObject::{as_object}

///|
let f_picture_in_picture_ui_state_compat__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/app/PictureInPictureUiStateCompat", b"Companion", b"Landroidx/core/app/PictureInPictureUiStateCompat$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureUiStateCompat#Companion>
pub fn PictureInPictureUiStateCompat::get_companion() -> PictureInPictureUiStateCompat_Companion {
  match f_picture_in_picture_ui_state_compat__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PictureInPictureUiStateCompat_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PictureInPictureUiStateCompat_Companion::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_ui_state_compat__from_picture_in_picture_ui_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureUiStateCompat", b"fromPictureInPictureUiState",
  b"(Landroid/app/PictureInPictureUiState;)Landroidx/core/app/PictureInPictureUiStateCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureUiStateCompat#fromPictureInPictureUiState(android.app.PictureInPictureUiState)>
pub fn[T : @AndroidApp.IsPictureInPictureUiState] PictureInPictureUiStateCompat::from_picture_in_picture_ui_state(
  ui_state : T,
) -> PictureInPictureUiStateCompat {
  let value = m_picture_in_picture_ui_state_compat__from_picture_in_picture_ui_state.invoke_static_obj_obj(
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
let m_picture_in_picture_ui_state_compat__is_stashed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureUiStateCompat", b"isStashed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureUiStateCompat#isStashed()>
pub fn PictureInPictureUiStateCompat::is_stashed(
  self : PictureInPictureUiStateCompat,
) -> Bool {
  let value = m_picture_in_picture_ui_state_compat__is_stashed.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_picture_in_picture_ui_state_compat__is_transitioning_to_pip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureUiStateCompat", b"isTransitioningToPip", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureUiStateCompat#isTransitioningToPip()>
pub fn PictureInPictureUiStateCompat::is_transitioning_to_pip(
  self : PictureInPictureUiStateCompat,
) -> Bool {
  let value = m_picture_in_picture_ui_state_compat__is_transitioning_to_pip.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_picture_in_picture_ui_state_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/PictureInPictureUiStateCompat", b"<init>", b"(ZZ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/PictureInPictureUiStateCompat#PictureInPictureUiStateCompat(boolean,%20boolean)>
pub fn PictureInPictureUiStateCompat::new(
  is_stashed : Bool,
  is_transitioning_to_pip : Bool,
) -> PictureInPictureUiStateCompat {
  let args = m_picture_in_picture_ui_state_compat__new.borrow_args(2)
  args.set_bool(0, is_stashed)
  args.set_bool(1, is_transitioning_to_pip)
  let made = m_picture_in_picture_ui_state_compat__new.invoke_new(args)
  m_picture_in_picture_ui_state_compat__new.release_args()
  match made {
    Some(obj) => PictureInPictureUiStateCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PictureInPictureUiStateCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PictureInPictureUiStateCompat::cast(
  obj : T,
) -> PictureInPictureUiStateCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
