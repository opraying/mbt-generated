///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture.Builder>
/// java: android.view.inputmethod.SelectGesture$Builder
pub struct SelectGesture_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SelectGesture_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SelectGesture_Builder with fn from_jobject(
  obj,
) {
  SelectGesture_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SelectGesture_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/SelectGesture$Builder")
}

///|
pub impl Eq for SelectGesture_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SelectGesture_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SelectGesture_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SelectGesture_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SelectGesture_Builder with Eq::{equal, not_equal}

///|
pub extend SelectGesture_Builder with Hash::{hash_combine, hash}

///|
pub extend SelectGesture_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for SelectGesture_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SelectGesture_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SelectGesture_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSelectGesture_Builder {
  fn as_select_gesture_builder(Self) -> SelectGesture_Builder
}

///|
pub impl IsSelectGesture_Builder for SelectGesture_Builder with fn as_select_gesture_builder(
  self,
) {
  self
}

///|
pub extend SelectGesture_Builder with IsSelectGesture_Builder::{
  as_select_gesture_builder,
}

///|
pub impl @JavaLang.IsObject for SelectGesture_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SelectGesture_Builder with @JavaLang.IsObject::{as_object}

///|
let m_select_gesture_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectGesture$Builder", b"build", b"()Landroid/view/inputmethod/SelectGesture;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture.Builder#build()>
pub fn SelectGesture_Builder::build(
  self : SelectGesture_Builder,
) -> SelectGesture raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_gesture_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SelectGesture::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SelectGesture::from_jobject(obj)
  }
}

///|
pub fn SelectGesture_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_gesture_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectGesture$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture.Builder#Builder()>
pub fn SelectGesture_Builder::new() -> SelectGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_select_gesture_builder__new.invoke_new_0()
  match made {
    Some(obj) => SelectGesture_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SelectGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SelectGesture_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_gesture_builder__set_fallback_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectGesture$Builder", b"setFallbackText", b"(Ljava/lang/String;)Landroid/view/inputmethod/SelectGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture.Builder#setFallbackText(java.lang.String)>
pub fn SelectGesture_Builder::set_fallback_text(
  self : SelectGesture_Builder,
  fallback_text : String?,
) -> SelectGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_select_gesture_builder__set_fallback_text.borrow_args(1)
  args.set_string_opt(0, fallback_text)
  let value = m_select_gesture_builder__set_fallback_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_select_gesture_builder__set_fallback_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SelectGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SelectGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn SelectGesture_Builder::set_fallback_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_gesture_builder__set_granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectGesture$Builder", b"setGranularity", b"(I)Landroid/view/inputmethod/SelectGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture.Builder#setGranularity(int)>
pub fn SelectGesture_Builder::set_granularity(
  self : SelectGesture_Builder,
  granularity : Int32,
) -> SelectGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_gesture_builder__set_granularity.invoke_obj_i32(
    self.0,
    granularity,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SelectGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SelectGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn SelectGesture_Builder::set_granularity_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_gesture_builder__set_selection_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectGesture$Builder", b"setSelectionArea", b"(Landroid/graphics/RectF;)Landroid/view/inputmethod/SelectGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectGesture.Builder#setSelectionArea(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] SelectGesture_Builder::set_selection_area(
  self : SelectGesture_Builder,
  area : T,
) -> SelectGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_gesture_builder__set_selection_area.invoke_obj_obj(
    self.0,
    area.as_rect_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SelectGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SelectGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn SelectGesture_Builder::set_selection_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] SelectGesture_Builder::cast(
  obj : T,
) -> SelectGesture_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
