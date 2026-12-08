///|
/// StaticLayout is a Layout for text that will not be edited after it is laid out.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout>
/// java: android.text.StaticLayout
pub struct StaticLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StaticLayout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StaticLayout with fn from_jobject(obj) {
  StaticLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for StaticLayout with fn static_class_name() {
  Some(b"android/text/StaticLayout")
}

///|
pub impl Eq for StaticLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StaticLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StaticLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StaticLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StaticLayout with Eq::{equal, not_equal}

///|
pub extend StaticLayout with Hash::{hash_combine, hash}

///|
pub extend StaticLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for StaticLayout with fn to_repr(self) {
  @debug.Repr::opaque_("StaticLayout", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StaticLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsStaticLayout {
  fn as_static_layout(Self) -> StaticLayout
}

///|
pub impl IsStaticLayout for StaticLayout with fn as_static_layout(self) {
  self
}

///|
pub extend StaticLayout with IsStaticLayout::{as_static_layout}

///|
pub impl IsLayout for StaticLayout with fn as_layout(self) {
  Layout::from_jobject(self.0)
}

///|
pub extend StaticLayout with IsLayout::{as_layout}

///|
pub impl @JavaLang.IsObject for StaticLayout with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StaticLayout with @JavaLang.IsObject::{as_object}

///|
let m_static_layout__bottom_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getBottomPadding", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getBottomPadding()>
pub fn StaticLayout::bottom_padding(self : StaticLayout) -> Int32 {
  let value = m_static_layout__bottom_padding.invoke_i32_0(self.0)
  value
}

///|
let m_static_layout__compute_drawing_bounding_box : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"computeDrawingBoundingBox", b"()Landroid/graphics/RectF;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#computeDrawingBoundingBox()>
pub fn StaticLayout::compute_drawing_bounding_box(
  self : StaticLayout,
) -> @AndroidGraphics.RectF raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_static_layout__compute_drawing_bounding_box.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
pub fn StaticLayout::compute_drawing_bounding_box_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_static_layout__get_ellipsis_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getEllipsisCount", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getEllipsisCount(int)>
pub fn StaticLayout::get_ellipsis_count(
  self : StaticLayout,
  line : Int32,
) -> Int32 {
  let value = m_static_layout__get_ellipsis_count.invoke_i32_i32(self.0, line)
  value
}

///|
let m_static_layout__get_ellipsis_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getEllipsisStart", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getEllipsisStart(int)>
pub fn StaticLayout::get_ellipsis_start(
  self : StaticLayout,
  line : Int32,
) -> Int32 {
  let value = m_static_layout__get_ellipsis_start.invoke_i32_i32(self.0, line)
  value
}

///|
let m_static_layout__get_line_contains_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getLineContainsTab", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getLineContainsTab(int)>
pub fn StaticLayout::get_line_contains_tab(
  self : StaticLayout,
  line : Int32,
) -> Bool {
  let value = m_static_layout__get_line_contains_tab.invoke_bool_i32(
    self.0,
    line,
  )
  value
}

///|
let m_static_layout__get_line_descent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getLineDescent", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getLineDescent(int)>
pub fn StaticLayout::get_line_descent(
  self : StaticLayout,
  line : Int32,
) -> Int32 {
  let value = m_static_layout__get_line_descent.invoke_i32_i32(self.0, line)
  value
}

///|
let m_static_layout__get_line_directions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getLineDirections", b"(I)Landroid/text/Layout$Directions;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getLineDirections(int)>
pub fn StaticLayout::get_line_directions(
  self : StaticLayout,
  line : Int32,
) -> Layout_Directions? {
  let value = m_static_layout__get_line_directions.invoke_obj_i32(self.0, line)
  match value {
    None => None
    Some(obj) => Some(Layout_Directions::from_jobject(obj))
  }
}

///|
let m_static_layout__get_line_for_vertical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getLineForVertical", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getLineForVertical(int)>
pub fn StaticLayout::get_line_for_vertical(
  self : StaticLayout,
  vertical : Int32,
) -> Int32 {
  let value = m_static_layout__get_line_for_vertical.invoke_i32_i32(
    self.0,
    vertical,
  )
  value
}

///|
let m_static_layout__get_line_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getLineStart", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getLineStart(int)>
pub fn StaticLayout::get_line_start(self : StaticLayout, line : Int32) -> Int32 {
  let value = m_static_layout__get_line_start.invoke_i32_i32(self.0, line)
  value
}

///|
let m_static_layout__get_line_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getLineTop", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getLineTop(int)>
pub fn StaticLayout::get_line_top(self : StaticLayout, line : Int32) -> Int32 {
  let value = m_static_layout__get_line_top.invoke_i32_i32(self.0, line)
  value
}

///|
let m_static_layout__get_paragraph_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getParagraphDirection", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getParagraphDirection(int)>
pub fn StaticLayout::get_paragraph_direction(
  self : StaticLayout,
  line : Int32,
) -> Int32 {
  let value = m_static_layout__get_paragraph_direction.invoke_i32_i32(
    self.0,
    line,
  )
  value
}

///|
let m_static_layout__line_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getLineCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getLineCount()>
pub fn StaticLayout::line_count(self : StaticLayout) -> Int32 {
  let value = m_static_layout__line_count.invoke_i32_0(self.0)
  value
}

///|
let m_static_layout__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"<init>", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#StaticLayout(java.lang.CharSequence,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20float,%20float,%20boolean)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextPaint, T3 : IsLayout_Alignment] StaticLayout::new(
  source : T0,
  paint : T1,
  width : Int32,
  align : T3,
  spacingmult : Float,
  spacingadd : Float,
  includepad : Bool,
) -> StaticLayout {
  let args = m_static_layout__new.borrow_args(7)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, width)
  let held3 = align.as_layout_alignment().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, spacingmult)
  args.set_f32(5, spacingadd)
  args.set_bool(6, includepad)
  let made = m_static_layout__new.invoke_new(args)
  m_static_layout__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => StaticLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaticLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_static_layout__new_int_int_text_paint_int_alignment_float_float_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"<init>", b"(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#StaticLayout(java.lang.CharSequence,%20int,%20int,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20float,%20float,%20boolean)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : IsTextPaint, T5 : IsLayout_Alignment] StaticLayout::new_int_int_text_paint_int_alignment_float_float_bool(
  source : T0,
  bufstart : Int32,
  bufend : Int32,
  paint : T3,
  outerwidth : Int32,
  align : T5,
  spacingmult : Float,
  spacingadd : Float,
  includepad : Bool,
) -> StaticLayout {
  let args = m_static_layout__new_int_int_text_paint_int_alignment_float_float_bool.borrow_args(
    9,
  )
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, bufstart)
  args.set_i32(2, bufend)
  let held3 = paint.as_text_paint().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, outerwidth)
  let held5 = align.as_layout_alignment().as_jobject()
  args.set_obj(5, held5)
  args.set_f32(6, spacingmult)
  args.set_f32(7, spacingadd)
  args.set_bool(8, includepad)
  let made = m_static_layout__new_int_int_text_paint_int_alignment_float_float_bool.invoke_new(
    args,
  )
  m_static_layout__new_int_int_text_paint_int_alignment_float_float_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  match made {
    Some(obj) => StaticLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaticLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_static_layout__new_int_int_text_paint_int_alignment_float_float_bool_truncate_at_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"<init>", b"(Ljava/lang/CharSequence;IILandroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZLandroid/text/TextUtils$TruncateAt;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#StaticLayout(java.lang.CharSequence,%20int,%20int,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20float,%20float,%20boolean,%20android.text.TextUtils.TruncateAt,%20int)>
pub fn[
  T0 : @JavaLang.ToCharSequence,
  T3 : IsTextPaint,
  T5 : IsLayout_Alignment,
  T9 : IsTextUtils_TruncateAt,
] StaticLayout::new_int_int_text_paint_int_alignment_float_float_bool_truncate_at_int(
  source : T0,
  bufstart : Int32,
  bufend : Int32,
  paint : T3,
  outerwidth : Int32,
  align : T5,
  spacingmult : Float,
  spacingadd : Float,
  includepad : Bool,
  ellipsize : T9,
  ellipsized_width : Int32,
) -> StaticLayout {
  let args = m_static_layout__new_int_int_text_paint_int_alignment_float_float_bool_truncate_at_int.borrow_args(
    11,
  )
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, bufstart)
  args.set_i32(2, bufend)
  let held3 = paint.as_text_paint().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, outerwidth)
  let held5 = align.as_layout_alignment().as_jobject()
  args.set_obj(5, held5)
  args.set_f32(6, spacingmult)
  args.set_f32(7, spacingadd)
  args.set_bool(8, includepad)
  let held9 = ellipsize.as_text_utils_truncate_at().as_jobject()
  args.set_obj(9, held9)
  args.set_i32(10, ellipsized_width)
  let made = m_static_layout__new_int_int_text_paint_int_alignment_float_float_bool_truncate_at_int.invoke_new(
    args,
  )
  m_static_layout__new_int_int_text_paint_int_alignment_float_float_bool_truncate_at_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held9)
  match made {
    Some(obj) => StaticLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaticLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_static_layout__top_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout", b"getTopPadding", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout#getTopPadding()>
pub fn StaticLayout::top_padding(self : StaticLayout) -> Int32 {
  let value = m_static_layout__top_padding.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StaticLayout::cast(obj : T) -> StaticLayout? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Draw this Layout on the specified Canvas.
/// Docs: <https://developer.android.com/reference/android/text/Layout#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] StaticLayout::draw(
  self : StaticLayout,
  c : T,
) -> Unit {
  self.as_layout().draw(c)
}

///|
/// Draw this Layout on the specified canvas, with the highlight path drawn between the background and the text.
/// Docs: <https://developer.android.com/reference/android/text/Layout#draw(android.graphics.Canvas,%20android.graphics.Path,%20android.graphics.Paint,%20int)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsPath,
  T2 : @AndroidGraphics.IsPaint,
] StaticLayout::draw_path_paint_int(
  self : StaticLayout,
  canvas : T0,
  selection_highlight : T1,
  selection_highlight_paint : T2,
  cursor_offset_vertical : Int32,
) -> Unit {
  self
  .as_layout()
  .draw_path_paint_int(
    canvas, selection_highlight, selection_highlight_paint, cursor_offset_vertical,
  )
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
] StaticLayout::draw_list_list_path_paint_int(
  self : StaticLayout,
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
pub fn[T : @AndroidGraphics.IsCanvas] StaticLayout::draw_text(
  self : StaticLayout,
  canvas : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_layout().draw_text(canvas)
}

///|
/// Draw background of this layout.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#drawBackground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] StaticLayout::draw_background(
  self : StaticLayout,
  canvas : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_layout().draw_background(canvas)
}

