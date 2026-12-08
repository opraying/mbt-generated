///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams>
/// java: com.google.android.material.appbar.CollapsingToolbarLayout$LayoutParams
pub struct CollapsingToolbarLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_LayoutParams with fn from_jobject(
  obj,
) {
  CollapsingToolbarLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for CollapsingToolbarLayout_LayoutParams with fn static_class_name() {
  Some(
    b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams",
  )
}

///|
pub impl Eq for CollapsingToolbarLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CollapsingToolbarLayout_LayoutParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CollapsingToolbarLayout_LayoutParams with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CollapsingToolbarLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CollapsingToolbarLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend CollapsingToolbarLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend CollapsingToolbarLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for CollapsingToolbarLayout_LayoutParams with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CollapsingToolbarLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CollapsingToolbarLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsCollapsingToolbarLayout_LayoutParams {
  fn as_collapsing_toolbar_layout_layout_params(Self) -> CollapsingToolbarLayout_LayoutParams
}

///|
pub impl IsCollapsingToolbarLayout_LayoutParams for CollapsingToolbarLayout_LayoutParams with fn as_collapsing_toolbar_layout_layout_params(
  self,
) {
  self
}

///|
pub extend CollapsingToolbarLayout_LayoutParams with IsCollapsingToolbarLayout_LayoutParams::{
  as_collapsing_toolbar_layout_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for CollapsingToolbarLayout_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for CollapsingToolbarLayout_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl @AndroidWidget.IsFrameLayout_LayoutParams for CollapsingToolbarLayout_LayoutParams with fn as_frame_layout_layout_params(
  self,
) {
  @AndroidWidget.FrameLayout_LayoutParams::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout_LayoutParams with @AndroidWidget.IsFrameLayout_LayoutParams::{
  as_frame_layout_layout_params,
}

///|
pub impl @JavaLang.IsObject for CollapsingToolbarLayout_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CollapsingToolbarLayout_LayoutParams with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#COLLAPSE_MODE_OFF>
pub const CollapsingToolbarLayout_LayoutParams_COLLAPSE_MODE_OFF : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#COLLAPSE_MODE_PARALLAX>
pub const CollapsingToolbarLayout_LayoutParams_COLLAPSE_MODE_PARALLAX : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#COLLAPSE_MODE_PIN>
pub const CollapsingToolbarLayout_LayoutParams_COLLAPSE_MODE_PIN : Int32 = 1

///|
let m_collapsing_toolbar_layout_layout_params__collapse_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams", b"getCollapseMode",
  b"()I", false,
)

///|
/// Returns the requested collapse mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#getCollapseMode()>
pub fn CollapsingToolbarLayout_LayoutParams::collapse_mode(
  self : CollapsingToolbarLayout_LayoutParams,
) -> Int32 {
  let value = m_collapsing_toolbar_layout_layout_params__collapse_mode.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams", b"<init>",
  b"(Landroid/view/ViewGroup$LayoutParams;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] CollapsingToolbarLayout_LayoutParams::new(
  p : T,
) -> CollapsingToolbarLayout_LayoutParams {
  let made = m_collapsing_toolbar_layout_layout_params__new.invoke_new_obj(
    p.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => CollapsingToolbarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CollapsingToolbarLayout_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_collapsing_toolbar_layout_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams", b"<init>",
  b"(Landroid/content/Context;Landroid/util/AttributeSet;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] CollapsingToolbarLayout_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> CollapsingToolbarLayout_LayoutParams {
  let args = m_collapsing_toolbar_layout_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_collapsing_toolbar_layout_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_collapsing_toolbar_layout_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CollapsingToolbarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CollapsingToolbarLayout_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_collapsing_toolbar_layout_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams", b"<init>",
  b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#LayoutParams(int,%20int)>
pub fn CollapsingToolbarLayout_LayoutParams::new_int_int(
  width : Int32,
  height : Int32,
) -> CollapsingToolbarLayout_LayoutParams {
  let args = m_collapsing_toolbar_layout_layout_params__new_int_int.borrow_args(
    2,
  )
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_collapsing_toolbar_layout_layout_params__new_int_int.invoke_new(
    args,
  )
  m_collapsing_toolbar_layout_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => CollapsingToolbarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CollapsingToolbarLayout_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_collapsing_toolbar_layout_layout_params__new_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams", b"<init>",
  b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#LayoutParams(int,%20int,%20int)>
pub fn CollapsingToolbarLayout_LayoutParams::new_int_int_int(
  width : Int32,
  height : Int32,
  gravity : Int32,
) -> CollapsingToolbarLayout_LayoutParams {
  let args = m_collapsing_toolbar_layout_layout_params__new_int_int_int.borrow_args(
    3,
  )
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, gravity)
  let made = m_collapsing_toolbar_layout_layout_params__new_int_int_int.invoke_new(
    args,
  )
  m_collapsing_toolbar_layout_layout_params__new_int_int_int.release_args()
  match made {
    Some(obj) => CollapsingToolbarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CollapsingToolbarLayout_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_collapsing_toolbar_layout_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams", b"<init>",
  b"(Landroid/widget/FrameLayout$LayoutParams;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#LayoutParams(android.widget.FrameLayout.LayoutParams)>
pub fn[T : @AndroidWidget.IsFrameLayout_LayoutParams] CollapsingToolbarLayout_LayoutParams::new_layout_params(
  source : T,
) -> CollapsingToolbarLayout_LayoutParams {
  let made = m_collapsing_toolbar_layout_layout_params__new_layout_params.invoke_new_obj(
    source.as_frame_layout_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => CollapsingToolbarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CollapsingToolbarLayout_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_collapsing_toolbar_layout_layout_params__new_layout_params_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams", b"<init>",
  b"(Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#LayoutParams(com.google.android.material.appbar.CollapsingToolbarLayout.LayoutParams)>
pub fn[T : IsCollapsingToolbarLayout_LayoutParams] CollapsingToolbarLayout_LayoutParams::new_layout_params_void(
  source : T,
) -> CollapsingToolbarLayout_LayoutParams {
  let made = m_collapsing_toolbar_layout_layout_params__new_layout_params_void.invoke_new_obj(
    source.as_collapsing_toolbar_layout_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => CollapsingToolbarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CollapsingToolbarLayout_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_collapsing_toolbar_layout_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams", b"<init>",
  b"(Landroid/view/ViewGroup$MarginLayoutParams;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#LayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] CollapsingToolbarLayout_LayoutParams::new_margin_layout_params(
  source : T,
) -> CollapsingToolbarLayout_LayoutParams {
  let made = m_collapsing_toolbar_layout_layout_params__new_margin_layout_params.invoke_new_obj(
    source.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => CollapsingToolbarLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CollapsingToolbarLayout_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_collapsing_toolbar_layout_layout_params__parallax_multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams", b"getParallaxMultiplier",
  b"()F", false,
)

///|
/// Returns the parallax scroll multiplier used in conjunction with #COLLAPSE_MODE_PARALLAX}.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#getParallaxMultiplier()>
pub fn CollapsingToolbarLayout_LayoutParams::parallax_multiplier(
  self : CollapsingToolbarLayout_LayoutParams,
) -> Float {
  let value = m_collapsing_toolbar_layout_layout_params__parallax_multiplier.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_collapsing_toolbar_layout_layout_params__set_collapse_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams", b"setCollapseMode",
  b"(I)V", false,
)

///|
/// Set the collapse mode.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#setCollapseMode(int)>
pub fn CollapsingToolbarLayout_LayoutParams::set_collapse_mode(
  self : CollapsingToolbarLayout_LayoutParams,
  collapse_mode : Int32,
) -> Unit {
  m_collapsing_toolbar_layout_layout_params__set_collapse_mode.invoke_void_i32(
    self.0,
    collapse_mode,
  )
}

///|
let m_collapsing_toolbar_layout_layout_params__set_parallax_multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams", b"setParallaxMultiplier",
  b"(F)V", false,
)

///|
/// Set the parallax scroll multiplier used in conjunction with `#COLLAPSE_MODE_PARALLAX`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/appbar/CollapsingToolbarLayout.LayoutParams#setParallaxMultiplier(float)>
pub fn CollapsingToolbarLayout_LayoutParams::set_parallax_multiplier(
  self : CollapsingToolbarLayout_LayoutParams,
  multiplier : Float,
) -> Unit {
  m_collapsing_toolbar_layout_layout_params__set_parallax_multiplier.invoke_void_f32(
    self.0,
    multiplier,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CollapsingToolbarLayout_LayoutParams::cast(
  obj : T,
) -> CollapsingToolbarLayout_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn CollapsingToolbarLayout_LayoutParams::set_margins(
  self : CollapsingToolbarLayout_LayoutParams,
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
pub fn CollapsingToolbarLayout_LayoutParams::set_margin_start(
  self : CollapsingToolbarLayout_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn CollapsingToolbarLayout_LayoutParams::margin_start(
  self : CollapsingToolbarLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn CollapsingToolbarLayout_LayoutParams::set_margin_end(
  self : CollapsingToolbarLayout_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn CollapsingToolbarLayout_LayoutParams::margin_end(
  self : CollapsingToolbarLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn CollapsingToolbarLayout_LayoutParams::is_margin_relative(
  self : CollapsingToolbarLayout_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn CollapsingToolbarLayout_LayoutParams::set_layout_direction(
  self : CollapsingToolbarLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn CollapsingToolbarLayout_LayoutParams::layout_direction(
  self : CollapsingToolbarLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn CollapsingToolbarLayout_LayoutParams::resolve_layout_direction(
  self : CollapsingToolbarLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] CollapsingToolbarLayout_LayoutParams::set_base_attributes(
  self : CollapsingToolbarLayout_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
