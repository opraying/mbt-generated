///|
/// Specifies how a view is positioned within a `RelativeLayout`.
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams>
/// java: android.widget.RelativeLayout$LayoutParams
pub struct RelativeLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RelativeLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RelativeLayout_LayoutParams with fn from_jobject(
  obj,
) {
  RelativeLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for RelativeLayout_LayoutParams with fn static_class_name() {
  Some(b"android/widget/RelativeLayout$LayoutParams")
}

///|
pub impl Eq for RelativeLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RelativeLayout_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RelativeLayout_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RelativeLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RelativeLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend RelativeLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend RelativeLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for RelativeLayout_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RelativeLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RelativeLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsRelativeLayout_LayoutParams {
  fn as_relative_layout_layout_params(Self) -> RelativeLayout_LayoutParams
}

///|
pub impl IsRelativeLayout_LayoutParams for RelativeLayout_LayoutParams with fn as_relative_layout_layout_params(
  self,
) {
  self
}

///|
pub extend RelativeLayout_LayoutParams with IsRelativeLayout_LayoutParams::{
  as_relative_layout_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for RelativeLayout_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend RelativeLayout_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for RelativeLayout_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend RelativeLayout_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl @JavaLang.IsObject for RelativeLayout_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RelativeLayout_LayoutParams with @JavaLang.IsObject::{as_object}

///|
let f_relative_layout_layout_params__align_with_parent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"alignWithParent", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#alignWithParent>
pub fn RelativeLayout_LayoutParams::get_align_with_parent(
  self : RelativeLayout_LayoutParams,
) -> Bool {
  f_relative_layout_layout_params__align_with_parent.get_bool(self.0)
}

///|
pub fn RelativeLayout_LayoutParams::set_align_with_parent(
  self : RelativeLayout_LayoutParams,
  value : Bool,
) -> Unit {
  f_relative_layout_layout_params__align_with_parent.set_bool(self.0, value)
}

///|
let m_relative_layout_layout_params__add_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"addRule", b"(I)V", false,
)

///|
/// Adds a layout rule to be interpreted by the RelativeLayout.
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#addRule(int)>
pub fn RelativeLayout_LayoutParams::add_rule(
  self : RelativeLayout_LayoutParams,
  verb : Int32,
) -> Unit {
  m_relative_layout_layout_params__add_rule.invoke_void_i32(self.0, verb)
}

///|
let m_relative_layout_layout_params__add_rule_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"addRule", b"(II)V", false,
)

///|
/// Adds a layout rule to be interpreted by the RelativeLayout.
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#addRule(int,%20int)>
pub fn RelativeLayout_LayoutParams::add_rule_int(
  self : RelativeLayout_LayoutParams,
  verb : Int32,
  subject : Int32,
) -> Unit {
  m_relative_layout_layout_params__add_rule_int.invoke_void_i32_i32(
    self.0,
    verb,
    subject,
  )
}

///|
let m_relative_layout_layout_params__debug : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"debug", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#debug(java.lang.String)>
pub fn RelativeLayout_LayoutParams::debug(
  self : RelativeLayout_LayoutParams,
  output_ : String,
) -> String? {
  let args = m_relative_layout_layout_params__debug.borrow_args(1)
  args.set_string(0, output_)
  let value = m_relative_layout_layout_params__debug.invoke_string(self.0, args)
  args.drop_locals()
  m_relative_layout_layout_params__debug.release_args()
  value
}

///|
let m_relative_layout_layout_params__get_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"getRule", b"(I)I", false,
)

///|
/// Returns the layout rule associated with a specific verb.
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#getRule(int)>
pub fn RelativeLayout_LayoutParams::get_rule(
  self : RelativeLayout_LayoutParams,
  verb : Int32,
) -> Int32 {
  let value = m_relative_layout_layout_params__get_rule.invoke_i32_i32(
    self.0,
    verb,
  )
  value
}

