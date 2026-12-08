///|
/// A base class that manages text layout in visual elements on the screen.
/// Docs: <https://developer.android.com/reference/android/text/Layout>
/// java: android.text.Layout
pub struct Layout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Layout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Layout with fn from_jobject(obj) {
  Layout(obj)
}

///|
pub impl @JniRuntime.JavaObject for Layout with fn static_class_name() {
  Some(b"android/text/Layout")
}

///|
pub impl Eq for Layout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Layout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Layout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Layout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Layout with Eq::{equal, not_equal}

///|
pub extend Layout with Hash::{hash_combine, hash}

///|
pub extend Layout with Show::{output, to_string}

///|
pub impl @debug.Debug for Layout with fn to_repr(self) {
  @debug.Repr::opaque_("Layout", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Layout with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayout {
  fn as_layout(Self) -> Layout
}

///|
pub impl IsLayout for Layout with fn as_layout(self) {
  self
}

///|
pub extend Layout with IsLayout::{as_layout}

///|
pub impl @JavaLang.IsObject for Layout with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Layout with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#BREAK_STRATEGY_BALANCED>
pub const Layout_BREAK_STRATEGY_BALANCED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#BREAK_STRATEGY_HIGH_QUALITY>
pub const Layout_BREAK_STRATEGY_HIGH_QUALITY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#BREAK_STRATEGY_SIMPLE>
pub const Layout_BREAK_STRATEGY_SIMPLE : Int32 = 0

///|
let f_layout__default_linespacing_addition : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/Layout", b"DEFAULT_LINESPACING_ADDITION", b"F", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#DEFAULT_LINESPACING_ADDITION>
pub fn Layout::get_default_linespacing_addition() -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_layout__default_linespacing_addition.get_static_f32()
}

///|
pub fn Layout::default_linespacing_addition_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_layout__default_linespacing_multiplier : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/Layout", b"DEFAULT_LINESPACING_MULTIPLIER", b"F", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#DEFAULT_LINESPACING_MULTIPLIER>
pub fn Layout::get_default_linespacing_multiplier() -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  f_layout__default_linespacing_multiplier.get_static_f32()
}

///|
pub fn Layout::default_linespacing_multiplier_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#DIR_LEFT_TO_RIGHT>
pub const Layout_DIR_LEFT_TO_RIGHT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#DIR_RIGHT_TO_LEFT>
pub const Layout_DIR_RIGHT_TO_LEFT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#HYPHENATION_FREQUENCY_FULL>
pub const Layout_HYPHENATION_FREQUENCY_FULL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#HYPHENATION_FREQUENCY_FULL_FAST>
pub const Layout_HYPHENATION_FREQUENCY_FULL_FAST : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#HYPHENATION_FREQUENCY_NONE>
pub const Layout_HYPHENATION_FREQUENCY_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#HYPHENATION_FREQUENCY_NORMAL>
pub const Layout_HYPHENATION_FREQUENCY_NORMAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#HYPHENATION_FREQUENCY_NORMAL_FAST>
pub const Layout_HYPHENATION_FREQUENCY_NORMAL_FAST : Int32 = 3

///|
let f_layout__inclusion_strategy_any_overlap : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/Layout", b"INCLUSION_STRATEGY_ANY_OVERLAP", b"Landroid/text/Layout$TextInclusionStrategy;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#INCLUSION_STRATEGY_ANY_OVERLAP>
pub fn Layout::get_inclusion_strategy_any_overlap() -> Layout_TextInclusionStrategy raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_layout__inclusion_strategy_any_overlap.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Layout_TextInclusionStrategy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_TextInclusionStrategy::from_jobject(obj)
  }
}

///|
pub fn Layout::inclusion_strategy_any_overlap_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_layout__inclusion_strategy_contains_all : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/Layout", b"INCLUSION_STRATEGY_CONTAINS_ALL", b"Landroid/text/Layout$TextInclusionStrategy;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#INCLUSION_STRATEGY_CONTAINS_ALL>
pub fn Layout::get_inclusion_strategy_contains_all() -> Layout_TextInclusionStrategy raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_layout__inclusion_strategy_contains_all.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Layout_TextInclusionStrategy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_TextInclusionStrategy::from_jobject(obj)
  }
}

