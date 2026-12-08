///|
/// Builder for dynamic layouts.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder>
/// java: android.text.DynamicLayout$Builder
pub struct DynamicLayout_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicLayout_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicLayout_Builder with fn from_jobject(
  obj,
) {
  DynamicLayout_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicLayout_Builder with fn static_class_name() {
  Some(b"android/text/DynamicLayout$Builder")
}

///|
pub impl Eq for DynamicLayout_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicLayout_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicLayout_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicLayout_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicLayout_Builder with Eq::{equal, not_equal}

///|
pub extend DynamicLayout_Builder with Hash::{hash_combine, hash}

///|
pub extend DynamicLayout_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicLayout_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicLayout_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicLayout_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicLayout_Builder {
  fn as_dynamic_layout_builder(Self) -> DynamicLayout_Builder
}

///|
pub impl IsDynamicLayout_Builder for DynamicLayout_Builder with fn as_dynamic_layout_builder(
  self,
) {
  self
}

///|
pub extend DynamicLayout_Builder with IsDynamicLayout_Builder::{
  as_dynamic_layout_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicLayout_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicLayout_Builder with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_layout_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"build", b"()Landroid/text/DynamicLayout;",
  false,
)

///|
/// Build the `DynamicLayout` after options have been set.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#build()>
pub fn DynamicLayout_Builder::build(
  self : DynamicLayout_Builder,
) -> DynamicLayout raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_dynamic_layout_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::build_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"obtain", b"(Ljava/lang/CharSequence;Landroid/text/TextPaint;I)Landroid/text/DynamicLayout$Builder;",
  true,
)

///|
/// Obtain a builder for constructing DynamicLayout objects.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#obtain(java.lang.CharSequence,%20android.text.TextPaint,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : IsTextPaint] DynamicLayout_Builder::obtain(
  base : T0,
  paint : T1,
  width : Int32,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_dynamic_layout_builder__obtain.borrow_args(3)
  let held0 = base.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = paint.as_text_paint().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, width)
  let value = m_dynamic_layout_builder__obtain.invoke_static_obj(args)
  m_dynamic_layout_builder__obtain.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::obtain_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__set_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setAlignment", b"(Landroid/text/Layout$Alignment;)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set the alignment. The default is `Layout.Alignment#ALIGN_NORMAL`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setAlignment(android.text.Layout.Alignment)>