///|
let m_relative_layout_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#LayoutParams(int,%20int)>
pub fn RelativeLayout_LayoutParams::new(
  w : Int32,
  h : Int32,
) -> RelativeLayout_LayoutParams {
  let args = m_relative_layout_layout_params__new.borrow_args(2)
  args.set_i32(0, w)
  args.set_i32(1, h)
  let made = m_relative_layout_layout_params__new.invoke_new(args)
  m_relative_layout_layout_params__new.release_args()
  match made {
    Some(obj) => RelativeLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RelativeLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_relative_layout_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] RelativeLayout_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> RelativeLayout_LayoutParams {
  let args = m_relative_layout_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_relative_layout_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_relative_layout_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => RelativeLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RelativeLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_relative_layout_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"<init>", b"(Landroid/widget/RelativeLayout$LayoutParams;)V",
  false,
)

///|
/// Copy constructor. Clones the width, height, margin values, and rules of the source.
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#LayoutParams(android.widget.RelativeLayout.LayoutParams)>
pub fn[T : IsRelativeLayout_LayoutParams] RelativeLayout_LayoutParams::new_layout_params(
  source : T,
) -> RelativeLayout_LayoutParams {
  let made = m_relative_layout_layout_params__new_layout_params.invoke_new_obj(
    source.as_relative_layout_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => RelativeLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RelativeLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_relative_layout_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$MarginLayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#LayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] RelativeLayout_LayoutParams::new_margin_layout_params(
  source : T,
) -> RelativeLayout_LayoutParams {
  let made = m_relative_layout_layout_params__new_margin_layout_params.invoke_new_obj(
    source.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => RelativeLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RelativeLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_relative_layout_layout_params__new_view_group_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] RelativeLayout_LayoutParams::new_view_group_params(
  source : T,
) -> RelativeLayout_LayoutParams {
  let made = m_relative_layout_layout_params__new_view_group_params.invoke_new_obj(
    source.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => RelativeLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RelativeLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_relative_layout_layout_params__remove_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"removeRule", b"(I)V", false,
)

///|
/// Removes a layout rule to be interpreted by the RelativeLayout.
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#removeRule(int)>
pub fn RelativeLayout_LayoutParams::remove_rule(
  self : RelativeLayout_LayoutParams,
  verb : Int32,
) -> Unit {
  m_relative_layout_layout_params__remove_rule.invoke_void_i32(self.0, verb)
}

///|
let m_relative_layout_layout_params__resolve_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"resolveLayoutDirection", b"(I)V",
  false,
)

///|
/// This will be called by `android.view.View#requestLayout()` to resolve layout parameters that are relative to the layout direction.
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#resolveLayoutDirection(int)>
pub fn RelativeLayout_LayoutParams::resolve_layout_direction(
  self : RelativeLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  m_relative_layout_layout_params__resolve_layout_direction.invoke_void_i32(
    self.0,
    layout_direction,
  )
}

///|
let m_relative_layout_layout_params__rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RelativeLayout$LayoutParams", b"getRules", b"()[I", false,
)

///|
/// Retrieves a complete list of all supported rules, where the index is the rule verb, and the element value is the value specified, or "false" if it was never set.
/// Docs: <https://developer.android.com/reference/android/widget/RelativeLayout.LayoutParams#getRules()>
pub fn RelativeLayout_LayoutParams::rules(
  self : RelativeLayout_LayoutParams,
) -> @JniRuntime.JIntArray? {
  let value = m_relative_layout_layout_params__rules.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RelativeLayout_LayoutParams::cast(
  obj : T,
) -> RelativeLayout_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn RelativeLayout_LayoutParams::set_margins(
  self : RelativeLayout_LayoutParams,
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
pub fn RelativeLayout_LayoutParams::set_margin_start(
  self : RelativeLayout_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn RelativeLayout_LayoutParams::margin_start(
  self : RelativeLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn RelativeLayout_LayoutParams::set_margin_end(
  self : RelativeLayout_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn RelativeLayout_LayoutParams::margin_end(
  self : RelativeLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn RelativeLayout_LayoutParams::is_margin_relative(
  self : RelativeLayout_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn RelativeLayout_LayoutParams::set_layout_direction(
  self : RelativeLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn RelativeLayout_LayoutParams::layout_direction(
  self : RelativeLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] RelativeLayout_LayoutParams::set_base_attributes(
  self : RelativeLayout_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