///|
/// Increase the width of this layout to the specified width.
/// Docs: <https://developer.android.com/reference/android/text/Layout#increaseWidthTo(int)>
pub fn StaticLayout::increase_width_to(
  self : StaticLayout,
  wid : Int32,
) -> Unit {
  self.as_layout().increase_width_to(wid)
}

///|
/// Return the total height of this layout.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getHeight()>
pub fn StaticLayout::height(self : StaticLayout) -> Int32 {
  self.as_layout().height()
}

///|
/// Return the baseline for the specified line (0&hellip;getLineCount() - 1) If bounds is not null, return the top, left, right, bottom extents of the specified line in it.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBounds(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] StaticLayout::get_line_bounds(
  self : StaticLayout,
  line : Int32,
  bounds : T,
) -> Int32 {
  self.as_layout().get_line_bounds(line, bounds)
}

///|
/// Returns true if the character at offset is right to left (RTL).
/// Docs: <https://developer.android.com/reference/android/text/Layout#isRtlCharAt(int)>
pub fn StaticLayout::is_rtl_char_at(
  self : StaticLayout,
  offset : Int32,
) -> Bool {
  self.as_layout().is_rtl_char_at(offset)
}

///|
/// Get the primary horizontal position for the specified text offset.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getPrimaryHorizontal(int)>
pub fn StaticLayout::get_primary_horizontal(
  self : StaticLayout,
  offset : Int32,
) -> Float {
  self.as_layout().get_primary_horizontal(offset)
}

