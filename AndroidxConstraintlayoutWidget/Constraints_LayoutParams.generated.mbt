///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams>
/// java: androidx.constraintlayout.widget.Constraints$LayoutParams
pub struct Constraints_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Constraints_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Constraints_LayoutParams with fn from_jobject(
  obj,
) {
  Constraints_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for Constraints_LayoutParams with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/Constraints$LayoutParams")
}

///|
pub impl Eq for Constraints_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Constraints_LayoutParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Constraints_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Constraints_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Constraints_LayoutParams with Eq::{equal, not_equal}

///|
pub extend Constraints_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend Constraints_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for Constraints_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Constraints_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Constraints_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraints_LayoutParams {
  fn as_constraints_layout_params(Self) -> Constraints_LayoutParams
}

///|
pub impl IsConstraints_LayoutParams for Constraints_LayoutParams with fn as_constraints_layout_params(
  self,
) {
  self
}

///|
pub extend Constraints_LayoutParams with IsConstraints_LayoutParams::{
  as_constraints_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for Constraints_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend Constraints_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for Constraints_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend Constraints_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl IsConstraintLayout_LayoutParams for Constraints_LayoutParams with fn as_constraint_layout_layout_params(
  self,
) {
  ConstraintLayout_LayoutParams::from_jobject(self.0)
}

///|
pub extend Constraints_LayoutParams with IsConstraintLayout_LayoutParams::{
  as_constraint_layout_layout_params,
}

///|
pub impl @JavaLang.IsObject for Constraints_LayoutParams with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Constraints_LayoutParams with @JavaLang.IsObject::{as_object}

///|
let f_constraints_layout_params__alpha : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"alpha", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#alpha>
pub fn Constraints_LayoutParams::get_alpha(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__alpha.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_alpha(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__alpha.set_f32(self.0, value)
}

///|
let f_constraints_layout_params__apply_elevation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"applyElevation",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#applyElevation>
pub fn Constraints_LayoutParams::get_apply_elevation(
  self : Constraints_LayoutParams,
) -> Bool {
  f_constraints_layout_params__apply_elevation.get_bool(self.0)
}

///|
pub fn Constraints_LayoutParams::set_apply_elevation(
  self : Constraints_LayoutParams,
  value : Bool,
) -> Unit {
  f_constraints_layout_params__apply_elevation.set_bool(self.0, value)
}

///|
let f_constraints_layout_params__elevation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"elevation", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#elevation>
pub fn Constraints_LayoutParams::get_elevation(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__elevation.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_elevation(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__elevation.set_f32(self.0, value)
}

///|
let f_constraints_layout_params__rotation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"rotation", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#rotation>
pub fn Constraints_LayoutParams::get_rotation(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__rotation.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_rotation(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__rotation.set_f32(self.0, value)
}

///|
let f_constraints_layout_params__rotation_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"rotationX", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#rotationX>
pub fn Constraints_LayoutParams::get_rotation_x(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__rotation_x.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_rotation_x(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__rotation_x.set_f32(self.0, value)
}

///|
let f_constraints_layout_params__rotation_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"rotationY", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#rotationY>
pub fn Constraints_LayoutParams::get_rotation_y(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__rotation_y.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_rotation_y(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__rotation_y.set_f32(self.0, value)
}

///|
let f_constraints_layout_params__scale_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"scaleX", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#scaleX>
pub fn Constraints_LayoutParams::get_scale_x(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__scale_x.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_scale_x(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__scale_x.set_f32(self.0, value)
}

///|
let f_constraints_layout_params__scale_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"scaleY", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#scaleY>
pub fn Constraints_LayoutParams::get_scale_y(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__scale_y.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_scale_y(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__scale_y.set_f32(self.0, value)
}

///|
let f_constraints_layout_params__transform_pivot_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"transformPivotX",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#transformPivotX>
pub fn Constraints_LayoutParams::get_transform_pivot_x(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__transform_pivot_x.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_transform_pivot_x(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__transform_pivot_x.set_f32(self.0, value)
}

///|
let f_constraints_layout_params__transform_pivot_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"transformPivotY",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#transformPivotY>
pub fn Constraints_LayoutParams::get_transform_pivot_y(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__transform_pivot_y.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_transform_pivot_y(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__transform_pivot_y.set_f32(self.0, value)
}

///|
let f_constraints_layout_params__translation_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"translationX",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#translationX>
pub fn Constraints_LayoutParams::get_translation_x(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__translation_x.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_translation_x(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__translation_x.set_f32(self.0, value)
}

///|
let f_constraints_layout_params__translation_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"translationY",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#translationY>
pub fn Constraints_LayoutParams::get_translation_y(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__translation_y.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_translation_y(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__translation_y.set_f32(self.0, value)
}

///|
let f_constraints_layout_params__translation_z : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"translationZ",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#translationZ>
pub fn Constraints_LayoutParams::get_translation_z(
  self : Constraints_LayoutParams,
) -> Float {
  f_constraints_layout_params__translation_z.get_f32(self.0)
}

///|
pub fn Constraints_LayoutParams::set_translation_z(
  self : Constraints_LayoutParams,
  value : Float,
) -> Unit {
  f_constraints_layout_params__translation_z.set_f32(self.0, value)
}

///|
let m_constraints_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"<init>", b"(Landroidx/constraintlayout/widget/Constraints$LayoutParams;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#LayoutParams(androidx.constraintlayout.widget.Constraints.LayoutParams)>
pub fn[T : IsConstraints_LayoutParams] Constraints_LayoutParams::new(
  source : T,
) -> Constraints_LayoutParams {
  let made = m_constraints_layout_params__new.invoke_new_obj(
    source.as_constraints_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => Constraints_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Constraints_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraints_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] Constraints_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> Constraints_LayoutParams {
  let args = m_constraints_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_constraints_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_constraints_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Constraints_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Constraints_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraints_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/Constraints$LayoutParams", b"<init>", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/Constraints.LayoutParams#LayoutParams(int,%20int)>
pub fn Constraints_LayoutParams::new_int_int(
  width : Int32,
  height : Int32,
) -> Constraints_LayoutParams {
  let args = m_constraints_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_constraints_layout_params__new_int_int.invoke_new(args)
  m_constraints_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => Constraints_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Constraints_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Constraints_LayoutParams::cast(
  obj : T,
) -> Constraints_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#getConstraintWidget()>
pub fn Constraints_LayoutParams::constraint_widget(
  self : Constraints_LayoutParams,
) -> @AndroidxConstraintlayoutCoreWidgets.ConstraintWidget? {
  self.as_constraint_layout_layout_params().constraint_widget()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#setWidgetDebugName(java.lang.String)>
pub fn Constraints_LayoutParams::set_widget_debug_name(
  self : Constraints_LayoutParams,
  text : String,
) -> Unit {
  self.as_constraint_layout_layout_params().set_widget_debug_name(text)
}

///|
/// Reset the ConstraintWidget
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#reset()>
pub fn Constraints_LayoutParams::reset(self : Constraints_LayoutParams) -> Unit {
  self.as_constraint_layout_layout_params().reset()
}

///|
/// validate the layout
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#validate()>
pub fn Constraints_LayoutParams::validate(
  self : Constraints_LayoutParams,
) -> Unit {
  self.as_constraint_layout_layout_params().validate()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#resolveLayoutDirection(int)>
pub fn Constraints_LayoutParams::resolve_layout_direction(
  self : Constraints_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_constraint_layout_layout_params()
  .resolve_layout_direction(layout_direction)
}

///|
/// Tag that can be used to identify a view as being a member of a group.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#getConstraintTag()>
pub fn Constraints_LayoutParams::constraint_tag(
  self : Constraints_LayoutParams,
) -> String? {
  self.as_constraint_layout_layout_params().constraint_tag()
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn Constraints_LayoutParams::set_margins(
  self : Constraints_LayoutParams,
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
pub fn Constraints_LayoutParams::set_margin_start(
  self : Constraints_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn Constraints_LayoutParams::margin_start(
  self : Constraints_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn Constraints_LayoutParams::set_margin_end(
  self : Constraints_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn Constraints_LayoutParams::margin_end(
  self : Constraints_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn Constraints_LayoutParams::is_margin_relative(
  self : Constraints_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn Constraints_LayoutParams::set_layout_direction(
  self : Constraints_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn Constraints_LayoutParams::layout_direction(
  self : Constraints_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] Constraints_LayoutParams::set_base_attributes(
  self : Constraints_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
