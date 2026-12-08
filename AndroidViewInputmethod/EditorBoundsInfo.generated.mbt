///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo>
/// java: android.view.inputmethod.EditorBoundsInfo
pub struct EditorBoundsInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EditorBoundsInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EditorBoundsInfo with fn from_jobject(obj) {
  EditorBoundsInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for EditorBoundsInfo with fn static_class_name() {
  Some(b"android/view/inputmethod/EditorBoundsInfo")
}

///|
pub impl Eq for EditorBoundsInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EditorBoundsInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EditorBoundsInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EditorBoundsInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EditorBoundsInfo with Eq::{equal, not_equal}

///|
pub extend EditorBoundsInfo with Hash::{hash_combine, hash}

///|
pub extend EditorBoundsInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for EditorBoundsInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EditorBoundsInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EditorBoundsInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsEditorBoundsInfo {
  fn as_editor_bounds_info(Self) -> EditorBoundsInfo
}

///|
pub impl IsEditorBoundsInfo for EditorBoundsInfo with fn as_editor_bounds_info(
  self,
) {
  self
}

///|
pub extend EditorBoundsInfo with IsEditorBoundsInfo::{as_editor_bounds_info}

///|
pub impl @AndroidOs.IsParcelable for EditorBoundsInfo with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend EditorBoundsInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for EditorBoundsInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EditorBoundsInfo with @JavaLang.IsObject::{as_object}

///|
let f_editor_bounds_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/EditorBoundsInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/EditorBoundsInfo;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo#CREATOR>
pub fn EditorBoundsInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_editor_bounds_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn EditorBoundsInfo::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_editor_bounds_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorBoundsInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo#describeContents()>
pub fn EditorBoundsInfo::describe_contents(
  self : EditorBoundsInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_editor_bounds_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn EditorBoundsInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_editor_bounds_info__editor_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorBoundsInfo", b"getEditorBounds", b"()Landroid/graphics/RectF;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo#getEditorBounds()>
pub fn EditorBoundsInfo::editor_bounds(
  self : EditorBoundsInfo,
) -> @AndroidGraphics.RectF? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_editor_bounds_info__editor_bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.RectF::from_jobject(obj))
  }
}

///|
pub fn EditorBoundsInfo::editor_bounds_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_editor_bounds_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorBoundsInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EditorBoundsInfo::equals(
  self : EditorBoundsInfo,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_editor_bounds_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn EditorBoundsInfo::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_editor_bounds_info__handwriting_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorBoundsInfo", b"getHandwritingBounds", b"()Landroid/graphics/RectF;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo#getHandwritingBounds()>
pub fn EditorBoundsInfo::handwriting_bounds(
  self : EditorBoundsInfo,
) -> @AndroidGraphics.RectF? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_editor_bounds_info__handwriting_bounds.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.RectF::from_jobject(obj))
  }
}

///|
pub fn EditorBoundsInfo::handwriting_bounds_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_editor_bounds_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorBoundsInfo", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo#hashCode()>
pub fn EditorBoundsInfo::hash_code(
  self : EditorBoundsInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_editor_bounds_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn EditorBoundsInfo::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_editor_bounds_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorBoundsInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo#toString()>
pub fn EditorBoundsInfo::to_string_(
  self : EditorBoundsInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_editor_bounds_info__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn EditorBoundsInfo::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_editor_bounds_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorBoundsInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] EditorBoundsInfo::write_to_parcel(
  self : EditorBoundsInfo,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_editor_bounds_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn EditorBoundsInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] EditorBoundsInfo::cast(
  obj : T,
) -> EditorBoundsInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
