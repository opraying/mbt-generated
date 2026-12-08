///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture>
/// java: android.view.inputmethod.DeleteGesture
pub struct DeleteGesture(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeleteGesture with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeleteGesture with fn from_jobject(obj) {
  DeleteGesture(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeleteGesture with fn static_class_name() {
  Some(b"android/view/inputmethod/DeleteGesture")
}

///|
pub impl Eq for DeleteGesture with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeleteGesture with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeleteGesture with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeleteGesture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeleteGesture with Eq::{equal, not_equal}

///|
pub extend DeleteGesture with Hash::{hash_combine, hash}

///|
pub extend DeleteGesture with Show::{output, to_string}

///|
pub impl @debug.Debug for DeleteGesture with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DeleteGesture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeleteGesture with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeleteGesture {
  fn as_delete_gesture(Self) -> DeleteGesture
}

///|
pub impl IsDeleteGesture for DeleteGesture with fn as_delete_gesture(self) {
  self
}

///|
pub extend DeleteGesture with IsDeleteGesture::{as_delete_gesture}

///|
pub impl @AndroidOs.IsParcelable for DeleteGesture with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend DeleteGesture with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsHandwritingGesture for DeleteGesture with fn as_handwriting_gesture(
  self,
) {
  HandwritingGesture::from_jobject(self.0)
}

///|
pub extend DeleteGesture with IsHandwritingGesture::{as_handwriting_gesture}

///|
pub impl IsPreviewableHandwritingGesture for DeleteGesture with fn as_previewable_handwriting_gesture(
  self,
) {
  PreviewableHandwritingGesture::from_jobject(self.0)
}

///|
pub extend DeleteGesture with IsPreviewableHandwritingGesture::{
  as_previewable_handwriting_gesture,
}

///|
pub impl @JavaLang.IsObject for DeleteGesture with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeleteGesture with @JavaLang.IsObject::{as_object}

///|
let f_delete_gesture__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/DeleteGesture", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/DeleteGesture;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture#CREATOR>
pub fn DeleteGesture::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_delete_gesture__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn DeleteGesture::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_gesture__deletion_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteGesture", b"getDeletionArea", b"()Landroid/graphics/RectF;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture#getDeletionArea()>
pub fn DeleteGesture::deletion_area(
  self : DeleteGesture,
) -> @AndroidGraphics.RectF raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_gesture__deletion_area.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
pub fn DeleteGesture::deletion_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_gesture__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteGesture", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture#describeContents()>
pub fn DeleteGesture::describe_contents(
  self : DeleteGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_gesture__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn DeleteGesture::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_gesture__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteGesture", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DeleteGesture::equals(
  self : DeleteGesture,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_gesture__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn DeleteGesture::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_gesture__granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteGesture", b"getGranularity", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture#getGranularity()>
pub fn DeleteGesture::granularity(
  self : DeleteGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_gesture__granularity.invoke_i32_0(self.0)
  value
}

///|
pub fn DeleteGesture::granularity_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_gesture__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteGesture", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture#hashCode()>
pub fn DeleteGesture::hash_code(
  self : DeleteGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_gesture__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn DeleteGesture::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_gesture__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteGesture", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] DeleteGesture::write_to_parcel(
  self : DeleteGesture,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_delete_gesture__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn DeleteGesture::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] DeleteGesture::cast(
  obj : T,
) -> DeleteGesture? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#getFallbackText()>
pub fn DeleteGesture::fallback_text(
  self : DeleteGesture,
) -> String? raise @JniRuntime.JniError {
  self.as_handwriting_gesture().fallback_text()
}
