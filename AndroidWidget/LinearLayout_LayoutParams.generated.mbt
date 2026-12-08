///|
/// Per-child layout information associated with ViewLinearLayout.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams>
/// java: android.widget.LinearLayout$LayoutParams
pub struct LinearLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinearLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinearLayout_LayoutParams with fn from_jobject(
  obj,
) {
  LinearLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinearLayout_LayoutParams with fn static_class_name() {
  Some(b"android/widget/LinearLayout$LayoutParams")
}

///|
pub impl Eq for LinearLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinearLayout_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinearLayout_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinearLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinearLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend LinearLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend LinearLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for LinearLayout_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LinearLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinearLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinearLayout_LayoutParams {
  fn as_linear_layout_layout_params(Self) -> LinearLayout_LayoutParams
}

///|
pub impl IsLinearLayout_LayoutParams for LinearLayout_LayoutParams with fn as_linear_layout_layout_params(
  self,
) {
  self
}

///|
pub extend LinearLayout_LayoutParams with IsLinearLayout_LayoutParams::{
  as_linear_layout_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for LinearLayout_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend LinearLayout_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for LinearLayout_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend LinearLayout_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl @JavaLang.IsObject for LinearLayout_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinearLayout_LayoutParams with @JavaLang.IsObject::{as_object}

///|
let f_linear_layout_layout_params__gravity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/LinearLayout$LayoutParams", b"gravity", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#gravity>
pub fn LinearLayout_LayoutParams::get_gravity(
  self : LinearLayout_LayoutParams,
) -> Int32 {
  f_linear_layout_layout_params__gravity.get_i32(self.0)
}

///|
pub fn LinearLayout_LayoutParams::set_gravity(
  self : LinearLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_linear_layout_layout_params__gravity.set_i32(self.0, value)
}

///|
let f_linear_layout_layout_params__weight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/LinearLayout$LayoutParams", b"weight", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#weight>
pub fn LinearLayout_LayoutParams::get_weight(
  self : LinearLayout_LayoutParams,
) -> Float {
  f_linear_layout_layout_params__weight.get_f32(self.0)
}

///|
pub fn LinearLayout_LayoutParams::set_weight(
  self : LinearLayout_LayoutParams,
  value : Float,
) -> Unit {
  f_linear_layout_layout_params__weight.set_f32(self.0, value)
}

///|
let m_linear_layout_layout_params__debug : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/LinearLayout$LayoutParams", b"debug", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#debug(java.lang.String)>
pub fn LinearLayout_LayoutParams::debug(
  self : LinearLayout_LayoutParams,
  output_ : String,
) -> String? {
  let args = m_linear_layout_layout_params__debug.borrow_args(1)
  args.set_string(0, output_)
  let value = m_linear_layout_layout_params__debug.invoke_string(self.0, args)
  args.drop_locals()
  m_linear_layout_layout_params__debug.release_args()
  value
}

///|
let m_linear_layout_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/LinearLayout$LayoutParams", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#LayoutParams(int,%20int)>
pub fn LinearLayout_LayoutParams::new(
  width : Int32,
  height : Int32,
) -> LinearLayout_LayoutParams {
  let args = m_linear_layout_layout_params__new.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_linear_layout_layout_params__new.invoke_new(args)
  m_linear_layout_layout_params__new.release_args()
  match made {
    Some(obj) => LinearLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_layout_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/LinearLayout$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] LinearLayout_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> LinearLayout_LayoutParams {
  let args = m_linear_layout_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_linear_layout_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_linear_layout_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => LinearLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_layout_layout_params__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/LinearLayout$LayoutParams", b"<init>", b"(IIF)V", false,
)

///|
/// Creates a new set of layout parameters with the specified width, height and weight.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#LayoutParams(int,%20int,%20float)>
pub fn LinearLayout_LayoutParams::new_float(
  width : Int32,
  height : Int32,
  weight : Float,
) -> LinearLayout_LayoutParams {
  let args = m_linear_layout_layout_params__new_float.borrow_args(3)
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_f32(2, weight)
  let made = m_linear_layout_layout_params__new_float.invoke_new(args)
  m_linear_layout_layout_params__new_float.release_args()
  match made {
    Some(obj) => LinearLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_layout_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/LinearLayout$LayoutParams", b"<init>", b"(Landroid/widget/LinearLayout$LayoutParams;)V",
  false,
)

///|
/// Copy constructor. Clones the width, height, margin values, weight, and gravity of the source.
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#LayoutParams(android.widget.LinearLayout.LayoutParams)>
pub fn[T : IsLinearLayout_LayoutParams] LinearLayout_LayoutParams::new_layout_params(
  source : T,
) -> LinearLayout_LayoutParams {
  let made = m_linear_layout_layout_params__new_layout_params.invoke_new_obj(
    source.as_linear_layout_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => LinearLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_layout_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/LinearLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$MarginLayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#LayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] LinearLayout_LayoutParams::new_margin_layout_params(
  source : T,
) -> LinearLayout_LayoutParams {
  let made = m_linear_layout_layout_params__new_margin_layout_params.invoke_new_obj(
    source.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => LinearLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_linear_layout_layout_params__new_view_group_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/LinearLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] LinearLayout_LayoutParams::new_view_group_params(
  p : T,
) -> LinearLayout_LayoutParams {
  let made = m_linear_layout_layout_params__new_view_group_params.invoke_new_obj(
    p.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => LinearLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinearLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LinearLayout_LayoutParams::cast(
  obj : T,
) -> LinearLayout_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn LinearLayout_LayoutParams::set_margins(
  self : LinearLayout_LayoutParams,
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
pub fn LinearLayout_LayoutParams::set_margin_start(
  self : LinearLayout_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn LinearLayout_LayoutParams::margin_start(
  self : LinearLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn LinearLayout_LayoutParams::set_margin_end(
  self : LinearLayout_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn LinearLayout_LayoutParams::margin_end(
  self : LinearLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn LinearLayout_LayoutParams::is_margin_relative(
  self : LinearLayout_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn LinearLayout_LayoutParams::set_layout_direction(
  self : LinearLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn LinearLayout_LayoutParams::layout_direction(
  self : LinearLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn LinearLayout_LayoutParams::resolve_layout_direction(
  self : LinearLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] LinearLayout_LayoutParams::set_base_attributes(
  self : LinearLayout_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
