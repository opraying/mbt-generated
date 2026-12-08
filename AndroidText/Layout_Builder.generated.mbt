///|
/// A builder class for Layout object.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder>
/// java: android.text.Layout$Builder
pub struct Layout_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Layout_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Layout_Builder with fn from_jobject(obj) {
  Layout_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Layout_Builder with fn static_class_name() {
  Some(b"android/text/Layout$Builder")
}

///|
pub impl Eq for Layout_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Layout_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Layout_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Layout_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Layout_Builder with Eq::{equal, not_equal}

///|
pub extend Layout_Builder with Hash::{hash_combine, hash}

///|
pub extend Layout_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Layout_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Layout_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Layout_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayout_Builder {
  fn as_layout_builder(Self) -> Layout_Builder
}

///|
pub impl IsLayout_Builder for Layout_Builder with fn as_layout_builder(self) {
  self
}

///|
pub extend Layout_Builder with IsLayout_Builder::{as_layout_builder}

///|
pub impl @JavaLang.IsObject for Layout_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Layout_Builder with @JavaLang.IsObject::{as_object}

///|
let m_layout_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"build", b"()Landroid/text/Layout;", false,
)

///|
/// Build a Layout object.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#build()>
pub fn Layout_Builder::build(
  self : Layout_Builder,
) -> Layout raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::build_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"<init>", b"(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)V",
  false,
)

///|
/// Construct a builder class.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#Builder(java.lang.CharSequence,%20int,%20int,%20android.text.TextPaint,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : IsTextPaint] Layout_Builder::new(
  text : T0,
  start : Int32,
  end : Int32,
  paint : T3,
  width : Int32,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_layout_builder__new.borrow_args(5)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = paint.as_text_paint().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, width)
  let made = m_layout_builder__new.invoke_new(args)
  m_layout_builder__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => Layout_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Layout_Builder::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_alignment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setAlignment", b"(Landroid/text/Layout$Alignment;)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set the text alignment.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setAlignment(android.text.Layout.Alignment)>
