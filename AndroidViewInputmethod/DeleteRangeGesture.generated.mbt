/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture>
/// java: android.view.inputmethod.DeleteRangeGesture
pub struct DeleteRangeGesture(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DeleteRangeGesture with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DeleteRangeGesture with from_jobject(obj) {
  DeleteRangeGesture(obj)
}

pub impl @JniRuntime.JavaObject for DeleteRangeGesture with static_class_name() {
  Some(b"android/view/inputmethod/DeleteRangeGesture")
}

pub impl Eq for DeleteRangeGesture with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DeleteRangeGesture with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DeleteRangeGesture with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DeleteRangeGesture with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DeleteRangeGesture with Eq::{equal, not_equal}

pub extend DeleteRangeGesture with Hash::{hash_combine, hash}

pub extend DeleteRangeGesture with Show::{output, to_string}

pub impl @debug.Debug for DeleteRangeGesture with to_repr(self) {
  @debug.Repr::opaque_("DeleteRangeGesture", @debug.Repr::literal(self.0.to_string()))
}

pub extend DeleteRangeGesture with @debug.Debug::{to_repr}

pub(open) trait IsDeleteRangeGesture {
  as_delete_range_gesture(Self) -> DeleteRangeGesture
}

pub impl IsDeleteRangeGesture for DeleteRangeGesture with as_delete_range_gesture(self) {
  self
}

pub extend DeleteRangeGesture with IsDeleteRangeGesture::{as_delete_range_gesture}

pub impl @AndroidOs.IsParcelable for DeleteRangeGesture with as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

pub extend DeleteRangeGesture with @AndroidOs.IsParcelable::{as_parcelable}

pub impl IsHandwritingGesture for DeleteRangeGesture with as_handwriting_gesture(self) {
  HandwritingGesture::from_jobject(self.0)
}

pub extend DeleteRangeGesture with IsHandwritingGesture::{as_handwriting_gesture}

pub impl IsPreviewableHandwritingGesture for DeleteRangeGesture with as_previewable_handwriting_gesture(self) {
  PreviewableHandwritingGesture::from_jobject(self.0)
}

pub extend DeleteRangeGesture with IsPreviewableHandwritingGesture::{as_previewable_handwriting_gesture}

pub impl @JavaLang.IsObject for DeleteRangeGesture with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend DeleteRangeGesture with @JavaLang.IsObject::{as_object}

let f_delete_range_gesture__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"android/view/inputmethod/DeleteRangeGesture", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true)
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/inputmethod/DeleteRangeGesture;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture#CREATOR>
pub fn DeleteRangeGesture::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_delete_range_gesture__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

pub fn DeleteRangeGesture::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_delete_range_gesture__deletion_end_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/DeleteRangeGesture", b"getDeletionEndArea", b"()Landroid/graphics/RectF;", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture#getDeletionEndArea()>
pub fn DeleteRangeGesture::deletion_end_area(self : DeleteRangeGesture) -> @AndroidGraphics.RectF raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_range_gesture__deletion_end_area.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}
pub fn DeleteRangeGesture::deletion_end_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_delete_range_gesture__deletion_start_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/DeleteRangeGesture", b"getDeletionStartArea", b"()Landroid/graphics/RectF;", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture#getDeletionStartArea()>
pub fn DeleteRangeGesture::deletion_start_area(self : DeleteRangeGesture) -> @AndroidGraphics.RectF raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_range_gesture__deletion_start_area.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}
pub fn DeleteRangeGesture::deletion_start_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_delete_range_gesture__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/DeleteRangeGesture", b"describeContents", b"()I", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture#describeContents()>
pub fn DeleteRangeGesture::describe_contents(self : DeleteRangeGesture) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_range_gesture__describe_contents.invoke_i32_0(self.0)
  value
}
pub fn DeleteRangeGesture::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_delete_range_gesture__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/DeleteRangeGesture", b"equals", b"(Ljava/lang/Object;)Z", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DeleteRangeGesture::equals(self : DeleteRangeGesture, o : T) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_range_gesture__equals.invoke_bool_obj(self.0, o.as_object().as_jobject())
  value
}
pub fn DeleteRangeGesture::equals_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_delete_range_gesture__granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/DeleteRangeGesture", b"getGranularity", b"()I", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture#getGranularity()>
pub fn DeleteRangeGesture::granularity(self : DeleteRangeGesture) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_range_gesture__granularity.invoke_i32_0(self.0)
  value
}
pub fn DeleteRangeGesture::granularity_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_delete_range_gesture__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/DeleteRangeGesture", b"hashCode", b"()I", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture#hashCode()>
pub fn DeleteRangeGesture::hash_code(self : DeleteRangeGesture) -> Int raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_range_gesture__hash_code.invoke_i32_0(self.0)
  value
}
pub fn DeleteRangeGesture::hash_code_available() -> Bool {
  @JniRuntime.api_available(34)
}

let m_delete_range_gesture__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/view/inputmethod/DeleteRangeGesture", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false)
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] DeleteRangeGesture::write_to_parcel(self : DeleteRangeGesture, dest : T, flags : Int) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_delete_range_gesture__write_to_parcel.borrow_args(2)
  let held0 = dest.as_parcel().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  m_delete_range_gesture__write_to_parcel.invoke_void(self.0, args)
  m_delete_range_gesture__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
}
pub fn DeleteRangeGesture::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

pub fn[T : @JniRuntime.JavaObject] DeleteRangeGesture::cast(obj : T) -> DeleteRangeGesture? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/HandwritingGesture#getFallbackText()>
pub fn DeleteRangeGesture::fallback_text(self : DeleteRangeGesture) -> String? raise @JniRuntime.JniError {
  self.as_handwriting_gesture().fallback_text()
}

