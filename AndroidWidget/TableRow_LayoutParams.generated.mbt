///|
/// Set of layout parameters used in table rows.
/// Docs: <https://developer.android.com/reference/android/widget/TableRow.LayoutParams>
/// java: android.widget.TableRow$LayoutParams
pub struct TableRow_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TableRow_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TableRow_LayoutParams with fn from_jobject(
  obj,
) {
  TableRow_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for TableRow_LayoutParams with fn static_class_name() {
  Some(b"android/widget/TableRow$LayoutParams")
}

///|
pub impl Eq for TableRow_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TableRow_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TableRow_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TableRow_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TableRow_LayoutParams with Eq::{equal, not_equal}

///|
pub extend TableRow_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend TableRow_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for TableRow_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TableRow_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TableRow_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsTableRow_LayoutParams {
  fn as_table_row_layout_params(Self) -> TableRow_LayoutParams
}

///|
pub impl IsTableRow_LayoutParams for TableRow_LayoutParams with fn as_table_row_layout_params(
  self,
) {
  self
}

///|
pub extend TableRow_LayoutParams with IsTableRow_LayoutParams::{
  as_table_row_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for TableRow_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend TableRow_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for TableRow_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend TableRow_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl IsLinearLayout_LayoutParams for TableRow_LayoutParams with fn as_linear_layout_layout_params(
  self,
) {
  LinearLayout_LayoutParams::from_jobject(self.0)
}

///|
pub extend TableRow_LayoutParams with IsLinearLayout_LayoutParams::{
  as_linear_layout_layout_params,
}

///|
pub impl @JavaLang.IsObject for TableRow_LayoutParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TableRow_LayoutParams with @JavaLang.IsObject::{as_object}

///|
let f_table_row_layout_params__column : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/TableRow$LayoutParams", b"column", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TableRow.LayoutParams#column>
pub fn TableRow_LayoutParams::get_column(self : TableRow_LayoutParams) -> Int32 {
  f_table_row_layout_params__column.get_i32(self.0)
}

///|
pub fn TableRow_LayoutParams::set_column(
  self : TableRow_LayoutParams,
  value : Int32,
) -> Unit {
  f_table_row_layout_params__column.set_i32(self.0, value)
}

///|
let f_table_row_layout_params__span : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/TableRow$LayoutParams", b"span", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TableRow.LayoutParams#span>
pub fn TableRow_LayoutParams::get_span(self : TableRow_LayoutParams) -> Int32 {
  f_table_row_layout_params__span.get_i32(self.0)
}

///|
pub fn TableRow_LayoutParams::set_span(
  self : TableRow_LayoutParams,
  value : Int32,
) -> Unit {
  f_table_row_layout_params__span.set_i32(self.0, value)
}

///|
let m_table_row_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TableRow$LayoutParams", b"<init>", b"()V", false,
)

///|
/// Sets the child width to `android.view.ViewGroup.LayoutParams` and the child height to `android.view.ViewGroup.LayoutParams#WRAP_CONTENT`.
/// Docs: <https://developer.android.com/reference/android/widget/TableRow.LayoutParams#LayoutParams()>
pub fn TableRow_LayoutParams::new() -> TableRow_LayoutParams {
  let made = m_table_row_layout_params__new.invoke_new_0()
  match made {
    Some(obj) => TableRow_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TableRow_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_table_row_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TableRow$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TableRow.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] TableRow_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> TableRow_LayoutParams {
  let args = m_table_row_layout_params__new_context_attribute_set.borrow_args(2)
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_table_row_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_table_row_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TableRow_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TableRow_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_table_row_layout_params__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TableRow$LayoutParams", b"<init>", b"(I)V", false,
)

///|
/// Puts the view in the specified column.
/// Docs: <https://developer.android.com/reference/android/widget/TableRow.LayoutParams#LayoutParams(int)>
pub fn TableRow_LayoutParams::new_int(column : Int32) -> TableRow_LayoutParams {
  let made = m_table_row_layout_params__new_int.invoke_new_i32(column)
  match made {
    Some(obj) => TableRow_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TableRow_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_table_row_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TableRow$LayoutParams", b"<init>", b"(II)V", false,
)

///|
/// Sets the child width and the child height.
/// Docs: <https://developer.android.com/reference/android/widget/TableRow.LayoutParams#LayoutParams(int,%20int)>
pub fn TableRow_LayoutParams::new_int_int(
  w : Int32,
  h : Int32,
) -> TableRow_LayoutParams {
  let args = m_table_row_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, w)
  args.set_i32(1, h)
  let made = m_table_row_layout_params__new_int_int.invoke_new(args)
  m_table_row_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => TableRow_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TableRow_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_table_row_layout_params__new_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TableRow$LayoutParams", b"<init>", b"(IIF)V", false,
)

///|
/// Sets the child width, height and weight.
/// Docs: <https://developer.android.com/reference/android/widget/TableRow.LayoutParams#LayoutParams(int,%20int,%20float)>
pub fn TableRow_LayoutParams::new_int_int_float(
  w : Int32,
  h : Int32,
  init_weight : Float,
) -> TableRow_LayoutParams {
  let args = m_table_row_layout_params__new_int_int_float.borrow_args(3)
  args.set_i32(0, w)
  args.set_i32(1, h)
  args.set_f32(2, init_weight)
  let made = m_table_row_layout_params__new_int_int_float.invoke_new(args)
  m_table_row_layout_params__new_int_int_float.release_args()
  match made {
    Some(obj) => TableRow_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TableRow_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_table_row_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TableRow$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TableRow.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] TableRow_LayoutParams::new_layout_params(
  p : T,
) -> TableRow_LayoutParams {
  let made = m_table_row_layout_params__new_layout_params.invoke_new_obj(
    p.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => TableRow_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TableRow_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_table_row_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TableRow$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$MarginLayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TableRow.LayoutParams#LayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] TableRow_LayoutParams::new_margin_layout_params(
  source : T,
) -> TableRow_LayoutParams {
  let made = m_table_row_layout_params__new_margin_layout_params.invoke_new_obj(
    source.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => TableRow_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TableRow_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_table_row_layout_params__set_base_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/TableRow$LayoutParams", b"setBaseAttributes", b"(Landroid/content/res/TypedArray;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/TableRow.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] TableRow_LayoutParams::set_base_attributes(
  self : TableRow_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  m_table_row_layout_params__set_base_attributes.invoke_void_obj_i32_i32(
    self.0,
    a.as_typed_array().as_jobject(),
    width_attr,
    height_attr,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TableRow_LayoutParams::cast(
  obj : T,
) -> TableRow_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#debug(java.lang.String)>
pub fn TableRow_LayoutParams::debug(
  self : TableRow_LayoutParams,
  output_ : String,
) -> String? {
  self.as_linear_layout_layout_params().debug(output_)
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn TableRow_LayoutParams::set_margins(
  self : TableRow_LayoutParams,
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
pub fn TableRow_LayoutParams::set_margin_start(
  self : TableRow_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn TableRow_LayoutParams::margin_start(
  self : TableRow_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn TableRow_LayoutParams::set_margin_end(
  self : TableRow_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn TableRow_LayoutParams::margin_end(self : TableRow_LayoutParams) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn TableRow_LayoutParams::is_margin_relative(
  self : TableRow_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn TableRow_LayoutParams::set_layout_direction(
  self : TableRow_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn TableRow_LayoutParams::layout_direction(
  self : TableRow_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn TableRow_LayoutParams::resolve_layout_direction(
  self : TableRow_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}
