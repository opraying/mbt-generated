///|
/// Helper for accessing features in `TextView`.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat>
/// java: androidx.core.widget.TextViewCompat
pub struct TextViewCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TextViewCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TextViewCompat with fn from_jobject(obj) {
  TextViewCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for TextViewCompat with fn static_class_name() {
  Some(b"androidx/core/widget/TextViewCompat")
}

///|
pub impl Eq for TextViewCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TextViewCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TextViewCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TextViewCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TextViewCompat with Eq::{equal, not_equal}

///|
pub extend TextViewCompat with Hash::{hash_combine, hash}

///|
pub extend TextViewCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for TextViewCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TextViewCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TextViewCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsTextViewCompat {
  fn as_text_view_compat(Self) -> TextViewCompat
}

///|
pub impl IsTextViewCompat for TextViewCompat with fn as_text_view_compat(self) {
  self
}

///|
pub extend TextViewCompat with IsTextViewCompat::{as_text_view_compat}

///|
pub impl @JavaLang.IsObject for TextViewCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TextViewCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#AUTO_SIZE_TEXT_TYPE_NONE>
pub const TextViewCompat_AUTO_SIZE_TEXT_TYPE_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#AUTO_SIZE_TEXT_TYPE_UNIFORM>
pub const TextViewCompat_AUTO_SIZE_TEXT_TYPE_UNIFORM : Int32 = 1

///|
let m_text_view_compat__get_auto_size_max_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getAutoSizeMaxTextSize", b"(Landroid/widget/TextView;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getAutoSizeMaxTextSize(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_auto_size_max_text_size(
  text_view : T,
) -> Int32 {
  let value = m_text_view_compat__get_auto_size_max_text_size.invoke_static_i32_obj(
    text_view.as_text_view().as_jobject(),
  )
  value
}

///|
let m_text_view_compat__get_auto_size_min_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getAutoSizeMinTextSize", b"(Landroid/widget/TextView;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getAutoSizeMinTextSize(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_auto_size_min_text_size(
  text_view : T,
) -> Int32 {
  let value = m_text_view_compat__get_auto_size_min_text_size.invoke_static_i32_obj(
    text_view.as_text_view().as_jobject(),
  )
  value
}

///|
let m_text_view_compat__get_auto_size_step_granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getAutoSizeStepGranularity", b"(Landroid/widget/TextView;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getAutoSizeStepGranularity(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_auto_size_step_granularity(
  text_view : T,
) -> Int32 {
  let value = m_text_view_compat__get_auto_size_step_granularity.invoke_static_i32_obj(
    text_view.as_text_view().as_jobject(),
  )
  value
}

///|
let m_text_view_compat__get_auto_size_text_available_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getAutoSizeTextAvailableSizes", b"(Landroid/widget/TextView;)[I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getAutoSizeTextAvailableSizes(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_auto_size_text_available_sizes(
  text_view : T,
) -> @JniRuntime.JIntArray {
  let value = m_text_view_compat__get_auto_size_text_available_sizes.invoke_static_obj_obj(
    text_view.as_text_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
let m_text_view_compat__get_auto_size_text_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getAutoSizeTextType", b"(Landroid/widget/TextView;)I",
  true,
)

///|
/// Returns the type of auto-size set for this widget.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getAutoSizeTextType(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_auto_size_text_type(
  text_view : T,
) -> Int32 {
  let value = m_text_view_compat__get_auto_size_text_type.invoke_static_i32_obj(
    text_view.as_text_view().as_jobject(),
  )
  value
}

///|
let m_text_view_compat__get_compound_drawable_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getCompoundDrawableTintList", b"(Landroid/widget/TextView;)Landroid/content/res/ColorStateList;",
  true,
)

///|
/// Return the tint applied to any compound drawables.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getCompoundDrawableTintList(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_compound_drawable_tint_list(
  text_view : T,
) -> @AndroidContentRes.ColorStateList? {
  let value = m_text_view_compat__get_compound_drawable_tint_list.invoke_static_obj_obj(
    text_view.as_text_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentRes.ColorStateList::from_jobject(obj))
  }
}

///|
let m_text_view_compat__get_compound_drawable_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getCompoundDrawableTintMode", b"(Landroid/widget/TextView;)Landroid/graphics/PorterDuff$Mode;",
  true,
)

///|
/// Return the tint mode applied to any compound drawables.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getCompoundDrawableTintMode(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_compound_drawable_tint_mode(
  text_view : T,
) -> @AndroidGraphics.PorterDuff_Mode? {
  let value = m_text_view_compat__get_compound_drawable_tint_mode.invoke_static_obj_obj(
    text_view.as_text_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.PorterDuff_Mode::from_jobject(obj))
  }
}

///|
let m_text_view_compat__get_compound_drawables_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getCompoundDrawablesRelative", b"(Landroid/widget/TextView;)[Landroid/graphics/drawable/Drawable;",
  true,
)

///|
/// Returns drawables for the start, top, end, and bottom borders from the given text view.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getCompoundDrawablesRelative(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_compound_drawables_relative(
  text_view : T,
) -> @JniRuntime.JObjectArray[@AndroidGraphicsDrawable.Drawable] {
  let value = m_text_view_compat__get_compound_drawables_relative.invoke_static_obj_obj(
    text_view.as_text_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_text_view_compat__get_first_baseline_to_top_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getFirstBaselineToTopHeight", b"(Landroid/widget/TextView;)I",
  true,
)

///|
/// Returns the distance between the first text baseline and the top of this TextView.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getFirstBaselineToTopHeight(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_first_baseline_to_top_height(
  text_view : T,
) -> Int32 {
  let value = m_text_view_compat__get_first_baseline_to_top_height.invoke_static_i32_obj(
    text_view.as_text_view().as_jobject(),
  )
  value
}

///|
let m_text_view_compat__get_last_baseline_to_bottom_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getLastBaselineToBottomHeight", b"(Landroid/widget/TextView;)I",
  true,
)

///|
/// Returns the distance between the last text baseline and the bottom of this TextView.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getLastBaselineToBottomHeight(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_last_baseline_to_bottom_height(
  text_view : T,
) -> Int32 {
  let value = m_text_view_compat__get_last_baseline_to_bottom_height.invoke_static_i32_obj(
    text_view.as_text_view().as_jobject(),
  )
  value
}

