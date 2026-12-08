///|
/// A BoringLayout is a very simple Layout implementation for text that fits on a single line and is all left-to-right characters.
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout>
/// java: android.text.BoringLayout
pub struct BoringLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BoringLayout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BoringLayout with fn from_jobject(obj) {
  BoringLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for BoringLayout with fn static_class_name() {
  Some(b"android/text/BoringLayout")
}

///|
pub impl Eq for BoringLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BoringLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BoringLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BoringLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BoringLayout with Eq::{equal, not_equal}

///|
pub extend BoringLayout with Hash::{hash_combine, hash}

///|
pub extend BoringLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for BoringLayout with fn to_repr(self) {
  @debug.Repr::opaque_("BoringLayout", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BoringLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsBoringLayout {
  fn as_boring_layout(Self) -> BoringLayout
}

///|
pub impl IsBoringLayout for BoringLayout with fn as_boring_layout(self) {
  self
}

///|
pub extend BoringLayout with IsBoringLayout::{as_boring_layout}

///|
pub impl IsLayout for BoringLayout with fn as_layout(self) {
  Layout::from_jobject(self.0)
}

///|
pub extend BoringLayout with IsLayout::{as_layout}

///|
pub impl IsTextUtils_EllipsizeCallback for BoringLayout with fn as_text_utils_ellipsize_callback(
  self,
) {
  TextUtils_EllipsizeCallback::from_jobject(self.0)
}

///|
pub extend BoringLayout with IsTextUtils_EllipsizeCallback::{
  as_text_utils_ellipsize_callback,
}

///|
pub impl @JavaLang.IsObject for BoringLayout with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BoringLayout with @JavaLang.IsObject::{as_object}

///|
let m_boring_layout__bottom_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getBottomPadding", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getBottomPadding()>
pub fn BoringLayout::bottom_padding(self : BoringLayout) -> Int32 {
  let value = m_boring_layout__bottom_padding.invoke_i32_0(self.0)
  value
}

///|
let m_boring_layout__compute_drawing_bounding_box : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"computeDrawingBoundingBox", b"()Landroid/graphics/RectF;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#computeDrawingBoundingBox()>
pub fn BoringLayout::compute_drawing_bounding_box(
  self : BoringLayout,
) -> @AndroidGraphics.RectF raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_boring_layout__compute_drawing_bounding_box.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
pub fn BoringLayout::compute_drawing_bounding_box_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_boring_layout__draw_path_paint_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"draw", b"(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#draw(android.graphics.Canvas,%20android.graphics.Path,%20android.graphics.Paint,%20int)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsPath,
  T2 : @AndroidGraphics.IsPaint,
] BoringLayout::draw_path_paint_int(
  self : BoringLayout,
  c : T0,
  highlight : T1,
  highlightpaint : T2,
  cursor_offset : Int32,
) -> Unit {
  let args = m_boring_layout__draw_path_paint_int.borrow_args(4)
  let held0 = c.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = highlight.as_path().as_jobject()
  args.set_obj(1, held1)
  let held2 = highlightpaint.as_paint().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, cursor_offset)
  m_boring_layout__draw_path_paint_int.invoke_void(self.0, args)
  m_boring_layout__draw_path_paint_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_boring_layout__ellipsized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"ellipsized", b"(II)V", false,
)

///|
/// Callback for the ellipsizer to report what region it ellipsized.
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#ellipsized(int,%20int)>
pub fn BoringLayout::ellipsized(
  self : BoringLayout,
  start : Int32,
  end : Int32,
) -> Unit {
  m_boring_layout__ellipsized.invoke_void_i32_i32(self.0, start, end)
}

///|
let m_boring_layout__ellipsized_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getEllipsizedWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getEllipsizedWidth()>
pub fn BoringLayout::ellipsized_width(self : BoringLayout) -> Int32 {
  let value = m_boring_layout__ellipsized_width.invoke_i32_0(self.0)
  value
}

///|
let m_boring_layout__get_ellipsis_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getEllipsisCount", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getEllipsisCount(int)>
pub fn BoringLayout::get_ellipsis_count(
  self : BoringLayout,
  line : Int32,
) -> Int32 {
  let value = m_boring_layout__get_ellipsis_count.invoke_i32_i32(self.0, line)
  value
}

///|
let m_boring_layout__get_ellipsis_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getEllipsisStart", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getEllipsisStart(int)>
pub fn BoringLayout::get_ellipsis_start(
  self : BoringLayout,
  line : Int32,
) -> Int32 {
  let value = m_boring_layout__get_ellipsis_start.invoke_i32_i32(self.0, line)
  value
}

///|
let m_boring_layout__get_line_contains_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getLineContainsTab", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getLineContainsTab(int)>
pub fn BoringLayout::get_line_contains_tab(
  self : BoringLayout,
  line : Int32,
) -> Bool {
  let value = m_boring_layout__get_line_contains_tab.invoke_bool_i32(
    self.0,
    line,
  )
  value
}

///|
let m_boring_layout__get_line_descent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getLineDescent", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getLineDescent(int)>
pub fn BoringLayout::get_line_descent(
  self : BoringLayout,
  line : Int32,
) -> Int32 {
  let value = m_boring_layout__get_line_descent.invoke_i32_i32(self.0, line)
  value
}

///|
let m_boring_layout__get_line_directions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getLineDirections", b"(I)Landroid/text/Layout$Directions;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getLineDirections(int)>
pub fn BoringLayout::get_line_directions(
  self : BoringLayout,
  line : Int32,
) -> Layout_Directions? {
  let value = m_boring_layout__get_line_directions.invoke_obj_i32(self.0, line)
  match value {
    None => None
    Some(obj) => Some(Layout_Directions::from_jobject(obj))
  }
}

///|
let m_boring_layout__get_line_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getLineMax", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getLineMax(int)>
pub fn BoringLayout::get_line_max(self : BoringLayout, line : Int32) -> Float {
  let value = m_boring_layout__get_line_max.invoke_f32_i32(self.0, line)
  value
}

///|
let m_boring_layout__get_line_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getLineStart", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getLineStart(int)>
pub fn BoringLayout::get_line_start(self : BoringLayout, line : Int32) -> Int32 {
  let value = m_boring_layout__get_line_start.invoke_i32_i32(self.0, line)
  value
}

///|
let m_boring_layout__get_line_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getLineTop", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getLineTop(int)>
pub fn BoringLayout::get_line_top(self : BoringLayout, line : Int32) -> Int32 {
  let value = m_boring_layout__get_line_top.invoke_i32_i32(self.0, line)
  value
}

///|
let m_boring_layout__get_line_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getLineWidth", b"(I)F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getLineWidth(int)>
pub fn BoringLayout::get_line_width(self : BoringLayout, line : Int32) -> Float {
  let value = m_boring_layout__get_line_width.invoke_f32_i32(self.0, line)
  value
}

///|
let m_boring_layout__get_paragraph_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getParagraphDirection", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getParagraphDirection(int)>
pub fn BoringLayout::get_paragraph_direction(
  self : BoringLayout,
  line : Int32,
) -> Int32 {
  let value = m_boring_layout__get_paragraph_direction.invoke_i32_i32(
    self.0,
    line,
  )
  value
}

///|
let m_boring_layout__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getHeight()>
pub fn BoringLayout::height(self : BoringLayout) -> Int32 {
  let value = m_boring_layout__height.invoke_i32_0(self.0)
  value
}

///|
let m_boring_layout__is_boring : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"isBoring", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;)Landroid/text/BoringLayout$Metrics;",
  true,
)

