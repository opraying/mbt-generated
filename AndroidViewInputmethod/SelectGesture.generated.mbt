///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture>
/// java: android.view.inputmethod.SelectGesture
pub struct SelectGesture(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SelectGesture with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SelectGesture with fn from_jobject(obj) {
  SelectGesture(obj)
}

///|
pub impl @JniRuntime.JavaObject for SelectGesture with fn static_class_name() {
  Some(b"android/view/inputmethod/SelectGesture")
}

///|
pub impl Eq for SelectGesture with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SelectGesture with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SelectGesture with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SelectGesture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SelectGesture with Eq::{equal, not_equal}

///|
pub extend SelectGesture with Hash::{hash_combine, hash}

///|
pub extend SelectGesture with Show::{output, to_string}

///|
pub impl @debug.Debug for SelectGesture with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SelectGesture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SelectGesture with @debug.Debug::{to_repr}

///|
pub(open) trait IsSelectGesture {
  fn as_select_gesture(Self) -> SelectGesture
}

///|
pub impl IsSelectGesture for SelectGesture with fn as_select_gesture(self) {
  self
}

///|
pub extend SelectGesture with IsSelectGesture::{as_select_gesture}

///|
pub impl @AndroidOs.IsParcelable for SelectGesture with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SelectGesture with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsHandwritingGesture for SelectGesture with fn as_handwriting_gesture(
  self,
) {
  HandwritingGesture::from_jobject(self.0)
}

///|
pub extend SelectGesture with IsHandwritingGesture::{as_handwriting_gesture}

///|
pub impl IsPreviewableHandwritingGesture for SelectGesture with fn as_previewable_handwriting_gesture(
  self,
) {
  PreviewableHandwritingGesture::from_jobject(self.0)
}

///|
pub extend SelectGesture with IsPreviewableHandwritingGesture::{
  as_previewable_handwriting_gesture,
}

///|
pub impl @JavaLang.IsObject for SelectGesture with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SelectGesture with @JavaLang.IsObject::{as_object}

///|
let f_select_gesture__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/SelectGesture", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/SelectGesture;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture#CREATOR>
pub fn SelectGesture::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_select_gesture__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn SelectGesture::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_gesture__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectGesture", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture#describeContents()>
pub fn SelectGesture::describe_contents(
  self : SelectGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_gesture__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn SelectGesture::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_gesture__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectGesture", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SelectGesture::equals(
  self : SelectGesture,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_gesture__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn SelectGesture::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_gesture__granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectGesture", b"getGranularity", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture#getGranularity()>
pub fn SelectGesture::granularity(
  self : SelectGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_gesture__granularity.invoke_i32_0(self.0)
  value
}

///|
pub fn SelectGesture::granularity_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_gesture__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectGesture", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture#hashCode()>
pub fn SelectGesture::hash_code(
  self : SelectGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_gesture__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn SelectGesture::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_gesture__selection_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectGesture", b"getSelectionArea", b"()Landroid/graphics/RectF;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture#getSelectionArea()>
pub fn SelectGesture::selection_area(
  self : SelectGesture,
) -> @AndroidGraphics.RectF raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_gesture__selection_area.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
pub fn SelectGesture::selection_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_gesture__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectGesture", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SelectGesture::write_to_parcel(
  self : SelectGesture,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_select_gesture__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn SelectGesture::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] SelectGesture::cast(
  obj : T,
) -> SelectGesture? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#getFallbackText()>
pub fn SelectGesture::fallback_text(
  self : SelectGesture,
) -> String? raise @JniRuntime.JniError {
  self.as_handwriting_gesture().fallback_text()
}
