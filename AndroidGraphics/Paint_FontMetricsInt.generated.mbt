///|
/// Convenience method for callers that want to have FontMetrics values as integers.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt>
/// java: android.graphics.Paint$FontMetricsInt
pub struct Paint_FontMetricsInt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Paint_FontMetricsInt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Paint_FontMetricsInt with fn from_jobject(
  obj,
) {
  Paint_FontMetricsInt(obj)
}

///|
pub impl @JniRuntime.JavaObject for Paint_FontMetricsInt with fn static_class_name() {
  Some(b"android/graphics/Paint$FontMetricsInt")
}

///|
pub impl Eq for Paint_FontMetricsInt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Paint_FontMetricsInt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Paint_FontMetricsInt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Paint_FontMetricsInt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Paint_FontMetricsInt with Eq::{equal, not_equal}

///|
pub extend Paint_FontMetricsInt with Hash::{hash_combine, hash}

///|
pub extend Paint_FontMetricsInt with Show::{output, to_string}

///|
pub impl @debug.Debug for Paint_FontMetricsInt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Paint_FontMetricsInt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Paint_FontMetricsInt with @debug.Debug::{to_repr}

///|
pub(open) trait IsPaint_FontMetricsInt {
  fn as_paint_font_metrics_int(Self) -> Paint_FontMetricsInt
}

///|
pub impl IsPaint_FontMetricsInt for Paint_FontMetricsInt with fn as_paint_font_metrics_int(
  self,
) {
  self
}

///|
pub extend Paint_FontMetricsInt with IsPaint_FontMetricsInt::{
  as_paint_font_metrics_int,
}

///|
pub impl @JavaLang.IsObject for Paint_FontMetricsInt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Paint_FontMetricsInt with @JavaLang.IsObject::{as_object}

///|
let f_paint_font_metrics_int__ascent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$FontMetricsInt", b"ascent", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#ascent>
pub fn Paint_FontMetricsInt::get_ascent(self : Paint_FontMetricsInt) -> Int32 {
  f_paint_font_metrics_int__ascent.get_i32(self.0)
}

///|
pub fn Paint_FontMetricsInt::set_ascent(
  self : Paint_FontMetricsInt,
  value : Int32,
) -> Unit {
  f_paint_font_metrics_int__ascent.set_i32(self.0, value)
}

///|
let f_paint_font_metrics_int__bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$FontMetricsInt", b"bottom", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#bottom>
pub fn Paint_FontMetricsInt::get_bottom(self : Paint_FontMetricsInt) -> Int32 {
  f_paint_font_metrics_int__bottom.get_i32(self.0)
}

///|
pub fn Paint_FontMetricsInt::set_bottom(
  self : Paint_FontMetricsInt,
  value : Int32,
) -> Unit {
  f_paint_font_metrics_int__bottom.set_i32(self.0, value)
}

///|
let f_paint_font_metrics_int__descent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$FontMetricsInt", b"descent", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#descent>
pub fn Paint_FontMetricsInt::get_descent(self : Paint_FontMetricsInt) -> Int32 {
  f_paint_font_metrics_int__descent.get_i32(self.0)
}

///|
pub fn Paint_FontMetricsInt::set_descent(
  self : Paint_FontMetricsInt,
  value : Int32,
) -> Unit {
  f_paint_font_metrics_int__descent.set_i32(self.0, value)
}

///|
let f_paint_font_metrics_int__leading : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$FontMetricsInt", b"leading", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#leading>
pub fn Paint_FontMetricsInt::get_leading(self : Paint_FontMetricsInt) -> Int32 {
  f_paint_font_metrics_int__leading.get_i32(self.0)
}

///|
pub fn Paint_FontMetricsInt::set_leading(
  self : Paint_FontMetricsInt,
  value : Int32,
) -> Unit {
  f_paint_font_metrics_int__leading.set_i32(self.0, value)
}

///|
let f_paint_font_metrics_int__top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$FontMetricsInt", b"top", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#top>
pub fn Paint_FontMetricsInt::get_top(self : Paint_FontMetricsInt) -> Int32 {
  f_paint_font_metrics_int__top.get_i32(self.0)
}

///|
pub fn Paint_FontMetricsInt::set_top(
  self : Paint_FontMetricsInt,
  value : Int32,
) -> Unit {
  f_paint_font_metrics_int__top.set_i32(self.0, value)
}

///|
let m_paint_font_metrics_int__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$FontMetricsInt", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Paint_FontMetricsInt::equals(
  self : Paint_FontMetricsInt,
  o : T,
) -> Bool {
  let value = m_paint_font_metrics_int__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_paint_font_metrics_int__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$FontMetricsInt", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#hashCode()>
pub fn Paint_FontMetricsInt::hash_code(self : Paint_FontMetricsInt) -> Int32 {
  let value = m_paint_font_metrics_int__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_paint_font_metrics_int__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$FontMetricsInt", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#FontMetricsInt()>
pub fn Paint_FontMetricsInt::new() -> Paint_FontMetricsInt {
  let made = m_paint_font_metrics_int__new.invoke_new_0()
  match made {
    Some(obj) => Paint_FontMetricsInt::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Paint_FontMetricsInt::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_paint_font_metrics_int__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$FontMetricsInt", b"set", b"(Landroid/graphics/Paint$FontMetrics;)V",
  false,
)

///|
/// Set values from `FontMetrics` with rounding accordingly.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#set(android.graphics.Paint.FontMetrics)>
pub fn[T : IsPaint_FontMetrics] Paint_FontMetricsInt::set(
  self : Paint_FontMetricsInt,
  font_metrics : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_paint_font_metrics_int__set.invoke_void_obj(
    self.0,
    font_metrics.as_paint_font_metrics().as_jobject(),
  )
}

///|
pub fn Paint_FontMetricsInt::set_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_paint_font_metrics_int__set_font_metrics_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$FontMetricsInt", b"set", b"(Landroid/graphics/Paint$FontMetricsInt;)V",
  false,
)

///|
/// Set values from `FontMetricsInt`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#set(android.graphics.Paint.FontMetricsInt)>
pub fn[T : IsPaint_FontMetricsInt] Paint_FontMetricsInt::set_font_metrics_int(
  self : Paint_FontMetricsInt,
  font_metrics_int : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_paint_font_metrics_int__set_font_metrics_int.invoke_void_obj(
    self.0,
    font_metrics_int.as_paint_font_metrics_int().as_jobject(),
  )
}

///|
pub fn Paint_FontMetricsInt::set_font_metrics_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_paint_font_metrics_int__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$FontMetricsInt", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#toString()>
pub fn Paint_FontMetricsInt::to_string_(self : Paint_FontMetricsInt) -> String? {
  let value = m_paint_font_metrics_int__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Paint_FontMetricsInt::cast(
  obj : T,
) -> Paint_FontMetricsInt? {
  @JniRuntime.cast(obj.as_jobject())
}