///|
/// Determine and compute metrics if given text can be handled by BoringLayout.
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#isBoring(java.lang.CharSequence,%20android.text.TextPaint)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextPaint] BoringLayout::is_boring(
  text : T0,
  paint : T1,
) -> BoringLayout_Metrics? {
  let args = m_boring_layout__is_boring.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  let value = m_boring_layout__is_boring.invoke_static_obj(args)
  m_boring_layout__is_boring.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(BoringLayout_Metrics::from_jobject(obj))
  }
}

///|
let m_boring_layout__is_boring_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"isBoring", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;Landroid/text/BoringLayout$Metrics;)Landroid/text/BoringLayout$Metrics;",
  true,
)

///|
/// Determine and compute metrics if given text can be handled by BoringLayout.
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#isBoring(java.lang.CharSequence,%20android.text.TextPaint,%20android.text.BoringLayout.Metrics)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T2 : IsBoringLayout_Metrics,
] BoringLayout::is_boring_metrics(
  text : T0,
  paint : T1,
  metrics : T2,
) -> BoringLayout_Metrics? {
  let args = m_boring_layout__is_boring_metrics.borrow_args(3)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  let held2 = metrics.as_boring_layout_metrics().as_jobject()
  args.set_obj(2, held2)
  let value = m_boring_layout__is_boring_metrics.invoke_static_obj(args)
  m_boring_layout__is_boring_metrics.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(BoringLayout_Metrics::from_jobject(obj))
  }
}

///|
let m_boring_layout__is_boring_text_direction_heuristic_bool_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"isBoring", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;Landroid/text/TextDirectionHeuristic;ZLandroid/text/BoringLayout$Metrics;)Landroid/text/BoringLayout$Metrics;",
  true,
)

///|
/// Returns null if not boring; the width, ascent, and descent in the provided Metrics object (or a new one if the provided one was null) if boring.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#isBoring(java.lang.CharSequence,%20android.text.TextPaint,%20android.text.TextDirectionHeuristic,%20boolean,%20android.text.BoringLayout.Metrics)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T2 : IsTextDirectionHeuristic,
  T4 : IsBoringLayout_Metrics,
] BoringLayout::is_boring_text_direction_heuristic_bool_metrics(
  text : T0,
  paint : T1,
  text_dir : T2,
  use_fallback_line_spacing : Bool,
  metrics : T4?,
) -> BoringLayout_Metrics? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_boring_layout__is_boring_text_direction_heuristic_bool_metrics.borrow_args(
    5,
  )
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  let held2 = text_dir.as_text_direction_heuristic().as_jobject()
  args.set_obj(2, held2)
  args.set_bool(3, use_fallback_line_spacing)
  let held4 = match metrics {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_boring_layout_metrics().as_jobject()
  }
  args.set_obj(4, held4)
  let value = m_boring_layout__is_boring_text_direction_heuristic_bool_metrics.invoke_static_obj(
    args,
  )
  m_boring_layout__is_boring_text_direction_heuristic_bool_metrics.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(BoringLayout_Metrics::from_jobject(obj))
  }
}

