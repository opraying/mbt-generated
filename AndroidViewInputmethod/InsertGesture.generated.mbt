///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture>
/// java: android.view.inputmethod.InsertGesture
pub struct InsertGesture(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InsertGesture with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InsertGesture with fn from_jobject(obj) {
  InsertGesture(obj)
}

///|
pub impl @JniRuntime.JavaObject for InsertGesture with fn static_class_name() {
  Some(b"android/view/inputmethod/InsertGesture")
}

///|
pub impl Eq for InsertGesture with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InsertGesture with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InsertGesture with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InsertGesture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InsertGesture with Eq::{equal, not_equal}

///|
pub extend InsertGesture with Hash::{hash_combine, hash}

///|
pub extend InsertGesture with Show::{output, to_string}

///|
pub impl @debug.Debug for InsertGesture with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InsertGesture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InsertGesture with @debug.Debug::{to_repr}

///|
pub(open) trait IsInsertGesture {
  fn as_insert_gesture(Self) -> InsertGesture
}

///|
pub impl IsInsertGesture for InsertGesture with fn as_insert_gesture(self) {
  self
}

///|
pub extend InsertGesture with IsInsertGesture::{as_insert_gesture}

///|
pub impl @AndroidOs.IsParcelable for InsertGesture with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InsertGesture with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsHandwritingGesture for InsertGesture with fn as_handwriting_gesture(
  self,
) {
  HandwritingGesture::from_jobject(self.0)
}

///|
pub extend InsertGesture with IsHandwritingGesture::{as_handwriting_gesture}

///|
pub impl @JavaLang.IsObject for InsertGesture with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InsertGesture with @JavaLang.IsObject::{as_object}

///|
let f_insert_gesture__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/InsertGesture", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/InsertGesture;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture#CREATOR>
pub fn InsertGesture::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_insert_gesture__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn InsertGesture::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_gesture__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertGesture", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture#describeContents()>
pub fn InsertGesture::describe_contents(
  self : InsertGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_gesture__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn InsertGesture::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_gesture__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertGesture", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InsertGesture::equals(
  self : InsertGesture,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_gesture__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn InsertGesture::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_gesture__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertGesture", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture#hashCode()>
pub fn InsertGesture::hash_code(
  self : InsertGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_gesture__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn InsertGesture::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_gesture__insertion_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertGesture", b"getInsertionPoint", b"()Landroid/graphics/PointF;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture#getInsertionPoint()>
pub fn InsertGesture::insertion_point(
  self : InsertGesture,
) -> @AndroidGraphics.PointF raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_gesture__insertion_point.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
pub fn InsertGesture::insertion_point_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_gesture__text_to_insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertGesture", b"getTextToInsert", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture#getTextToInsert()>
pub fn InsertGesture::text_to_insert(
  self : InsertGesture,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_gesture__text_to_insert.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn InsertGesture::text_to_insert_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_gesture__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertGesture", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InsertGesture::write_to_parcel(
  self : InsertGesture,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_insert_gesture__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn InsertGesture::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] InsertGesture::cast(
  obj : T,
) -> InsertGesture? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#getFallbackText()>
pub fn InsertGesture::fallback_text(
  self : InsertGesture,
) -> String? raise @JniRuntime.JniError {
  self.as_handwriting_gesture().fallback_text()
}
