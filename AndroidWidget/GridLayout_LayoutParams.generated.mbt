///|
/// Layout information associated with each of the children of a GridLayout.
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams>
/// java: android.widget.GridLayout$LayoutParams
pub struct GridLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GridLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GridLayout_LayoutParams with fn from_jobject(
  obj,
) {
  GridLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for GridLayout_LayoutParams with fn static_class_name() {
  Some(b"android/widget/GridLayout$LayoutParams")
}

///|
pub impl Eq for GridLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GridLayout_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GridLayout_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GridLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GridLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend GridLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend GridLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for GridLayout_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GridLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GridLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsGridLayout_LayoutParams {
  fn as_grid_layout_layout_params(Self) -> GridLayout_LayoutParams
}

///|
pub impl IsGridLayout_LayoutParams for GridLayout_LayoutParams with fn as_grid_layout_layout_params(
  self,
) {
  self
}

///|
pub extend GridLayout_LayoutParams with IsGridLayout_LayoutParams::{
  as_grid_layout_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for GridLayout_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend GridLayout_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for GridLayout_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend GridLayout_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl @JavaLang.IsObject for GridLayout_LayoutParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GridLayout_LayoutParams with @JavaLang.IsObject::{as_object}

///|
let f_grid_layout_layout_params__column_spec : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/GridLayout$LayoutParams", b"columnSpec", b"Landroid/widget/GridLayout$Spec;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#columnSpec>
pub fn GridLayout_LayoutParams::get_column_spec(
  self : GridLayout_LayoutParams,
) -> GridLayout_Spec? {
  match f_grid_layout_layout_params__column_spec.get_obj(self.0) {
    None => None
    Some(obj) => Some(GridLayout_Spec::from_jobject(obj))
  }
}

///|
pub fn GridLayout_LayoutParams::set_column_spec(
  self : GridLayout_LayoutParams,
  value : GridLayout_Spec,
) -> Unit {
  f_grid_layout_layout_params__column_spec.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_grid_layout_layout_params__row_spec : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/GridLayout$LayoutParams", b"rowSpec", b"Landroid/widget/GridLayout$Spec;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#rowSpec>
pub fn GridLayout_LayoutParams::get_row_spec(
  self : GridLayout_LayoutParams,
) -> GridLayout_Spec? {
  match f_grid_layout_layout_params__row_spec.get_obj(self.0) {
    None => None
    Some(obj) => Some(GridLayout_Spec::from_jobject(obj))
  }
}

///|
pub fn GridLayout_LayoutParams::set_row_spec(
  self : GridLayout_LayoutParams,
  value : GridLayout_Spec,
) -> Unit {
  f_grid_layout_layout_params__row_spec.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_grid_layout_layout_params__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$LayoutParams", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] GridLayout_LayoutParams::equals(
  self : GridLayout_LayoutParams,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_grid_layout_layout_params__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_grid_layout_layout_params__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$LayoutParams", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#hashCode()>
pub fn GridLayout_LayoutParams::hash_code(
  self : GridLayout_LayoutParams,
) -> Int32 {
  let value = m_grid_layout_layout_params__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_grid_layout_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$LayoutParams", b"<init>", b"()V", false,
)

///|
/// Constructs a new LayoutParams with default values as defined in `LayoutParams`.
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#LayoutParams()>
pub fn GridLayout_LayoutParams::new() -> GridLayout_LayoutParams {
  let made = m_grid_layout_layout_params__new.invoke_new_0()
  match made {
    Some(obj) => GridLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Values not defined in the attribute set take the default values defined in `LayoutParams`.
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] GridLayout_LayoutParams::new_context_attribute_set(
  context : T0,
  attrs : T1,
) -> GridLayout_LayoutParams {
  let args = m_grid_layout_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_grid_layout_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_grid_layout_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GridLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] GridLayout_LayoutParams::new_layout_params(
  params : T,
) -> GridLayout_LayoutParams {
  let made = m_grid_layout_layout_params__new_layout_params.invoke_new_obj(
    params.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => GridLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_layout_params__new_layout_params_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$LayoutParams", b"<init>", b"(Landroid/widget/GridLayout$LayoutParams;)V",
  false,
)

///|
/// Copy constructor. Clones the width, height, margin values, row spec, and column spec of the source.
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#LayoutParams(android.widget.GridLayout.LayoutParams)>
pub fn[T : IsGridLayout_LayoutParams] GridLayout_LayoutParams::new_layout_params_void(
  source : T,
) -> GridLayout_LayoutParams {
  let made = m_grid_layout_layout_params__new_layout_params_void.invoke_new_obj(
    source.as_grid_layout_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => GridLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$MarginLayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#LayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] GridLayout_LayoutParams::new_margin_layout_params(
  params : T,
) -> GridLayout_LayoutParams {
  let made = m_grid_layout_layout_params__new_margin_layout_params.invoke_new_obj(
    params.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => GridLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_layout_params__new_spec_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$LayoutParams", b"<init>", b"(Landroid/widget/GridLayout$Spec;Landroid/widget/GridLayout$Spec;)V",
  false,
)

///|
/// Constructs a new LayoutParams instance for this rowSpec and columnSpec.
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#LayoutParams(android.widget.GridLayout.Spec,%20android.widget.GridLayout.Spec)>
pub fn[T0 : IsGridLayout_Spec, T1 : IsGridLayout_Spec] GridLayout_LayoutParams::new_spec_spec(
  row_spec : T0,
  column_spec : T1,
) -> GridLayout_LayoutParams {
  let args = m_grid_layout_layout_params__new_spec_spec.borrow_args(2)
  let held0 = row_spec.as_grid_layout_spec().as_jobject()
  args.set_obj(0, held0)
  let held1 = column_spec.as_grid_layout_spec().as_jobject()
  args.set_obj(1, held1)
  let made = m_grid_layout_layout_params__new_spec_spec.invoke_new(args)
  m_grid_layout_layout_params__new_spec_spec.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => GridLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GridLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_grid_layout_layout_params__set_base_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$LayoutParams", b"setBaseAttributes", b"(Landroid/content/res/TypedArray;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] GridLayout_LayoutParams::set_base_attributes(
  self : GridLayout_LayoutParams,
  attributes : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  m_grid_layout_layout_params__set_base_attributes.invoke_void_obj_i32_i32(
    self.0,
    attributes.as_typed_array().as_jobject(),
    width_attr,
    height_attr,
  )
}

///|
let m_grid_layout_layout_params__set_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/GridLayout$LayoutParams", b"setGravity", b"(I)V", false,
)

///|
/// Describes how the child views are positioned.
/// Docs: <https://developer.android.com/reference/android/widget/GridLayout.LayoutParams#setGravity(int)>
pub fn GridLayout_LayoutParams::set_gravity(
  self : GridLayout_LayoutParams,
  gravity : Int32,
) -> Unit {
  m_grid_layout_layout_params__set_gravity.invoke_void_i32(self.0, gravity)
}

///|
pub fn[T : @JniRuntime.JavaObject] GridLayout_LayoutParams::cast(
  obj : T,
) -> GridLayout_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn GridLayout_LayoutParams::set_margins(
  self : GridLayout_LayoutParams,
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
pub fn GridLayout_LayoutParams::set_margin_start(
  self : GridLayout_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn GridLayout_LayoutParams::margin_start(
  self : GridLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn GridLayout_LayoutParams::set_margin_end(
  self : GridLayout_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn GridLayout_LayoutParams::margin_end(
  self : GridLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn GridLayout_LayoutParams::is_margin_relative(
  self : GridLayout_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn GridLayout_LayoutParams::set_layout_direction(
  self : GridLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn GridLayout_LayoutParams::layout_direction(
  self : GridLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn GridLayout_LayoutParams::resolve_layout_direction(
  self : GridLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}
