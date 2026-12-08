///|
/// Per-child layout information for layouts that support margins.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams>
/// java: android.view.ViewGroup$MarginLayoutParams
pub struct ViewGroup_MarginLayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewGroup_MarginLayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewGroup_MarginLayoutParams with fn from_jobject(
  obj,
) {
  ViewGroup_MarginLayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewGroup_MarginLayoutParams with fn static_class_name() {
  Some(b"android/view/ViewGroup$MarginLayoutParams")
}

///|
pub impl Eq for ViewGroup_MarginLayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewGroup_MarginLayoutParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewGroup_MarginLayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewGroup_MarginLayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewGroup_MarginLayoutParams with Eq::{equal, not_equal}

///|
pub extend ViewGroup_MarginLayoutParams with Hash::{hash_combine, hash}

///|
pub extend ViewGroup_MarginLayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewGroup_MarginLayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewGroup_MarginLayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewGroup_MarginLayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewGroup_MarginLayoutParams {
  fn as_view_group_margin_layout_params(Self) -> ViewGroup_MarginLayoutParams
}

///|
pub impl IsViewGroup_MarginLayoutParams for ViewGroup_MarginLayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  self
}

///|
pub extend ViewGroup_MarginLayoutParams with IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl IsViewGroup_LayoutParams for ViewGroup_MarginLayoutParams with fn as_view_group_layout_params(
  self,
) {
  ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend ViewGroup_MarginLayoutParams with IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @JavaLang.IsObject for ViewGroup_MarginLayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewGroup_MarginLayoutParams with @JavaLang.IsObject::{as_object}

///|
let f_view_group_margin_layout_params__bottom_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"bottomMargin", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#bottomMargin>
pub fn ViewGroup_MarginLayoutParams::get_bottom_margin(
  self : ViewGroup_MarginLayoutParams,
) -> Int32 {
  f_view_group_margin_layout_params__bottom_margin.get_i32(self.0)
}

///|
pub fn ViewGroup_MarginLayoutParams::set_bottom_margin(
  self : ViewGroup_MarginLayoutParams,
  value : Int32,
) -> Unit {
  f_view_group_margin_layout_params__bottom_margin.set_i32(self.0, value)
}

///|
let f_view_group_margin_layout_params__left_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"leftMargin", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#leftMargin>
pub fn ViewGroup_MarginLayoutParams::get_left_margin(
  self : ViewGroup_MarginLayoutParams,
) -> Int32 {
  f_view_group_margin_layout_params__left_margin.get_i32(self.0)
}

///|
pub fn ViewGroup_MarginLayoutParams::set_left_margin(
  self : ViewGroup_MarginLayoutParams,
  value : Int32,
) -> Unit {
  f_view_group_margin_layout_params__left_margin.set_i32(self.0, value)
}

///|
let f_view_group_margin_layout_params__right_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"rightMargin", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#rightMargin>
pub fn ViewGroup_MarginLayoutParams::get_right_margin(
  self : ViewGroup_MarginLayoutParams,
) -> Int32 {
  f_view_group_margin_layout_params__right_margin.get_i32(self.0)
}

///|
pub fn ViewGroup_MarginLayoutParams::set_right_margin(
  self : ViewGroup_MarginLayoutParams,
  value : Int32,
) -> Unit {
  f_view_group_margin_layout_params__right_margin.set_i32(self.0, value)
}

///|
let f_view_group_margin_layout_params__top_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"topMargin", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#topMargin>
pub fn ViewGroup_MarginLayoutParams::get_top_margin(
  self : ViewGroup_MarginLayoutParams,
) -> Int32 {
  f_view_group_margin_layout_params__top_margin.get_i32(self.0)
}

///|
pub fn ViewGroup_MarginLayoutParams::set_top_margin(
  self : ViewGroup_MarginLayoutParams,
  value : Int32,
) -> Unit {
  f_view_group_margin_layout_params__top_margin.set_i32(self.0, value)
}

///|
let m_view_group_margin_layout_params__is_margin_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"isMarginRelative", b"()Z", false,
)

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn ViewGroup_MarginLayoutParams::is_margin_relative(
  self : ViewGroup_MarginLayoutParams,
) -> Bool {
  let value = m_view_group_margin_layout_params__is_margin_relative.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_view_group_margin_layout_params__layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"getLayoutDirection", b"()I", false,
)

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn ViewGroup_MarginLayoutParams::layout_direction(
  self : ViewGroup_MarginLayoutParams,
) -> Int32 {
  let value = m_view_group_margin_layout_params__layout_direction.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_view_group_margin_layout_params__margin_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"getMarginEnd", b"()I", false,
)

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn ViewGroup_MarginLayoutParams::margin_end(
  self : ViewGroup_MarginLayoutParams,
) -> Int32 {
  let value = m_view_group_margin_layout_params__margin_end.invoke_i32_0(self.0)
  value
}