///|
pub fn BoringLayout::is_boring_text_direction_heuristic_bool_metrics_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_boring_layout__is_fallback_line_spacing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"isFallbackLineSpacingEnabled", b"()Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#isFallbackLineSpacingEnabled()>
pub fn BoringLayout::is_fallback_line_spacing_enabled(
  self : BoringLayout,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_boring_layout__is_fallback_line_spacing_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn BoringLayout::is_fallback_line_spacing_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_boring_layout__line_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getLineCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getLineCount()>
pub fn BoringLayout::line_count(self : BoringLayout) -> Int32 {
  let value = m_boring_layout__line_count.invoke_i32_0(self.0)
  value
}

///|
let m_boring_layout__make : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"make", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFLandroid/text/BoringLayout$Metrics;Z)Landroid/text/BoringLayout;",
  true,
)

///|
/// Utility function to construct a BoringLayout instance.
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#make(java.lang.CharSequence,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20float,%20float,%20android.text.BoringLayout.Metrics,%20boolean)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T3 : IsLayout_Alignment,
  T6 : IsBoringLayout_Metrics,
] BoringLayout::make(
  source : T0,
  paint : T1,
  outer_width : Int32,
  align : T3,
  spacing_mult : Float,
  spacing_add : Float,
  metrics : T6,
  include_pad : Bool,
) -> BoringLayout? {
  let args = m_boring_layout__make.borrow_args(8)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, outer_width)
  let held3 = align.as_layout_alignment().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, spacing_mult)
  args.set_f32(5, spacing_add)
  let held6 = metrics.as_boring_layout_metrics().as_jobject()
  args.set_obj(6, held6)
  args.set_bool(7, include_pad)
  let value = m_boring_layout__make.invoke_static_obj(args)
  m_boring_layout__make.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  match value {
    None => None
    Some(obj) => Some(BoringLayout::from_jobject(obj))
  }
}

///|
let m_boring_layout__make_metrics_bool_truncate_at_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"make", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;Landroid/text/BoringLayout$Metrics;ZLandroid/text/TextUtils$TruncateAt;IZ)Landroid/text/BoringLayout;",
  true,
)

///|
/// Utility function to construct a BoringLayout instance.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#make(java.lang.CharSequence,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20android.text.BoringLayout.Metrics,%20boolean,%20android.text.TextUtils.TruncateAt,%20int,%20boolean)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T3 : IsLayout_Alignment,
  T4 : IsBoringLayout_Metrics,
  T6 : IsTextUtils_TruncateAt,
] BoringLayout::make_metrics_bool_truncate_at_int_bool(
  source : T0,
  paint : T1,
  outer_width : Int32,
  align : T3,
  metrics : T4,
  include_pad : Bool,
  ellipsize : T6?,
  ellipsized_width : Int32,
  use_fallback_line_spacing : Bool,
) -> BoringLayout raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_boring_layout__make_metrics_bool_truncate_at_int_bool.borrow_args(
    9,
  )
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, outer_width)
  let held3 = align.as_layout_alignment().as_jobject()
  args.set_obj(3, held3)
  let held4 = metrics.as_boring_layout_metrics().as_jobject()
  args.set_obj(4, held4)
  args.set_bool(5, include_pad)
  let held6 = match ellipsize {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_utils_truncate_at().as_jobject()
  }
  args.set_obj(6, held6)
  args.set_i32(7, ellipsized_width)
  args.set_bool(8, use_fallback_line_spacing)
  let value = m_boring_layout__make_metrics_bool_truncate_at_int_bool.invoke_static_obj(
    args,
  )
  m_boring_layout__make_metrics_bool_truncate_at_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
  match value {
    None => {
      @JniRuntime.abort_null()
      BoringLayout::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BoringLayout::from_jobject(obj)
  }
}

///|
pub fn BoringLayout::make_metrics_bool_truncate_at_int_bool_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_boring_layout__make_truncate_at_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"make", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFLandroid/text/BoringLayout$Metrics;ZLandroid/text/TextUtils$TruncateAt;I)Landroid/text/BoringLayout;",
  true,
)

