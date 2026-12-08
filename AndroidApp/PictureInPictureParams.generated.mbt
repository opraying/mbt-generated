///|
/// Represents a set of parameters used to initialize and update an Activity in picture-in-picture mode.
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams>
/// java: android.app.PictureInPictureParams
pub struct PictureInPictureParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParams with fn from_jobject(
  obj,
) {
  PictureInPictureParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for PictureInPictureParams with fn static_class_name() {
  Some(b"android/app/PictureInPictureParams")
}

///|
pub impl Eq for PictureInPictureParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PictureInPictureParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PictureInPictureParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PictureInPictureParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PictureInPictureParams with Eq::{equal, not_equal}

///|
pub extend PictureInPictureParams with Hash::{hash_combine, hash}

///|
pub extend PictureInPictureParams with Show::{output, to_string}

///|
pub impl @debug.Debug for PictureInPictureParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PictureInPictureParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PictureInPictureParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsPictureInPictureParams {
  fn as_picture_in_picture_params(Self) -> PictureInPictureParams
}

///|
pub impl IsPictureInPictureParams for PictureInPictureParams with fn as_picture_in_picture_params(
  self,
) {
  self
}

///|
pub extend PictureInPictureParams with IsPictureInPictureParams::{
  as_picture_in_picture_params,
}

///|
pub impl @AndroidOs.IsParcelable for PictureInPictureParams with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PictureInPictureParams with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PictureInPictureParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PictureInPictureParams with @JavaLang.IsObject::{as_object}

///|
let f_picture_in_picture_params__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/PictureInPictureParams", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/PictureInPictureParams;>;
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#CREATOR>
pub fn PictureInPictureParams::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_picture_in_picture_params__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_picture_in_picture_params__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"getActions", b"()Ljava/util/List;", false,
)

///|
/// Returns the list of user actions that are associated with the activity when in picture-in-picture mode.
/// signature: ()Ljava/util/List<Landroid/app/RemoteAction;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#getActions()>
pub fn PictureInPictureParams::actions(
  self : PictureInPictureParams,
) -> @JavaUtil.List[RemoteAction] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_picture_in_picture_params__actions.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn PictureInPictureParams::actions_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params__aspect_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"getAspectRatio", b"()Landroid/util/Rational;",
  false,
)

///|
/// Returns the expected aspect ratio of the picture-in-picture window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#getAspectRatio()>
pub fn PictureInPictureParams::aspect_ratio(
  self : PictureInPictureParams,
) -> @AndroidUtil.Rational? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_picture_in_picture_params__aspect_ratio.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Rational::from_jobject(obj))
  }
}

///|
pub fn PictureInPictureParams::aspect_ratio_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params__close_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"getCloseAction", b"()Landroid/app/RemoteAction;",
  false,
)

///|
/// Returns the action that is to replace the system close action.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#getCloseAction()>
pub fn PictureInPictureParams::close_action(
  self : PictureInPictureParams,
) -> RemoteAction? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_picture_in_picture_params__close_action.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RemoteAction::from_jobject(obj))
  }
}

///|
pub fn PictureInPictureParams::close_action_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#describeContents()>
pub fn PictureInPictureParams::describe_contents(
  self : PictureInPictureParams,
) -> Int32 {
  let value = m_picture_in_picture_params__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_picture_in_picture_params__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PictureInPictureParams::equals(
  self : PictureInPictureParams,
  o : T,
) -> Bool {
  let value = m_picture_in_picture_params__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_picture_in_picture_params__expanded_aspect_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"getExpandedAspectRatio", b"()Landroid/util/Rational;",
  false,
)

///|
/// Returns the desired aspect ratio of the expanded picture-in-picture window.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#getExpandedAspectRatio()>
pub fn PictureInPictureParams::expanded_aspect_ratio(
  self : PictureInPictureParams,
) -> @AndroidUtil.Rational? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_picture_in_picture_params__expanded_aspect_ratio.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Rational::from_jobject(obj))
  }
}

///|
pub fn PictureInPictureParams::expanded_aspect_ratio_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#hashCode()>
pub fn PictureInPictureParams::hash_code(
  self : PictureInPictureParams,
) -> Int32 {
  let value = m_picture_in_picture_params__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_picture_in_picture_params__is_auto_enter_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"isAutoEnterEnabled", b"()Z", false,
)

///|
/// Returns whether auto enter picture-in-picture is enabled.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#isAutoEnterEnabled()>
pub fn PictureInPictureParams::is_auto_enter_enabled(
  self : PictureInPictureParams,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_picture_in_picture_params__is_auto_enter_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PictureInPictureParams::is_auto_enter_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params__is_seamless_resize_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"isSeamlessResizeEnabled", b"()Z", false,
)

///|
/// Returns whether seamless resize is enabled.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#isSeamlessResizeEnabled()>
pub fn PictureInPictureParams::is_seamless_resize_enabled(
  self : PictureInPictureParams,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_picture_in_picture_params__is_seamless_resize_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PictureInPictureParams::is_seamless_resize_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params__source_rect_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"getSourceRectHint", b"()Landroid/graphics/Rect;",
  false,
)

///|
/// Returns the source rect hint.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#getSourceRectHint()>
pub fn PictureInPictureParams::source_rect_hint(
  self : PictureInPictureParams,
) -> @AndroidGraphics.Rect? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_picture_in_picture_params__source_rect_hint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Rect::from_jobject(obj))
  }
}

///|
pub fn PictureInPictureParams::source_rect_hint_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params__subtitle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"getSubtitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the subtitle of the picture-in-picture window that may be displayed to the user.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#getSubtitle()>
pub fn PictureInPictureParams::subtitle(
  self : PictureInPictureParams,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_picture_in_picture_params__subtitle.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn PictureInPictureParams::subtitle_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params__title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"getTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the title of the picture-in-picture window that may be displayed to the user.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#getTitle()>
pub fn PictureInPictureParams::title(
  self : PictureInPictureParams,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_picture_in_picture_params__title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn PictureInPictureParams::title_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_picture_in_picture_params__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#toString()>
pub fn PictureInPictureParams::to_string_(
  self : PictureInPictureParams,
) -> String? {
  let value = m_picture_in_picture_params__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_picture_in_picture_params__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PictureInPictureParams", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PictureInPictureParams#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PictureInPictureParams::write_to_parcel(
  self : PictureInPictureParams,
  out : T,
  flags : Int32,
) -> Unit {
  m_picture_in_picture_params__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PictureInPictureParams::cast(
  obj : T,
) -> PictureInPictureParams? {
  @JniRuntime.cast(obj.as_jobject())
}