///|
let m_view_group_margin_layout_params__margin_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"getMarginStart", b"()I", false,
)

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn ViewGroup_MarginLayoutParams::margin_start(
  self : ViewGroup_MarginLayoutParams,
) -> Int32 {
  let value = m_view_group_margin_layout_params__margin_start.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_view_group_margin_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#MarginLayoutParams(int,%20int)>
pub fn ViewGroup_MarginLayoutParams::new(
  width : Int32,
  height : Int32,
) -> ViewGroup_MarginLayoutParams {
  let args = m_view_group_margin_layout_params__new.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_view_group_margin_layout_params__new.invoke_new(args)
  m_view_group_margin_layout_params__new.release_args()
  match made {
    Some(obj) => ViewGroup_MarginLayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewGroup_MarginLayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_group_margin_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Creates a new set of layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#MarginLayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ViewGroup_MarginLayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> ViewGroup_MarginLayoutParams {
  let args = m_view_group_margin_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_view_group_margin_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_view_group_margin_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewGroup_MarginLayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewGroup_MarginLayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_group_margin_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"<init>", b"(Landroid/view/ViewGroup$MarginLayoutParams;)V",
  false,
)

///|
/// Copy constructor. Clones the width, height and margin values of the source.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#MarginLayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : IsViewGroup_MarginLayoutParams] ViewGroup_MarginLayoutParams::new_margin_layout_params(
  source : T,
) -> ViewGroup_MarginLayoutParams {
  let made = m_view_group_margin_layout_params__new_margin_layout_params.invoke_new_obj(
    source.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => ViewGroup_MarginLayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewGroup_MarginLayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_group_margin_layout_params__new_view_group_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#MarginLayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : IsViewGroup_LayoutParams] ViewGroup_MarginLayoutParams::new_view_group_params(
  source : T,
) -> ViewGroup_MarginLayoutParams {
  let made = m_view_group_margin_layout_params__new_view_group_params.invoke_new_obj(
    source.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => ViewGroup_MarginLayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewGroup_MarginLayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_group_margin_layout_params__resolve_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"resolveLayoutDirection", b"(I)V",
  false,
)

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn ViewGroup_MarginLayoutParams::resolve_layout_direction(
  self : ViewGroup_MarginLayoutParams,
  layout_direction : Int32,
) -> Unit {
  m_view_group_margin_layout_params__resolve_layout_direction.invoke_void_i32(
    self.0,
    layout_direction,
  )
}

///|
let m_view_group_margin_layout_params__set_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"setLayoutDirection", b"(I)V", false,
)

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn ViewGroup_MarginLayoutParams::set_layout_direction(
  self : ViewGroup_MarginLayoutParams,
  layout_direction : Int32,
) -> Unit {
  m_view_group_margin_layout_params__set_layout_direction.invoke_void_i32(
    self.0,
    layout_direction,
  )
}

///|
let m_view_group_margin_layout_params__set_margin_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"setMarginEnd", b"(I)V", false,
)

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn ViewGroup_MarginLayoutParams::set_margin_end(
  self : ViewGroup_MarginLayoutParams,
  end : Int32,
) -> Unit {
  m_view_group_margin_layout_params__set_margin_end.invoke_void_i32(self.0, end)
}

///|
let m_view_group_margin_layout_params__set_margin_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"setMarginStart", b"(I)V", false,
)

///|
/// Sets the relative start margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginStart(int)>
pub fn ViewGroup_MarginLayoutParams::set_margin_start(
  self : ViewGroup_MarginLayoutParams,
  start : Int32,
) -> Unit {
  m_view_group_margin_layout_params__set_margin_start.invoke_void_i32(
    self.0,
    start,
  )
}

///|
let m_view_group_margin_layout_params__set_margins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$MarginLayoutParams", b"setMargins", b"(IIII)V", false,
)

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn ViewGroup_MarginLayoutParams::set_margins(
  self : ViewGroup_MarginLayoutParams,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  m_view_group_margin_layout_params__set_margins.invoke_void_i32_i32_i32_i32(
    self.0,
    left,
    top,
    right,
    bottom,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewGroup_MarginLayoutParams::cast(
  obj : T,
) -> ViewGroup_MarginLayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] ViewGroup_MarginLayoutParams::set_base_attributes(
  self : ViewGroup_MarginLayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
