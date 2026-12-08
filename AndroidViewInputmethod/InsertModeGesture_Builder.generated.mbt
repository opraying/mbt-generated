///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture.Builder>
/// java: android.view.inputmethod.InsertModeGesture$Builder
pub struct InsertModeGesture_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InsertModeGesture_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InsertModeGesture_Builder with fn from_jobject(
  obj,
) {
  InsertModeGesture_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for InsertModeGesture_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/InsertModeGesture$Builder")
}

///|
pub impl Eq for InsertModeGesture_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InsertModeGesture_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InsertModeGesture_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InsertModeGesture_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InsertModeGesture_Builder with Eq::{equal, not_equal}

///|
pub extend InsertModeGesture_Builder with Hash::{hash_combine, hash}

///|
pub extend InsertModeGesture_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for InsertModeGesture_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InsertModeGesture_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InsertModeGesture_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsInsertModeGesture_Builder {
  fn as_insert_mode_gesture_builder(Self) -> InsertModeGesture_Builder
}

///|
pub impl IsInsertModeGesture_Builder for InsertModeGesture_Builder with fn as_insert_mode_gesture_builder(
  self,
) {
  self
}

///|
pub extend InsertModeGesture_Builder with IsInsertModeGesture_Builder::{
  as_insert_mode_gesture_builder,
}

///|
pub impl @JavaLang.IsObject for InsertModeGesture_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InsertModeGesture_Builder with @JavaLang.IsObject::{as_object}

///|
let m_insert_mode_gesture_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertModeGesture$Builder", b"build", b"()Landroid/view/inputmethod/InsertModeGesture;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture.Builder#build()>
pub fn InsertModeGesture_Builder::build(
  self : InsertModeGesture_Builder,
) -> InsertModeGesture raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_mode_gesture_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      InsertModeGesture::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InsertModeGesture::from_jobject(obj)
  }
}

///|
pub fn InsertModeGesture_Builder::build_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_mode_gesture_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertModeGesture$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture.Builder#Builder()>
pub fn InsertModeGesture_Builder::new() -> InsertModeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_insert_mode_gesture_builder__new.invoke_new_0()
  match made {
    Some(obj) => InsertModeGesture_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InsertModeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn InsertModeGesture_Builder::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_mode_gesture_builder__set_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertModeGesture$Builder", b"setCancellationSignal",
  b"(Landroid/os/CancellationSignal;)Landroid/view/inputmethod/InsertModeGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture.Builder#setCancellationSignal(android.os.CancellationSignal)>
pub fn[T : @AndroidOs.IsCancellationSignal] InsertModeGesture_Builder::set_cancellation_signal(
  self : InsertModeGesture_Builder,
  cancellation_signal : T,
) -> InsertModeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_mode_gesture_builder__set_cancellation_signal.invoke_obj_obj(
    self.0,
    cancellation_signal.as_cancellation_signal().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InsertModeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InsertModeGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn InsertModeGesture_Builder::set_cancellation_signal_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_mode_gesture_builder__set_fallback_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertModeGesture$Builder", b"setFallbackText", b"(Ljava/lang/String;)Landroid/view/inputmethod/InsertModeGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture.Builder#setFallbackText(java.lang.String)>
pub fn InsertModeGesture_Builder::set_fallback_text(
  self : InsertModeGesture_Builder,
  fallback_text : String?,
) -> InsertModeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_insert_mode_gesture_builder__set_fallback_text.borrow_args(1)
  args.set_string_opt(0, fallback_text)
  let value = m_insert_mode_gesture_builder__set_fallback_text.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_insert_mode_gesture_builder__set_fallback_text.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      InsertModeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InsertModeGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn InsertModeGesture_Builder::set_fallback_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_insert_mode_gesture_builder__set_insertion_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InsertModeGesture$Builder", b"setInsertionPoint", b"(Landroid/graphics/PointF;)Landroid/view/inputmethod/InsertModeGesture$Builder;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InsertModeGesture.Builder#setInsertionPoint(android.graphics.PointF)>
pub fn[T : @AndroidGraphics.IsPointF] InsertModeGesture_Builder::set_insertion_point(
  self : InsertModeGesture_Builder,
  point : T,
) -> InsertModeGesture_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_insert_mode_gesture_builder__set_insertion_point.invoke_obj_obj(
    self.0,
    point.as_point_f().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InsertModeGesture_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InsertModeGesture_Builder::from_jobject(obj)
  }
}

///|
pub fn InsertModeGesture_Builder::set_insertion_point_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] InsertModeGesture_Builder::cast(
  obj : T,
) -> InsertModeGesture_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
