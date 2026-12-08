///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture.Builder>
/// java: android.view.inputmethod.RemoveSpaceGesture$Builder
pub struct RemoveSpaceGesture_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoveSpaceGesture_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoveSpaceGesture_Builder with fn from_jobject(
  obj,
) {
  RemoveSpaceGesture_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoveSpaceGesture_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/RemoveSpaceGesture$Builder")
}

///|
pub impl Eq for RemoveSpaceGesture_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoveSpaceGesture_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoveSpaceGesture_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoveSpaceGesture_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoveSpaceGesture_Builder with Eq::{equal, not_equal}

///|
pub extend RemoveSpaceGesture_Builder with Hash::{hash_combine, hash}

///|
pub extend RemoveSpaceGesture_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoveSpaceGesture_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoveSpaceGesture_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoveSpaceGesture_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoveSpaceGesture_Builder {
  fn as_remove_space_gesture_builder(Self) -> RemoveSpaceGesture_Builder
}

///|
pub impl IsRemoveSpaceGesture_Builder for RemoveSpaceGesture_Builder with fn as_remove_space_gesture_builder(
  self,
) {
  self
}

///|
pub extend RemoveSpaceGesture_Builder with IsRemoveSpaceGesture_Builder::{
  as_remove_space_gesture_builder,
}

///|
pub impl @JavaLang.IsObject for RemoveSpaceGesture_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoveSpaceGesture_Builder with @JavaLang.IsObject::{as_object}

///|
let m_remove_space_gesture_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/RemoveSpaceGesture$Builder", b"build", b"()Landroid/view/inputmethod/RemoveSpaceGesture;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture.Builder#build()>
pub fn RemoveSpaceGesture_Builder::build(
  self : RemoveSpaceGesture_Builder,
) -> RemoveSpaceGesture raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_remove_space_gesture_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoveSpaceGesture::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoveSpaceGesture::from_jobject(obj)
  }
}

///|
pub fn RemoveSpaceGesture_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_remove_space_gesture_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/RemoveSpaceGesture$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture.Builder#Builder()>
pub fn RemoveSpaceGesture_Builder::new() -> RemoveSpaceGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_remove_space_gesture_builder__new.invoke_new_0()
  match made {
    Some(obj) => RemoveSpaceGesture_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoveSpaceGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn RemoveSpaceGesture_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_remove_space_gesture_builder__set_fallback_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/RemoveSpaceGesture$Builder", b"setFallbackText", b"(Ljava/lang/String;)Landroid/view/inputmethod/RemoveSpaceGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture.Builder#setFallbackText(java.lang.String)>
pub fn RemoveSpaceGesture_Builder::set_fallback_text(
  self : RemoveSpaceGesture_Builder,
  fallback_text : String?,
) -> RemoveSpaceGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_remove_space_gesture_builder__set_fallback_text.borrow_args(1)
  args.set_string_opt(0, fallback_text)
  let value = m_remove_space_gesture_builder__set_fallback_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_remove_space_gesture_builder__set_fallback_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoveSpaceGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoveSpaceGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn RemoveSpaceGesture_Builder::set_fallback_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_remove_space_gesture_builder__set_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/RemoveSpaceGesture$Builder", b"setPoints", b"(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/view/inputmethod/RemoveSpaceGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/RemoveSpaceGesture.Builder#setPoints(android.graphics.PointF,%20android.graphics.PointF)>
pub fn[T0 : @AndroidGraphics.IsPointF, T1 : @AndroidGraphics.IsPointF] RemoveSpaceGesture_Builder::set_points(
  self : RemoveSpaceGesture_Builder,
  start_point : T0,
  end_point : T1,
) -> RemoveSpaceGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_remove_space_gesture_builder__set_points.invoke_obj_obj_obj(
    self.0,
    start_point.as_point_f().as_jobject(),
    end_point.as_point_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoveSpaceGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoveSpaceGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn RemoveSpaceGesture_Builder::set_points_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoveSpaceGesture_Builder::cast(
  obj : T,
) -> RemoveSpaceGesture_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