///|
let m_text_view_compat__get_max_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getMaxLines", b"(Landroid/widget/TextView;)I",
  true,
)

///|
/// Returns the maximum number of lines displayed in the given TextView, or -1 if the maximum height was set in pixels instead.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getMaxLines(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_max_lines(
  text_view : T,
) -> Int32 {
  let value = m_text_view_compat__get_max_lines.invoke_static_i32_obj(
    text_view.as_text_view().as_jobject(),
  )
  value
}

///|
let m_text_view_compat__get_min_lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getMinLines", b"(Landroid/widget/TextView;)I",
  true,
)

///|
/// Returns the minimum number of lines displayed in the given TextView, or -1 if the minimum height was set in pixels instead.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getMinLines(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_min_lines(
  text_view : T,
) -> Int32 {
  let value = m_text_view_compat__get_min_lines.invoke_static_i32_obj(
    text_view.as_text_view().as_jobject(),
  )
  value
}

///|
let m_text_view_compat__get_text_metrics_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"getTextMetricsParams", b"(Landroid/widget/TextView;)Landroidx/core/text/PrecomputedTextCompat$Params;",
  true,
)

///|
/// Gets the parameters for text layout precomputation, for use with `PrecomputedTextCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#getTextMetricsParams(android.widget.TextView)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::get_text_metrics_params(
  text_view : T,
) -> @AndroidxCoreText.PrecomputedTextCompat_Params {
  let value = m_text_view_compat__get_text_metrics_params.invoke_static_obj_obj(
    text_view.as_text_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreText.PrecomputedTextCompat_Params::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxCoreText.PrecomputedTextCompat_Params::from_jobject(obj)
  }
}