///|
/// Get the secondary horizontal position for the specified text offset.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSecondaryHorizontal(int)>
pub fn StaticLayout::get_secondary_horizontal(
  self : StaticLayout,
  offset : Int32,
) -> Float {
  self.as_layout().get_secondary_horizontal(offset)
}

///|
/// Return the characters' bounds in the given range.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#fillCharacterBounds(int,%20int,%20float[],%20int)>
pub fn StaticLayout::fill_character_bounds(
  self : StaticLayout,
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
pub fn StaticLayout::get_line_left(self : StaticLayout, line : Int32) -> Float {
  self.as_layout().get_line_left(line)
}

///|
/// Get the rightmost position that should be exposed for horizontal scrolling on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineRight(int)>
pub fn StaticLayout::get_line_right(self : StaticLayout, line : Int32) -> Float {
  self.as_layout().get_line_right(line)
}

///|
/// Gets the unsigned horizontal extent of the specified line, including leading margin indent, but excluding trailing whitespace.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineMax(int)>
pub fn StaticLayout::get_line_max(self : StaticLayout, line : Int32) -> Float {
  self.as_layout().get_line_max(line)
}

///|
/// Gets the unsigned horizontal extent of the specified line, including leading margin indent and trailing whitespace.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineWidth(int)>
pub fn StaticLayout::get_line_width(self : StaticLayout, line : Int32) -> Float {
  self.as_layout().get_line_width(line)
}

///|
/// Returns the number of letter spacing unit in the line.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineLetterSpacingUnitCount(int,%20boolean)>
pub fn StaticLayout::get_line_letter_spacing_unit_count(
  self : StaticLayout,
  line : Int32,
  include_trailing_whitespace : Bool,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_layout()
  .get_line_letter_spacing_unit_count(line, include_trailing_whitespace)
}

///|
/// Get the line number on which the specified text offset appears.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineForOffset(int)>
pub fn StaticLayout::get_line_for_offset(
  self : StaticLayout,
  offset : Int32,
) -> Int32 {
  self.as_layout().get_line_for_offset(offset)
}

///|
/// Get the character offset on the specified line whose position is closest to the specified horizontal position.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getOffsetForHorizontal(int,%20float)>
pub fn StaticLayout::get_offset_for_horizontal(
  self : StaticLayout,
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
] StaticLayout::get_range_for_rect(
  self : StaticLayout,
  area : T0,
  segment_finder : T1,
  inclusion_strategy : T2,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  self.as_layout().get_range_for_rect(area, segment_finder, inclusion_strategy)
}

///|
/// Return the text offset after the last character on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineEnd(int)>
pub fn StaticLayout::get_line_end(self : StaticLayout, line : Int32) -> Int32 {
  self.as_layout().get_line_end(line)
}

///|
/// Return the text offset after the last visible character (so whitespace is not counted) on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineVisibleEnd(int)>
pub fn StaticLayout::get_line_visible_end(
  self : StaticLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_line_visible_end(line)
}

///|
/// Return the vertical position of the bottom of the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBottom(int)>
pub fn StaticLayout::get_line_bottom(
  self : StaticLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_line_bottom(line)
}

///|
/// Return the vertical position of the bottom of the specified line.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBottom(int,%20boolean)>
pub fn StaticLayout::get_line_bottom_bool(
  self : StaticLayout,
  line : Int32,
  include_line_spacing : Bool,
) -> Int32 raise @JniRuntime.JniError {
  self.as_layout().get_line_bottom_bool(line, include_line_spacing)
}

///|
/// Return the vertical position of the baseline of the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBaseline(int)>
pub fn StaticLayout::get_line_baseline(
  self : StaticLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_line_baseline(line)
}

///|
/// Get the ascent of the text on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineAscent(int)>
pub fn StaticLayout::get_line_ascent(
  self : StaticLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_line_ascent(line)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#getOffsetToLeftOf(int)>
pub fn StaticLayout::get_offset_to_left_of(
  self : StaticLayout,
  offset : Int32,
) -> Int32 {
  self.as_layout().get_offset_to_left_of(offset)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#getOffsetToRightOf(int)>
pub fn StaticLayout::get_offset_to_right_of(
  self : StaticLayout,
  offset : Int32,
) -> Int32 {
  self.as_layout().get_offset_to_right_of(offset)
}

///|
/// Fills in the specified Path with a representation of a cursor at the specified offset.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getCursorPath(int,%20android.graphics.Path,%20java.lang.CharSequence)>
pub fn[T1 : @AndroidGraphics.IsPath, T2 : @JavaLang.ToCharSequence] StaticLayout::get_cursor_path(
  self : StaticLayout,
  point : Int32,
  dest : T1,
  editing_buffer : T2,
) -> Unit {
  self.as_layout().get_cursor_path(point, dest, editing_buffer)
}

///|
/// Fills in the specified Path with a representation of a highlight between the specified offsets.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSelectionPath(int,%20int,%20android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] StaticLayout::get_selection_path(
  self : StaticLayout,
  start : Int32,
  end : Int32,
  dest : T,
) -> Unit {
  self.as_layout().get_selection_path(start, end, dest)
}

///|
/// Get the alignment of the specified paragraph, taking into account markup attached to it.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getParagraphAlignment(int)>
pub fn StaticLayout::get_paragraph_alignment(
  self : StaticLayout,
  line : Int32,
) -> Layout_Alignment? {
  self.as_layout().get_paragraph_alignment(line)
}

///|
/// Get the left edge of the specified paragraph, inset by left margins.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getParagraphLeft(int)>
pub fn StaticLayout::get_paragraph_left(
  self : StaticLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_paragraph_left(line)
}

///|
/// Get the right edge of the specified paragraph, inset by right margins.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getParagraphRight(int)>
pub fn StaticLayout::get_paragraph_right(
  self : StaticLayout,
  line : Int32,
) -> Int32 {
  self.as_layout().get_paragraph_right(line)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#isSpanned()>
pub fn StaticLayout::is_spanned(self : StaticLayout) -> Bool {
  self.as_layout().is_spanned()
}

///|
/// Return the text used for creating this layout.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getText()>
pub fn StaticLayout::text(self : StaticLayout) -> @JavaLang.CharSequence {
  self.as_layout().text()
}

///|
/// Return the paint used for creating this layout.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getPaint()>
pub fn StaticLayout::paint(self : StaticLayout) -> TextPaint {
  self.as_layout().paint()
}

///|
/// Return the width used for creating this layout in pixels.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getWidth()>
pub fn StaticLayout::width(self : StaticLayout) -> Int32 {
  self.as_layout().width()
}

///|
/// Returns the alignment used for creating this layout in pixels.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getAlignment()>
pub fn StaticLayout::alignment(self : StaticLayout) -> Layout_Alignment {
  self.as_layout().alignment()
}

///|
/// Returns the text direction heuristic used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getTextDirectionHeuristic()>
pub fn StaticLayout::text_direction_heuristic(
  self : StaticLayout,
) -> TextDirectionHeuristic raise @JniRuntime.JniError {
  self.as_layout().text_direction_heuristic()
}

///|
/// Returns the multiplier applied to the line height.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSpacingMultiplier()>
pub fn StaticLayout::spacing_multiplier(self : StaticLayout) -> Float {
  self.as_layout().spacing_multiplier()
}

///|
/// Returns the multiplier applied to the line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineSpacingMultiplier()>
pub fn StaticLayout::line_spacing_multiplier(
  self : StaticLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_layout().line_spacing_multiplier()
}

///|
/// Returns the amount added to the line height.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSpacingAdd()>
pub fn StaticLayout::spacing_add(self : StaticLayout) -> Float {
  self.as_layout().spacing_add()
}

///|
/// Returns the amount added to the line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineSpacingAmount()>
pub fn StaticLayout::line_spacing_amount(
  self : StaticLayout,
) -> Float raise @JniRuntime.JniError {
  self.as_layout().line_spacing_amount()
}

///|
/// Returns true if this layout is created with increased line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#isFontPaddingIncluded()>
pub fn StaticLayout::is_font_padding_included(
  self : StaticLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_layout().is_font_padding_included()
}

///|
/// Return true if the fallback line space is enabled in this Layout.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#isFallbackLineSpacingEnabled()>
pub fn StaticLayout::is_fallback_line_spacing_enabled(
  self : StaticLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_layout().is_fallback_line_spacing_enabled()
}

///|
/// Return the width to which this layout is ellipsized.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getEllipsizedWidth()>
pub fn StaticLayout::ellipsized_width(self : StaticLayout) -> Int32 {
  self.as_layout().ellipsized_width()
}

///|
/// Return the ellipsize option used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getEllipsize()>
pub fn StaticLayout::ellipsize(
  self : StaticLayout,
) -> TextUtils_TruncateAt? raise @JniRuntime.JniError {
  self.as_layout().ellipsize()
}

///|
/// Return the maximum lines allowed used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getMaxLines()>
pub fn StaticLayout::max_lines(
  self : StaticLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_layout().max_lines()
}

///|
/// Return the break strategy used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getBreakStrategy()>
pub fn StaticLayout::break_strategy(
  self : StaticLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_layout().break_strategy()
}

///|
/// Return the hyphenation frequency used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getHyphenationFrequency()>
pub fn StaticLayout::hyphenation_frequency(
  self : StaticLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_layout().hyphenation_frequency()
}

///|
/// Return a copy of the left indents used for this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLeftIndents()>
pub fn StaticLayout::left_indents(
  self : StaticLayout,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  self.as_layout().left_indents()
}

///|
/// Return a copy of the right indents used for this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getRightIndents()>
pub fn StaticLayout::right_indents(
  self : StaticLayout,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  self.as_layout().right_indents()
}

///|
/// Return the justification mode used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getJustificationMode()>
pub fn StaticLayout::justification_mode(
  self : StaticLayout,
) -> Int32 raise @JniRuntime.JniError {
  self.as_layout().justification_mode()
}

///|
/// Gets the `LineBreakConfig` used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBreakConfig()>
pub fn StaticLayout::line_break_config(
  self : StaticLayout,
) -> @AndroidGraphicsText.LineBreakConfig raise @JniRuntime.JniError {
  self.as_layout().line_break_config()
}

///|
/// Returns true if using bounding box as a width, false for using advance as a width.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getUseBoundsForWidth()>
pub fn StaticLayout::use_bounds_for_width(
  self : StaticLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_layout().use_bounds_for_width()
}

///|
/// Returns true if shifting drawing offset for start overhang.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getShiftDrawingOffsetForStartOverhang()>
pub fn StaticLayout::shift_drawing_offset_for_start_overhang(
  self : StaticLayout,
) -> Bool raise @JniRuntime.JniError {
  self.as_layout().shift_drawing_offset_for_start_overhang()
}

///|
/// Get the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getMinimumFontMetrics()>
pub fn StaticLayout::minimum_font_metrics(
  self : StaticLayout,
) -> @AndroidGraphics.Paint_FontMetrics? raise @JniRuntime.JniError {
  self.as_layout().minimum_font_metrics()
}
