///|
/// A `ViewGroup.LayoutParams` implementation for `AppBarLayout`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams>
/// java: com.google.android.material.appbar.AppBarLayout$LayoutParams
pub struct AppBarLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LayoutParams with fn from_jobject(
  obj,
) {
  AppBarLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppBarLayout_LayoutParams with fn static_class_name() {
  Some(b"com/google/android/material/appbar/AppBarLayout$LayoutParams")
}

///|
pub impl Eq for AppBarLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppBarLayout_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppBarLayout_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppBarLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppBarLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend AppBarLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend AppBarLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for AppBarLayout_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppBarLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppBarLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppBarLayout_LayoutParams {
  fn as_app_bar_layout_layout_params(Self) -> AppBarLayout_LayoutParams
}

///|
pub impl IsAppBarLayout_LayoutParams for AppBarLayout_LayoutParams with fn as_app_bar_layout_layout_params(
  self,
) {
  self
}

///|
pub extend AppBarLayout_LayoutParams with IsAppBarLayout_LayoutParams::{
  as_app_bar_layout_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for AppBarLayout_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend AppBarLayout_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for AppBarLayout_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend AppBarLayout_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl @AndroidWidget.IsLinearLayout_LayoutParams for AppBarLayout_LayoutParams with fn as_linear_layout_layout_params(
  self,
) {
  @AndroidWidget.LinearLayout_LayoutParams::from_jobject(self.0)
}

///|
pub extend AppBarLayout_LayoutParams with @AndroidWidget.IsLinearLayout_LayoutParams::{
  as_linear_layout_layout_params,
}

///|
pub impl @JavaLang.IsObject for AppBarLayout_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppBarLayout_LayoutParams with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#SCROLL_EFFECT_COMPRESS>
pub const AppBarLayout_LayoutParams_SCROLL_EFFECT_COMPRESS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#SCROLL_EFFECT_NONE>
pub const AppBarLayout_LayoutParams_SCROLL_EFFECT_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#SCROLL_FLAG_ENTER_ALWAYS>
pub const AppBarLayout_LayoutParams_SCROLL_FLAG_ENTER_ALWAYS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#SCROLL_FLAG_ENTER_ALWAYS_COLLAPSED>
pub const AppBarLayout_LayoutParams_SCROLL_FLAG_ENTER_ALWAYS_COLLAPSED : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#SCROLL_FLAG_EXIT_UNTIL_COLLAPSED>
pub const AppBarLayout_LayoutParams_SCROLL_FLAG_EXIT_UNTIL_COLLAPSED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#SCROLL_FLAG_NO_SCROLL>
pub const AppBarLayout_LayoutParams_SCROLL_FLAG_NO_SCROLL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#SCROLL_FLAG_SCROLL>
pub const AppBarLayout_LayoutParams_SCROLL_FLAG_SCROLL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#SCROLL_FLAG_SNAP>
pub const AppBarLayout_LayoutParams_SCROLL_FLAG_SNAP : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#SCROLL_FLAG_SNAP_MARGINS>
pub const AppBarLayout_LayoutParams_SCROLL_FLAG_SNAP_MARGINS : Int32 = 32

///|
let m_app_bar_layout_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] AppBarLayout_LayoutParams::new(
  p : T,
) -> AppBarLayout_LayoutParams {
  let made = m_app_bar_layout_layout_params__new.invoke_new_obj(
    p.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => AppBarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_bar_layout_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppBarLayout_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> AppBarLayout_LayoutParams {
  let args = m_app_bar_layout_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_app_bar_layout_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_app_bar_layout_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AppBarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_bar_layout_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"<init>", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#LayoutParams(int,%20int)>
pub fn AppBarLayout_LayoutParams::new_int_int(
  width : Int32,
  height : Int32,
) -> AppBarLayout_LayoutParams {
  let args = m_app_bar_layout_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_app_bar_layout_layout_params__new_int_int.invoke_new(args)
  m_app_bar_layout_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => AppBarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_bar_layout_layout_params__new_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"<init>", b"(IIF)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#LayoutParams(int,%20int,%20float)>
pub fn AppBarLayout_LayoutParams::new_int_int_float(
  width : Int32,
  height : Int32,
  weight : Float,
) -> AppBarLayout_LayoutParams {
  let args = m_app_bar_layout_layout_params__new_int_int_float.borrow_args(3)
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_f32(2, weight)
  let made = m_app_bar_layout_layout_params__new_int_int_float.invoke_new(args)
  m_app_bar_layout_layout_params__new_int_int_float.release_args()
  match made {
    Some(obj) => AppBarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_bar_layout_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"<init>", b"(Landroid/widget/LinearLayout$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#LayoutParams(android.widget.LinearLayout.LayoutParams)>
pub fn[T : @AndroidWidget.IsLinearLayout_LayoutParams] AppBarLayout_LayoutParams::new_layout_params(
  source : T,
) -> AppBarLayout_LayoutParams {
  let made = m_app_bar_layout_layout_params__new_layout_params.invoke_new_obj(
    source.as_linear_layout_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => AppBarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_bar_layout_layout_params__new_layout_params_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"<init>", b"(Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#LayoutParams(com.google.android.material.appbar.AppBarLayout.LayoutParams)>
pub fn[T : IsAppBarLayout_LayoutParams] AppBarLayout_LayoutParams::new_layout_params_void(
  source : T,
) -> AppBarLayout_LayoutParams {
  let made = m_app_bar_layout_layout_params__new_layout_params_void.invoke_new_obj(
    source.as_app_bar_layout_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => AppBarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_bar_layout_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$MarginLayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#LayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] AppBarLayout_LayoutParams::new_margin_layout_params(
  source : T,
) -> AppBarLayout_LayoutParams {
  let made = m_app_bar_layout_layout_params__new_margin_layout_params.invoke_new_obj(
    source.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => AppBarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppBarLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_app_bar_layout_layout_params__scroll_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"getScrollEffect",
  b"()Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;", false,
)

///|
/// Get the scroll effect to be applied when the AppBarLayout's offset changes
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#getScrollEffect()>
pub fn AppBarLayout_LayoutParams::scroll_effect(
  self : AppBarLayout_LayoutParams,
) -> AppBarLayout_ChildScrollEffect? {
  let value = m_app_bar_layout_layout_params__scroll_effect.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AppBarLayout_ChildScrollEffect::from_jobject(obj))
  }
}

///|
let m_app_bar_layout_layout_params__scroll_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"getScrollFlags",
  b"()I", false,
)

///|
/// Returns the scrolling flags.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#getScrollFlags()>
pub fn AppBarLayout_LayoutParams::scroll_flags(
  self : AppBarLayout_LayoutParams,
) -> Int32 {
  let value = m_app_bar_layout_layout_params__scroll_flags.invoke_i32_0(self.0)
  value
}

///|
let m_app_bar_layout_layout_params__scroll_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"getScrollInterpolator",
  b"()Landroid/view/animation/Interpolator;", false,
)

///|
/// Returns the `Interpolator` being used for scrolling the view associated with this `LayoutParams`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#getScrollInterpolator()>
pub fn AppBarLayout_LayoutParams::scroll_interpolator(
  self : AppBarLayout_LayoutParams,
) -> @AndroidViewAnimation.Interpolator? {
  let value = m_app_bar_layout_layout_params__scroll_interpolator.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidViewAnimation.Interpolator::from_jobject(obj))
  }
}

///|
let m_app_bar_layout_layout_params__set_scroll_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"setScrollEffect",
  b"(Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;)V", false,
)

///|
/// Set the scroll effect to be applied when the AppBarLayout's offset changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#setScrollEffect(com.google.android.material.appbar.AppBarLayout.ChildScrollEffect)>
pub fn[T : IsAppBarLayout_ChildScrollEffect] AppBarLayout_LayoutParams::set_scroll_effect(
  self : AppBarLayout_LayoutParams,
  scroll_effect : T?,
) -> Unit {
  let held0 = match scroll_effect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_app_bar_layout_child_scroll_effect().as_jobject()
  }
  m_app_bar_layout_layout_params__set_scroll_effect.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_app_bar_layout_layout_params__set_scroll_effect_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"setScrollEffect",
  b"(I)V", false,
)

///|
/// Set the scroll effect to be applied when the AppBarLayout's offset changes.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#setScrollEffect(int)>
pub fn AppBarLayout_LayoutParams::set_scroll_effect_int(
  self : AppBarLayout_LayoutParams,
  scroll_effect : Int32,
) -> Unit {
  m_app_bar_layout_layout_params__set_scroll_effect_int.invoke_void_i32(
    self.0,
    scroll_effect,
  )
}

///|
let m_app_bar_layout_layout_params__set_scroll_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"setScrollFlags",
  b"(I)V", false,
)

///|
/// Set the scrolling flags.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#setScrollFlags(int)>
pub fn AppBarLayout_LayoutParams::set_scroll_flags(
  self : AppBarLayout_LayoutParams,
  flags : Int32,
) -> Unit {
  m_app_bar_layout_layout_params__set_scroll_flags.invoke_void_i32(
    self.0,
    flags,
  )
}

///|
let m_app_bar_layout_layout_params__set_scroll_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/AppBarLayout$LayoutParams", b"setScrollInterpolator",
  b"(Landroid/view/animation/Interpolator;)V", false,
)

///|
/// Set the interpolator to when scrolling the view associated with this `LayoutParams`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/AppBarLayout.LayoutParams#setScrollInterpolator(android.view.animation.Interpolator)>
pub fn[T : @AndroidViewAnimation.IsInterpolator] AppBarLayout_LayoutParams::set_scroll_interpolator(
  self : AppBarLayout_LayoutParams,
  interpolator : T,
) -> Unit {
  m_app_bar_layout_layout_params__set_scroll_interpolator.invoke_void_obj(
    self.0,
    interpolator.as_interpolator().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AppBarLayout_LayoutParams::cast(
  obj : T,
) -> AppBarLayout_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#debug(java.lang.String)>
pub fn AppBarLayout_LayoutParams::debug(
  self : AppBarLayout_LayoutParams,
  output_ : String,
) -> String? {
  self.as_linear_layout_layout_params().debug(output_)
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn AppBarLayout_LayoutParams::set_margins(
  self : AppBarLayout_LayoutParams,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_margins(left, top, right, bottom)
}

///|
/// Sets the relative start margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginStart(int)>
pub fn AppBarLayout_LayoutParams::set_margin_start(
  self : AppBarLayout_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn AppBarLayout_LayoutParams::margin_start(
  self : AppBarLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn AppBarLayout_LayoutParams::set_margin_end(
  self : AppBarLayout_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn AppBarLayout_LayoutParams::margin_end(
  self : AppBarLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn AppBarLayout_LayoutParams::is_margin_relative(
  self : AppBarLayout_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn AppBarLayout_LayoutParams::set_layout_direction(
  self : AppBarLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn AppBarLayout_LayoutParams::layout_direction(
  self : AppBarLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn AppBarLayout_LayoutParams::resolve_layout_direction(
  self : AppBarLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] AppBarLayout_LayoutParams::set_base_attributes(
  self : AppBarLayout_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
