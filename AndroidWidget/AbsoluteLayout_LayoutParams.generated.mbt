///|
/// Per-child layout information associated with AbsoluteLayout.
/// Docs: <https://developer.android.com/reference/android/widget/AbsoluteLayout.LayoutParams>
/// java: android.widget.AbsoluteLayout$LayoutParams
pub struct AbsoluteLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbsoluteLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbsoluteLayout_LayoutParams with fn from_jobject(
  obj,
) {
  AbsoluteLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbsoluteLayout_LayoutParams with fn static_class_name() {
  Some(b"android/widget/AbsoluteLayout$LayoutParams")
}

///|
pub impl Eq for AbsoluteLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbsoluteLayout_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbsoluteLayout_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbsoluteLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbsoluteLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend AbsoluteLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend AbsoluteLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for AbsoluteLayout_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbsoluteLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbsoluteLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbsoluteLayout_LayoutParams {
  fn as_absolute_layout_layout_params(Self) -> AbsoluteLayout_LayoutParams
}

///|
pub impl IsAbsoluteLayout_LayoutParams for AbsoluteLayout_LayoutParams with fn as_absolute_layout_layout_params(
  self,
) {
  self
}

///|
pub extend AbsoluteLayout_LayoutParams with IsAbsoluteLayout_LayoutParams::{
  as_absolute_layout_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for AbsoluteLayout_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend AbsoluteLayout_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @JavaLang.IsObject for AbsoluteLayout_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AbsoluteLayout_LayoutParams with @JavaLang.IsObject::{as_object}

///|
let f_absolute_layout_layout_params__x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/AbsoluteLayout$LayoutParams", b"x", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsoluteLayout.LayoutParams#x>
pub fn AbsoluteLayout_LayoutParams::get_x(
  self : AbsoluteLayout_LayoutParams,
) -> Int32 {
  f_absolute_layout_layout_params__x.get_i32(self.0)
}

///|
pub fn AbsoluteLayout_LayoutParams::set_x(
  self : AbsoluteLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_absolute_layout_layout_params__x.set_i32(self.0, value)
}

///|
let f_absolute_layout_layout_params__y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/widget/AbsoluteLayout$LayoutParams", b"y", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsoluteLayout.LayoutParams#y>
pub fn AbsoluteLayout_LayoutParams::get_y(
  self : AbsoluteLayout_LayoutParams,
) -> Int32 {
  f_absolute_layout_layout_params__y.get_i32(self.0)
}

///|
pub fn AbsoluteLayout_LayoutParams::set_y(
  self : AbsoluteLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_absolute_layout_layout_params__y.set_i32(self.0, value)
}

///|
let m_absolute_layout_layout_params__debug : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AbsoluteLayout$LayoutParams", b"debug", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsoluteLayout.LayoutParams#debug(java.lang.String)>
pub fn AbsoluteLayout_LayoutParams::debug(
  self : AbsoluteLayout_LayoutParams,
  output_ : String,
) -> String? {
  let args = m_absolute_layout_layout_params__debug.borrow_args(1)
  args.set_string(0, output_)
  let value = m_absolute_layout_layout_params__debug.invoke_string(self.0, args)
  args.drop_locals()
  m_absolute_layout_layout_params__debug.release_args()
  value
}

///|
let m_absolute_layout_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AbsoluteLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/AbsoluteLayout.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] AbsoluteLayout_LayoutParams::new(
  source : T,
) -> AbsoluteLayout_LayoutParams {
  let made = m_absolute_layout_layout_params__new.invoke_new_obj(
    source.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => AbsoluteLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbsoluteLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_absolute_layout_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AbsoluteLayout$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Creates a new set of layout parameters.
/// Docs: <https://developer.android.com/reference/android/widget/AbsoluteLayout.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AbsoluteLayout_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> AbsoluteLayout_LayoutParams {
  let args = m_absolute_layout_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_absolute_layout_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_absolute_layout_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AbsoluteLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbsoluteLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_absolute_layout_layout_params__new_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/AbsoluteLayout$LayoutParams", b"<init>", b"(IIII)V", false,
)

///|
/// Creates a new set of layout parameters with the specified width, height and location.
/// Docs: <https://developer.android.com/reference/android/widget/AbsoluteLayout.LayoutParams#LayoutParams(int,%20int,%20int,%20int)>
pub fn AbsoluteLayout_LayoutParams::new_int_int_int_int(
  width : Int32,
  height : Int32,
  x : Int32,
  y : Int32,
) -> AbsoluteLayout_LayoutParams {
  let args = m_absolute_layout_layout_params__new_int_int_int_int.borrow_args(4)
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_i32(2, x)
  args.set_i32(3, y)
  let made = m_absolute_layout_layout_params__new_int_int_int_int.invoke_new(
    args,
  )
  m_absolute_layout_layout_params__new_int_int_int_int.release_args()
  match made {
    Some(obj) => AbsoluteLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AbsoluteLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AbsoluteLayout_LayoutParams::cast(
  obj : T,
) -> AbsoluteLayout_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] AbsoluteLayout_LayoutParams::set_base_attributes(
  self : AbsoluteLayout_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}

///|
/// Resolve layout parameters depending on the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#resolveLayoutDirection(int)>
pub fn AbsoluteLayout_LayoutParams::resolve_layout_direction(
  self : AbsoluteLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self.as_view_group_layout_params().resolve_layout_direction(layout_direction)
}
