///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.LayoutParams>
/// java: androidx.appcompat.widget.ActionMenuView$LayoutParams
pub struct ActionMenuView_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionMenuView_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionMenuView_LayoutParams with fn from_jobject(
  obj,
) {
  ActionMenuView_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionMenuView_LayoutParams with fn static_class_name() {
  Some(b"androidx/appcompat/widget/ActionMenuView$LayoutParams")
}

///|
pub impl Eq for ActionMenuView_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionMenuView_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionMenuView_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionMenuView_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionMenuView_LayoutParams with Eq::{equal, not_equal}

///|
pub extend ActionMenuView_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend ActionMenuView_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionMenuView_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionMenuView_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionMenuView_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionMenuView_LayoutParams {
  fn as_action_menu_view_layout_params(Self) -> ActionMenuView_LayoutParams
}

///|
pub impl IsActionMenuView_LayoutParams for ActionMenuView_LayoutParams with fn as_action_menu_view_layout_params(
  self,
) {
  self
}

///|
pub extend ActionMenuView_LayoutParams with IsActionMenuView_LayoutParams::{
  as_action_menu_view_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for ActionMenuView_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend ActionMenuView_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for ActionMenuView_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend ActionMenuView_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl @AndroidWidget.IsLinearLayout_LayoutParams for ActionMenuView_LayoutParams with fn as_linear_layout_layout_params(
  self,
) {
  @AndroidWidget.LinearLayout_LayoutParams::from_jobject(self.0)
}

///|
pub extend ActionMenuView_LayoutParams with @AndroidWidget.IsLinearLayout_LayoutParams::{
  as_linear_layout_layout_params,
}

///|
pub impl IsLinearLayoutCompat_LayoutParams for ActionMenuView_LayoutParams with fn as_linear_layout_compat_layout_params(
  self,
) {
  LinearLayoutCompat_LayoutParams::from_jobject(self.0)
}

///|
pub extend ActionMenuView_LayoutParams with IsLinearLayoutCompat_LayoutParams::{
  as_linear_layout_compat_layout_params,
}

///|
pub impl @JavaLang.IsObject for ActionMenuView_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionMenuView_LayoutParams with @JavaLang.IsObject::{as_object}

///|
let f_action_menu_view_layout_params__cells_used : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/ActionMenuView$LayoutParams", b"cellsUsed", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.LayoutParams#cellsUsed>
pub fn ActionMenuView_LayoutParams::get_cells_used(
  self : ActionMenuView_LayoutParams,
) -> Int32 {
  f_action_menu_view_layout_params__cells_used.get_i32(self.0)
}

///|
pub fn ActionMenuView_LayoutParams::set_cells_used(
  self : ActionMenuView_LayoutParams,
  value : Int32,
) -> Unit {
  f_action_menu_view_layout_params__cells_used.set_i32(self.0, value)
}

///|
let f_action_menu_view_layout_params__expandable : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/ActionMenuView$LayoutParams", b"expandable", b"Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.LayoutParams#expandable>
pub fn ActionMenuView_LayoutParams::get_expandable(
  self : ActionMenuView_LayoutParams,
) -> Bool {
  f_action_menu_view_layout_params__expandable.get_bool(self.0)
}

///|
pub fn ActionMenuView_LayoutParams::set_expandable(
  self : ActionMenuView_LayoutParams,
  value : Bool,
) -> Unit {
  f_action_menu_view_layout_params__expandable.set_bool(self.0, value)
}

///|
let f_action_menu_view_layout_params__extra_pixels : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/ActionMenuView$LayoutParams", b"extraPixels", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.LayoutParams#extraPixels>
pub fn ActionMenuView_LayoutParams::get_extra_pixels(
  self : ActionMenuView_LayoutParams,
) -> Int32 {
  f_action_menu_view_layout_params__extra_pixels.get_i32(self.0)
}

///|
pub fn ActionMenuView_LayoutParams::set_extra_pixels(
  self : ActionMenuView_LayoutParams,
  value : Int32,
) -> Unit {
  f_action_menu_view_layout_params__extra_pixels.set_i32(self.0, value)
}

///|
let f_action_menu_view_layout_params__is_overflow_button : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/ActionMenuView$LayoutParams", b"isOverflowButton",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.LayoutParams#isOverflowButton>
pub fn ActionMenuView_LayoutParams::get_is_overflow_button(
  self : ActionMenuView_LayoutParams,
) -> Bool {
  f_action_menu_view_layout_params__is_overflow_button.get_bool(self.0)
}

///|
pub fn ActionMenuView_LayoutParams::set_is_overflow_button(
  self : ActionMenuView_LayoutParams,
  value : Bool,
) -> Unit {
  f_action_menu_view_layout_params__is_overflow_button.set_bool(self.0, value)
}

///|
let f_action_menu_view_layout_params__prevent_edge_offset : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/appcompat/widget/ActionMenuView$LayoutParams", b"preventEdgeOffset",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.LayoutParams#preventEdgeOffset>
pub fn ActionMenuView_LayoutParams::get_prevent_edge_offset(
  self : ActionMenuView_LayoutParams,
) -> Bool {
  f_action_menu_view_layout_params__prevent_edge_offset.get_bool(self.0)
}

///|
pub fn ActionMenuView_LayoutParams::set_prevent_edge_offset(
  self : ActionMenuView_LayoutParams,
  value : Bool,
) -> Unit {
  f_action_menu_view_layout_params__prevent_edge_offset.set_bool(self.0, value)
}

///|
let m_action_menu_view_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionMenuView$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] ActionMenuView_LayoutParams::new(
  other : T,
) -> ActionMenuView_LayoutParams {
  let made = m_action_menu_view_layout_params__new.invoke_new_obj(
    other.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => ActionMenuView_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionMenuView_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_action_menu_view_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionMenuView$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ActionMenuView_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> ActionMenuView_LayoutParams {
  let args = m_action_menu_view_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_action_menu_view_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_action_menu_view_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ActionMenuView_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionMenuView_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_action_menu_view_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionMenuView$LayoutParams", b"<init>", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.LayoutParams#LayoutParams(int,%20int)>
pub fn ActionMenuView_LayoutParams::new_int_int(
  width : Int32,
  height : Int32,
) -> ActionMenuView_LayoutParams {
  let args = m_action_menu_view_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_action_menu_view_layout_params__new_int_int.invoke_new(args)
  m_action_menu_view_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => ActionMenuView_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionMenuView_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_action_menu_view_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/appcompat/widget/ActionMenuView$LayoutParams", b"<init>", b"(Landroidx/appcompat/widget/ActionMenuView$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/ActionMenuView.LayoutParams#LayoutParams(androidx.appcompat.widget.ActionMenuView.LayoutParams)>
pub fn[T : IsActionMenuView_LayoutParams] ActionMenuView_LayoutParams::new_layout_params(
  other : T,
) -> ActionMenuView_LayoutParams {
  let made = m_action_menu_view_layout_params__new_layout_params.invoke_new_obj(
    other.as_action_menu_view_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => ActionMenuView_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActionMenuView_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionMenuView_LayoutParams::cast(
  obj : T,
) -> ActionMenuView_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#debug(java.lang.String)>
pub fn ActionMenuView_LayoutParams::debug(
  self : ActionMenuView_LayoutParams,
  output_ : String,
) -> String? {
  self.as_linear_layout_layout_params().debug(output_)
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn ActionMenuView_LayoutParams::set_margins(
  self : ActionMenuView_LayoutParams,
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
pub fn ActionMenuView_LayoutParams::set_margin_start(
  self : ActionMenuView_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn ActionMenuView_LayoutParams::margin_start(
  self : ActionMenuView_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn ActionMenuView_LayoutParams::set_margin_end(
  self : ActionMenuView_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn ActionMenuView_LayoutParams::margin_end(
  self : ActionMenuView_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn ActionMenuView_LayoutParams::is_margin_relative(
  self : ActionMenuView_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn ActionMenuView_LayoutParams::set_layout_direction(
  self : ActionMenuView_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn ActionMenuView_LayoutParams::layout_direction(
  self : ActionMenuView_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn ActionMenuView_LayoutParams::resolve_layout_direction(
  self : ActionMenuView_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] ActionMenuView_LayoutParams::set_base_attributes(
  self : ActionMenuView_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