///|
pub fn Layout::inclusion_strategy_contains_all_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_layout__inclusion_strategy_contains_center : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/text/Layout", b"INCLUSION_STRATEGY_CONTAINS_CENTER", b"Landroid/text/Layout$TextInclusionStrategy;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#INCLUSION_STRATEGY_CONTAINS_CENTER>
pub fn Layout::get_inclusion_strategy_contains_center() -> Layout_TextInclusionStrategy raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_layout__inclusion_strategy_contains_center.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Layout_TextInclusionStrategy::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_TextInclusionStrategy::from_jobject(obj)
  }
}

///|
pub fn Layout::inclusion_strategy_contains_center_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#JUSTIFICATION_MODE_INTER_CHARACTER>
pub const Layout_JUSTIFICATION_MODE_INTER_CHARACTER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#JUSTIFICATION_MODE_INTER_WORD>
pub const Layout_JUSTIFICATION_MODE_INTER_WORD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#JUSTIFICATION_MODE_NONE>
pub const Layout_JUSTIFICATION_MODE_NONE : Int32 = 0

///|
let m_layout__alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getAlignment", b"()Landroid/text/Layout$Alignment;",
  false,
)

///|
/// Returns the alignment used for creating this layout in pixels.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getAlignment()>
pub fn Layout::alignment(self : Layout) -> Layout_Alignment {
  let value = m_layout__alignment.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Alignment::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Alignment::from_jobject(obj)
  }
}

///|
let m_layout__bottom_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getBottomPadding", b"()I", false,
)

///|
/// Returns the number of extra pixels of descent padding in the bottom line of the Layout.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getBottomPadding()>
pub fn Layout::bottom_padding(self : Layout) -> Int32 {
  let value = m_layout__bottom_padding.invoke_i32_0(self.0)
  value
}

///|
let m_layout__break_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getBreakStrategy", b"()I", false,
)

///|
/// Return the break strategy used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getBreakStrategy()>
pub fn Layout::break_strategy(
  self : Layout,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__break_strategy.invoke_i32_0(self.0)
  value
}

///|
pub fn Layout::break_strategy_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__compute_drawing_bounding_box : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"computeDrawingBoundingBox", b"()Landroid/graphics/RectF;",
  false,
)

///|
/// Get an actual bounding box that draws text content.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#computeDrawingBoundingBox()>
pub fn Layout::compute_drawing_bounding_box(
  self : Layout,
) -> @AndroidGraphics.RectF raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__compute_drawing_bounding_box.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
  }
}

///|
pub fn Layout::compute_drawing_bounding_box_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__draw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"draw", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Draw this Layout on the specified Canvas.
/// Docs: <https://developer.android.com/reference/android/text/Layout#draw(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] Layout::draw(
  self : Layout,
  c : T,
) -> Unit {
  m_layout__draw.invoke_void_obj(self.0, c.as_canvas().as_jobject())
}

///|
let m_layout__draw_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"drawBackground", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Draw background of this layout.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#drawBackground(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] Layout::draw_background(
  self : Layout,
  canvas : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_layout__draw_background.invoke_void_obj(
    self.0,
    canvas.as_canvas().as_jobject(),
  )
}

///|
pub fn Layout::draw_background_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_layout__draw_list_list_path_paint_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"draw", b"(Landroid/graphics/Canvas;Ljava/util/List;Ljava/util/List;Landroid/graphics/Path;Landroid/graphics/Paint;I)V",
  false,
)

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
] Layout::draw_list_list_path_paint_int(
  self : Layout,
  canvas : T0,
  highlight_paths : T1?,
  highlight_paints : T2?,
  selection_path : T3?,
  selection_paint : T4?,
  cursor_offset_vertical : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_layout__draw_list_list_path_paint_int.borrow_args(6)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = match highlight_paths {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match highlight_paints {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match selection_path {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_path().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match selection_paint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, cursor_offset_vertical)
  m_layout__draw_list_list_path_paint_int.invoke_void(self.0, args)
  m_layout__draw_list_list_path_paint_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn Layout::draw_list_list_path_paint_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_layout__draw_path_paint_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"draw", b"(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;I)V",
  false,
)

///|
/// Draw this Layout on the specified canvas, with the highlight path drawn between the background and the text.
/// Docs: <https://developer.android.com/reference/android/text/Layout#draw(android.graphics.Canvas,%20android.graphics.Path,%20android.graphics.Paint,%20int)>
pub fn[
  T0 : @AndroidGraphics.IsCanvas,
  T1 : @AndroidGraphics.IsPath,
  T2 : @AndroidGraphics.IsPaint,
] Layout::draw_path_paint_int(
  self : Layout,
  canvas : T0,
  selection_highlight : T1,
  selection_highlight_paint : T2,
  cursor_offset_vertical : Int32,
) -> Unit {
  let args = m_layout__draw_path_paint_int.borrow_args(4)
  let held0 = canvas.as_canvas().as_jobject()
  args.set_obj(0, held0)
  let held1 = selection_highlight.as_path().as_jobject()
  args.set_obj(1, held1)
  let held2 = selection_highlight_paint.as_paint().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, cursor_offset_vertical)
  m_layout__draw_path_paint_int.invoke_void(self.0, args)
  m_layout__draw_path_paint_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_layout__draw_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"drawText", b"(Landroid/graphics/Canvas;)V", false,
)

///|
/// Draw text part of this layout.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#drawText(android.graphics.Canvas)>
pub fn[T : @AndroidGraphics.IsCanvas] Layout::draw_text(
  self : Layout,
  canvas : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_layout__draw_text.invoke_void_obj(self.0, canvas.as_canvas().as_jobject())
}

///|
pub fn Layout::draw_text_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_layout__ellipsize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getEllipsize", b"()Landroid/text/TextUtils$TruncateAt;",
  false,
)

