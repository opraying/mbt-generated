///|
/// Builder for static layouts.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder>
/// java: android.text.StaticLayout$Builder
pub struct StaticLayout_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StaticLayout_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StaticLayout_Builder with fn from_jobject(
  obj,
) {
  StaticLayout_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for StaticLayout_Builder with fn static_class_name() {
  Some(b"android/text/StaticLayout$Builder")
}

///|
pub impl Eq for StaticLayout_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StaticLayout_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StaticLayout_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StaticLayout_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StaticLayout_Builder with Eq::{equal, not_equal}

///|
pub extend StaticLayout_Builder with Hash::{hash_combine, hash}

///|
pub extend StaticLayout_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for StaticLayout_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StaticLayout_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StaticLayout_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsStaticLayout_Builder {
  fn as_static_layout_builder(Self) -> StaticLayout_Builder
}

///|
pub impl IsStaticLayout_Builder for StaticLayout_Builder with fn as_static_layout_builder(
  self,
) {
  self
}

///|
pub extend StaticLayout_Builder with IsStaticLayout_Builder::{
  as_static_layout_builder,
}

///|
pub impl @JavaLang.IsObject for StaticLayout_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StaticLayout_Builder with @JavaLang.IsObject::{as_object}

///|
let m_static_layout_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"build", b"()Landroid/text/StaticLayout;",
  false,
)

///|
/// Build the `StaticLayout` after options have been set.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#build()>
pub fn StaticLayout_Builder::build(self : StaticLayout_Builder) -> StaticLayout {
  let value = m_static_layout_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"obtain", b"(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;",
  true,
)

///|
/// Obtain a builder for constructing StaticLayout objects.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#obtain(java.lang.CharSequence,%20int,%20int,%20android.text.TextPaint,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : IsTextPaint] StaticLayout_Builder::obtain(
  source : T0,
  start : Int32,
  end : Int32,
  paint : T3,
  width : Int32,
) -> StaticLayout_Builder {
  let args = m_static_layout_builder__obtain.borrow_args(5)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = paint.as_text_paint().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, width)
  let value = m_static_layout_builder__obtain.invoke_static_obj(args)
  m_static_layout_builder__obtain.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setAlignment", b"(Landroid/text/Layout$Alignment;)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set the alignment. The default is `Layout.Alignment#ALIGN_NORMAL`.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setAlignment(android.text.Layout.Alignment)>