///|
/// Utility function to construct a BoringLayout instance.
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#make(java.lang.CharSequence,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20float,%20float,%20android.text.BoringLayout.Metrics,%20boolean,%20android.text.TextUtils.TruncateAt,%20int)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T3 : IsLayout_Alignment,
  T6 : IsBoringLayout_Metrics,
  T8 : IsTextUtils_TruncateAt,
] BoringLayout::make_truncate_at_int(
  source : T0,
  paint : T1,
  outer_width : Int32,
  align : T3,
  spacingmult : Float,
  spacingadd : Float,
  metrics : T6,
  include_pad : Bool,
  ellipsize : T8,
  ellipsized_width : Int32,
) -> BoringLayout? {
  let args = m_boring_layout__make_truncate_at_int.borrow_args(10)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, outer_width)
  let held3 = align.as_layout_alignment().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, spacingmult)
  args.set_f32(5, spacingadd)
  let held6 = metrics.as_boring_layout_metrics().as_jobject()
  args.set_obj(6, held6)
  args.set_bool(7, include_pad)
  let held8 = ellipsize.as_text_utils_truncate_at().as_jobject()
  args.set_obj(8, held8)
  args.set_i32(9, ellipsized_width)
  let value = m_boring_layout__make_truncate_at_int.invoke_static_obj(args)
  m_boring_layout__make_truncate_at_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held8)
  match value {
    None => None
    Some(obj) => Some(BoringLayout::from_jobject(obj))
  }
}

///|
let m_boring_layout__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"<init>", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFLandroid/text/BoringLayout$Metrics;Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#BoringLayout(java.lang.CharSequence,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20float,%20float,%20android.text.BoringLayout.Metrics,%20boolean)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T3 : IsLayout_Alignment,
  T6 : IsBoringLayout_Metrics,
] BoringLayout::new(
  source : T0,
  paint : T1,
  outerwidth : Int32,
  align : T3,
  spacing_mult : Float,
  spacing_add : Float,
  metrics : T6,
  include_pad : Bool,
) -> BoringLayout {
  let args = m_boring_layout__new.borrow_args(8)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, outerwidth)
  let held3 = align.as_layout_alignment().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, spacing_mult)
  args.set_f32(5, spacing_add)
  let held6 = metrics.as_boring_layout_metrics().as_jobject()
  args.set_obj(6, held6)
  args.set_bool(7, include_pad)
  let made = m_boring_layout__new.invoke_new(args)
  m_boring_layout__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  match made {
    Some(obj) => BoringLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoringLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_boring_layout__new_truncate_at_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"<init>", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFLandroid/text/BoringLayout$Metrics;ZLandroid/text/TextUtils$TruncateAt;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#BoringLayout(java.lang.CharSequence,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20float,%20float,%20android.text.BoringLayout.Metrics,%20boolean,%20android.text.TextUtils.TruncateAt,%20int)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T3 : IsLayout_Alignment,
  T6 : IsBoringLayout_Metrics,
  T8 : IsTextUtils_TruncateAt,
] BoringLayout::new_truncate_at_int(
  source : T0,
  paint : T1,
  outer_width : Int32,
  align : T3,
  spacing_mult : Float,
  spacing_add : Float,
  metrics : T6,
  include_pad : Bool,
  ellipsize : T8,
  ellipsized_width : Int32,
) -> BoringLayout {
  let args = m_boring_layout__new_truncate_at_int.borrow_args(10)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, outer_width)
  let held3 = align.as_layout_alignment().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, spacing_mult)
  args.set_f32(5, spacing_add)
  let held6 = metrics.as_boring_layout_metrics().as_jobject()
  args.set_obj(6, held6)
  args.set_bool(7, include_pad)
  let held8 = ellipsize.as_text_utils_truncate_at().as_jobject()
  args.set_obj(8, held8)
  args.set_i32(9, ellipsized_width)
  let made = m_boring_layout__new_truncate_at_int.invoke_new(args)
  m_boring_layout__new_truncate_at_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => BoringLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoringLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_boring_layout__new_truncate_at_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"<init>", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFLandroid/text/BoringLayout$Metrics;ZLandroid/text/TextUtils$TruncateAt;IZ)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#BoringLayout(java.lang.CharSequence,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20float,%20float,%20android.text.BoringLayout.Metrics,%20boolean,%20android.text.TextUtils.TruncateAt,%20int,%20boolean)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T3 : IsLayout_Alignment,
  T6 : IsBoringLayout_Metrics,
  T8 : IsTextUtils_TruncateAt,
] BoringLayout::new_truncate_at_int_bool(
  source : T0,
  paint : T1,
  outer_width : Int32,
  align : T3,
  spacing_mult : Float,
  spacing_add : Float,
  metrics : T6,
  include_pad : Bool,
  ellipsize : T8?,
  ellipsized_width : Int32,
  use_fallback_line_spacing : Bool,
) -> BoringLayout raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_boring_layout__new_truncate_at_int_bool.borrow_args(11)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, outer_width)
  let held3 = align.as_layout_alignment().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, spacing_mult)
  args.set_f32(5, spacing_add)
  let held6 = metrics.as_boring_layout_metrics().as_jobject()
  args.set_obj(6, held6)
  args.set_bool(7, include_pad)
  let held8 = match ellipsize {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_utils_truncate_at().as_jobject()
  }
  args.set_obj(8, held8)
  args.set_i32(9, ellipsized_width)
  args.set_bool(10, use_fallback_line_spacing)
  let made = m_boring_layout__new_truncate_at_int_bool.invoke_new(args)
  m_boring_layout__new_truncate_at_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held8)
  match made {
    Some(obj) => BoringLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BoringLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BoringLayout::new_truncate_at_int_bool_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_boring_layout__replace_or_make : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"replaceOrMake", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFLandroid/text/BoringLayout$Metrics;Z)Landroid/text/BoringLayout;",
  false,
)