///|
/// Return the ellipsize option used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getEllipsize()>
pub fn Layout::ellipsize(
  self : Layout,
) -> TextUtils_TruncateAt? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__ellipsize.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TextUtils_TruncateAt::from_jobject(obj))
  }
}

///|
pub fn Layout::ellipsize_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__ellipsized_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getEllipsizedWidth", b"()I", false,
)

///|
/// Return the width to which this layout is ellipsized.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getEllipsizedWidth()>
pub fn Layout::ellipsized_width(self : Layout) -> Int32 {
  let value = m_layout__ellipsized_width.invoke_i32_0(self.0)
  value
}

///|
let m_layout__fill_character_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"fillCharacterBounds", b"(II[FI)V", false,
)

///|
/// Return the characters' bounds in the given range.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#fillCharacterBounds(int,%20int,%20float[],%20int)>
pub fn Layout::fill_character_bounds(
  self : Layout,
  start : Int32,
  end : Int32,
  bounds : @JniRuntime.JFloatArray,
  bounds_start : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_layout__fill_character_bounds.borrow_args(4)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = bounds.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, bounds_start)
  m_layout__fill_character_bounds.invoke_void(self.0, args)
  m_layout__fill_character_bounds.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn Layout::fill_character_bounds_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_layout__get_cursor_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getCursorPath", b"(ILandroid/graphics/Path;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Fills in the specified Path with a representation of a cursor at the specified offset.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getCursorPath(int,%20android.graphics.Path,%20java.lang.CharSequence)>
pub fn[T1 : @AndroidGraphics.IsPath, T2 : @JavaLang.ToCharSequence] Layout::get_cursor_path(
  self : Layout,
  point : Int32,
  dest : T1,
  editing_buffer : T2,
) -> Unit {
  let args = m_layout__get_cursor_path.borrow_args(3)
  args.set_i32(0, point)
  let held1 = dest.as_path().as_jobject()
  args.set_obj(1, held1)
  let held2 = editing_buffer.to_char_sequence()
  args.set_obj(2, held2)
  m_layout__get_cursor_path.invoke_void(self.0, args)
  m_layout__get_cursor_path.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_layout__get_desired_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getDesiredWidth", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F",
  true,
)

///|
/// Return how wide a layout must be in order to display the specified text with one line per paragraph.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getDesiredWidth(java.lang.CharSequence,%20android.text.TextPaint)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextPaint] Layout::get_desired_width(
  source : T0,
  paint : T1,
) -> Float {
  let args = m_layout__get_desired_width.borrow_args(2)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  let value = m_layout__get_desired_width.invoke_static_f32(args)
  m_layout__get_desired_width.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_layout__get_desired_width_int_int_text_paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getDesiredWidth", b"(Ljava/lang/CharSequence;IILandroid/text/TextPaint;)F",
  true,
)

///|
/// Return how wide a layout must be in order to display the specified text slice with one line per paragraph.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getDesiredWidth(java.lang.CharSequence,%20int,%20int,%20android.text.TextPaint)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : IsTextPaint] Layout::get_desired_width_int_int_text_paint(
  source : T0,
  start : Int32,
  end : Int32,
  paint : T3,
) -> Float {
  let args = m_layout__get_desired_width_int_int_text_paint.borrow_args(4)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = paint.as_text_paint().as_jobject()
  args.set_obj(3, held3)
  let value = m_layout__get_desired_width_int_int_text_paint.invoke_static_f32(
    args,
  )
  m_layout__get_desired_width_int_int_text_paint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_layout__get_ellipsis_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getEllipsisCount", b"(I)I", false,
)

