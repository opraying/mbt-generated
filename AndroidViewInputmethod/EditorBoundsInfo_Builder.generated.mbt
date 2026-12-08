///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo.Builder>
/// java: android.view.inputmethod.EditorBoundsInfo$Builder
pub struct EditorBoundsInfo_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EditorBoundsInfo_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EditorBoundsInfo_Builder with fn from_jobject(
  obj,
) {
  EditorBoundsInfo_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for EditorBoundsInfo_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/EditorBoundsInfo$Builder")
}

///|
pub impl Eq for EditorBoundsInfo_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EditorBoundsInfo_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EditorBoundsInfo_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EditorBoundsInfo_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EditorBoundsInfo_Builder with Eq::{equal, not_equal}

///|
pub extend EditorBoundsInfo_Builder with Hash::{hash_combine, hash}

///|
pub extend EditorBoundsInfo_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for EditorBoundsInfo_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EditorBoundsInfo_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EditorBoundsInfo_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsEditorBoundsInfo_Builder {
  fn as_editor_bounds_info_builder(Self) -> EditorBoundsInfo_Builder
}

///|
pub impl IsEditorBoundsInfo_Builder for EditorBoundsInfo_Builder with fn as_editor_bounds_info_builder(
  self,
) {
  self
}

///|
pub extend EditorBoundsInfo_Builder with IsEditorBoundsInfo_Builder::{
  as_editor_bounds_info_builder,
}

///|
pub impl @JavaLang.IsObject for EditorBoundsInfo_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EditorBoundsInfo_Builder with @JavaLang.IsObject::{as_object}

///|
let m_editor_bounds_info_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorBoundsInfo$Builder", b"build", b"()Landroid/view/inputmethod/EditorBoundsInfo;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo.Builder#build()>
pub fn EditorBoundsInfo_Builder::build(
  self : EditorBoundsInfo_Builder,
) -> EditorBoundsInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_editor_bounds_info_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      EditorBoundsInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EditorBoundsInfo::from_jobject(obj)
  }
}

///|
pub fn EditorBoundsInfo_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_editor_bounds_info_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorBoundsInfo$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo.Builder#Builder()>
pub fn EditorBoundsInfo_Builder::new() -> EditorBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_editor_bounds_info_builder__new.invoke_new_0()
  match made {
    Some(obj) => EditorBoundsInfo_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EditorBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn EditorBoundsInfo_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_editor_bounds_info_builder__set_editor_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorBoundsInfo$Builder", b"setEditorBounds", b"(Landroid/graphics/RectF;)Landroid/view/inputmethod/EditorBoundsInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo.Builder#setEditorBounds(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] EditorBoundsInfo_Builder::set_editor_bounds(
  self : EditorBoundsInfo_Builder,
  bounds : T?,
) -> EditorBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect_f().as_jobject()
  }
  let value = m_editor_bounds_info_builder__set_editor_bounds.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      EditorBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EditorBoundsInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn EditorBoundsInfo_Builder::set_editor_bounds_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_editor_bounds_info_builder__set_handwriting_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/EditorBoundsInfo$Builder", b"setHandwritingBounds",
  b"(Landroid/graphics/RectF;)Landroid/view/inputmethod/EditorBoundsInfo$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/EditorBoundsInfo.Builder#setHandwritingBounds(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] EditorBoundsInfo_Builder::set_handwriting_bounds(
  self : EditorBoundsInfo_Builder,
  bounds : T?,
) -> EditorBoundsInfo_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match bounds {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_rect_f().as_jobject()
  }
  let value = m_editor_bounds_info_builder__set_handwriting_bounds.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      EditorBoundsInfo_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EditorBoundsInfo_Builder::from_jobject(obj)
  }
}

///|
pub fn EditorBoundsInfo_Builder::set_handwriting_bounds_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] EditorBoundsInfo_Builder::cast(
  obj : T,
) -> EditorBoundsInfo_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