///|
let m_text_view_compat__set_auto_size_text_type_uniform_with_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setAutoSizeTextTypeUniformWithConfiguration",
  b"(Landroid/widget/TextView;IIII)V", true,
)

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setAutoSizeTextTypeUniformWithConfiguration(android.widget.TextView,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::set_auto_size_text_type_uniform_with_configuration(
  text_view : T,
  auto_size_min_text_size : Int32,
  auto_size_max_text_size : Int32,
  auto_size_step_granularity : Int32,
  unit : Int32,
) -> Unit {
  let args = m_text_view_compat__set_auto_size_text_type_uniform_with_configuration.borrow_args(
    5,
  )
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, auto_size_min_text_size)
  args.set_i32(2, auto_size_max_text_size)
  args.set_i32(3, auto_size_step_granularity)
  args.set_i32(4, unit)
  m_text_view_compat__set_auto_size_text_type_uniform_with_configuration.invoke_static_void(
    args,
  )
  m_text_view_compat__set_auto_size_text_type_uniform_with_configuration.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_text_view_compat__set_auto_size_text_type_uniform_with_preset_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setAutoSizeTextTypeUniformWithPresetSizes",
  b"(Landroid/widget/TextView;[II)V", true,
)

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setAutoSizeTextTypeUniformWithPresetSizes(android.widget.TextView,%20int[],%20int)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::set_auto_size_text_type_uniform_with_preset_sizes(
  text_view : T,
  preset_sizes : @JniRuntime.JIntArray,
  unit : Int32,
) -> Unit {
  let args = m_text_view_compat__set_auto_size_text_type_uniform_with_preset_sizes.borrow_args(
    3,
  )
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = preset_sizes.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, unit)
  m_text_view_compat__set_auto_size_text_type_uniform_with_preset_sizes.invoke_static_void(
    args,
  )
  m_text_view_compat__set_auto_size_text_type_uniform_with_preset_sizes.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_text_view_compat__set_auto_size_text_type_with_defaults : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setAutoSizeTextTypeWithDefaults", b"(Landroid/widget/TextView;I)V",
  true,
)

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds by using the default auto-size configuration.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setAutoSizeTextTypeWithDefaults(android.widget.TextView,%20int)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::set_auto_size_text_type_with_defaults(
  text_view : T,
  auto_size_text_type : Int32,
) -> Unit {
  let args = m_text_view_compat__set_auto_size_text_type_with_defaults.borrow_args(
    2,
  )
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, auto_size_text_type)
  m_text_view_compat__set_auto_size_text_type_with_defaults.invoke_static_void(
    args,
  )
  m_text_view_compat__set_auto_size_text_type_with_defaults.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_text_view_compat__set_compound_drawable_tint_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setCompoundDrawableTintList", b"(Landroid/widget/TextView;Landroid/content/res/ColorStateList;)V",
  true,
)

///|
/// Applies a tint to any compound drawables.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setCompoundDrawableTintList(android.widget.TextView,%20android.content.res.ColorStateList)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidContentRes.IsColorStateList] TextViewCompat::set_compound_drawable_tint_list(
  text_view : T0,
  tint : T1?,
) -> Unit {
  let args = m_text_view_compat__set_compound_drawable_tint_list.borrow_args(2)
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match tint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_color_state_list().as_jobject()
  }
  args.set_obj(1, held1)
  m_text_view_compat__set_compound_drawable_tint_list.invoke_static_void(args)
  m_text_view_compat__set_compound_drawable_tint_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_text_view_compat__set_compound_drawable_tint_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setCompoundDrawableTintMode", b"(Landroid/widget/TextView;Landroid/graphics/PorterDuff$Mode;)V",
  true,
)