///|
/// Returns the number of characters to be ellipsized away, or 0 if no ellipsis is to take place.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getEllipsisCount(int)>
pub fn Layout::get_ellipsis_count(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_ellipsis_count.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_ellipsis_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getEllipsisStart", b"(I)I", false,
)

///|
/// Return the offset of the first character to be ellipsized away, relative to the start of the line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getEllipsisStart(int)>
pub fn Layout::get_ellipsis_start(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_ellipsis_start.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_ascent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineAscent", b"(I)I", false,
)

///|
/// Get the ascent of the text on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineAscent(int)>
pub fn Layout::get_line_ascent(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_line_ascent.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_baseline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineBaseline", b"(I)I", false,
)

///|
/// Return the vertical position of the baseline of the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBaseline(int)>
pub fn Layout::get_line_baseline(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_line_baseline.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineBottom", b"(I)I", false,
)

///|
/// Return the vertical position of the bottom of the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBottom(int)>
pub fn Layout::get_line_bottom(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_line_bottom.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_bottom_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineBottom", b"(IZ)I", false,
)

///|
/// Return the vertical position of the bottom of the specified line.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBottom(int,%20boolean)>
pub fn Layout::get_line_bottom_bool(
  self : Layout,
  line : Int32,
  include_line_spacing : Bool,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_layout__get_line_bottom_bool.borrow_args(2)
  args.set_i32(0, line)
  args.set_bool(1, include_line_spacing)
  let value = m_layout__get_line_bottom_bool.invoke_i32(self.0, args)
  m_layout__get_line_bottom_bool.release_args()
  value
}

///|
pub fn Layout::get_line_bottom_bool_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_layout__get_line_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineBounds", b"(ILandroid/graphics/Rect;)I", false,
)

///|
/// Return the baseline for the specified line (0&hellip;getLineCount() - 1) If bounds is not null, return the top, left, right, bottom extents of the specified line in it.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBounds(int,%20android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Layout::get_line_bounds(
  self : Layout,
  line : Int32,
  bounds : T,
) -> Int32 {
  let args = m_layout__get_line_bounds.borrow_args(2)
  args.set_i32(0, line)
  let held1 = bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  let value = m_layout__get_line_bounds.invoke_i32(self.0, args)
  m_layout__get_line_bounds.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_layout__get_line_contains_tab : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineContainsTab", b"(I)Z", false,
)

///|
/// Returns whether the specified line contains one or more characters that need to be handled specially, like tabs.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineContainsTab(int)>
pub fn Layout::get_line_contains_tab(self : Layout, line : Int32) -> Bool {
  let value = m_layout__get_line_contains_tab.invoke_bool_i32(self.0, line)
  value
}

///|
let m_layout__get_line_descent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineDescent", b"(I)I", false,
)

///|
/// Return the descent of the specified line(0&hellip;getLineCount() - 1).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineDescent(int)>
pub fn Layout::get_line_descent(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_line_descent.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_directions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineDirections", b"(I)Landroid/text/Layout$Directions;",
  false,
)

///|
/// Returns the directional run information for the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineDirections(int)>
pub fn Layout::get_line_directions(
  self : Layout,
  line : Int32,
) -> Layout_Directions? {
  let value = m_layout__get_line_directions.invoke_obj_i32(self.0, line)
  match value {
    None => None
    Some(obj) => Some(Layout_Directions::from_jobject(obj))
  }
}

///|
let m_layout__get_line_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineEnd", b"(I)I", false,
)

///|
/// Return the text offset after the last character on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineEnd(int)>
pub fn Layout::get_line_end(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_line_end.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_for_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineForOffset", b"(I)I", false,
)

///|
/// Get the line number on which the specified text offset appears.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineForOffset(int)>
pub fn Layout::get_line_for_offset(self : Layout, offset : Int32) -> Int32 {
  let value = m_layout__get_line_for_offset.invoke_i32_i32(self.0, offset)
  value
}

///|
let m_layout__get_line_for_vertical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineForVertical", b"(I)I", false,
)

///|
/// Get the line number corresponding to the specified vertical position.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineForVertical(int)>
pub fn Layout::get_line_for_vertical(self : Layout, vertical : Int32) -> Int32 {
  let value = m_layout__get_line_for_vertical.invoke_i32_i32(self.0, vertical)
  value
}

