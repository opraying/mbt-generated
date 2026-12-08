///|
/// Interface which allows a `android.widget.TextView` to receive background auto-sizing calls from `TextViewCompat` when running on API v26 devices or lower.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView>
/// java: androidx.core.widget.AutoSizeableTextView
pub struct AutoSizeableTextView(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AutoSizeableTextView with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AutoSizeableTextView with fn from_jobject(
  obj,
) {
  AutoSizeableTextView(obj)
}

///|
pub impl @JniRuntime.JavaObject for AutoSizeableTextView with fn static_class_name() {
  Some(b"androidx/core/widget/AutoSizeableTextView")
}

///|
pub impl Eq for AutoSizeableTextView with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AutoSizeableTextView with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AutoSizeableTextView with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AutoSizeableTextView with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AutoSizeableTextView with Eq::{equal, not_equal}

///|
pub extend AutoSizeableTextView with Hash::{hash_combine, hash}

///|
pub extend AutoSizeableTextView with Show::{output, to_string}

///|
pub impl @debug.Debug for AutoSizeableTextView with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AutoSizeableTextView",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AutoSizeableTextView with @debug.Debug::{to_repr}

///|
pub(open) trait IsAutoSizeableTextView {
  fn as_auto_sizeable_text_view(Self) -> AutoSizeableTextView
}

///|
pub impl IsAutoSizeableTextView for AutoSizeableTextView with fn as_auto_sizeable_text_view(
  self,
) {
  self
}

///|
pub extend AutoSizeableTextView with IsAutoSizeableTextView::{
  as_auto_sizeable_text_view,
}

///|
pub impl @JavaLang.IsObject for AutoSizeableTextView with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AutoSizeableTextView with @JavaLang.IsObject::{as_object}

///|
let f_auto_sizeable_text_view__platform_supports_autosize : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/core/widget/AutoSizeableTextView", b"PLATFORM_SUPPORTS_AUTOSIZE", b"Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#PLATFORM_SUPPORTS_AUTOSIZE>
pub fn AutoSizeableTextView::get_platform_supports_autosize() -> Bool {
  f_auto_sizeable_text_view__platform_supports_autosize.get_static_bool()
}

///|
let m_auto_sizeable_text_view__auto_size_max_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoSizeableTextView", b"getAutoSizeMaxTextSize", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#getAutoSizeMaxTextSize()>
pub fn AutoSizeableTextView::auto_size_max_text_size(
  self : AutoSizeableTextView,
) -> Int32 {
  let value = m_auto_sizeable_text_view__auto_size_max_text_size.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_auto_sizeable_text_view__auto_size_min_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoSizeableTextView", b"getAutoSizeMinTextSize", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#getAutoSizeMinTextSize()>
pub fn AutoSizeableTextView::auto_size_min_text_size(
  self : AutoSizeableTextView,
) -> Int32 {
  let value = m_auto_sizeable_text_view__auto_size_min_text_size.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_auto_sizeable_text_view__auto_size_step_granularity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoSizeableTextView", b"getAutoSizeStepGranularity", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#getAutoSizeStepGranularity()>
pub fn AutoSizeableTextView::auto_size_step_granularity(
  self : AutoSizeableTextView,
) -> Int32 {
  let value = m_auto_sizeable_text_view__auto_size_step_granularity.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_auto_sizeable_text_view__auto_size_text_available_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoSizeableTextView", b"getAutoSizeTextAvailableSizes",
  b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#getAutoSizeTextAvailableSizes()>
pub fn AutoSizeableTextView::auto_size_text_available_sizes(
  self : AutoSizeableTextView,
) -> @JniRuntime.JIntArray? {
  let value = m_auto_sizeable_text_view__auto_size_text_available_sizes.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_auto_sizeable_text_view__auto_size_text_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoSizeableTextView", b"getAutoSizeTextType", b"()I", false,
)

///|
/// Returns the type of auto-size set for this widget.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#getAutoSizeTextType()>
pub fn AutoSizeableTextView::auto_size_text_type(
  self : AutoSizeableTextView,
) -> Int32 {
  let value = m_auto_sizeable_text_view__auto_size_text_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoSizeableTextView", b"setAutoSizeTextTypeUniformWithConfiguration",
  b"(IIII)V", false,
)

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#setAutoSizeTextTypeUniformWithConfiguration(int,%20int,%20int,%20int)>
pub fn AutoSizeableTextView::set_auto_size_text_type_uniform_with_configuration(
  self : AutoSizeableTextView,
  auto_size_min_text_size : Int32,
  auto_size_max_text_size : Int32,
  auto_size_step_granularity : Int32,
  unit : Int32,
) -> Unit {
  m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_configuration.invoke_void_i32_i32_i32_i32(
    self.0,
    auto_size_min_text_size,
    auto_size_max_text_size,
    auto_size_step_granularity,
    unit,
  )
}

///|
let m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_preset_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoSizeableTextView", b"setAutoSizeTextTypeUniformWithPresetSizes",
  b"([II)V", false,
)

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#setAutoSizeTextTypeUniformWithPresetSizes(int[],%20int)>
pub fn AutoSizeableTextView::set_auto_size_text_type_uniform_with_preset_sizes(
  self : AutoSizeableTextView,
  preset_sizes : @JniRuntime.JIntArray,
  unit : Int32,
) -> Unit {
  m_auto_sizeable_text_view__set_auto_size_text_type_uniform_with_preset_sizes.invoke_void_obj_i32(
    self.0,
    preset_sizes.as_jobject(),
    unit,
  )
}

///|
let m_auto_sizeable_text_view__set_auto_size_text_type_with_defaults : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/widget/AutoSizeableTextView", b"setAutoSizeTextTypeWithDefaults",
  b"(I)V", false,
)

///|
/// Specify whether this widget should automatically scale the text to try to perfectly fit within the layout bounds by using the default auto-size configuration.
/// Docs: <https://developer.android.com/reference/androidx/core/widget/AutoSizeableTextView#setAutoSizeTextTypeWithDefaults(int)>
pub fn AutoSizeableTextView::set_auto_size_text_type_with_defaults(
  self : AutoSizeableTextView,
  auto_size_text_type : Int32,
) -> Unit {
  m_auto_sizeable_text_view__set_auto_size_text_type_with_defaults.invoke_void_i32(
    self.0,
    auto_size_text_type,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AutoSizeableTextView::cast(
  obj : T,
) -> AutoSizeableTextView? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.widget.AutoSizeableTextView`.
pub fn AutoSizeableTextView::implement(
  set_auto_size_text_type_with_defaults? : (Int32) -> Unit raise?,
  set_auto_size_text_type_uniform_with_configuration? : (
    Int32,
    Int32,
    Int32,
    Int32,
  ) -> Unit raise?,
  set_auto_size_text_type_uniform_with_preset_sizes? : (
    @JniRuntime.JIntArray,
    Int32,
  ) -> Unit raise?,
  auto_size_text_type? : () -> Int32 raise?,
  auto_size_step_granularity? : () -> Int32 raise?,
  auto_size_min_text_size? : () -> Int32 raise?,
  auto_size_max_text_size? : () -> Int32 raise?,
  auto_size_text_available_sizes? : () -> @JniRuntime.JIntArray? raise?,
) -> AutoSizeableTextView raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/widget/AutoSizeableTextView"],
    (__sig, __args) => {
      if __sig == "setAutoSizeTextTypeWithDefaults(I)V" && __args.length() >= 1 {
        match set_auto_size_text_type_with_defaults {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else if __sig == "setAutoSizeTextTypeUniformWithConfiguration(IIII)V" &&
        __args.length() >= 4 {
        match set_auto_size_text_type_uniform_with_configuration {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 = @JniRuntime.unbox_int(__args[1])
            let __a2 = @JniRuntime.unbox_int(__args[2])
            let __a3 = @JniRuntime.unbox_int(__args[3])
            __cb(__a0, __a1, __a2, __a3)
            None
          }
        }
      } else if __sig == "setAutoSizeTextTypeUniformWithPresetSizes([II)V" &&
        __args.length() >= 2 {
        match set_auto_size_text_type_uniform_with_preset_sizes {
          None => None
          Some(__cb) => {
            let __a0 : @JniRuntime.JIntArray = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
            }
            let __a1 = @JniRuntime.unbox_int(__args[1])
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "getAutoSizeTextType()I" {
        match auto_size_text_type {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getAutoSizeStepGranularity()I" {
        match auto_size_step_granularity {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getAutoSizeMinTextSize()I" {
        match auto_size_min_text_size {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getAutoSizeMaxTextSize()I" {
        match auto_size_max_text_size {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "getAutoSizeTextAvailableSizes()[I" {
        match auto_size_text_available_sizes {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  AutoSizeableTextView::from_jobject(__proxy)
}
