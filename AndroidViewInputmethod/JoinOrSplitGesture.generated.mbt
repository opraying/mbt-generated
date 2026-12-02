/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/JoinOrSplitGesture>
/// java: android.view.inputmethod.JoinOrSplitGesture
pub struct JoinOrSplitGesture(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for JoinOrSplitGesture with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for JoinOrSplitGesture with from_jobject(obj) {
  JoinOrSplitGesture(obj)
}

pub impl @JniRuntime.JavaObject for JoinOrSplitGesture with static_class_name() {
  Some(b"android/view/inputmethod/JoinOrSplitGesture")
}

pub impl Eq for JoinOrSplitGesture with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for JoinOrSplitGesture with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for JoinOrSplitGesture with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend JoinOrSplitGesture with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend JoinOrSplitGesture with Eq::{equal, not_equal}

pub extend JoinOrSplitGesture with Hash::{hash_combine, hash}

pub extend JoinOrSplitGesture with Show::{output, to_string}

pub impl @debug.Debug for JoinOrSplitGesture with to_repr(self) {
  @debug.Repr::opaque_("JoinOrSplitGesture", @debug.Repr::literal(self.0.to_string()))
}

pub extend JoinOrSplitGesture with @debug.Debug::{to_repr}

pub(open) trait IsJoinOrSplitGesture {
  as_join_or_split_gesture(Self) -> JoinOrSplitGesture
}

pub impl IsJoinOrSplitGesture for JoinOrSplitGesture with as_join_or_split_gesture(self) {
  self
}

pub extend JoinOrSplitGesture with IsJoinOrSplitGesture::{as_join_or_split_gesture}

pub impl @AndroidOs.IsParcelable for JoinOrSplitGesture with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend JoinOrSplitGesture with @AndroidOs.IsParcelable::{as_parcelable}

pub impl IsHandwritingGesture for JoinOrSplitGesture with as_handwriting_gesture(self) {
  HandwritingGesture::from_jobject(self.0)
}

pub extend JoinOrSplitGesture with IsHandwritingGesture::{as_handwriting_gesture}

pub impl @JavaLang.IsObject for JoinOrSplitGesture with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend JoinOrSplitGesture with @JavaLang.IsObject::{as_object}

let f_join_or_split_gesture__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/view/inputmethod/JoinOrSplitGesture", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/JoinOrSplitGesture;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/JoinOrSplitGesture#CREATOR>
pub fn JoinOrSplitGesture::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_join_or_split_gesture__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

pub fn JoinOrSplitGesture::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_join_or_split_gesture__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/JoinOrSplitGesture", b"describeContents", b"()I", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/JoinOrSplitGesture#describeContents()>
pub fn JoinOrSplitGesture::describe_contents(self : JoinOrSplitGesture) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_join_or_split_gesture__describe_contents.invoke_i32_0(self.0)
  value
}
pub fn JoinOrSplitGesture::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_join_or_split_gesture__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/JoinOrSplitGesture", b"equals", b"(Ljava/lang/Object;)Z", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/JoinOrSplitGesture#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] JoinOrSplitGesture::equals(self : JoinOrSplitGesture, o : T) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_join_or_split_gesture__equals.invoke_bool_obj(self.0, o.as_object().as_jobject())
  value
}
pub fn JoinOrSplitGesture::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_join_or_split_gesture__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/JoinOrSplitGesture", b"hashCode", b"()I", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/JoinOrSplitGesture#hashCode()>
pub fn JoinOrSplitGesture::hash_code(self : JoinOrSplitGesture) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_join_or_split_gesture__hash_code.invoke_i32_0(self.0)
  value
}
pub fn JoinOrSplitGesture::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_join_or_split_gesture__join_or_split_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/JoinOrSplitGesture", b"getJoinOrSplitPoint", b"()Landroid/graphics/PointF;", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/JoinOrSplitGesture#getJoinOrSplitPoint()>
pub fn JoinOrSplitGesture::join_or_split_point(self : JoinOrSplitGesture) -> @AndroidGraphics.PointF raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_join_or_split_gesture__join_or_split_point.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.PointF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.PointF::from_jobject(obj)
  }
}
pub fn JoinOrSplitGesture::join_or_split_point_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_join_or_split_gesture__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/JoinOrSplitGesture", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/JoinOrSplitGesture#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] JoinOrSplitGesture::write_to_parcel(self : JoinOrSplitGesture, dest : T, flags : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_join_or_split_gesture__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_join_or_split_gesture__write_to_parcel.invoke_void(self.0, args)
  m_join_or_split_gesture__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn JoinOrSplitGesture::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

pub fn[T : @JniRuntime.JavaObject] JoinOrSplitGesture::cast(obj : T) -> JoinOrSplitGesture? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#getFallbackText()>
pub fn JoinOrSplitGesture::fallback_text(self : JoinOrSplitGesture) -> String? raise @JniRuntime.JniError {
  self.as_handwriting_gesture().fallback_text()
}