///|
let m_layout__get_line_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineLeft", b"(I)F", false,
)

///|
/// Get the leftmost position that should be exposed for horizontal scrolling on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineLeft(int)>
pub fn Layout::get_line_left(self : Layout, line : Int32) -> Float {
  let value = m_layout__get_line_left.invoke_f32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_letter_spacing_unit_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineLetterSpacingUnitCount", b"(IZ)I", false,
)

///|
/// Returns the number of letter spacing unit in the line.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineLetterSpacingUnitCount(int,%20boolean)>
pub fn Layout::get_line_letter_spacing_unit_count(
  self : Layout,
  line : Int32,
  include_trailing_whitespace : Bool,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_layout__get_line_letter_spacing_unit_count.borrow_args(2)
  args.set_i32(0, line)
  args.set_bool(1, include_trailing_whitespace)
  let value = m_layout__get_line_letter_spacing_unit_count.invoke_i32(
    self.0,
    args,
  )
  m_layout__get_line_letter_spacing_unit_count.release_args()
  value
}

///|
pub fn Layout::get_line_letter_spacing_unit_count_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__get_line_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineMax", b"(I)F", false,
)

///|
/// Gets the unsigned horizontal extent of the specified line, including leading margin indent, but excluding trailing whitespace.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineMax(int)>
pub fn Layout::get_line_max(self : Layout, line : Int32) -> Float {
  let value = m_layout__get_line_max.invoke_f32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineRight", b"(I)F", false,
)

///|
/// Get the rightmost position that should be exposed for horizontal scrolling on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineRight(int)>
pub fn Layout::get_line_right(self : Layout, line : Int32) -> Float {
  let value = m_layout__get_line_right.invoke_f32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineStart", b"(I)I", false,
)

///|
/// Return the text offset of the beginning of the specified line ( 0&hellip;getLineCount()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineStart(int)>
pub fn Layout::get_line_start(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_line_start.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_top : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineTop", b"(I)I", false,
)

///|
/// Return the vertical position of the top of the specified line (0&hellip;getLineCount()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineTop(int)>
pub fn Layout::get_line_top(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_line_top.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_visible_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineVisibleEnd", b"(I)I", false,
)

///|
/// Return the text offset after the last visible character (so whitespace is not counted) on the specified line.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineVisibleEnd(int)>
pub fn Layout::get_line_visible_end(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_line_visible_end.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_line_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineWidth", b"(I)F", false,
)

///|
/// Gets the unsigned horizontal extent of the specified line, including leading margin indent and trailing whitespace.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineWidth(int)>
pub fn Layout::get_line_width(self : Layout, line : Int32) -> Float {
  let value = m_layout__get_line_width.invoke_f32_i32(self.0, line)
  value
}

///|
let m_layout__get_offset_for_horizontal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getOffsetForHorizontal", b"(IF)I", false,
)

///|
/// Get the character offset on the specified line whose position is closest to the specified horizontal position.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getOffsetForHorizontal(int,%20float)>
pub fn Layout::get_offset_for_horizontal(
  self : Layout,
  line : Int32,
  horiz : Float,
) -> Int32 {
  let args = m_layout__get_offset_for_horizontal.borrow_args(2)
  args.set_i32(0, line)
  args.set_f32(1, horiz)
  let value = m_layout__get_offset_for_horizontal.invoke_i32(self.0, args)
  m_layout__get_offset_for_horizontal.release_args()
  value
}

///|
let m_layout__get_offset_to_left_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getOffsetToLeftOf", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#getOffsetToLeftOf(int)>
pub fn Layout::get_offset_to_left_of(self : Layout, offset : Int32) -> Int32 {
  let value = m_layout__get_offset_to_left_of.invoke_i32_i32(self.0, offset)
  value
}

///|
let m_layout__get_offset_to_right_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getOffsetToRightOf", b"(I)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#getOffsetToRightOf(int)>
pub fn Layout::get_offset_to_right_of(self : Layout, offset : Int32) -> Int32 {
  let value = m_layout__get_offset_to_right_of.invoke_i32_i32(self.0, offset)
  value
}

///|
let m_layout__get_paragraph_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getParagraphAlignment", b"(I)Landroid/text/Layout$Alignment;",
  false,
)

///|
/// Get the alignment of the specified paragraph, taking into account markup attached to it.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getParagraphAlignment(int)>
pub fn Layout::get_paragraph_alignment(
  self : Layout,
  line : Int32,
) -> Layout_Alignment? {
  let value = m_layout__get_paragraph_alignment.invoke_obj_i32(self.0, line)
  match value {
    None => None
    Some(obj) => Some(Layout_Alignment::from_jobject(obj))
  }
}

