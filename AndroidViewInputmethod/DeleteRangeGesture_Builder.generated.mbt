///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture.Builder>
/// java: android.view.inputmethod.DeleteRangeGesture$Builder
pub struct DeleteRangeGesture_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeleteRangeGesture_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeleteRangeGesture_Builder with fn from_jobject(
  obj,
) {
  DeleteRangeGesture_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeleteRangeGesture_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/DeleteRangeGesture$Builder")
}

///|
pub impl Eq for DeleteRangeGesture_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeleteRangeGesture_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeleteRangeGesture_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeleteRangeGesture_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeleteRangeGesture_Builder with Eq::{equal, not_equal}

///|
pub extend DeleteRangeGesture_Builder with Hash::{hash_combine, hash}

///|
pub extend DeleteRangeGesture_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DeleteRangeGesture_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DeleteRangeGesture_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeleteRangeGesture_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeleteRangeGesture_Builder {
  fn as_delete_range_gesture_builder(Self) -> DeleteRangeGesture_Builder
}

///|
pub impl IsDeleteRangeGesture_Builder for DeleteRangeGesture_Builder with fn as_delete_range_gesture_builder(
  self,
) {
  self
}

///|
pub extend DeleteRangeGesture_Builder with IsDeleteRangeGesture_Builder::{
  as_delete_range_gesture_builder,
}

///|
pub impl @JavaLang.IsObject for DeleteRangeGesture_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeleteRangeGesture_Builder with @JavaLang.IsObject::{as_object}

///|
let m_delete_range_gesture_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteRangeGesture$Builder", b"build", b"()Landroid/view/inputmethod/DeleteRangeGesture;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture.Builder#build()>
pub fn DeleteRangeGesture_Builder::build(
  self : DeleteRangeGesture_Builder,
) -> DeleteRangeGesture raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_range_gesture_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DeleteRangeGesture::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DeleteRangeGesture::from_jobject(obj)
  }
}

///|
pub fn DeleteRangeGesture_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_range_gesture_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteRangeGesture$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture.Builder#Builder()>
pub fn DeleteRangeGesture_Builder::new() -> DeleteRangeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_delete_range_gesture_builder__new.invoke_new_0()
  match made {
    Some(obj) => DeleteRangeGesture_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DeleteRangeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DeleteRangeGesture_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_range_gesture_builder__set_deletion_end_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteRangeGesture$Builder", b"setDeletionEndArea",
  b"(Landroid/graphics/RectF;)Landroid/view/inputmethod/DeleteRangeGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture.Builder#setDeletionEndArea(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] DeleteRangeGesture_Builder::set_deletion_end_area(
  self : DeleteRangeGesture_Builder,
  end_area : T,
) -> DeleteRangeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_range_gesture_builder__set_deletion_end_area.invoke_obj_obj(
    self.0,
    end_area.as_rect_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeleteRangeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DeleteRangeGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn DeleteRangeGesture_Builder::set_deletion_end_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_range_gesture_builder__set_deletion_start_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteRangeGesture$Builder", b"setDeletionStartArea",
  b"(Landroid/graphics/RectF;)Landroid/view/inputmethod/DeleteRangeGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture.Builder#setDeletionStartArea(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] DeleteRangeGesture_Builder::set_deletion_start_area(
  self : DeleteRangeGesture_Builder,
  start_area : T,
) -> DeleteRangeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_range_gesture_builder__set_deletion_start_area.invoke_obj_obj(
    self.0,
    start_area.as_rect_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeleteRangeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DeleteRangeGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn DeleteRangeGesture_Builder::set_deletion_start_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_range_gesture_builder__set_fallback_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteRangeGesture$Builder", b"setFallbackText", b"(Ljava/lang/String;)Landroid/view/inputmethod/DeleteRangeGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture.Builder#setFallbackText(java.lang.String)>
pub fn DeleteRangeGesture_Builder::set_fallback_text(
  self : DeleteRangeGesture_Builder,
  fallback_text : String?,
) -> DeleteRangeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_delete_range_gesture_builder__set_fallback_text.borrow_args(1)
  args.set_string_opt(0, fallback_text)
  let value = m_delete_range_gesture_builder__set_fallback_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_delete_range_gesture_builder__set_fallback_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DeleteRangeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DeleteRangeGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn DeleteRangeGesture_Builder::set_fallback_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_range_gesture_builder__set_granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteRangeGesture$Builder", b"setGranularity", b"(I)Landroid/view/inputmethod/DeleteRangeGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteRangeGesture.Builder#setGranularity(int)>
pub fn DeleteRangeGesture_Builder::set_granularity(
  self : DeleteRangeGesture_Builder,
  granularity : Int32,
) -> DeleteRangeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_range_gesture_builder__set_granularity.invoke_obj_i32(
    self.0,
    granularity,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeleteRangeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DeleteRangeGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn DeleteRangeGesture_Builder::set_granularity_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] DeleteRangeGesture_Builder::cast(
  obj : T,
) -> DeleteRangeGesture_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
