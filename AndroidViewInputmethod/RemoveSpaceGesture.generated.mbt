///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture>
/// java: android.view.inputmethod.RemoveSpaceGesture
pub struct RemoveSpaceGesture(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoveSpaceGesture with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoveSpaceGesture with fn from_jobject(obj) {
  RemoveSpaceGesture(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoveSpaceGesture with fn static_class_name() {
  Some(b"android/view/inputmethod/RemoveSpaceGesture")
}

///|
pub impl Eq for RemoveSpaceGesture with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoveSpaceGesture with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoveSpaceGesture with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoveSpaceGesture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoveSpaceGesture with Eq::{equal, not_equal}

///|
pub extend RemoveSpaceGesture with Hash::{hash_combine, hash}

///|
pub extend RemoveSpaceGesture with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoveSpaceGesture with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoveSpaceGesture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoveSpaceGesture with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoveSpaceGesture {
  fn as_remove_space_gesture(Self) -> RemoveSpaceGesture
}

///|
pub impl IsRemoveSpaceGesture for RemoveSpaceGesture with fn as_remove_space_gesture(
  self,
) {
  self
}

///|
pub extend RemoveSpaceGesture with IsRemoveSpaceGesture::{
  as_remove_space_gesture,
}

///|
pub impl @AndroidOs.IsParcelable for RemoveSpaceGesture with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RemoveSpaceGesture with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsHandwritingGesture for RemoveSpaceGesture with fn as_handwriting_gesture(
  self,
) {
  HandwritingGesture::from_jobject(self.0)
}

///|
pub extend RemoveSpaceGesture with IsHandwritingGesture::{
  as_handwriting_gesture,
}

///|
pub impl @JavaLang.IsObject for RemoveSpaceGesture with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoveSpaceGesture with @JavaLang.IsObject::{as_object}

///|
let f_remove_space_gesture__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/inputmethod/RemoveSpaceGesture", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/RemoveSpaceGesture;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture#CREATOR>
pub fn RemoveSpaceGesture::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_remove_space_gesture__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn RemoveSpaceGesture::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_remove_space_gesture__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/RemoveSpaceGesture", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture#describeContents()>
pub fn RemoveSpaceGesture::describe_contents(
  self : RemoveSpaceGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_remove_space_gesture__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn RemoveSpaceGesture::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_remove_space_gesture__end_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/RemoveSpaceGesture", b"getEndPoint", b"()Landroid/graphics/PointF;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture#getEndPoint()>
pub fn RemoveSpaceGesture::end_point(
  self : RemoveSpaceGesture,
) -> @AndroidGraphics.PointF raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_remove_space_gesture__end_point.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
pub fn RemoveSpaceGesture::end_point_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_remove_space_gesture__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/RemoveSpaceGesture", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RemoveSpaceGesture::equals(
  self : RemoveSpaceGesture,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_remove_space_gesture__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn RemoveSpaceGesture::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_remove_space_gesture__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/RemoveSpaceGesture", b"hashCode", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture#hashCode()>
pub fn RemoveSpaceGesture::hash_code(
  self : RemoveSpaceGesture,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_remove_space_gesture__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn RemoveSpaceGesture::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_remove_space_gesture__start_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/RemoveSpaceGesture", b"getStartPoint", b"()Landroid/graphics/PointF;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture#getStartPoint()>
pub fn RemoveSpaceGesture::start_point(
  self : RemoveSpaceGesture,
) -> @AndroidGraphics.PointF raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_remove_space_gesture__start_point.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}

///|
pub fn RemoveSpaceGesture::start_point_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_remove_space_gesture__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/RemoveSpaceGesture", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RemoveSpaceGesture::write_to_parcel(
  self : RemoveSpaceGesture,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_remove_space_gesture__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn RemoveSpaceGesture::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoveSpaceGesture::cast(
  obj : T,
) -> RemoveSpaceGesture? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#getFallbackText()>
pub fn RemoveSpaceGesture::fallback_text(
  self : RemoveSpaceGesture,
) -> String? raise @JniRuntime.JniError {
  self.as_handwriting_gesture().fallback_text()
}