///|
let m_layout__get_paragraph_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getParagraphDirection", b"(I)I", false,
)

///|
/// Returns the primary directionality of the paragraph containing the specified line, either 1 for left-to-right lines, or -1 for right-to-left lines (see `#DIR_LEFT_TO_RIGHT`, `#DIR_RIGHT_TO_LEFT`).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getParagraphDirection(int)>
pub fn Layout::get_paragraph_direction(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_paragraph_direction.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_paragraph_left : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getParagraphLeft", b"(I)I", false,
)

///|
/// Get the left edge of the specified paragraph, inset by left margins.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getParagraphLeft(int)>
pub fn Layout::get_paragraph_left(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_paragraph_left.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_paragraph_right : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getParagraphRight", b"(I)I", false,
)

///|
/// Get the right edge of the specified paragraph, inset by right margins.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getParagraphRight(int)>
pub fn Layout::get_paragraph_right(self : Layout, line : Int32) -> Int32 {
  let value = m_layout__get_paragraph_right.invoke_i32_i32(self.0, line)
  value
}

///|
let m_layout__get_primary_horizontal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getPrimaryHorizontal", b"(I)F", false,
)

///|
/// Get the primary horizontal position for the specified text offset.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getPrimaryHorizontal(int)>
pub fn Layout::get_primary_horizontal(self : Layout, offset : Int32) -> Float {
  let value = m_layout__get_primary_horizontal.invoke_f32_i32(self.0, offset)
  value
}

///|
let m_layout__get_range_for_rect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getRangeForRect", b"(Landroid/graphics/RectF;Landroid/text/SegmentFinder;Landroid/text/Layout$TextInclusionStrategy;)[I",
  false,
)

///|
/// Finds the range of text which is inside the specified rectangle area.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getRangeForRect(android.graphics.RectF,%20android.text.SegmentFinder,%20android.text.Layout.TextInclusionStrategy)>
pub fn[
  T0 : @AndroidGraphics.IsRectF,
  T1 : IsSegmentFinder,
  T2 : IsLayout_TextInclusionStrategy,
] Layout::get_range_for_rect(
  self : Layout,
  area : T0,
  segment_finder : T1,
  inclusion_strategy : T2,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_layout__get_range_for_rect.borrow_args(3)
  let held0 = area.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = segment_finder.as_segment_finder().as_jobject()
  args.set_obj(1, held1)
  let held2 = inclusion_strategy
    .as_layout_text_inclusion_strategy()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_layout__get_range_for_rect.invoke_obj(self.0, args)
  m_layout__get_range_for_rect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn Layout::get_range_for_rect_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_layout__get_secondary_horizontal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getSecondaryHorizontal", b"(I)F", false,
)

///|
/// Get the secondary horizontal position for the specified text offset.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSecondaryHorizontal(int)>
pub fn Layout::get_secondary_horizontal(self : Layout, offset : Int32) -> Float {
  let value = m_layout__get_secondary_horizontal.invoke_f32_i32(self.0, offset)
  value
}

///|
let m_layout__get_selection_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getSelectionPath", b"(IILandroid/graphics/Path;)V", false,
)

///|
/// Fills in the specified Path with a representation of a highlight between the specified offsets.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSelectionPath(int,%20int,%20android.graphics.Path)>
pub fn[T : @AndroidGraphics.IsPath] Layout::get_selection_path(
  self : Layout,
  start : Int32,
  end : Int32,
  dest : T,
) -> Unit {
  let args = m_layout__get_selection_path.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = dest.as_path().as_jobject()
  args.set_obj(2, held2)
  m_layout__get_selection_path.invoke_void(self.0, args)
  m_layout__get_selection_path.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_layout__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getHeight", b"()I", false,
)

///|
/// Return the total height of this layout.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getHeight()>
pub fn Layout::height(self : Layout) -> Int32 {
  let value = m_layout__height.invoke_i32_0(self.0)
  value
}

///|
let m_layout__hyphenation_frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getHyphenationFrequency", b"()I", false,
)

///|
/// Return the hyphenation frequency used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getHyphenationFrequency()>
pub fn Layout::hyphenation_frequency(
  self : Layout,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__hyphenation_frequency.invoke_i32_0(self.0)
  value
}

///|
pub fn Layout::hyphenation_frequency_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__increase_width_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"increaseWidthTo", b"(I)V", false,
)

