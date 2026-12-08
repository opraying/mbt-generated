///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.LayoutParams>
/// java: androidx.appcompat.widget.ActionBarOverlayLayout$LayoutParams
pub struct ActionBarOverlayLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBarOverlayLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBarOverlayLayout_LayoutParams with fn from_jobject(
  obj,
) {
  ActionBarOverlayLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBarOverlayLayout_LayoutParams with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ActionBarOverlayLayout$LayoutParams")
}

///|
pub impl Eq for ActionBarOverlayLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBarOverlayLayout_LayoutParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBarOverlayLayout_LayoutParams with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBarOverlayLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBarOverlayLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend ActionBarOverlayLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend ActionBarOverlayLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBarOverlayLayout_LayoutParams with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActionBarOverlayLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBarOverlayLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBarOverlayLayout_LayoutParams {
  fn as_action_bar_overlay_layout_layout_params(Self) -> ActionBarOverlayLayout_LayoutParams
}

///|
pub impl IsActionBarOverlayLayout_LayoutParams for ActionBarOverlayLayout_LayoutParams with fn as_action_bar_overlay_layout_layout_params(
  self,
) {
  self
}

///|
pub extend ActionBarOverlayLayout_LayoutParams with IsActionBarOverlayLayout_LayoutParams::{
  as_action_bar_overlay_layout_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for ActionBarOverlayLayout_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend ActionBarOverlayLayout_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for ActionBarOverlayLayout_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend ActionBarOverlayLayout_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl @JavaLang.IsObject for ActionBarOverlayLayout_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBarOverlayLayout_LayoutParams with @JavaLang.IsObject::{
  as_object,
}

///|
let m_action_bar_overlay_layout_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionBarOverlayLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] ActionBarOverlayLayout_LayoutParams::new(
  source : T,
) -> ActionBarOverlayLayout_LayoutParams {
  let made = m_action_bar_overlay_layout_layout_params__new.invoke_new_obj(
    source.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => ActionBarOverlayLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBarOverlayLayout_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_action_bar_overlay_layout_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionBarOverlayLayout$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ActionBarOverlayLayout_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> ActionBarOverlayLayout_LayoutParams {
  let args = m_action_bar_overlay_layout_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_action_bar_overlay_layout_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_action_bar_overlay_layout_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ActionBarOverlayLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBarOverlayLayout_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_action_bar_overlay_layout_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionBarOverlayLayout$LayoutParams", b"<init>", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.LayoutParams#LayoutParams(int,%20int)>
pub fn ActionBarOverlayLayout_LayoutParams::new_int_int(
  width : Int32,
  height : Int32,
) -> ActionBarOverlayLayout_LayoutParams {
  let args = m_action_bar_overlay_layout_layout_params__new_int_int.borrow_args(
    2,
  )
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_action_bar_overlay_layout_layout_params__new_int_int.invoke_new(
    args,
  )
  m_action_bar_overlay_layout_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => ActionBarOverlayLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBarOverlayLayout_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_action_bar_overlay_layout_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionBarOverlayLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$MarginLayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionBarOverlayLayout.LayoutParams#LayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] ActionBarOverlayLayout_LayoutParams::new_margin_layout_params(
  source : T,
) -> ActionBarOverlayLayout_LayoutParams {
  let made = m_action_bar_overlay_layout_layout_params__new_margin_layout_params.invoke_new_obj(
    source.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => ActionBarOverlayLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionBarOverlayLayout_LayoutParams::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBarOverlayLayout_LayoutParams::cast(
  obj : T,
) -> ActionBarOverlayLayout_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn ActionBarOverlayLayout_LayoutParams::set_margins(
  self : ActionBarOverlayLayout_LayoutParams,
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
pub fn ActionBarOverlayLayout_LayoutParams::set_margin_start(
  self : ActionBarOverlayLayout_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn ActionBarOverlayLayout_LayoutParams::margin_start(
  self : ActionBarOverlayLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn ActionBarOverlayLayout_LayoutParams::set_margin_end(
  self : ActionBarOverlayLayout_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn ActionBarOverlayLayout_LayoutParams::margin_end(
  self : ActionBarOverlayLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn ActionBarOverlayLayout_LayoutParams::is_margin_relative(
  self : ActionBarOverlayLayout_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn ActionBarOverlayLayout_LayoutParams::set_layout_direction(
  self : ActionBarOverlayLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn ActionBarOverlayLayout_LayoutParams::layout_direction(
  self : ActionBarOverlayLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn ActionBarOverlayLayout_LayoutParams::resolve_layout_direction(
  self : ActionBarOverlayLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] ActionBarOverlayLayout_LayoutParams::set_base_attributes(
  self : ActionBarOverlayLayout_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