pub fn[T : IsLayout_Alignment] StaticLayout_Builder::set_alignment(
  self : StaticLayout_Builder,
  alignment : T,
) -> StaticLayout_Builder {
  let value = m_static_layout_builder__set_alignment.invoke_obj_obj(
    self.0,
    alignment.as_layout_alignment().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_break_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setBreakStrategy", b"(I)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set break strategy, useful for selecting high quality or balanced paragraph layout options.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setBreakStrategy(int)>
pub fn StaticLayout_Builder::set_break_strategy(
  self : StaticLayout_Builder,
  break_strategy : Int32,
) -> StaticLayout_Builder {
  let value = m_static_layout_builder__set_break_strategy.invoke_obj_i32(
    self.0,
    break_strategy,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_ellipsize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setEllipsize", b"(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set ellipsizing on the layout.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setEllipsize(android.text.TextUtils.TruncateAt)>
pub fn[T : IsTextUtils_TruncateAt] StaticLayout_Builder::set_ellipsize(
  self : StaticLayout_Builder,
  ellipsize : T?,
) -> StaticLayout_Builder {
  let held0 = match ellipsize {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_utils_truncate_at().as_jobject()
  }
  let value = m_static_layout_builder__set_ellipsize.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_ellipsized_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setEllipsizedWidth", b"(I)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set the width as used for ellipsizing purposes, if it differs from the normal layout width.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setEllipsizedWidth(int)>
pub fn StaticLayout_Builder::set_ellipsized_width(
  self : StaticLayout_Builder,
  ellipsized_width : Int32,
) -> StaticLayout_Builder {
  let value = m_static_layout_builder__set_ellipsized_width.invoke_obj_i32(
    self.0,
    ellipsized_width,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_hyphenation_frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setHyphenationFrequency", b"(I)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set hyphenation frequency, to control the amount of automatic hyphenation used.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setHyphenationFrequency(int)>
pub fn StaticLayout_Builder::set_hyphenation_frequency(
  self : StaticLayout_Builder,
  hyphenation_frequency : Int32,
) -> StaticLayout_Builder {
  let value = m_static_layout_builder__set_hyphenation_frequency.invoke_obj_i32(
    self.0,
    hyphenation_frequency,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_include_pad : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setIncludePad", b"(Z)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set whether to include extra space beyond font ascent and descent (which is needed to avoid clipping in some languages, such as Arabic and Kannada).
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setIncludePad(boolean)>
pub fn StaticLayout_Builder::set_include_pad(
  self : StaticLayout_Builder,
  include_pad : Bool,
) -> StaticLayout_Builder {
  let args = m_static_layout_builder__set_include_pad.borrow_args(1)
  args.set_bool(0, include_pad)
  let value = m_static_layout_builder__set_include_pad.invoke_obj(self.0, args)
  m_static_layout_builder__set_include_pad.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_indents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setIndents", b"([I[I)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set indents. Arguments are arrays holding an indent amount, one per line, measured in pixels.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setIndents(int[],%20int[])>
pub fn StaticLayout_Builder::set_indents(
  self : StaticLayout_Builder,
  left_indents : @JniRuntime.JIntArray?,
  right_indents : @JniRuntime.JIntArray?,
) -> StaticLayout_Builder {
  let held0 = match left_indents {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let held1 = match right_indents {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_static_layout_builder__set_indents.invoke_obj_obj_obj(
    self.0,
    held0,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_justification_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setJustificationMode", b"(I)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set paragraph justification mode.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setJustificationMode(int)>
pub fn StaticLayout_Builder::set_justification_mode(
  self : StaticLayout_Builder,
  justification_mode : Int32,
) -> StaticLayout_Builder {
  let value = m_static_layout_builder__set_justification_mode.invoke_obj_i32(
    self.0,
    justification_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_line_break_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setLineBreakConfig", b"(Landroid/graphics/text/LineBreakConfig;)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set the line break configuration.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setLineBreakConfig(android.graphics.text.LineBreakConfig)>
pub fn[T : @AndroidGraphicsText.IsLineBreakConfig] StaticLayout_Builder::set_line_break_config(
  self : StaticLayout_Builder,
  line_break_config : T,
) -> StaticLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_static_layout_builder__set_line_break_config.invoke_obj_obj(
    self.0,
    line_break_config.as_line_break_config().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn StaticLayout_Builder::set_line_break_config_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_layout_builder__set_line_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setLineSpacing", b"(FF)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set line spacing parameters.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setLineSpacing(float,%20float)>
pub fn StaticLayout_Builder::set_line_spacing(
  self : StaticLayout_Builder,
  spacing_add : Float,
  spacing_mult : Float,
) -> StaticLayout_Builder {
  let args = m_static_layout_builder__set_line_spacing.borrow_args(2)
  args.set_f32(0, spacing_add)
  args.set_f32(1, spacing_mult)
  let value = m_static_layout_builder__set_line_spacing.invoke_obj(self.0, args)
  m_static_layout_builder__set_line_spacing.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setMaxLines", b"(I)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set maximum number of lines.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setMaxLines(int)>
pub fn StaticLayout_Builder::set_max_lines(
  self : StaticLayout_Builder,
  max_lines : Int32,
) -> StaticLayout_Builder {
  let value = m_static_layout_builder__set_max_lines.invoke_obj_i32(
    self.0,
    max_lines,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_minimum_font_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setMinimumFontMetrics", b"(Landroid/graphics/Paint$FontMetrics;)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setMinimumFontMetrics(android.graphics.Paint.FontMetrics)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetrics] StaticLayout_Builder::set_minimum_font_metrics(
  self : StaticLayout_Builder,
  minimum_font_metrics : T?,
) -> StaticLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match minimum_font_metrics {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint_font_metrics().as_jobject()
  }
  let value = m_static_layout_builder__set_minimum_font_metrics.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn StaticLayout_Builder::set_minimum_font_metrics_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_static_layout_builder__set_shift_drawing_offset_for_start_overhang : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setShiftDrawingOffsetForStartOverhang",
  b"(Z)Landroid/text/StaticLayout$Builder;", false,
)

///|
/// Set true for shifting the drawing x offset for showing overhang at the start position.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setShiftDrawingOffsetForStartOverhang(boolean)>
pub fn StaticLayout_Builder::set_shift_drawing_offset_for_start_overhang(
  self : StaticLayout_Builder,
  shift_drawing_offset_for_start_overhang : Bool,
) -> StaticLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_static_layout_builder__set_shift_drawing_offset_for_start_overhang.borrow_args(
    1,
  )
  args.set_bool(0, shift_drawing_offset_for_start_overhang)
  let value = m_static_layout_builder__set_shift_drawing_offset_for_start_overhang.invoke_obj(
    self.0,
    args,
  )
  m_static_layout_builder__set_shift_drawing_offset_for_start_overhang.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn StaticLayout_Builder::set_shift_drawing_offset_for_start_overhang_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_static_layout_builder__set_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setText", b"(Ljava/lang/CharSequence;)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] StaticLayout_Builder::set_text(
  self : StaticLayout_Builder,
  source : T,
) -> StaticLayout_Builder {
  let value = m_static_layout_builder__set_text.invoke_obj_obj(
    self.0,
    source.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_text_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setTextDirection", b"(Landroid/text/TextDirectionHeuristic;)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set the text direction heuristic.
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setTextDirection(android.text.TextDirectionHeuristic)>
pub fn[T : IsTextDirectionHeuristic] StaticLayout_Builder::set_text_direction(
  self : StaticLayout_Builder,
  text_dir : T,
) -> StaticLayout_Builder {
  let value = m_static_layout_builder__set_text_direction.invoke_obj_obj(
    self.0,
    text_dir.as_text_direction_heuristic().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
let m_static_layout_builder__set_use_bounds_for_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setUseBoundsForWidth", b"(Z)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set true for using width of bounding box as a source of automatic line breaking and drawing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setUseBoundsForWidth(boolean)>
pub fn StaticLayout_Builder::set_use_bounds_for_width(
  self : StaticLayout_Builder,
  use_bounds_for_width : Bool,
) -> StaticLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_static_layout_builder__set_use_bounds_for_width.borrow_args(1)
  args.set_bool(0, use_bounds_for_width)
  let value = m_static_layout_builder__set_use_bounds_for_width.invoke_obj(
    self.0,
    args,
  )
  m_static_layout_builder__set_use_bounds_for_width.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn StaticLayout_Builder::set_use_bounds_for_width_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_static_layout_builder__set_use_line_spacing_from_fallbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/StaticLayout$Builder", b"setUseLineSpacingFromFallbacks", b"(Z)Landroid/text/StaticLayout$Builder;",
  false,
)

///|
/// Set whether to respect the ascent and descent of the fallback fonts that are used in displaying the text (which is needed to avoid text from consecutive lines running into each other).
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/StaticLayout.Builder#setUseLineSpacingFromFallbacks(boolean)>
pub fn StaticLayout_Builder::set_use_line_spacing_from_fallbacks(
  self : StaticLayout_Builder,
  use_line_spacing_from_fallbacks : Bool,
) -> StaticLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_static_layout_builder__set_use_line_spacing_from_fallbacks.borrow_args(
    1,
  )
  args.set_bool(0, use_line_spacing_from_fallbacks)
  let value = m_static_layout_builder__set_use_line_spacing_from_fallbacks.invoke_obj(
    self.0,
    args,
  )
  m_static_layout_builder__set_use_line_spacing_from_fallbacks.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn StaticLayout_Builder::set_use_line_spacing_from_fallbacks_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] StaticLayout_Builder::cast(
  obj : T,
) -> StaticLayout_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