///|
/// Increase the width of this layout to the specified width.
/// Docs: <https://developer.android.com/reference/android/text/Layout#increaseWidthTo(int)>
pub fn Layout::increase_width_to(self : Layout, wid : Int32) -> Unit {
  m_layout__increase_width_to.invoke_void_i32(self.0, wid)
}

///|
let m_layout__is_fallback_line_spacing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"isFallbackLineSpacingEnabled", b"()Z", false,
)

///|
/// Return true if the fallback line space is enabled in this Layout.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#isFallbackLineSpacingEnabled()>
pub fn Layout::is_fallback_line_spacing_enabled(
  self : Layout,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_layout__is_fallback_line_spacing_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn Layout::is_fallback_line_spacing_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_layout__is_font_padding_included : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"isFontPaddingIncluded", b"()Z", false,
)

///|
/// Returns true if this layout is created with increased line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#isFontPaddingIncluded()>
pub fn Layout::is_font_padding_included(
  self : Layout,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__is_font_padding_included.invoke_bool_0(self.0)
  value
}

///|
pub fn Layout::is_font_padding_included_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__is_rtl_char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"isRtlCharAt", b"(I)Z", false,
)

///|
/// Returns true if the character at offset is right to left (RTL).
/// Docs: <https://developer.android.com/reference/android/text/Layout#isRtlCharAt(int)>
pub fn Layout::is_rtl_char_at(self : Layout, offset : Int32) -> Bool {
  let value = m_layout__is_rtl_char_at.invoke_bool_i32(self.0, offset)
  value
}

///|
let m_layout__is_spanned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"isSpanned", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/Layout#isSpanned()>
pub fn Layout::is_spanned(self : Layout) -> Bool {
  let value = m_layout__is_spanned.invoke_bool_0(self.0)
  value
}

///|
let m_layout__justification_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getJustificationMode", b"()I", false,
)

///|
/// Return the justification mode used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getJustificationMode()>
pub fn Layout::justification_mode(
  self : Layout,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__justification_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn Layout::justification_mode_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__left_indents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLeftIndents", b"()[I", false,
)

///|
/// Return a copy of the left indents used for this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLeftIndents()>
pub fn Layout::left_indents(
  self : Layout,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__left_indents.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn Layout::left_indents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__line_break_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineBreakConfig", b"()Landroid/graphics/text/LineBreakConfig;",
  false,
)

///|
/// Gets the `LineBreakConfig` used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineBreakConfig()>
pub fn Layout::line_break_config(
  self : Layout,
) -> @AndroidGraphicsText.LineBreakConfig raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__line_break_config.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidGraphicsText.LineBreakConfig::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidGraphicsText.LineBreakConfig::from_jobject(obj)
  }
}

///|
pub fn Layout::line_break_config_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__line_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineCount", b"()I", false,
)

///|
/// Return the number of lines of text in this layout.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineCount()>
pub fn Layout::line_count(self : Layout) -> Int32 {
  let value = m_layout__line_count.invoke_i32_0(self.0)
  value
}

///|
let m_layout__line_spacing_amount : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineSpacingAmount", b"()F", false,
)

///|
/// Returns the amount added to the line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineSpacingAmount()>
pub fn Layout::line_spacing_amount(
  self : Layout,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__line_spacing_amount.invoke_f32_0(self.0)
  value
}

///|
pub fn Layout::line_spacing_amount_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__line_spacing_multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getLineSpacingMultiplier", b"()F", false,
)

///|
/// Returns the multiplier applied to the line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getLineSpacingMultiplier()>
pub fn Layout::line_spacing_multiplier(
  self : Layout,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__line_spacing_multiplier.invoke_f32_0(self.0)
  value
}

///|
pub fn Layout::line_spacing_multiplier_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getMaxLines", b"()I", false,
)

///|
/// Return the maximum lines allowed used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getMaxLines()>
pub fn Layout::max_lines(self : Layout) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__max_lines.invoke_i32_0(self.0)
  value
}

///|
pub fn Layout::max_lines_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__minimum_font_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getMinimumFontMetrics", b"()Landroid/graphics/Paint$FontMetrics;",
  false,
)

///|
/// Get the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getMinimumFontMetrics()>
pub fn Layout::minimum_font_metrics(
  self : Layout,
) -> @AndroidGraphics.Paint_FontMetrics? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__minimum_font_metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Paint_FontMetrics::from_jobject(obj))
  }
}