///|
/// Returns a BoringLayout for the specified text, potentially reusing this one if it is already suitable.
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#replaceOrMake(java.lang.CharSequence,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20float,%20float,%20android.text.BoringLayout.Metrics,%20boolean)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T3 : IsLayout_Alignment,
  T6 : IsBoringLayout_Metrics,
] BoringLayout::replace_or_make(
  self : BoringLayout,
  source : T0,
  paint : T1,
  outerwidth : Int32,
  align : T3,
  spacing_mult : Float,
  spacing_add : Float,
  metrics : T6,
  include_pad : Bool,
) -> BoringLayout? {
  let args = m_boring_layout__replace_or_make.borrow_args(8)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, outerwidth)
  let held3 = align.as_layout_alignment().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, spacing_mult)
  args.set_f32(5, spacing_add)
  let held6 = metrics.as_boring_layout_metrics().as_jobject()
  args.set_obj(6, held6)
  args.set_bool(7, include_pad)
  let value = m_boring_layout__replace_or_make.invoke_obj(self.0, args)
  m_boring_layout__replace_or_make.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  match value {
    None => None
    Some(obj) => Some(BoringLayout::from_jobject(obj))
  }
}

///|
let m_boring_layout__replace_or_make_metrics_bool_truncate_at_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"replaceOrMake", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;Landroid/text/BoringLayout$Metrics;ZLandroid/text/TextUtils$TruncateAt;IZ)Landroid/text/BoringLayout;",
  false,
)

///|
/// Returns a BoringLayout for the specified text, potentially reusing this one if it is already suitable.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#replaceOrMake(java.lang.CharSequence,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20android.text.BoringLayout.Metrics,%20boolean,%20android.text.TextUtils.TruncateAt,%20int,%20boolean)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T3 : IsLayout_Alignment,
  T4 : IsBoringLayout_Metrics,
  T6 : IsTextUtils_TruncateAt,
] BoringLayout::replace_or_make_metrics_bool_truncate_at_int_bool(
  self : BoringLayout,
  source : T0,
  paint : T1,
  outer_width : Int32,
  align : T3,
  metrics : T4,
  include_pad : Bool,
  ellipsize : T6?,
  ellipsized_width : Int32,
  use_fallback_line_spacing : Bool,
) -> BoringLayout raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_boring_layout__replace_or_make_metrics_bool_truncate_at_int_bool.borrow_args(
    9,
  )
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, outer_width)
  let held3 = align.as_layout_alignment().as_jobject()
  args.set_obj(3, held3)
  let held4 = metrics.as_boring_layout_metrics().as_jobject()
  args.set_obj(4, held4)
  args.set_bool(5, include_pad)
  let held6 = match ellipsize {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_utils_truncate_at().as_jobject()
  }
  args.set_obj(6, held6)
  args.set_i32(7, ellipsized_width)
  args.set_bool(8, use_fallback_line_spacing)
  let value = m_boring_layout__replace_or_make_metrics_bool_truncate_at_int_bool.invoke_obj(
    self.0,
    args,
  )
  m_boring_layout__replace_or_make_metrics_bool_truncate_at_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held6)
  match value {
    None => {
      @JniRuntime.abort_null()
      BoringLayout::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BoringLayout::from_jobject(obj)
  }
}

///|
pub fn BoringLayout::replace_or_make_metrics_bool_truncate_at_int_bool_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_boring_layout__replace_or_make_truncate_at_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"replaceOrMake", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFLandroid/text/BoringLayout$Metrics;ZLandroid/text/TextUtils$TruncateAt;I)Landroid/text/BoringLayout;",
  false,
)

///|
/// Returns a BoringLayout for the specified text, potentially reusing this one if it is already suitable.
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#replaceOrMake(java.lang.CharSequence,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20float,%20float,%20android.text.BoringLayout.Metrics,%20boolean,%20android.text.TextUtils.TruncateAt,%20int)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T1 : IsTextPaint,
  T3 : IsLayout_Alignment,
  T6 : IsBoringLayout_Metrics,
  T8 : IsTextUtils_TruncateAt,
] BoringLayout::replace_or_make_truncate_at_int(
  self : BoringLayout,
  source : T0,
  paint : T1,
  outer_width : Int32,
  align : T3,
  spacing_mult : Float,
  spacing_add : Float,
  metrics : T6,
  include_pad : Bool,
  ellipsize : T8,
  ellipsized_width : Int32,
) -> BoringLayout? {
  let args = m_boring_layout__replace_or_make_truncate_at_int.borrow_args(10)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, outer_width)
  let held3 = align.as_layout_alignment().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, spacing_mult)
  args.set_f32(5, spacing_add)
  let held6 = metrics.as_boring_layout_metrics().as_jobject()
  args.set_obj(6, held6)
  args.set_bool(7, include_pad)
  let held8 = ellipsize.as_text_utils_truncate_at().as_jobject()
  args.set_obj(8, held8)
  args.set_i32(9, ellipsized_width)
  let value = m_boring_layout__replace_or_make_truncate_at_int.invoke_obj(
    self.0,
    args,
  )
  m_boring_layout__replace_or_make_truncate_at_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
  @JniRuntime.keepalive(held8)
  match value {
    None => None
    Some(obj) => Some(BoringLayout::from_jobject(obj))
  }
}