///|
/// Applies a tint mode to any compound drawables.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setCompoundDrawableTintMode(android.widget.TextView,%20android.graphics.PorterDuff.Mode)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidGraphics.IsPorterDuff_Mode] TextViewCompat::set_compound_drawable_tint_mode(
  text_view : T0,
  tint_mode : T1?,
) -> Unit {
  let args = m_text_view_compat__set_compound_drawable_tint_mode.borrow_args(2)
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match tint_mode {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_porter_duff_mode().as_jobject()
  }
  args.set_obj(1, held1)
  m_text_view_compat__set_compound_drawable_tint_mode.invoke_static_void(args)
  m_text_view_compat__set_compound_drawable_tint_mode.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_text_view_compat__set_compound_drawables_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setCompoundDrawablesRelative", b"(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V",
  true,
)

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setCompoundDrawablesRelative(android.widget.TextView,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
  T4 : @AndroidGraphicsDrawable.IsDrawable,
] TextViewCompat::set_compound_drawables_relative(
  text_view : T0,
  start : T1?,
  top : T2?,
  end : T3?,
  bottom : T4?,
) -> Unit {
  let args = m_text_view_compat__set_compound_drawables_relative.borrow_args(5)
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match start {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match top {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match end {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match bottom {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(4, held4)
  m_text_view_compat__set_compound_drawables_relative.invoke_static_void(args)
  m_text_view_compat__set_compound_drawables_relative.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_text_view_compat__set_compound_drawables_relative_with_intrinsic_bounds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setCompoundDrawablesRelativeWithIntrinsicBounds",
  b"(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V",
  true,
)

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setCompoundDrawablesRelativeWithIntrinsicBounds(android.widget.TextView,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable,%20android.graphics.drawable.Drawable)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidGraphicsDrawable.IsDrawable,
  T2 : @AndroidGraphicsDrawable.IsDrawable,
  T3 : @AndroidGraphicsDrawable.IsDrawable,
  T4 : @AndroidGraphicsDrawable.IsDrawable,
] TextViewCompat::set_compound_drawables_relative_with_intrinsic_bounds(
  text_view : T0,
  start : T1?,
  top : T2?,
  end : T3?,
  bottom : T4?,
) -> Unit {
  let args = m_text_view_compat__set_compound_drawables_relative_with_intrinsic_bounds.borrow_args(
    5,
  )
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match start {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match top {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match end {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match bottom {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(4, held4)
  m_text_view_compat__set_compound_drawables_relative_with_intrinsic_bounds.invoke_static_void(
    args,
  )
  m_text_view_compat__set_compound_drawables_relative_with_intrinsic_bounds.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_text_view_compat__set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setCompoundDrawablesRelativeWithIntrinsicBounds",
  b"(Landroid/widget/TextView;IIII)V", true,
)

///|
/// Sets the Drawables (if any) to appear to the start of, above, to the end of, and below the text.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setCompoundDrawablesRelativeWithIntrinsicBounds(android.widget.TextView,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int(
  text_view : T,
  start : Int32,
  top : Int32,
  end : Int32,
  bottom : Int32,
) -> Unit {
  let args = m_text_view_compat__set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int.borrow_args(
    5,
  )
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, top)
  args.set_i32(3, end)
  args.set_i32(4, bottom)
  m_text_view_compat__set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int.invoke_static_void(
    args,
  )
  m_text_view_compat__set_compound_drawables_relative_with_intrinsic_bounds_int_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_text_view_compat__set_custom_selection_action_mode_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setCustomSelectionActionModeCallback",
  b"(Landroid/widget/TextView;Landroid/view/ActionMode$Callback;)V", true,
)

///|
/// Sets a selection action mode callback on a TextView.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setCustomSelectionActionModeCallback(android.widget.TextView,%20android.view.ActionMode.Callback)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidView.IsActionMode_Callback] TextViewCompat::set_custom_selection_action_mode_callback(
  text_view : T0,
  callback : T1,
) -> Unit {
  let args = m_text_view_compat__set_custom_selection_action_mode_callback.borrow_args(
    2,
  )
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_action_mode_callback().as_jobject()
  args.set_obj(1, held1)
  m_text_view_compat__set_custom_selection_action_mode_callback.invoke_static_void(
    args,
  )
  m_text_view_compat__set_custom_selection_action_mode_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_text_view_compat__set_first_baseline_to_top_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setFirstBaselineToTopHeight", b"(Landroid/widget/TextView;I)V",
  true,
)

///|
/// Updates the top padding of the TextView so that `firstBaselineToTopHeight` is equal to the distance between the first text baseline and the top of this TextView.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setFirstBaselineToTopHeight(android.widget.TextView,%20int)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::set_first_baseline_to_top_height(
  text_view : T,
  first_baseline_to_top_height : Int32,
) -> Unit {
  let args = m_text_view_compat__set_first_baseline_to_top_height.borrow_args(2)
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, first_baseline_to_top_height)
  m_text_view_compat__set_first_baseline_to_top_height.invoke_static_void(args)
  m_text_view_compat__set_first_baseline_to_top_height.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_text_view_compat__set_last_baseline_to_bottom_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setLastBaselineToBottomHeight", b"(Landroid/widget/TextView;I)V",
  true,
)

///|
/// Updates the bottom padding of the TextView so that `lastBaselineToBottomHeight` is equal to the distance between the last text baseline and the bottom of this TextView.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setLastBaselineToBottomHeight(android.widget.TextView,%20int)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::set_last_baseline_to_bottom_height(
  text_view : T,
  last_baseline_to_bottom_height : Int32,
) -> Unit {
  let args = m_text_view_compat__set_last_baseline_to_bottom_height.borrow_args(
    2,
  )
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, last_baseline_to_bottom_height)
  m_text_view_compat__set_last_baseline_to_bottom_height.invoke_static_void(
    args,
  )
  m_text_view_compat__set_last_baseline_to_bottom_height.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_text_view_compat__set_line_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setLineHeight", b"(Landroid/widget/TextView;I)V",
  true,
)

///|
/// Sets an explicit line height for this TextView.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setLineHeight(android.widget.TextView,%20int)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::set_line_height(
  text_view : T,
  line_height : Int32,
) -> Unit {
  let args = m_text_view_compat__set_line_height.borrow_args(2)
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, line_height)
  m_text_view_compat__set_line_height.invoke_static_void(args)
  m_text_view_compat__set_line_height.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_text_view_compat__set_line_height_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setLineHeight", b"(Landroid/widget/TextView;IF)V",
  true,
)