///|
pub fn Layout::minimum_font_metrics_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"<init>", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FF)V",
  false,
)

///|
/// Subclasses of Layout use this constructor to set the display text, width, and other standard properties.
/// Docs: <https://developer.android.com/reference/android/text/Layout#Layout(java.lang.CharSequence,%20android.text.TextPaint,%20int,%20android.text.Layout.Alignment,%20float,%20float)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextPaint, T3 : IsLayout_Alignment] Layout::new(
  text : T0,
  paint : T1,
  width : Int32,
  align : T3,
  spacing_mult : Float,
  spacing_add : Float,
) -> Layout {
  let args = m_layout__new.borrow_args(6)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, width)
  let held3 = align.as_layout_alignment().as_jobject()
  args.set_obj(3, held3)
  args.set_f32(4, spacing_mult)
  args.set_f32(5, spacing_add)
  let made = m_layout__new.invoke_new(args)
  m_layout__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => Layout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Layout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_layout__paint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getPaint", b"()Landroid/text/TextPaint;", false,
)

///|
/// Return the paint used for creating this layout.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getPaint()>
pub fn Layout::paint(self : Layout) -> TextPaint {
  let value = m_layout__paint.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TextPaint::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextPaint::from_jobject(obj)
  }
}

///|
let m_layout__right_indents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getRightIndents", b"()[I", false,
)

///|
/// Return a copy of the right indents used for this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getRightIndents()>
pub fn Layout::right_indents(
  self : Layout,
) -> @JniRuntime.JIntArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__right_indents.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn Layout::right_indents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__shift_drawing_offset_for_start_overhang : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getShiftDrawingOffsetForStartOverhang", b"()Z", false,
)

///|
/// Returns true if shifting drawing offset for start overhang.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getShiftDrawingOffsetForStartOverhang()>
pub fn Layout::shift_drawing_offset_for_start_overhang(
  self : Layout,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__shift_drawing_offset_for_start_overhang.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Layout::shift_drawing_offset_for_start_overhang_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__spacing_add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getSpacingAdd", b"()F", false,
)

///|
/// Returns the amount added to the line height.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSpacingAdd()>
pub fn Layout::spacing_add(self : Layout) -> Float {
  let value = m_layout__spacing_add.invoke_f32_0(self.0)
  value
}

///|
let m_layout__spacing_multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getSpacingMultiplier", b"()F", false,
)

///|
/// Returns the multiplier applied to the line height.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getSpacingMultiplier()>
pub fn Layout::spacing_multiplier(self : Layout) -> Float {
  let value = m_layout__spacing_multiplier.invoke_f32_0(self.0)
  value
}

///|
let m_layout__text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getText", b"()Ljava/lang/CharSequence;", false,
)

///|
/// Return the text used for creating this layout.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getText()>
pub fn Layout::text(self : Layout) -> @JavaLang.CharSequence {
  let value = m_layout__text.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_layout__text_direction_heuristic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getTextDirectionHeuristic", b"()Landroid/text/TextDirectionHeuristic;",
  false,
)

///|
/// Returns the text direction heuristic used for creating this layout.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getTextDirectionHeuristic()>
pub fn Layout::text_direction_heuristic(
  self : Layout,
) -> TextDirectionHeuristic raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__text_direction_heuristic.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TextDirectionHeuristic::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TextDirectionHeuristic::from_jobject(obj)
  }
}

///|
pub fn Layout::text_direction_heuristic_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__top_padding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getTopPadding", b"()I", false,
)

///|
/// Returns the (negative) number of extra pixels of ascent padding in the top line of the Layout.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getTopPadding()>
pub fn Layout::top_padding(self : Layout) -> Int32 {
  let value = m_layout__top_padding.invoke_i32_0(self.0)
  value
}

///|
let m_layout__use_bounds_for_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getUseBoundsForWidth", b"()Z", false,
)

///|
/// Returns true if using bounding box as a width, false for using advance as a width.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout#getUseBoundsForWidth()>
pub fn Layout::use_bounds_for_width(
  self : Layout,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout__use_bounds_for_width.invoke_bool_0(self.0)
  value
}

///|
pub fn Layout::use_bounds_for_width_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout", b"getWidth", b"()I", false,
)

///|
/// Return the width used for creating this layout in pixels.
/// Docs: <https://developer.android.com/reference/android/text/Layout#getWidth()>
pub fn Layout::width(self : Layout) -> Int32 {
  let value = m_layout__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Layout::cast(obj : T) -> Layout? {
  @JniRuntime.cast(obj.as_jobject())
}