///|
let m_boring_layout__top_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/BoringLayout", b"getTopPadding", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/BoringLayout#getTopPadding()>
pub fn BoringLayout::top_padding(self : BoringLayout) -> Int32 {
  let value = m_boring_layout__top_padding.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BoringLayout::cast(obj : T) -> BoringLayout? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Draw this Layout on the specified Canvas.
/// Docs: <https://developer.android.com/reference/android/text/Layout#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] BoringLayout::draw(
  self : BoringLayout,
  c : T,
) -> Unit {
  self.as_layout().draw(c)
}

///|
/// Draw this layout on the specified canvas.
/// signature: (Landroid/graphics/Canvas;Ljava/util/List<Landroid/graphics/Path;>;Ljava/util/List<Landroid/graphics/Paint;>;Landroid/graphics/Path;Landroid/graphics/Paint;I)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#draw(android.graphics.Canvas,%20java.util.List,%20java.util.List,%20android.graphics.Path,%20android.graphics.Paint,%20int)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @JavaUtil.IsList,
  T2 : @JavaUtil.IsList,
  T3 : @AndroidGraphics.IsPath,
  T4 : @AndroidGraphics.IsPaint,
] BoringLayout::draw_list_list_path_paint_int(
  self : BoringLayout,
  canvas : T0,
  highlight_paths : T1?,
  highlight_paints : T2?,
  selection_path : T3?,
  selection_paint : T4?,
  cursor_offset_vertical : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_layout()
  .draw_list_list_path_paint_int(
    canvas, highlight_paths, highlight_paints, selection_path, selection_paint, cursor_offset_vertical,
  )
}

///|
/// Draw text part of this layout.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#drawText(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] BoringLayout::draw_text(
  self : BoringLayout,
  canvas : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_layout().draw_text(canvas)
}

///|
/// Draw background of this layout.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#drawBackground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] BoringLayout::draw_background(
  self : BoringLayout,
  canvas : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_layout().draw_background(canvas)
}

///|
/// Increase the width of this layout to the specified width.
/// Docs: <https://developer.android.com/reference/android/text/Layout#increaseWidthTo(int)>
pub fn BoringLayout::increase_width_to(
  self : BoringLayout,
  wid : Int32,
) -> Unit {
  self.as_layout().increase_width_to(wid)
}

///|
/// Return the baseline for the specified line (0&hellip;getLineCount() - 1) If bounds is not null, return the top, left, right, bottom extents of the specified line in it.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBounds(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] BoringLayout::get_line_bounds(
  self : BoringLayout,
  line : Int32,
  bounds : T,
) -> Int32 {
  self.as_layout().get_line_bounds(line, bounds)
}

///|
/// Returns true if the character at offset is right to left (RTL).
/// Docs: <https://developer.android.com/reference/android/text/Layout#isRtlCharAt(int)>
pub fn BoringLayout::is_rtl_char_at(
  self : BoringLayout,
  offset : Int32,
) -> Bool {
  self.as_layout().is_rtl_char_at(offset)
}

///|
/// Get the primary horizontal position for the specified text offset.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getPrimaryHorizontal(int)>
pub fn BoringLayout::get_primary_horizontal(
  self : BoringLayout,
  offset : Int32,
) -> Float {
  self.as_layout().get_primary_horizontal(offset)
}

///|
/// Get the secondary horizontal position for the specified text offset.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSecondaryHorizontal(int)>
pub fn BoringLayout::get_secondary_horizontal(
  self : BoringLayout,
  offset : Int32,
) -> Float {
  self.as_layout().get_secondary_horizontal(offset)
}

///|
/// Return the characters' bounds in the given range.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#fillCharacterBounds(int,%20int,%20float[],%20int)>
pub fn BoringLayout::fill_character_bounds(
  self : BoringLayout,
  start : Int32,
  end : Int32,
  bounds : @JniRuntime.JFloatArray,
  bounds_start : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_layout().fill_character_bounds(start, end, bounds, bounds_start)
}

///|
/// Get the leftmost position that should be exposed for horizontal scrolling on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineLeft(int)>
pub fn BoringLayout::get_line_left(self : BoringLayout, line : Int32) -> Float {
  self.as_layout().get_line_left(line)
}

