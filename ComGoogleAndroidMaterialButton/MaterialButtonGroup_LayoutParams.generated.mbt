///|
/// A `LinearLayout.LayoutParams` implementation for `MaterialButtonGroup`.
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.LayoutParams>
/// java: com.google.android.material.button.MaterialButtonGroup$LayoutParams
pub struct MaterialButtonGroup_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MaterialButtonGroup_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MaterialButtonGroup_LayoutParams with fn from_jobject(
  obj,
) {
  MaterialButtonGroup_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for MaterialButtonGroup_LayoutParams with fn static_class_name() {
  Some(b"com/google/android/material/button/MaterialButtonGroup$LayoutParams")
}

///|
pub impl Eq for MaterialButtonGroup_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MaterialButtonGroup_LayoutParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MaterialButtonGroup_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MaterialButtonGroup_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MaterialButtonGroup_LayoutParams with Eq::{equal, not_equal}

///|
pub extend MaterialButtonGroup_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend MaterialButtonGroup_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for MaterialButtonGroup_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MaterialButtonGroup_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MaterialButtonGroup_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsMaterialButtonGroup_LayoutParams {
  fn as_material_button_group_layout_params(Self) -> MaterialButtonGroup_LayoutParams
}

///|
pub impl IsMaterialButtonGroup_LayoutParams for MaterialButtonGroup_LayoutParams with fn as_material_button_group_layout_params(
  self,
) {
  self
}

///|
pub extend MaterialButtonGroup_LayoutParams with IsMaterialButtonGroup_LayoutParams::{
  as_material_button_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for MaterialButtonGroup_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend MaterialButtonGroup_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for MaterialButtonGroup_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend MaterialButtonGroup_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl @AndroidWidget.IsLinearLayout_LayoutParams for MaterialButtonGroup_LayoutParams with fn as_linear_layout_layout_params(
  self,
) {
  @AndroidWidget.LinearLayout_LayoutParams::from_jobject(self.0)
}

///|
pub extend MaterialButtonGroup_LayoutParams with @AndroidWidget.IsLinearLayout_LayoutParams::{
  as_linear_layout_layout_params,
}

///|
pub impl @JavaLang.IsObject for MaterialButtonGroup_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MaterialButtonGroup_LayoutParams with @JavaLang.IsObject::{as_object}

///|
let f_material_button_group_layout_params__overflow_icon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"com/google/android/material/button/MaterialButtonGroup$LayoutParams", b"overflowIcon",
  b"Landroid/graphics/drawable/Drawable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.LayoutParams#overflowIcon>
pub fn MaterialButtonGroup_LayoutParams::get_overflow_icon(
  self : MaterialButtonGroup_LayoutParams,
) -> @AndroidGraphicsDrawable.Drawable? {
  match f_material_button_group_layout_params__overflow_icon.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn MaterialButtonGroup_LayoutParams::set_overflow_icon(
  self : MaterialButtonGroup_LayoutParams,
  value : @AndroidGraphicsDrawable.Drawable?,
) -> Unit {
  f_material_button_group_layout_params__overflow_icon.set_obj(
    self.0,
    match value {
      None => Some(@JniRuntime.null_object())
      Some(obj) => Some(obj.as_jobject())
    },
  )
}

///|
let f_material_button_group_layout_params__overflow_text : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"com/google/android/material/button/MaterialButtonGroup$LayoutParams", b"overflowText",
  b"Ljava/lang/CharSequence;", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.LayoutParams#overflowText>
pub fn MaterialButtonGroup_LayoutParams::get_overflow_text(
  self : MaterialButtonGroup_LayoutParams,
) -> @JavaLang.CharSequence? {
  match f_material_button_group_layout_params__overflow_text.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn MaterialButtonGroup_LayoutParams::set_overflow_text(
  self : MaterialButtonGroup_LayoutParams,
  value : String?,
) -> Unit {
  let held = match value {
    None => @JniRuntime.null_object()
    Some(text) =>
      match @JniRuntime.jstring(text) {
        None => @JniRuntime.null_object()
        Some(obj) => obj
      }
  }
  f_material_button_group_layout_params__overflow_text.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let m_material_button_group_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButtonGroup$LayoutParams", b"<init>",
  b"(Landroid/view/ViewGroup$LayoutParams;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] MaterialButtonGroup_LayoutParams::new(
  p : T,
) -> MaterialButtonGroup_LayoutParams {
  let made = m_material_button_group_layout_params__new.invoke_new_obj(
    p.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => MaterialButtonGroup_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialButtonGroup_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_material_button_group_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButtonGroup$LayoutParams", b"<init>",
  b"(Landroid/content/Context;Landroid/util/AttributeSet;)V", false,
)

///|
/// Creates a new set of layout parameters.
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] MaterialButtonGroup_LayoutParams::new_context_attribute_set(
  context : T0,
  attrs : T1?,
) -> MaterialButtonGroup_LayoutParams {
  let args = m_material_button_group_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match attrs {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribute_set().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_material_button_group_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_material_button_group_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MaterialButtonGroup_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialButtonGroup_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_material_button_group_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButtonGroup$LayoutParams", b"<init>",
  b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.LayoutParams#LayoutParams(int,%20int)>
pub fn MaterialButtonGroup_LayoutParams::new_int_int(
  width : Int32,
  height : Int32,
) -> MaterialButtonGroup_LayoutParams {
  let args = m_material_button_group_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_material_button_group_layout_params__new_int_int.invoke_new(args)
  m_material_button_group_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => MaterialButtonGroup_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialButtonGroup_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_material_button_group_layout_params__new_int_int_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButtonGroup$LayoutParams", b"<init>",
  b"(IIF)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.LayoutParams#LayoutParams(int,%20int,%20float)>
pub fn MaterialButtonGroup_LayoutParams::new_int_int_float(
  width : Int32,
  height : Int32,
  weight : Float,
) -> MaterialButtonGroup_LayoutParams {
  let args = m_material_button_group_layout_params__new_int_int_float.borrow_args(
    3,
  )
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_f32(2, weight)
  let made = m_material_button_group_layout_params__new_int_int_float.invoke_new(
    args,
  )
  m_material_button_group_layout_params__new_int_int_float.release_args()
  match made {
    Some(obj) => MaterialButtonGroup_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialButtonGroup_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_material_button_group_layout_params__new_int_int_float_drawable_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButtonGroup$LayoutParams", b"<init>",
  b"(IIFLandroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)V", false,
)

///|
/// Creates a new set of layout parameters with the specified width, height, weight, overflow icon and overflow text.
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.LayoutParams#LayoutParams(int,%20int,%20float,%20android.graphics.drawable.Drawable,%20java.lang.CharSequence)>
pub fn[T3 : @AndroidGraphicsDrawable.IsDrawable, T4 : @JavaLang.ToCharSequence] MaterialButtonGroup_LayoutParams::new_int_int_float_drawable_char_sequence(
  width : Int32,
  height : Int32,
  weight : Float,
  overflow_icon : T3?,
  overflow_text : T4,
) -> MaterialButtonGroup_LayoutParams {
  let args = m_material_button_group_layout_params__new_int_int_float_drawable_char_sequence.borrow_args(
    5,
  )
  args.set_i32(0, width)
  args.set_i32(1, height)
  args.set_f32(2, weight)
  let held3 = match overflow_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = overflow_text.to_char_sequence()
  args.set_obj(4, held4)
  let made = m_material_button_group_layout_params__new_int_int_float_drawable_char_sequence.invoke_new(
    args,
  )
  m_material_button_group_layout_params__new_int_int_float_drawable_char_sequence.release_args()
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => MaterialButtonGroup_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialButtonGroup_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_material_button_group_layout_params__new_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButtonGroup$LayoutParams", b"<init>",
  b"(Landroid/widget/LinearLayout$LayoutParams;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.LayoutParams#LayoutParams(android.widget.LinearLayout.LayoutParams)>
pub fn[T : @AndroidWidget.IsLinearLayout_LayoutParams] MaterialButtonGroup_LayoutParams::new_layout_params(
  source : T,
) -> MaterialButtonGroup_LayoutParams {
  let made = m_material_button_group_layout_params__new_layout_params.invoke_new_obj(
    source.as_linear_layout_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => MaterialButtonGroup_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialButtonGroup_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_material_button_group_layout_params__new_layout_params_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButtonGroup$LayoutParams", b"<init>",
  b"(Lcom/google/android/material/button/MaterialButtonGroup$LayoutParams;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.LayoutParams#LayoutParams(com.google.android.material.button.MaterialButtonGroup.LayoutParams)>
pub fn[T : IsMaterialButtonGroup_LayoutParams] MaterialButtonGroup_LayoutParams::new_layout_params_void(
  source : T,
) -> MaterialButtonGroup_LayoutParams {
  let made = m_material_button_group_layout_params__new_layout_params_void.invoke_new_obj(
    source.as_material_button_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => MaterialButtonGroup_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialButtonGroup_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_material_button_group_layout_params__new_margin_layout_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"com/google/android/material/button/MaterialButtonGroup$LayoutParams", b"<init>",
  b"(Landroid/view/ViewGroup$MarginLayoutParams;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/button/MaterialButtonGroup.LayoutParams#LayoutParams(android.view.ViewGroup.MarginLayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_MarginLayoutParams] MaterialButtonGroup_LayoutParams::new_margin_layout_params(
  source : T,
) -> MaterialButtonGroup_LayoutParams {
  let made = m_material_button_group_layout_params__new_margin_layout_params.invoke_new_obj(
    source.as_view_group_margin_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => MaterialButtonGroup_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MaterialButtonGroup_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MaterialButtonGroup_LayoutParams::cast(
  obj : T,
) -> MaterialButtonGroup_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/widget/LinearLayout.LayoutParams#debug(java.lang.String)>
pub fn MaterialButtonGroup_LayoutParams::debug(
  self : MaterialButtonGroup_LayoutParams,
  output_ : String,
) -> String? {
  self.as_linear_layout_layout_params().debug(output_)
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn MaterialButtonGroup_LayoutParams::set_margins(
  self : MaterialButtonGroup_LayoutParams,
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
pub fn MaterialButtonGroup_LayoutParams::set_margin_start(
  self : MaterialButtonGroup_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn MaterialButtonGroup_LayoutParams::margin_start(
  self : MaterialButtonGroup_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn MaterialButtonGroup_LayoutParams::set_margin_end(
  self : MaterialButtonGroup_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn MaterialButtonGroup_LayoutParams::margin_end(
  self : MaterialButtonGroup_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn MaterialButtonGroup_LayoutParams::is_margin_relative(
  self : MaterialButtonGroup_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn MaterialButtonGroup_LayoutParams::set_layout_direction(
  self : MaterialButtonGroup_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn MaterialButtonGroup_LayoutParams::layout_direction(
  self : MaterialButtonGroup_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// This will be called by `android.view.View#requestLayout()`.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#resolveLayoutDirection(int)>
pub fn MaterialButtonGroup_LayoutParams::resolve_layout_direction(
  self : MaterialButtonGroup_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .resolve_layout_direction(layout_direction)
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] MaterialButtonGroup_LayoutParams::set_base_attributes(
  self : MaterialButtonGroup_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
