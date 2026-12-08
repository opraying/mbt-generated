///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture>
/// java: android.view.inputmethod.InsertModeGesture
pub struct InsertModeGesture(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InsertModeGesture with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InsertModeGesture with fn from_jobject(obj) {
  InsertModeGesture(obj)
}

///|
pub impl @JniRuntime.JavaObject for InsertModeGesture with fn static_class_name() {
  Some(b"android/view/inputmethod/InsertModeGesture")
}

///|
pub impl Eq for InsertModeGesture with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InsertModeGesture with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InsertModeGesture with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InsertModeGesture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InsertModeGesture with Eq::{equal, not_equal}

///|
pub extend InsertModeGesture with Hash::{hash_combine, hash}

///|
pub extend InsertModeGesture with Show::{output, to_string}

///|
pub impl @debug.Debug for InsertModeGesture with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InsertModeGesture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InsertModeGesture with @debug.Debug::{to_repr}

///|
pub(open) trait IsInsertModeGesture {
  fn as_insert_mode_gesture(Self) -> InsertModeGesture
}

///|
pub impl IsInsertModeGesture for InsertModeGesture with fn as_insert_mode_gesture(
  self,
) {
  self
}

///|
pub extend InsertModeGesture with IsInsertModeGesture::{as_insert_mode_gesture}

///|
pub impl @AndroidOs.IsParcelable for InsertModeGesture with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InsertModeGesture with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsHandwritingGesture for InsertModeGesture with fn as_handwriting_gesture(
  self,
) {
  HandwritingGesture::from_jobject(self.0)
}

///|
pub extend InsertModeGesture with IsHandwritingGesture::{as_handwriting_gesture}

///|
pub impl @JavaLang.IsObject for InsertModeGesture with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InsertModeGesture with @JavaLang.IsObject::{as_object}

///|
let f_insert_mode_gesture__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/InsertModeGesture", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/InsertModeGesture;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture#CREATOR>
pub fn InsertModeGesture::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_insert_mode_gesture__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn InsertModeGesture::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_mode_gesture__cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertModeGesture", b"getCancellationSignal", b"()Landroid/os/CancellationSignal;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture#getCancellationSignal()>
pub fn InsertModeGesture::cancellation_signal(
  self : InsertModeGesture,
) -> @AndroidOs.CancellationSignal raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_mode_gesture__cancellation_signal.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.CancellationSignal::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.CancellationSignal::from_jobject(obj)
  }
}

///|
pub fn InsertModeGesture::cancellation_signal_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_mode_gesture__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertModeGesture", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture#describeContents()>
pub fn InsertModeGesture::describe_contents(
  self : InsertModeGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_mode_gesture__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn InsertModeGesture::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_mode_gesture__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertModeGesture", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InsertModeGesture::equals(
  self : InsertModeGesture,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_mode_gesture__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn InsertModeGesture::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_mode_gesture__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertModeGesture", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture#hashCode()>
pub fn InsertModeGesture::hash_code(
  self : InsertModeGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_mode_gesture__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn InsertModeGesture::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_mode_gesture__insertion_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertModeGesture", b"getInsertionPoint", b"()Landroid/graphics/PointF;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture#getInsertionPoint()>
pub fn InsertModeGesture::insertion_point(
  self : InsertModeGesture,
) -> @AndroidGraphics.PointF raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_mode_gesture__insertion_point.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
pub fn InsertModeGesture::insertion_point_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_mode_gesture__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertModeGesture", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InsertModeGesture::write_to_parcel(
  self : InsertModeGesture,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_insert_mode_gesture__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn InsertModeGesture::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] InsertModeGesture::cast(
  obj : T,
) -> InsertModeGesture? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#getFallbackText()>
pub fn InsertModeGesture::fallback_text(
  self : InsertModeGesture,
) -> String? raise @JniRuntime.JniError {
  self.as_handwriting_gesture().fallback_text()
}
