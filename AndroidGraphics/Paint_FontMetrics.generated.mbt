///|
/// Class that describes the various metrics for a font at a given text size.
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetrics>
/// java: android.graphics.Paint$FontMetrics
pub struct Paint_FontMetrics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Paint_FontMetrics with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Paint_FontMetrics with fn from_jobject(obj) {
  Paint_FontMetrics(obj)
}

///|
pub impl @JniRuntime.JavaObject for Paint_FontMetrics with fn static_class_name() {
  Some(b"android/graphics/Paint$FontMetrics")
}

///|
pub impl Eq for Paint_FontMetrics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Paint_FontMetrics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Paint_FontMetrics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Paint_FontMetrics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Paint_FontMetrics with Eq::{equal, not_equal}

///|
pub extend Paint_FontMetrics with Hash::{hash_combine, hash}

///|
pub extend Paint_FontMetrics with Show::{output, to_string}

///|
pub impl @debug.Debug for Paint_FontMetrics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Paint_FontMetrics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Paint_FontMetrics with @debug.Debug::{to_repr}

///|
pub(open) trait IsPaint_FontMetrics {
  fn as_paint_font_metrics(Self) -> Paint_FontMetrics
}

///|
pub impl IsPaint_FontMetrics for Paint_FontMetrics with fn as_paint_font_metrics(
  self,
) {
  self
}

///|
pub extend Paint_FontMetrics with IsPaint_FontMetrics::{as_paint_font_metrics}

///|
pub impl @JavaLang.IsObject for Paint_FontMetrics with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Paint_FontMetrics with @JavaLang.IsObject::{as_object}

///|
let f_paint_font_metrics__ascent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$FontMetrics", b"ascent", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetrics#ascent>
pub fn Paint_FontMetrics::get_ascent(self : Paint_FontMetrics) -> Float {
  f_paint_font_metrics__ascent.get_f32(self.0)
}

///|
pub fn Paint_FontMetrics::set_ascent(
  self : Paint_FontMetrics,
  value : Float,
) -> Unit {
  f_paint_font_metrics__ascent.set_f32(self.0, value)
}

///|
let f_paint_font_metrics__bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$FontMetrics", b"bottom", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetrics#bottom>
pub fn Paint_FontMetrics::get_bottom(self : Paint_FontMetrics) -> Float {
  f_paint_font_metrics__bottom.get_f32(self.0)
}

///|
pub fn Paint_FontMetrics::set_bottom(
  self : Paint_FontMetrics,
  value : Float,
) -> Unit {
  f_paint_font_metrics__bottom.set_f32(self.0, value)
}

///|
let f_paint_font_metrics__descent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$FontMetrics", b"descent", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetrics#descent>
pub fn Paint_FontMetrics::get_descent(self : Paint_FontMetrics) -> Float {
  f_paint_font_metrics__descent.get_f32(self.0)
}

///|
pub fn Paint_FontMetrics::set_descent(
  self : Paint_FontMetrics,
  value : Float,
) -> Unit {
  f_paint_font_metrics__descent.set_f32(self.0, value)
}

///|
let f_paint_font_metrics__leading : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$FontMetrics", b"leading", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetrics#leading>
pub fn Paint_FontMetrics::get_leading(self : Paint_FontMetrics) -> Float {
  f_paint_font_metrics__leading.get_f32(self.0)
}

///|
pub fn Paint_FontMetrics::set_leading(
  self : Paint_FontMetrics,
  value : Float,
) -> Unit {
  f_paint_font_metrics__leading.set_f32(self.0, value)
}

///|
let f_paint_font_metrics__top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/graphics/Paint$FontMetrics", b"top", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetrics#top>
pub fn Paint_FontMetrics::get_top(self : Paint_FontMetrics) -> Float {
  f_paint_font_metrics__top.get_f32(self.0)
}

///|
pub fn Paint_FontMetrics::set_top(
  self : Paint_FontMetrics,
  value : Float,
) -> Unit {
  f_paint_font_metrics__top.set_f32(self.0, value)
}

///|
let m_paint_font_metrics__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$FontMetrics", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetrics#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Paint_FontMetrics::equals(
  self : Paint_FontMetrics,
  o : T,
) -> Bool {
  let value = m_paint_font_metrics__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_paint_font_metrics__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$FontMetrics", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetrics#hashCode()>
pub fn Paint_FontMetrics::hash_code(self : Paint_FontMetrics) -> Int32 {
  let value = m_paint_font_metrics__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_paint_font_metrics__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$FontMetrics", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetrics#FontMetrics()>
pub fn Paint_FontMetrics::new() -> Paint_FontMetrics {
  let made = m_paint_font_metrics__new.invoke_new_0()
  match made {
    Some(obj) => Paint_FontMetrics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Paint_FontMetrics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_paint_font_metrics__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/graphics/Paint$FontMetrics", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetrics#toString()>
pub fn Paint_FontMetrics::to_string_(self : Paint_FontMetrics) -> String? {
  let value = m_paint_font_metrics__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Paint_FontMetrics::cast(
  obj : T,
) -> Paint_FontMetrics? {
  @JniRuntime.cast(obj.as_jobject())
}