pub fn[T : IsLayout_Alignment] DynamicLayout_Builder::set_alignment(
  self : DynamicLayout_Builder,
  alignment : T,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_dynamic_layout_builder__set_alignment.invoke_obj_obj(
    self.0,
    alignment.as_layout_alignment().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_alignment_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__set_break_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setBreakStrategy", b"(I)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set break strategy, useful for selecting high quality or balanced paragraph layout options.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setBreakStrategy(int)>
pub fn DynamicLayout_Builder::set_break_strategy(
  self : DynamicLayout_Builder,
  break_strategy : Int32,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_dynamic_layout_builder__set_break_strategy.invoke_obj_i32(
    self.0,
    break_strategy,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_break_strategy_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__set_display_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setDisplayText", b"(Ljava/lang/CharSequence;)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set the transformed text (password transformation being the primary example of a transformation) that will be updated as the base text is changed.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setDisplayText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] DynamicLayout_Builder::set_display_text(
  self : DynamicLayout_Builder,
  display : T,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_dynamic_layout_builder__set_display_text.invoke_obj_obj(
    self.0,
    display.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_display_text_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__set_ellipsize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setEllipsize", b"(Landroid/text/TextUtils$TruncateAt;)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set ellipsizing on the layout.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setEllipsize(android.text.TextUtils.TruncateAt)>
pub fn[T : IsTextUtils_TruncateAt] DynamicLayout_Builder::set_ellipsize(
  self : DynamicLayout_Builder,
  ellipsize : T?,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match ellipsize {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_utils_truncate_at().as_jobject()
  }
  let value = m_dynamic_layout_builder__set_ellipsize.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_ellipsize_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__set_ellipsized_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setEllipsizedWidth", b"(I)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set the width as used for ellipsizing purposes, if it differs from the normal layout width.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setEllipsizedWidth(int)>
pub fn DynamicLayout_Builder::set_ellipsized_width(
  self : DynamicLayout_Builder,
  ellipsized_width : Int32,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_dynamic_layout_builder__set_ellipsized_width.invoke_obj_i32(
    self.0,
    ellipsized_width,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_ellipsized_width_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__set_hyphenation_frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setHyphenationFrequency", b"(I)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set hyphenation frequency, to control the amount of automatic hyphenation used.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setHyphenationFrequency(int)>
pub fn DynamicLayout_Builder::set_hyphenation_frequency(
  self : DynamicLayout_Builder,
  hyphenation_frequency : Int32,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_dynamic_layout_builder__set_hyphenation_frequency.invoke_obj_i32(
    self.0,
    hyphenation_frequency,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_hyphenation_frequency_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__set_include_pad : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setIncludePad", b"(Z)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set whether to include extra space beyond font ascent and descent (which is needed to avoid clipping in some languages, such as Arabic and Kannada).
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setIncludePad(boolean)>
pub fn DynamicLayout_Builder::set_include_pad(
  self : DynamicLayout_Builder,
  include_pad : Bool,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_dynamic_layout_builder__set_include_pad.borrow_args(1)
  args.set_bool(0, include_pad)
  let value = m_dynamic_layout_builder__set_include_pad.invoke_obj(self.0, args)
  m_dynamic_layout_builder__set_include_pad.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_include_pad_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__set_justification_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setJustificationMode", b"(I)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set paragraph justification mode.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setJustificationMode(int)>
pub fn DynamicLayout_Builder::set_justification_mode(
  self : DynamicLayout_Builder,
  justification_mode : Int32,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_dynamic_layout_builder__set_justification_mode.invoke_obj_i32(
    self.0,
    justification_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_justification_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__set_line_break_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setLineBreakConfig", b"(Landroid/graphics/text/LineBreakConfig;)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set the line break configuration.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setLineBreakConfig(android.graphics.text.LineBreakConfig)>
pub fn[T : @AndroidGraphicsText.IsLineBreakConfig] DynamicLayout_Builder::set_line_break_config(
  self : DynamicLayout_Builder,
  line_break_config : T,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_dynamic_layout_builder__set_line_break_config.invoke_obj_obj(
    self.0,
    line_break_config.as_line_break_config().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_line_break_config_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_dynamic_layout_builder__set_line_spacing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setLineSpacing", b"(FF)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set line spacing parameters.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setLineSpacing(float,%20float)>
pub fn DynamicLayout_Builder::set_line_spacing(
  self : DynamicLayout_Builder,
  spacing_add : Float,
  spacing_mult : Float,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_dynamic_layout_builder__set_line_spacing.borrow_args(2)
  args.set_f32(0, spacing_add)
  args.set_f32(1, spacing_mult)
  let value = m_dynamic_layout_builder__set_line_spacing.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_layout_builder__set_line_spacing.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_line_spacing_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__set_minimum_font_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setMinimumFontMetrics", b"(Landroid/graphics/Paint$FontMetrics;)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setMinimumFontMetrics(android.graphics.Paint.FontMetrics)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetrics] DynamicLayout_Builder::set_minimum_font_metrics(
  self : DynamicLayout_Builder,
  minimum_font_metrics : T?,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match minimum_font_metrics {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint_font_metrics().as_jobject()
  }
  let value = m_dynamic_layout_builder__set_minimum_font_metrics.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_minimum_font_metrics_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_dynamic_layout_builder__set_shift_drawing_offset_for_start_overhang : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setShiftDrawingOffsetForStartOverhang",
  b"(Z)Landroid/text/DynamicLayout$Builder;", false,
)

///|
/// Set true for shifting the drawing x offset for showing overhang at the start position.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setShiftDrawingOffsetForStartOverhang(boolean)>
pub fn DynamicLayout_Builder::set_shift_drawing_offset_for_start_overhang(
  self : DynamicLayout_Builder,
  shift_drawing_offset_for_start_overhang : Bool,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_dynamic_layout_builder__set_shift_drawing_offset_for_start_overhang.borrow_args(
    1,
  )
  args.set_bool(0, shift_drawing_offset_for_start_overhang)
  let value = m_dynamic_layout_builder__set_shift_drawing_offset_for_start_overhang.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_layout_builder__set_shift_drawing_offset_for_start_overhang.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_shift_drawing_offset_for_start_overhang_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_dynamic_layout_builder__set_text_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setTextDirection", b"(Landroid/text/TextDirectionHeuristic;)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set the text direction heuristic.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setTextDirection(android.text.TextDirectionHeuristic)>
pub fn[T : IsTextDirectionHeuristic] DynamicLayout_Builder::set_text_direction(
  self : DynamicLayout_Builder,
  text_dir : T,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_dynamic_layout_builder__set_text_direction.invoke_obj_obj(
    self.0,
    text_dir.as_text_direction_heuristic().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_text_direction_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_dynamic_layout_builder__set_use_bounds_for_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setUseBoundsForWidth", b"(Z)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set true for using width of bounding box as a source of automatic line breaking and drawing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setUseBoundsForWidth(boolean)>
pub fn DynamicLayout_Builder::set_use_bounds_for_width(
  self : DynamicLayout_Builder,
  use_bounds_for_width : Bool,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_dynamic_layout_builder__set_use_bounds_for_width.borrow_args(1)
  args.set_bool(0, use_bounds_for_width)
  let value = m_dynamic_layout_builder__set_use_bounds_for_width.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_layout_builder__set_use_bounds_for_width.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_use_bounds_for_width_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_dynamic_layout_builder__set_use_line_spacing_from_fallbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/DynamicLayout$Builder", b"setUseLineSpacingFromFallbacks", b"(Z)Landroid/text/DynamicLayout$Builder;",
  false,
)

///|
/// Set whether to respect the ascent and descent of the fallback fonts that are used in displaying the text (which is needed to avoid text from consecutive lines running into each other).
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/DynamicLayout.Builder#setUseLineSpacingFromFallbacks(boolean)>
pub fn DynamicLayout_Builder::set_use_line_spacing_from_fallbacks(
  self : DynamicLayout_Builder,
  use_line_spacing_from_fallbacks : Bool,
) -> DynamicLayout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_dynamic_layout_builder__set_use_line_spacing_from_fallbacks.borrow_args(
    1,
  )
  args.set_bool(0, use_line_spacing_from_fallbacks)
  let value = m_dynamic_layout_builder__set_use_line_spacing_from_fallbacks.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_layout_builder__set_use_line_spacing_from_fallbacks.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicLayout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicLayout_Builder::from_jobject(obj)
  }
}

///|
pub fn DynamicLayout_Builder::set_use_line_spacing_from_fallbacks_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicLayout_Builder::cast(
  obj : T,
) -> DynamicLayout_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
