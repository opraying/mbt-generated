///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture>
/// java: android.view.inputmethod.SelectRangeGesture
pub struct SelectRangeGesture(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SelectRangeGesture with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SelectRangeGesture with fn from_jobject(obj) {
  SelectRangeGesture(obj)
}

///|
pub impl @JniRuntime.JavaObject for SelectRangeGesture with fn static_class_name() {
  Some(b"android/view/inputmethod/SelectRangeGesture")
}

///|
pub impl Eq for SelectRangeGesture with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SelectRangeGesture with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SelectRangeGesture with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SelectRangeGesture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SelectRangeGesture with Eq::{equal, not_equal}

///|
pub extend SelectRangeGesture with Hash::{hash_combine, hash}

///|
pub extend SelectRangeGesture with Show::{output, to_string}

///|
pub impl @debug.Debug for SelectRangeGesture with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SelectRangeGesture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SelectRangeGesture with @debug.Debug::{to_repr}

///|
pub(open) trait IsSelectRangeGesture {
  fn as_select_range_gesture(Self) -> SelectRangeGesture
}

///|
pub impl IsSelectRangeGesture for SelectRangeGesture with fn as_select_range_gesture(
  self,
) {
  self
}

///|
pub extend SelectRangeGesture with IsSelectRangeGesture::{
  as_select_range_gesture,
}

///|
pub impl @AndroidOs.IsParcelable for SelectRangeGesture with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SelectRangeGesture with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsHandwritingGesture for SelectRangeGesture with fn as_handwriting_gesture(
  self,
) {
  HandwritingGesture::from_jobject(self.0)
}

///|
pub extend SelectRangeGesture with IsHandwritingGesture::{
  as_handwriting_gesture,
}

///|
pub impl IsPreviewableHandwritingGesture for SelectRangeGesture with fn as_previewable_handwriting_gesture(
  self,
) {
  PreviewableHandwritingGesture::from_jobject(self.0)
}

///|
pub extend SelectRangeGesture with IsPreviewableHandwritingGesture::{
  as_previewable_handwriting_gesture,
}

///|
pub impl @JavaLang.IsObject for SelectRangeGesture with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SelectRangeGesture with @JavaLang.IsObject::{as_object}

///|
let f_select_range_gesture__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/SelectRangeGesture", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/SelectRangeGesture;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture#CREATOR>
pub fn SelectRangeGesture::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_select_range_gesture__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn SelectRangeGesture::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture#describeContents()>
pub fn SelectRangeGesture::describe_contents(
  self : SelectRangeGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_range_gesture__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn SelectRangeGesture::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SelectRangeGesture::equals(
  self : SelectRangeGesture,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_range_gesture__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn SelectRangeGesture::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture__granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture", b"getGranularity", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture#getGranularity()>
pub fn SelectRangeGesture::granularity(
  self : SelectRangeGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_range_gesture__granularity.invoke_i32_0(self.0)
  value
}

///|
pub fn SelectRangeGesture::granularity_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture#hashCode()>
pub fn SelectRangeGesture::hash_code(
  self : SelectRangeGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_range_gesture__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn SelectRangeGesture::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture__selection_end_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture", b"getSelectionEndArea", b"()Landroid/graphics/RectF;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture#getSelectionEndArea()>
pub fn SelectRangeGesture::selection_end_area(
  self : SelectRangeGesture,
) -> @AndroidGraphics.RectF raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_range_gesture__selection_end_area.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
pub fn SelectRangeGesture::selection_end_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture__selection_start_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture", b"getSelectionStartArea", b"()Landroid/graphics/RectF;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture#getSelectionStartArea()>
pub fn SelectRangeGesture::selection_start_area(
  self : SelectRangeGesture,
) -> @AndroidGraphics.RectF raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_range_gesture__selection_start_area.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
pub fn SelectRangeGesture::selection_start_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SelectRangeGesture::write_to_parcel(
  self : SelectRangeGesture,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_select_range_gesture__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn SelectRangeGesture::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] SelectRangeGesture::cast(
  obj : T,
) -> SelectRangeGesture? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#getFallbackText()>
pub fn SelectRangeGesture::fallback_text(
  self : SelectRangeGesture,
) -> String? raise @JniRuntime.JniError {
  self.as_handwriting_gesture().fallback_text()
}
