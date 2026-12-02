/// Interface which allows a `android.widget.TextView` to receive background auto-sizing calls from `TextViewCompat` when running on API v26 devices or lower.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView>
/// java: androidx.core.widget.AutoSizeableTextView
pub struct AutoSizeableTextView(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AutoSizeableTextView with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AutoSizeableTextView with from_jobject(obj) {
  AutoSizeableTextView(obj)
}

pub impl @JniRuntime.JavaObject for AutoSizeableTextView with static_class_name() {
  Some(b"androidx/core/widget/AutoSizeableTextView")
}

pub impl Eq for AutoSizeableTextView with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AutoSizeableTextView with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AutoSizeableTextView with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AutoSizeableTextView with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AutoSizeableTextView with Eq::{equal, not_equal}

pub extend AutoSizeableTextView with Hash::{hash_combine, hash}

pub extend AutoSizeableTextView with Show::{output, to_string}

pub impl @debug.Debug for AutoSizeableTextView with to_repr(self) {
  @debug.Repr::opaque_("AutoSizeableTextView", @debug.Repr::literal(self.0.to_string()))
}

pub extend AutoSizeableTextView with @debug.Debug::{to_repr}

pub(open) trait IsAutoSizeableTextView {
  as_auto_sizeable_text_view(Self) -> AutoSizeableTextView
}

pub impl IsAutoSizeableTextView for AutoSizeableTextView with as_auto_sizeable_text_view(self) {
  self
}

pub extend AutoSizeableTextView with IsAutoSizeableTextView::{as_auto_sizeable_text_view}

pub impl @JavaLang.IsObject for AutoSizeableTextView with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend AutoSizeableTextView with @JavaLang.IsObject::{as_object}

let f_auto_sizeable_text_view__platform_supports_autosize : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/core/widget/AutoSizeableTextView", b"PLATFORM_SUPPORTS_AUTOSIZE", b"Z", true)
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#PLATFORM_SUPPORTS_AUTOSIZE>
pub fn AutoSizeableTextView::get_platform_supports_autosize() -> Bool {
  f_auto_sizeable_text_view__platform_supports_autosize.get_static_bool()
}

let m_auto_sizeable_text_view__auto_size_max_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/widget/AutoSizeableTextView", b"getAutoSizeMaxTextSize", b"()I", false)
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#getAutoSizeMaxTextSize()>
pub fn AutoSizeableTextView::auto_size_max_text_size(self : AutoSizeableTextView) -> Int {
  let value = m_auto_sizeable_text_view__auto_size_max_text_size.invoke_i32_0(self.0)
  value
}

let m_auto_sizeable_text_view__auto_size_min_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/widget/AutoSizeableTextView", b"getAutoSizeMinTextSize", b"()I", false)
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#getAutoSizeMinTextSize()>
pub fn AutoSizeableTextView::auto_size_min_text_size(self : AutoSizeableTextView) -> Int {
  let value = m_auto_sizeable_text_view__auto_size_min_text_size.invoke_i32_0(self.0)
  value
}

let m_auto_sizeable_text_view__auto_size_step_granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/widget/AutoSizeableTextView", b"getAutoSizeStepGranularity", b"()I", false)
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#getAutoSizeStepGranularity()>
pub fn AutoSizeableTextView::auto_size_step_granularity(self : AutoSizeableTextView) -> Int {
  let value = m_auto_sizeable_text_view__auto_size_step_granularity.invoke_i32_0(self.0)
  value
}

let m_auto_sizeable_text_view__auto_size_text_available_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/widget/AutoSizeableTextView", b"getAutoSizeTextAvailableSizes", b"()[I", false)
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#getAutoSizeTextAvailableSizes()>
pub fn AutoSizeableTextView::auto_size_text_available_sizes(self : AutoSizeableTextView) -> @JniRuntime.JIntArray? {
  let value = m_auto_sizeable_text_view__auto_size_text_available_sizes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

let m_auto_sizeable_text_view__auto_size_text_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/widget/AutoSizeableTextView", b"getAutoSizeTextType", b"()I", false)
/// Returns the type of auto-size set for this widget.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#getAutoSizeTextType()>
pub fn AutoSizeableTextView::auto_size_text_type(self : AutoSizeableTextView) -> Int {
  let value = m_auto_sizeable_text_view__auto_size_text_type.invoke_i32_0(self.0)
  value
}

let m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/widget/AutoSizeableTextView", b"setAutoSizeTextTypeUniformWithConfiguration", b"(IIII)V", false)
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#setAutoSizeTextTypeUniformWithConfiguration(int,%20int,%20int,%20int)>
pub fn AutoSizeableTextView::set_auto_size_text_type_uniform_with_configuration(self : AutoSizeableTextView, auto_size_min_text_size : Int, auto_size_max_text_size : Int, auto_size_step_granularity : Int, unit : Int) -> Unit {
  let args = m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_configuration.borrow_args(4)
  args.set_i32(0, auto_size_min_text_size)
  args.set_i32(1, auto_size_max_text_size)
  args.set_i32(2, auto_size_step_granularity)
  args.set_i32(3, unit)
  m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_configuration.invoke_void(self.0, args)
  m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_configuration.release_args()
}

let m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_preset_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/widget/AutoSizeableTextView", b"setAutoSizeTextTypeUniformWithPresetSizes", b"([II)V", false)
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#setAutoSizeTextTypeUniformWithPresetSizes(int[],%20int)>
pub fn AutoSizeableTextView::set_auto_size_text_type_uniform_with_preset_sizes(self : AutoSizeableTextView, preset_sizes : @JniRuntime.JIntArray, unit : Int) -> Unit {
  let args = m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_preset_sizes.borrow_args(2)
  let held0 = preset_sizes.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, unit)
  m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_preset_sizes.invoke_void(self.0, args)
  m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_preset_sizes.release_args()
  @JniRuntime.keepalive(held0)
}

let m_auto_sizeable_text_view__set_auto_size_text_type_with_defaults : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/widget/AutoSizeableTextView", b"setAutoSizeTextTypeWithDefaults", b"(I)V", false)
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds by using the default auto-size configuration.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#setAutoSizeTextTypeWithDefaults(int)>
pub fn AutoSizeableTextView::set_auto_size_text_type_with_defaults(self : AutoSizeableTextView, auto_size_text_type : Int) -> Unit {
  m_auto_sizeable_text_view__set_auto_size_text_type_with_defaults.invoke_void_i32(self.0, auto_size_text_type)
}

pub fn[T : @JniRuntime.JavaObject] AutoSizeableTextView::cast(obj : T) -> AutoSizeableTextView? {
  @JniRuntime.cast(obj.as_jobject())
}