///|
/// Get the rightmost position that should be exposed for horizontal scrolling on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineRight(int)>
pub fn BoringLayout::get_line_right(self : BoringLayout, line : Int32) -> Float {
  self.as_layout().get_line_right(line)
}

///|
/// Returns the number of letter spacing unit in the line.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineLetterSpacingUnitCount(int,%20boolean)>
pub fn BoringLayout::get_line_letter_spacing_unit_count(
  self : BoringLayout,
  line : Int32,
  include_trailing_whitespace : Bool,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_layout()
  .get_line_letter_spacing_unit_count(line, include_trailing_whitespace)
}

///|
/// Get the line number corresponding to the specified vertical position.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineForVertical(int)>
pub fn BoringLayout::get_line_for_vertical(
  self : BoringLayout,
  vertical : Int32,
) -> Int32 {
  self.as_layout().get_line_for_vertical(vertical)
}

///|
/// Get the line number on which the specified text offset appears.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineForOffset(int)>
pub fn BoringLayout::get_line_for_offset(
  self : BoringLayout,
  offset : Int32,
) -> Int32 {
  self.as_layout().get_line_for_offset(offset)
}

///|
/// Get the character offset on the specified line whose position is closest to the specified horizontal position.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getOffsetForHorizontal(int,%20float)>
pub fn BoringLayout::get_offset_for_horizontal(
  self : BoringLayout,
  line : Int32,
  horiz : Float,
) -> Int32 {
  self.as_layout().get_offset_for_horizontal(line, horiz)
}

///|
/// Finds the range of text which is inside the specified rectangle area.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getRangeForRect(android.graphics.RectF,%20android.text.SegmentFinder,%20android.text.Layout.TextInclusionStrategy)>
pub fn[
  T0 : @AndroidGraphics.IsRectF,
  T1 : IsSegmentFinder,
  T2 : IsLayout_TextInclusionStrategy,
] BoringLayout::get_range_for_rect(
  self : BoringLayout,
  area : T0,
  segment_finder : T1,
  inclusion_strategy : T2,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  self.as_layout().get_range_for_rect(area, segment_finder, inclusion_strategy)
}

///|
/// Return the text offset after the last character on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineEnd(int)>
pub fn BoringLayout::get_line_end(self : BoringLayout, line : Int32) -> Int32 {
  self.as_layout().get_line_end(line)
}

///|
/// Return the text offset after the last visible character (so whitespace is not counted) on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineVisibleEnd(int)>
pub fn BoringLayout::get_line_visible_end(
  self : BoringLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_line_visible_end(line)
}

///|
/// Return the vertical position of the bottom of the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBottom(int)>
pub fn BoringLayout::get_line_bottom(
  self : BoringLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_line_bottom(line)
}

///|
/// Return the vertical position of the bottom of the specified line.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBottom(int,%20boolean)>
pub fn BoringLayout::get_line_bottom_bool(
  self : BoringLayout,
  line : Int32,
  include_line_spacing : Bool,
) -> Int32 raise @JniRuntime.JniError {
  self.as_layout().get_line_bottom_bool(line, include_line_spacing)
}

///|
/// Return the vertical position of the baseline of the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBaseline(int)>
pub fn BoringLayout::get_line_baseline(
  self : BoringLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_line_baseline(line)
}

