///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture.Builder>
/// java: android.view.inputmethod.DeleteGesture$Builder
pub struct DeleteGesture_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeleteGesture_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeleteGesture_Builder with fn from_jobject(
  obj,
) {
  DeleteGesture_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeleteGesture_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/DeleteGesture$Builder")
}

///|
pub impl Eq for DeleteGesture_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeleteGesture_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeleteGesture_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeleteGesture_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeleteGesture_Builder with Eq::{equal, not_equal}

///|
pub extend DeleteGesture_Builder with Hash::{hash_combine, hash}

///|
pub extend DeleteGesture_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DeleteGesture_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DeleteGesture_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeleteGesture_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeleteGesture_Builder {
  fn as_delete_gesture_builder(Self) -> DeleteGesture_Builder
}

///|
pub impl IsDeleteGesture_Builder for DeleteGesture_Builder with fn as_delete_gesture_builder(
  self,
) {
  self
}

///|
pub extend DeleteGesture_Builder with IsDeleteGesture_Builder::{
  as_delete_gesture_builder,
}

///|
pub impl @JavaLang.IsObject for DeleteGesture_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeleteGesture_Builder with @JavaLang.IsObject::{as_object}

///|
let m_delete_gesture_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteGesture$Builder", b"build", b"()Landroid/view/inputmethod/DeleteGesture;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture.Builder#build()>
pub fn DeleteGesture_Builder::build(
  self : DeleteGesture_Builder,
) -> DeleteGesture raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_gesture_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DeleteGesture::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DeleteGesture::from_jobject(obj)
  }
}

///|
pub fn DeleteGesture_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_gesture_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteGesture$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture.Builder#Builder()>
pub fn DeleteGesture_Builder::new() -> DeleteGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_delete_gesture_builder__new.invoke_new_0()
  match made {
    Some(obj) => DeleteGesture_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DeleteGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DeleteGesture_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_gesture_builder__set_deletion_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteGesture$Builder", b"setDeletionArea", b"(Landroid/graphics/RectF;)Landroid/view/inputmethod/DeleteGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture.Builder#setDeletionArea(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] DeleteGesture_Builder::set_deletion_area(
  self : DeleteGesture_Builder,
  area : T,
) -> DeleteGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_gesture_builder__set_deletion_area.invoke_obj_obj(
    self.0,
    area.as_rect_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeleteGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DeleteGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn DeleteGesture_Builder::set_deletion_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_gesture_builder__set_fallback_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteGesture$Builder", b"setFallbackText", b"(Ljava/lang/String;)Landroid/view/inputmethod/DeleteGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture.Builder#setFallbackText(java.lang.String)>
pub fn DeleteGesture_Builder::set_fallback_text(
  self : DeleteGesture_Builder,
  fallback_text : String?,
) -> DeleteGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_delete_gesture_builder__set_fallback_text.borrow_args(1)
  args.set_string_opt(0, fallback_text)
  let value = m_delete_gesture_builder__set_fallback_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_delete_gesture_builder__set_fallback_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DeleteGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DeleteGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn DeleteGesture_Builder::set_fallback_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_delete_gesture_builder__set_granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/DeleteGesture$Builder", b"setGranularity", b"(I)Landroid/view/inputmethod/DeleteGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/DeleteGesture.Builder#setGranularity(int)>
pub fn DeleteGesture_Builder::set_granularity(
  self : DeleteGesture_Builder,
  granularity : Int32,
) -> DeleteGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_delete_gesture_builder__set_granularity.invoke_obj_i32(
    self.0,
    granularity,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DeleteGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DeleteGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn DeleteGesture_Builder::set_granularity_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] DeleteGesture_Builder::cast(
  obj : T,
) -> DeleteGesture_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
