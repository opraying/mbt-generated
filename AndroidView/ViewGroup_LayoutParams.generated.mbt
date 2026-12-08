///|
/// LayoutParams are used by views to tell their parents how they want to be laid out.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams>
/// java: android.view.ViewGroup$LayoutParams
pub struct ViewGroup_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewGroup_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewGroup_LayoutParams with fn from_jobject(
  obj,
) {
  ViewGroup_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewGroup_LayoutParams with fn static_class_name() {
  Some(b"android/view/ViewGroup$LayoutParams")
}

///|
pub impl Eq for ViewGroup_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewGroup_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewGroup_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewGroup_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewGroup_LayoutParams with Eq::{equal, not_equal}

///|
pub extend ViewGroup_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend ViewGroup_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewGroup_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewGroup_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewGroup_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewGroup_LayoutParams {
  fn as_view_group_layout_params(Self) -> ViewGroup_LayoutParams
}

///|
pub impl IsViewGroup_LayoutParams for ViewGroup_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  self
}

///|
pub extend ViewGroup_LayoutParams with IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @JavaLang.IsObject for ViewGroup_LayoutParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewGroup_LayoutParams with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#FILL_PARENT>
pub const ViewGroup_LayoutParams_FILL_PARENT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#MATCH_PARENT>
pub const ViewGroup_LayoutParams_MATCH_PARENT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#WRAP_CONTENT>
pub const ViewGroup_LayoutParams_WRAP_CONTENT : Int32 = -2

///|
let f_view_group_layout_params__height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewGroup$LayoutParams", b"height", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#height>
pub fn ViewGroup_LayoutParams::get_height(
  self : ViewGroup_LayoutParams,
) -> Int32 {
  f_view_group_layout_params__height.get_i32(self.0)
}

///|
pub fn ViewGroup_LayoutParams::set_height(
  self : ViewGroup_LayoutParams,
  value : Int32,
) -> Unit {
  f_view_group_layout_params__height.set_i32(self.0, value)
}

///|
let f_view_group_layout_params__layout_animation_parameters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewGroup$LayoutParams", b"layoutAnimationParameters", b"Landroid/view/animation/LayoutAnimationController$AnimationParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#layoutAnimationParameters>
pub fn ViewGroup_LayoutParams::get_layout_animation_parameters(
  self : ViewGroup_LayoutParams,
) -> @JniRuntime.JObject? {
  match
    f_view_group_layout_params__layout_animation_parameters.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn ViewGroup_LayoutParams::set_layout_animation_parameters(
  self : ViewGroup_LayoutParams,
  value : @JniRuntime.JObject,
) -> Unit {
  f_view_group_layout_params__layout_animation_parameters.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_view_group_layout_params__width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/ViewGroup$LayoutParams", b"width", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#width>
pub fn ViewGroup_LayoutParams::get_width(
  self : ViewGroup_LayoutParams,
) -> Int32 {
  f_view_group_layout_params__width.get_i32(self.0)
}

///|
pub fn ViewGroup_LayoutParams::set_width(
  self : ViewGroup_LayoutParams,
  value : Int32,
) -> Unit {
  f_view_group_layout_params__width.set_i32(self.0, value)
}

///|
let m_view_group_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$LayoutParams", b"<init>", b"(II)V", false,
)

///|
/// Creates a new set of layout parameters with the specified width and height.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#LayoutParams(int,%20int)>
pub fn ViewGroup_LayoutParams::new(
  width : Int32,
  height : Int32,
) -> ViewGroup_LayoutParams {
  let args = m_view_group_layout_params__new.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_view_group_layout_params__new.invoke_new(args)
  m_view_group_layout_params__new.release_args()
  match made {
    Some(obj) => ViewGroup_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewGroup_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_group_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Creates a new set of layout parameters.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ViewGroup_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> ViewGroup_LayoutParams {
  let args = m_view_group_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_view_group_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_view_group_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ViewGroup_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewGroup_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_group_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Copy constructor. Clones the width and height values of the source.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : IsViewGroup_LayoutParams] ViewGroup_LayoutParams::new_layout_params(
  source : T,
) -> ViewGroup_LayoutParams {
  let made = m_view_group_layout_params__new_layout_params.invoke_new_obj(
    source.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => ViewGroup_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewGroup_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_group_layout_params__resolve_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$LayoutParams", b"resolveLayoutDirection", b"(I)V", false,
)

///|
/// Resolve layout parameters depending on the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#resolveLayoutDirection(int)>
pub fn ViewGroup_LayoutParams::resolve_layout_direction(
  self : ViewGroup_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  m_view_group_layout_params__resolve_layout_direction.invoke_void_i32(
    self.0,
    layout_direction,
  )
}

///|
let m_view_group_layout_params__set_base_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewGroup$LayoutParams", b"setBaseAttributes", b"(Landroid/content/res/TypedArray;II)V",
  false,
)

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] ViewGroup_LayoutParams::set_base_attributes(
  self : ViewGroup_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  m_view_group_layout_params__set_base_attributes.invoke_void_obj_i32_i32(
    self.0,
    a.as_typed_array().as_jobject(),
    width_attr,
    height_attr,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewGroup_LayoutParams::cast(
  obj : T,
) -> ViewGroup_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}