///|
/// Get the ascent of the text on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineAscent(int)>
pub fn BoringLayout::get_line_ascent(
  self : BoringLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_line_ascent(line)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#getOffsetToLeftOf(int)>
pub fn BoringLayout::get_offset_to_left_of(
  self : BoringLayout,
  offset : Int32,
) -> Int32 {
  self.as_layout().get_offset_to_left_of(offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#getOffsetToRightOf(int)>
pub fn BoringLayout::get_offset_to_right_of(
  self : BoringLayout,
  offset : Int32,
) -> Int32 {
  self.as_layout().get_offset_to_right_of(offset)
}

///|
/// Fills in the specified Path with a representation of a cursor at the specified offset.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getCursorPath(int,%20android.graphics.Path,%20java.lang.CharSequence)>
pub fn[T1 : @AndroidGraphics.IsPath, T2 : @JavaLang.ToCharSequence] BoringLayout::get_cursor_path(
  self : BoringLayout,
  point : Int32,
  dest : T1,
  editing_buffer : T2,
) -> Unit {
  self.as_layout().get_cursor_path(point, dest, editing_buffer)
}

///|
/// Fills in the specified Path with a representation of a highlight between the specified offsets.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSelectionPath(int,%20int,%20android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] BoringLayout::get_selection_path(
  self : BoringLayout,
  start : Int32,
  end : Int32,
  dest : T,
) -> Unit {
  self.as_layout().get_selection_path(start, end, dest)
}

///|
/// Get the alignment of the specified paragraph, taking into account markup attached to it.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getParagraphAlignment(int)>
pub fn BoringLayout::get_paragraph_alignment(
  self : BoringLayout,
  line : Int32,
) -> Layout_Alignment? {
  self.as_layout().get_paragraph_alignment(line)
}

///|
/// Get the left edge of the specified paragraph, inset by left margins.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getParagraphLeft(int)>
pub fn BoringLayout::get_paragraph_left(
  self : BoringLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_paragraph_left(line)
}

///|
/// Get the right edge of the specified paragraph, inset by right margins.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getParagraphRight(int)>
pub fn BoringLayout::get_paragraph_right(
  self : BoringLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_paragraph_right(line)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#isSpanned()>
pub fn BoringLayout::is_spanned(self : BoringLayout) -> Bool {
  self.as_layout().is_spanned()
}

///|
/// Return the text used for creating this layout.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getText()>
pub fn BoringLayout::text(self : BoringLayout) -> @JavaLang.CharSequence {
  self.as_layout().text()
}

///|
/// Return the paint used for creating this layout.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getPaint()>
pub fn BoringLayout::paint(self : BoringLayout) -> TextPaint {
  self.as_layout().paint()
}

///|
/// Return the width used for creating this layout in pixels.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getWidth()>
pub fn BoringLayout::width(self : BoringLayout) -> Int32 {
  self.as_layout().width()
}

///|
/// Returns the alignment used for creating this layout in pixels.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getAlignment()>
pub fn BoringLayout::alignment(self : BoringLayout) -> Layout_Alignment {
  self.as_layout().alignment()
}

///|
/// Returns the text direction heuristic used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getTextDirectionHeuristic()>
pub fn BoringLayout::text_direction_heuristic(
  self : BoringLayout,
) -> TextDirectionHeuristic raise @JniRuntime.JniError {
  self.as_layout().text_direction_heuristic()
}

///|
/// Returns the multiplier applied to the line height.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSpacingMultiplier()>
pub fn BoringLayout::spacing_multiplier(self : BoringLayout) -> Float {
  self.as_layout().spacing_multiplier()
}

///|
/// Returns the multiplier applied to the line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineSpacingMultiplier()>
pub fn BoringLayout::line_spacing_multiplier(
  self : BoringLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_layout().line_spacing_multiplier()
}

///|
/// Returns the amount added to the line height.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSpacingAdd()>
pub fn BoringLayout::spacing_add(self : BoringLayout) -> Float {
  self.as_layout().spacing_add()
}

///|
/// Returns the amount added to the line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineSpacingAmount()>
pub fn BoringLayout::line_spacing_amount(
  self : BoringLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_layout().line_spacing_amount()
}

///|
/// Returns true if this layout is created with increased line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#isFontPaddingIncluded()>
pub fn BoringLayout::is_font_padding_included(
  self : BoringLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_layout().is_font_padding_included()
}

///|
/// Return the ellipsize option used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getEllipsize()>
pub fn BoringLayout::ellipsize(
  self : BoringLayout,
) -> TextUtils_TruncateAt? raise @JniRuntime.JniError {
  self.as_layout().ellipsize()
}

///|
/// Return the maximum lines allowed used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getMaxLines()>
pub fn BoringLayout::max_lines(
  self : BoringLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_layout().max_lines()
}

///|
/// Return the break strategy used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getBreakStrategy()>
pub fn BoringLayout::break_strategy(
  self : BoringLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_layout().break_strategy()
}

///|
/// Return the hyphenation frequency used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getHyphenationFrequency()>
pub fn BoringLayout::hyphenation_frequency(
  self : BoringLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_layout().hyphenation_frequency()
}

///|
/// Return a copy of the left indents used for this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLeftIndents()>
pub fn BoringLayout::left_indents(
  self : BoringLayout,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  self.as_layout().left_indents()
}

///|
/// Return a copy of the right indents used for this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getRightIndents()>
pub fn BoringLayout::right_indents(
  self : BoringLayout,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  self.as_layout().right_indents()
}

///|
/// Return the justification mode used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getJustificationMode()>
pub fn BoringLayout::justification_mode(
  self : BoringLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_layout().justification_mode()
}

///|
/// Gets the `LineBreakConfig` used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBreakConfig()>
pub fn BoringLayout::line_break_config(
  self : BoringLayout,
) -> @AndroidGraphicsText.LineBreakConfig raise @JniRuntime.JniError {
  self.as_layout().line_break_config()
}

///|
/// Returns true if using bounding box as a width, false for using advance as a width.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getUseBoundsForWidth()>
pub fn BoringLayout::use_bounds_for_width(
  self : BoringLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_layout().use_bounds_for_width()
}

///|
/// Returns true if shifting drawing offset for start overhang.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getShiftDrawingOffsetForStartOverhang()>
pub fn BoringLayout::shift_drawing_offset_for_start_overhang(
  self : BoringLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_layout().shift_drawing_offset_for_start_overhang()
}

///|
/// Get the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getMinimumFontMetrics()>
pub fn BoringLayout::minimum_font_metrics(
  self : BoringLayout,
) -> @AndroidGraphics.Paint_FontMetrics? raise @JniRuntime.JniError {
  self.as_layout().minimum_font_metrics()
}
