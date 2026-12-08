///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture.Builder>
/// java: android.view.inputmethod.SelectRangeGesture$Builder
pub struct SelectRangeGesture_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SelectRangeGesture_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SelectRangeGesture_Builder with fn from_jobject(
  obj,
) {
  SelectRangeGesture_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SelectRangeGesture_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/SelectRangeGesture$Builder")
}

///|
pub impl Eq for SelectRangeGesture_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SelectRangeGesture_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SelectRangeGesture_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SelectRangeGesture_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SelectRangeGesture_Builder with Eq::{equal, not_equal}

///|
pub extend SelectRangeGesture_Builder with Hash::{hash_combine, hash}

///|
pub extend SelectRangeGesture_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for SelectRangeGesture_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SelectRangeGesture_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SelectRangeGesture_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSelectRangeGesture_Builder {
  fn as_select_range_gesture_builder(Self) -> SelectRangeGesture_Builder
}

///|
pub impl IsSelectRangeGesture_Builder for SelectRangeGesture_Builder with fn as_select_range_gesture_builder(
  self,
) {
  self
}

///|
pub extend SelectRangeGesture_Builder with IsSelectRangeGesture_Builder::{
  as_select_range_gesture_builder,
}

///|
pub impl @JavaLang.IsObject for SelectRangeGesture_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SelectRangeGesture_Builder with @JavaLang.IsObject::{as_object}

///|
let m_select_range_gesture_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture$Builder", b"build", b"()Landroid/view/inputmethod/SelectRangeGesture;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture.Builder#build()>
pub fn SelectRangeGesture_Builder::build(
  self : SelectRangeGesture_Builder,
) -> SelectRangeGesture raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_range_gesture_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SelectRangeGesture::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SelectRangeGesture::from_jobject(obj)
  }
}

///|
pub fn SelectRangeGesture_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture.Builder#Builder()>
pub fn SelectRangeGesture_Builder::new() -> SelectRangeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_select_range_gesture_builder__new.invoke_new_0()
  match made {
    Some(obj) => SelectRangeGesture_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SelectRangeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SelectRangeGesture_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture_builder__set_fallback_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture$Builder", b"setFallbackText", b"(Ljava/lang/String;)Landroid/view/inputmethod/SelectRangeGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture.Builder#setFallbackText(java.lang.String)>
pub fn SelectRangeGesture_Builder::set_fallback_text(
  self : SelectRangeGesture_Builder,
  fallback_text : String?,
) -> SelectRangeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_select_range_gesture_builder__set_fallback_text.borrow_args(1)
  args.set_string_opt(0, fallback_text)
  let value = m_select_range_gesture_builder__set_fallback_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_select_range_gesture_builder__set_fallback_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SelectRangeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SelectRangeGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn SelectRangeGesture_Builder::set_fallback_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture_builder__set_granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture$Builder", b"setGranularity", b"(I)Landroid/view/inputmethod/SelectRangeGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture.Builder#setGranularity(int)>
pub fn SelectRangeGesture_Builder::set_granularity(
  self : SelectRangeGesture_Builder,
  granularity : Int32,
) -> SelectRangeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_range_gesture_builder__set_granularity.invoke_obj_i32(
    self.0,
    granularity,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SelectRangeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SelectRangeGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn SelectRangeGesture_Builder::set_granularity_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture_builder__set_selection_end_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture$Builder", b"setSelectionEndArea",
  b"(Landroid/graphics/RectF;)Landroid/view/inputmethod/SelectRangeGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture.Builder#setSelectionEndArea(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] SelectRangeGesture_Builder::set_selection_end_area(
  self : SelectRangeGesture_Builder,
  end_area : T,
) -> SelectRangeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_range_gesture_builder__set_selection_end_area.invoke_obj_obj(
    self.0,
    end_area.as_rect_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SelectRangeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SelectRangeGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn SelectRangeGesture_Builder::set_selection_end_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_select_range_gesture_builder__set_selection_start_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/SelectRangeGesture$Builder", b"setSelectionStartArea",
  b"(Landroid/graphics/RectF;)Landroid/view/inputmethod/SelectRangeGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/SelectRangeGesture.Builder#setSelectionStartArea(android.graphics.RectF)>
pub fn[T : @AndroidGraphics.IsRectF] SelectRangeGesture_Builder::set_selection_start_area(
  self : SelectRangeGesture_Builder,
  start_area : T,
) -> SelectRangeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_select_range_gesture_builder__set_selection_start_area.invoke_obj_obj(
    self.0,
    start_area.as_rect_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SelectRangeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SelectRangeGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn SelectRangeGesture_Builder::set_selection_start_area_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] SelectRangeGesture_Builder::cast(
  obj : T,
) -> SelectRangeGesture_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