///|
/// Sets an explicit line height to a given unit and value for the TextView.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setLineHeight(android.widget.TextView,%20int,%20float)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::set_line_height_float(
  text_view : T,
  unit : Int32,
  line_height : Float,
) -> Unit {
  let args = m_text_view_compat__set_line_height_float.borrow_args(3)
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, unit)
  args.set_f32(2, line_height)
  m_text_view_compat__set_line_height_float.invoke_static_void(args)
  m_text_view_compat__set_line_height_float.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_text_view_compat__set_precomputed_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setPrecomputedText", b"(Landroid/widget/TextView;Landroidx/core/text/PrecomputedTextCompat;)V",
  true,
)

///|
/// Sets the PrecomputedTextCompat to the TextView If the given PrecomputeTextCompat is not compatible with textView, throws an IllegalArgumentException.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setPrecomputedText(android.widget.TextView,%20androidx.core.text.PrecomputedTextCompat)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidxCoreText.IsPrecomputedTextCompat,
] TextViewCompat::set_precomputed_text(
  text_view : T0,
  precomputed : T1,
) -> Unit {
  let args = m_text_view_compat__set_precomputed_text.borrow_args(2)
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = precomputed.as_precomputed_text_compat().as_jobject()
  args.set_obj(1, held1)
  m_text_view_compat__set_precomputed_text.invoke_static_void(args)
  m_text_view_compat__set_precomputed_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_text_view_compat__set_text_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setTextAppearance", b"(Landroid/widget/TextView;I)V",
  true,
)

///|
/// Sets the text appearance from the specified style resource.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setTextAppearance(android.widget.TextView,%20int)>
pub fn[T : @AndroidWidget.IsTextView] TextViewCompat::set_text_appearance(
  text_view : T,
  res_id : Int32,
) -> Unit {
  let args = m_text_view_compat__set_text_appearance.borrow_args(2)
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, res_id)
  m_text_view_compat__set_text_appearance.invoke_static_void(args)
  m_text_view_compat__set_text_appearance.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_text_view_compat__set_text_metrics_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"setTextMetricsParams", b"(Landroid/widget/TextView;Landroidx/core/text/PrecomputedTextCompat$Params;)V",
  true,
)

///|
/// Apply the text layout parameter.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#setTextMetricsParams(android.widget.TextView,%20androidx.core.text.PrecomputedTextCompat.Params)>
pub fn[
  T0 : @AndroidWidget.IsTextView,
  T1 : @AndroidxCoreText.IsPrecomputedTextCompat_Params,
] TextViewCompat::set_text_metrics_params(
  text_view : T0,
  params : T1,
) -> Unit {
  let args = m_text_view_compat__set_text_metrics_params.borrow_args(2)
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = params.as_precomputed_text_compat_params().as_jobject()
  args.set_obj(1, held1)
  m_text_view_compat__set_text_metrics_params.invoke_static_void(args)
  m_text_view_compat__set_text_metrics_params.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_text_view_compat__unwrap_custom_selection_action_mode_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"unwrapCustomSelectionActionModeCallback",
  b"(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode$Callback;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#unwrapCustomSelectionActionModeCallback(android.view.ActionMode.Callback)>
pub fn[T : @AndroidView.IsActionMode_Callback] TextViewCompat::unwrap_custom_selection_action_mode_callback(
  callback : T?,
) -> @AndroidView.ActionMode_Callback? {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_action_mode_callback().as_jobject()
  }
  let value = m_text_view_compat__unwrap_custom_selection_action_mode_callback.invoke_static_obj_obj(
    held0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ActionMode_Callback::from_jobject(obj))
  }
}

///|
let m_text_view_compat__wrap_custom_selection_action_mode_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/TextViewCompat", b"wrapCustomSelectionActionModeCallback",
  b"(Landroid/widget/TextView;Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode$Callback;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/TextViewCompat#wrapCustomSelectionActionModeCallback(android.widget.TextView,%20android.view.ActionMode.Callback)>
pub fn[T0 : @AndroidWidget.IsTextView, T1 : @AndroidView.IsActionMode_Callback] TextViewCompat::wrap_custom_selection_action_mode_callback(
  text_view : T0,
  callback : T1?,
) -> @AndroidView.ActionMode_Callback? {
  let args = m_text_view_compat__wrap_custom_selection_action_mode_callback.borrow_args(
    2,
  )
  let held0 = text_view.as_text_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_action_mode_callback().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_text_view_compat__wrap_custom_selection_action_mode_callback.invoke_static_obj(
    args,
  )
  m_text_view_compat__wrap_custom_selection_action_mode_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.ActionMode_Callback::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TextViewCompat::cast(
  obj : T,
) -> TextViewCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
