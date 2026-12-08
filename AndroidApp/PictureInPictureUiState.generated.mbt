///|
/// Used by `Activity#onPictureInPictureUiStateChanged(PictureInPictureUiState)`.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureUiState>
/// java: android.app.PictureInPictureUiState
pub struct PictureInPictureUiState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PictureInPictureUiState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureUiState with fn from_jobject(
  obj,
) {
  PictureInPictureUiState(obj)
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureUiState with fn static_class_name() {
  Some(b"android/app/PictureInPictureUiState")
}

///|
pub impl Eq for PictureInPictureUiState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PictureInPictureUiState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PictureInPictureUiState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PictureInPictureUiState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PictureInPictureUiState with Eq::{equal, not_equal}

///|
pub extend PictureInPictureUiState with Hash::{hash_combine, hash}

///|
pub extend PictureInPictureUiState with Show::{output, to_string}

///|
pub impl @debug.Debug for PictureInPictureUiState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PictureInPictureUiState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PictureInPictureUiState with @debug.Debug::{to_repr}

///|
pub(open) trait IsPictureInPictureUiState {
  fn as_picture_in_picture_ui_state(Self) -> PictureInPictureUiState
}

///|
pub impl IsPictureInPictureUiState for PictureInPictureUiState with fn as_picture_in_picture_ui_state(
  self,
) {
  self
}

///|
pub extend PictureInPictureUiState with IsPictureInPictureUiState::{
  as_picture_in_picture_ui_state,
}

///|
pub impl @AndroidOs.IsParcelable for PictureInPictureUiState with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PictureInPictureUiState with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PictureInPictureUiState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PictureInPictureUiState with @JavaLang.IsObject::{as_object}

///|
let f_picture_in_picture_ui_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/PictureInPictureUiState", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/PictureInPictureUiState;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureUiState#CREATOR>
pub fn PictureInPictureUiState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_picture_in_picture_ui_state__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn PictureInPictureUiState::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_picture_in_picture_ui_state__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureUiState", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureUiState#describeContents()>
pub fn PictureInPictureUiState::describe_contents(
  self : PictureInPictureUiState,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_picture_in_picture_ui_state__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn PictureInPictureUiState::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_picture_in_picture_ui_state__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureUiState", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureUiState#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PictureInPictureUiState::equals(
  self : PictureInPictureUiState,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_picture_in_picture_ui_state__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn PictureInPictureUiState::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_picture_in_picture_ui_state__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureUiState", b"hashCode", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureUiState#hashCode()>
pub fn PictureInPictureUiState::hash_code(
  self : PictureInPictureUiState,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_picture_in_picture_ui_state__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn PictureInPictureUiState::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_picture_in_picture_ui_state__is_stashed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureUiState", b"isStashed", b"()Z", false,
)

///|
/// Returns whether Picture-in-Picture is stashed or not.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureUiState#isStashed()>
pub fn PictureInPictureUiState::is_stashed(
  self : PictureInPictureUiState,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_picture_in_picture_ui_state__is_stashed.invoke_bool_0(self.0)
  value
}

///|
pub fn PictureInPictureUiState::is_stashed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_picture_in_picture_ui_state__is_transitioning_to_pip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureUiState", b"isTransitioningToPip", b"()Z", false,
)

///|
/// Returns `true` if the app is going to enter Picture-in-Picture (PiP) mode.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureUiState#isTransitioningToPip()>
pub fn PictureInPictureUiState::is_transitioning_to_pip(
  self : PictureInPictureUiState,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_picture_in_picture_ui_state__is_transitioning_to_pip.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PictureInPictureUiState::is_transitioning_to_pip_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_picture_in_picture_ui_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureUiState", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureUiState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PictureInPictureUiState::write_to_parcel(
  self : PictureInPictureUiState,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_picture_in_picture_ui_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn PictureInPictureUiState::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] PictureInPictureUiState::cast(
  obj : T,
) -> PictureInPictureUiState? {
  @JniRuntime.cast(obj.as_jobject())
}