pub fn[T : IsLayout_Alignment] Layout_Builder::set_alignment(
  self : Layout_Builder,
  alignment : T,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout_builder__set_alignment.invoke_obj_obj(
    self.0,
    alignment.as_layout_alignment().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_alignment_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_break_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setBreakStrategy", b"(I)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set the line break strategy.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setBreakStrategy(int)>
pub fn Layout_Builder::set_break_strategy(
  self : Layout_Builder,
  break_strategy : Int32,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout_builder__set_break_strategy.invoke_obj_i32(
    self.0,
    break_strategy,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_break_strategy_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_ellipsize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setEllipsize", b"(Landroid/text/TextUtils$TruncateAt;)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set the ellipsizing type.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setEllipsize(android.text.TextUtils.TruncateAt)>
pub fn[T : IsTextUtils_TruncateAt] Layout_Builder::set_ellipsize(
  self : Layout_Builder,
  ellipsize : T?,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match ellipsize {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_text_utils_truncate_at().as_jobject()
  }
  let value = m_layout_builder__set_ellipsize.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_ellipsize_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_ellipsized_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setEllipsizedWidth", b"(I)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set the width as used for ellipsizing purpose in pixels.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setEllipsizedWidth(int)>
pub fn Layout_Builder::set_ellipsized_width(
  self : Layout_Builder,
  ellipsize_width : Int32,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout_builder__set_ellipsized_width.invoke_obj_i32(
    self.0,
    ellipsize_width,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_ellipsized_width_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_fallback_line_spacing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setFallbackLineSpacingEnabled", b"(Z)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set whether to respect the ascent and descent of the fallback fonts.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setFallbackLineSpacingEnabled(boolean)>
pub fn Layout_Builder::set_fallback_line_spacing_enabled(
  self : Layout_Builder,
  fallback_line_spacing : Bool,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_layout_builder__set_fallback_line_spacing_enabled.borrow_args(1)
  args.set_bool(0, fallback_line_spacing)
  let value = m_layout_builder__set_fallback_line_spacing_enabled.invoke_obj(
    self.0,
    args,
  )
  m_layout_builder__set_fallback_line_spacing_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_fallback_line_spacing_enabled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_font_padding_included : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setFontPaddingIncluded", b"(Z)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set whether including extra padding into the first and the last line height.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setFontPaddingIncluded(boolean)>
pub fn Layout_Builder::set_font_padding_included(
  self : Layout_Builder,
  include_font_padding : Bool,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_layout_builder__set_font_padding_included.borrow_args(1)
  args.set_bool(0, include_font_padding)
  let value = m_layout_builder__set_font_padding_included.invoke_obj(
    self.0,
    args,
  )
  m_layout_builder__set_font_padding_included.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_font_padding_included_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_hyphenation_frequency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setHyphenationFrequency", b"(I)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set the hyphenation frequency.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setHyphenationFrequency(int)>
pub fn Layout_Builder::set_hyphenation_frequency(
  self : Layout_Builder,
  hyphenation_frequency : Int32,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout_builder__set_hyphenation_frequency.invoke_obj_i32(
    self.0,
    hyphenation_frequency,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_hyphenation_frequency_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_justification_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setJustificationMode", b"(I)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set justification mode.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setJustificationMode(int)>
pub fn Layout_Builder::set_justification_mode(
  self : Layout_Builder,
  justification_mode : Int32,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout_builder__set_justification_mode.invoke_obj_i32(
    self.0,
    justification_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_justification_mode_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_left_indents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setLeftIndents", b"([I)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set visually left indents in pixels per lines.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setLeftIndents(int[])>
pub fn Layout_Builder::set_left_indents(
  self : Layout_Builder,
  left_indents : @JniRuntime.JIntArray?,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match left_indents {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_layout_builder__set_left_indents.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_left_indents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_line_break_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setLineBreakConfig", b"(Landroid/graphics/text/LineBreakConfig;)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set the line break configuration.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setLineBreakConfig(android.graphics.text.LineBreakConfig)>
pub fn[T : @AndroidGraphicsText.IsLineBreakConfig] Layout_Builder::set_line_break_config(
  self : Layout_Builder,
  line_break_config : T,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout_builder__set_line_break_config.invoke_obj_obj(
    self.0,
    line_break_config.as_line_break_config().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_line_break_config_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_line_spacing_amount : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setLineSpacingAmount", b"(F)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set the line spacing amount.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setLineSpacingAmount(float)>
pub fn Layout_Builder::set_line_spacing_amount(
  self : Layout_Builder,
  amount : Float,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_layout_builder__set_line_spacing_amount.borrow_args(1)
  args.set_f32(0, amount)
  let value = m_layout_builder__set_line_spacing_amount.invoke_obj(self.0, args)
  m_layout_builder__set_line_spacing_amount.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_line_spacing_amount_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_line_spacing_multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setLineSpacingMultiplier", b"(F)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set the line spacing multiplier.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setLineSpacingMultiplier(float)>
pub fn Layout_Builder::set_line_spacing_multiplier(
  self : Layout_Builder,
  multiplier : Float,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_layout_builder__set_line_spacing_multiplier.borrow_args(1)
  args.set_f32(0, multiplier)
  let value = m_layout_builder__set_line_spacing_multiplier.invoke_obj(
    self.0,
    args,
  )
  m_layout_builder__set_line_spacing_multiplier.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_line_spacing_multiplier_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setMaxLines", b"(I)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set the maximum number of lines.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setMaxLines(int)>
pub fn Layout_Builder::set_max_lines(
  self : Layout_Builder,
  max_lines : Int32,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout_builder__set_max_lines.invoke_obj_i32(self.0, max_lines)
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_max_lines_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_minimum_font_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setMinimumFontMetrics", b"(Landroid/graphics/Paint$FontMetrics;)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set the minimum font metrics used for line spacing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setMinimumFontMetrics(android.graphics.Paint.FontMetrics)>
pub fn[T : @AndroidGraphics.IsPaint_FontMetrics] Layout_Builder::set_minimum_font_metrics(
  self : Layout_Builder,
  minimum_font_metrics : T?,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match minimum_font_metrics {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_paint_font_metrics().as_jobject()
  }
  let value = m_layout_builder__set_minimum_font_metrics.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_minimum_font_metrics_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_right_indents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setRightIndents", b"([I)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set visually right indents in pixels per lines.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setRightIndents(int[])>
pub fn Layout_Builder::set_right_indents(
  self : Layout_Builder,
  right_indents : @JniRuntime.JIntArray?,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match right_indents {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_layout_builder__set_right_indents.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_right_indents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_shift_drawing_offset_for_start_overhang : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setShiftDrawingOffsetForStartOverhang", b"(Z)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set true for shifting the drawing x offset for showing overhang at the start position.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setShiftDrawingOffsetForStartOverhang(boolean)>
pub fn Layout_Builder::set_shift_drawing_offset_for_start_overhang(
  self : Layout_Builder,
  shift_drawing_offset_for_start_overhang : Bool,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_layout_builder__set_shift_drawing_offset_for_start_overhang.borrow_args(
    1,
  )
  args.set_bool(0, shift_drawing_offset_for_start_overhang)
  let value = m_layout_builder__set_shift_drawing_offset_for_start_overhang.invoke_obj(
    self.0,
    args,
  )
  m_layout_builder__set_shift_drawing_offset_for_start_overhang.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_shift_drawing_offset_for_start_overhang_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_text_direction_heuristic : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setTextDirectionHeuristic", b"(Landroid/text/TextDirectionHeuristic;)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set the text direction heuristics.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setTextDirectionHeuristic(android.text.TextDirectionHeuristic)>
pub fn[T : IsTextDirectionHeuristic] Layout_Builder::set_text_direction_heuristic(
  self : Layout_Builder,
  text_direction : T,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_layout_builder__set_text_direction_heuristic.invoke_obj_obj(
    self.0,
    text_direction.as_text_direction_heuristic().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_text_direction_heuristic_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_layout_builder__set_use_bounds_for_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$Builder", b"setUseBoundsForWidth", b"(Z)Landroid/text/Layout$Builder;",
  false,
)

///|
/// Set true for using width of bounding box as a source of automatic line breaking and drawing.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.Builder#setUseBoundsForWidth(boolean)>
pub fn Layout_Builder::set_use_bounds_for_width(
  self : Layout_Builder,
  use_bounds_for_width : Bool,
) -> Layout_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_layout_builder__set_use_bounds_for_width.borrow_args(1)
  args.set_bool(0, use_bounds_for_width)
  let value = m_layout_builder__set_use_bounds_for_width.invoke_obj(
    self.0,
    args,
  )
  m_layout_builder__set_use_bounds_for_width.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Layout_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Layout_Builder::from_jobject(obj)
  }
}

///|
pub fn Layout_Builder::set_use_bounds_for_width_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] Layout_Builder::cast(
  obj : T,
) -> Layout_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
