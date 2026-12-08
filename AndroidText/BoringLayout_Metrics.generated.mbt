///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout.Metrics>
/// java: android.text.BoringLayout$Metrics
pub struct BoringLayout_Metrics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BoringLayout_Metrics with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BoringLayout_Metrics with fn from_jobject(
  obj,
) {
  BoringLayout_Metrics(obj)
}

///|
pub impl @JniRuntime.JavaObject for BoringLayout_Metrics with fn static_class_name() {
  Some(b"android/text/BoringLayout$Metrics")
}

///|
pub impl Eq for BoringLayout_Metrics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BoringLayout_Metrics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BoringLayout_Metrics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BoringLayout_Metrics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BoringLayout_Metrics with Eq::{equal, not_equal}

///|
pub extend BoringLayout_Metrics with Hash::{hash_combine, hash}

///|
pub extend BoringLayout_Metrics with Show::{output, to_string}

///|
pub impl @debug.Debug for BoringLayout_Metrics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BoringLayout_Metrics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BoringLayout_Metrics with @debug.Debug::{to_repr}

///|
pub(open) trait IsBoringLayout_Metrics {
  fn as_boring_layout_metrics(Self) -> BoringLayout_Metrics
}

///|
pub impl IsBoringLayout_Metrics for BoringLayout_Metrics with fn as_boring_layout_metrics(
  self,
) {
  self
}

///|
pub extend BoringLayout_Metrics with IsBoringLayout_Metrics::{
  as_boring_layout_metrics,
}

///|
pub impl @AndroidGraphics.IsPaint_FontMetricsInt for BoringLayout_Metrics with fn as_paint_font_metrics_int(
  self,
) {
  @AndroidGraphics.Paint_FontMetricsInt::from_jobject(self.0)
}

///|
pub extend BoringLayout_Metrics with @AndroidGraphics.IsPaint_FontMetricsInt::{
  as_paint_font_metrics_int,
}

///|
pub impl @JavaLang.IsObject for BoringLayout_Metrics with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BoringLayout_Metrics with @JavaLang.IsObject::{as_object}

///|
let f_boring_layout_metrics__width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/BoringLayout$Metrics", b"width", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout.Metrics#width>
pub fn BoringLayout_Metrics::get_width(self : BoringLayout_Metrics) -> Int32 {
  f_boring_layout_metrics__width.get_i32(self.0)
}

///|
pub fn BoringLayout_Metrics::set_width(
  self : BoringLayout_Metrics,
  value : Int32,
) -> Unit {
  f_boring_layout_metrics__width.set_i32(self.0, value)
}

///|
let m_boring_layout_metrics__drawing_bounding_box : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout$Metrics", b"getDrawingBoundingBox", b"()Landroid/graphics/RectF;",
  false,
)

///|
/// Returns drawing bounding box.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout.Metrics#getDrawingBoundingBox()>
pub fn BoringLayout_Metrics::drawing_bounding_box(
  self : BoringLayout_Metrics,
) -> @AndroidGraphics.RectF raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_boring_layout_metrics__drawing_bounding_box.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
pub fn BoringLayout_Metrics::drawing_bounding_box_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_boring_layout_metrics__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout$Metrics", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout.Metrics#Metrics()>
pub fn BoringLayout_Metrics::new() -> BoringLayout_Metrics {
  let made = m_boring_layout_metrics__new.invoke_new_0()
  match made {
    Some(obj) => BoringLayout_Metrics::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoringLayout_Metrics::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_boring_layout_metrics__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout$Metrics", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout.Metrics#toString()>
pub fn BoringLayout_Metrics::to_string_(self : BoringLayout_Metrics) -> String? {
  let value = m_boring_layout_metrics__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BoringLayout_Metrics::cast(
  obj : T,
) -> BoringLayout_Metrics? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Set values from `FontMetricsInt`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#set(android.graphics.Paint.FontMetricsInt)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetricsInt] BoringLayout_Metrics::set_font_metrics_int(
  self : BoringLayout_Metrics,
  font_metrics_int : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_paint_font_metrics_int().set_font_metrics_int(font_metrics_int)
}

///|
/// Set values from `FontMetrics` with rounding accordingly.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#set(android.graphics.Paint.FontMetrics)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetrics] BoringLayout_Metrics::set(
  self : BoringLayout_Metrics,
  font_metrics : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_paint_font_metrics_int().set(font_metrics)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] BoringLayout_Metrics::equals(
  self : BoringLayout_Metrics,
  o : T,
) -> Bool {
  self.as_paint_font_metrics_int().equals(o)
}

///|
/// Docs: <https://developer.android.com/reference/android/graphics/Paint.FontMetricsInt#hashCode()>
pub fn BoringLayout_Metrics::hash_code(self : BoringLayout_Metrics) -> Int32 {
  self.as_paint_font_metrics_int().hash_code()
}
