///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture.Builder>
/// java: android.view.inputmethod.InsertGesture$Builder
pub struct InsertGesture_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InsertGesture_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InsertGesture_Builder with fn from_jobject(
  obj,
) {
  InsertGesture_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for InsertGesture_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/InsertGesture$Builder")
}

///|
pub impl Eq for InsertGesture_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InsertGesture_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InsertGesture_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InsertGesture_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InsertGesture_Builder with Eq::{equal, not_equal}

///|
pub extend InsertGesture_Builder with Hash::{hash_combine, hash}

///|
pub extend InsertGesture_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for InsertGesture_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InsertGesture_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InsertGesture_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsInsertGesture_Builder {
  fn as_insert_gesture_builder(Self) -> InsertGesture_Builder
}

///|
pub impl IsInsertGesture_Builder for InsertGesture_Builder with fn as_insert_gesture_builder(
  self,
) {
  self
}

///|
pub extend InsertGesture_Builder with IsInsertGesture_Builder::{
  as_insert_gesture_builder,
}

///|
pub impl @JavaLang.IsObject for InsertGesture_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InsertGesture_Builder with @JavaLang.IsObject::{as_object}

///|
let m_insert_gesture_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertGesture$Builder", b"build", b"()Landroid/view/inputmethod/InsertGesture;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture.Builder#build()>
pub fn InsertGesture_Builder::build(
  self : InsertGesture_Builder,
) -> InsertGesture raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_gesture_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      InsertGesture::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InsertGesture::from_jobject(obj)
  }
}

///|
pub fn InsertGesture_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_gesture_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertGesture$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture.Builder#Builder()>
pub fn InsertGesture_Builder::new() -> InsertGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_insert_gesture_builder__new.invoke_new_0()
  match made {
    Some(obj) => InsertGesture_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InsertGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn InsertGesture_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_gesture_builder__set_fallback_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertGesture$Builder", b"setFallbackText", b"(Ljava/lang/String;)Landroid/view/inputmethod/InsertGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture.Builder#setFallbackText(java.lang.String)>
pub fn InsertGesture_Builder::set_fallback_text(
  self : InsertGesture_Builder,
  fallback_text : String?,
) -> InsertGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_insert_gesture_builder__set_fallback_text.borrow_args(1)
  args.set_string_opt(0, fallback_text)
  let value = m_insert_gesture_builder__set_fallback_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_insert_gesture_builder__set_fallback_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      InsertGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InsertGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn InsertGesture_Builder::set_fallback_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_gesture_builder__set_insertion_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertGesture$Builder", b"setInsertionPoint", b"(Landroid/graphics/PointF;)Landroid/view/inputmethod/InsertGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture.Builder#setInsertionPoint(android.graphics.PointF)>
pub fn[T : @AndroidGraphics.IsPointF] InsertGesture_Builder::set_insertion_point(
  self : InsertGesture_Builder,
  point : T,
) -> InsertGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_gesture_builder__set_insertion_point.invoke_obj_obj(
    self.0,
    point.as_point_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InsertGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InsertGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn InsertGesture_Builder::set_insertion_point_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_gesture_builder__set_text_to_insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertGesture$Builder", b"setTextToInsert", b"(Ljava/lang/String;)Landroid/view/inputmethod/InsertGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertGesture.Builder#setTextToInsert(java.lang.String)>
pub fn InsertGesture_Builder::set_text_to_insert(
  self : InsertGesture_Builder,
  text : String,
) -> InsertGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_insert_gesture_builder__set_text_to_insert.borrow_args(1)
  args.set_string(0, text)
  let value = m_insert_gesture_builder__set_text_to_insert.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_insert_gesture_builder__set_text_to_insert.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      InsertGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InsertGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn InsertGesture_Builder::set_text_to_insert_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] InsertGesture_Builder::cast(
  obj : T,
) -> InsertGesture_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
