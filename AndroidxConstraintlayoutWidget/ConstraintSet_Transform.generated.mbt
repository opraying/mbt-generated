///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform>
/// java: androidx.constraintlayout.widget.ConstraintSet$Transform
pub struct ConstraintSet_Transform(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Transform with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Transform with fn from_jobject(
  obj,
) {
  ConstraintSet_Transform(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Transform with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintSet$Transform")
}

///|
pub impl Eq for ConstraintSet_Transform with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintSet_Transform with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintSet_Transform with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintSet_Transform with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintSet_Transform with Eq::{equal, not_equal}

///|
pub extend ConstraintSet_Transform with Hash::{hash_combine, hash}

///|
pub extend ConstraintSet_Transform with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintSet_Transform with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintSet_Transform",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintSet_Transform with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintSet_Transform {
  fn as_constraint_set_transform(Self) -> ConstraintSet_Transform
}

///|
pub impl IsConstraintSet_Transform for ConstraintSet_Transform with fn as_constraint_set_transform(
  self,
) {
  self
}

///|
pub extend ConstraintSet_Transform with IsConstraintSet_Transform::{
  as_constraint_set_transform,
}

///|
pub impl @JavaLang.IsObject for ConstraintSet_Transform with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintSet_Transform with @JavaLang.IsObject::{as_object}

///|
let f_constraint_set_transform__apply_elevation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"applyElevation",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#applyElevation>
pub fn ConstraintSet_Transform::get_apply_elevation(
  self : ConstraintSet_Transform,
) -> Bool {
  f_constraint_set_transform__apply_elevation.get_bool(self.0)
}

///|
pub fn ConstraintSet_Transform::set_apply_elevation(
  self : ConstraintSet_Transform,
  value : Bool,
) -> Unit {
  f_constraint_set_transform__apply_elevation.set_bool(self.0, value)
}

///|
let f_constraint_set_transform__elevation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"elevation", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#elevation>
pub fn ConstraintSet_Transform::get_elevation(
  self : ConstraintSet_Transform,
) -> Float {
  f_constraint_set_transform__elevation.get_f32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_elevation(
  self : ConstraintSet_Transform,
  value : Float,
) -> Unit {
  f_constraint_set_transform__elevation.set_f32(self.0, value)
}

///|
let f_constraint_set_transform__m_apply : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"mApply", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#mApply>
pub fn ConstraintSet_Transform::get_m_apply(
  self : ConstraintSet_Transform,
) -> Bool {
  f_constraint_set_transform__m_apply.get_bool(self.0)
}

///|
pub fn ConstraintSet_Transform::set_m_apply(
  self : ConstraintSet_Transform,
  value : Bool,
) -> Unit {
  f_constraint_set_transform__m_apply.set_bool(self.0, value)
}

///|
let f_constraint_set_transform__rotation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"rotation", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#rotation>
pub fn ConstraintSet_Transform::get_rotation(
  self : ConstraintSet_Transform,
) -> Float {
  f_constraint_set_transform__rotation.get_f32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_rotation(
  self : ConstraintSet_Transform,
  value : Float,
) -> Unit {
  f_constraint_set_transform__rotation.set_f32(self.0, value)
}

///|
let f_constraint_set_transform__rotation_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"rotationX", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#rotationX>
pub fn ConstraintSet_Transform::get_rotation_x(
  self : ConstraintSet_Transform,
) -> Float {
  f_constraint_set_transform__rotation_x.get_f32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_rotation_x(
  self : ConstraintSet_Transform,
  value : Float,
) -> Unit {
  f_constraint_set_transform__rotation_x.set_f32(self.0, value)
}

///|
let f_constraint_set_transform__rotation_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"rotationY", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#rotationY>
pub fn ConstraintSet_Transform::get_rotation_y(
  self : ConstraintSet_Transform,
) -> Float {
  f_constraint_set_transform__rotation_y.get_f32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_rotation_y(
  self : ConstraintSet_Transform,
  value : Float,
) -> Unit {
  f_constraint_set_transform__rotation_y.set_f32(self.0, value)
}

///|
let f_constraint_set_transform__scale_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"scaleX", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#scaleX>
pub fn ConstraintSet_Transform::get_scale_x(
  self : ConstraintSet_Transform,
) -> Float {
  f_constraint_set_transform__scale_x.get_f32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_scale_x(
  self : ConstraintSet_Transform,
  value : Float,
) -> Unit {
  f_constraint_set_transform__scale_x.set_f32(self.0, value)
}

///|
let f_constraint_set_transform__scale_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"scaleY", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#scaleY>
pub fn ConstraintSet_Transform::get_scale_y(
  self : ConstraintSet_Transform,
) -> Float {
  f_constraint_set_transform__scale_y.get_f32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_scale_y(
  self : ConstraintSet_Transform,
  value : Float,
) -> Unit {
  f_constraint_set_transform__scale_y.set_f32(self.0, value)
}

///|
let f_constraint_set_transform__transform_pivot_target : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"transformPivotTarget",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#transformPivotTarget>
pub fn ConstraintSet_Transform::get_transform_pivot_target(
  self : ConstraintSet_Transform,
) -> Int32 {
  f_constraint_set_transform__transform_pivot_target.get_i32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_transform_pivot_target(
  self : ConstraintSet_Transform,
  value : Int32,
) -> Unit {
  f_constraint_set_transform__transform_pivot_target.set_i32(self.0, value)
}

///|
let f_constraint_set_transform__transform_pivot_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"transformPivotX",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#transformPivotX>
pub fn ConstraintSet_Transform::get_transform_pivot_x(
  self : ConstraintSet_Transform,
) -> Float {
  f_constraint_set_transform__transform_pivot_x.get_f32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_transform_pivot_x(
  self : ConstraintSet_Transform,
  value : Float,
) -> Unit {
  f_constraint_set_transform__transform_pivot_x.set_f32(self.0, value)
}

///|
let f_constraint_set_transform__transform_pivot_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"transformPivotY",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#transformPivotY>
pub fn ConstraintSet_Transform::get_transform_pivot_y(
  self : ConstraintSet_Transform,
) -> Float {
  f_constraint_set_transform__transform_pivot_y.get_f32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_transform_pivot_y(
  self : ConstraintSet_Transform,
  value : Float,
) -> Unit {
  f_constraint_set_transform__transform_pivot_y.set_f32(self.0, value)
}

///|
let f_constraint_set_transform__translation_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"translationX", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#translationX>
pub fn ConstraintSet_Transform::get_translation_x(
  self : ConstraintSet_Transform,
) -> Float {
  f_constraint_set_transform__translation_x.get_f32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_translation_x(
  self : ConstraintSet_Transform,
  value : Float,
) -> Unit {
  f_constraint_set_transform__translation_x.set_f32(self.0, value)
}

///|
let f_constraint_set_transform__translation_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"translationY", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#translationY>
pub fn ConstraintSet_Transform::get_translation_y(
  self : ConstraintSet_Transform,
) -> Float {
  f_constraint_set_transform__translation_y.get_f32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_translation_y(
  self : ConstraintSet_Transform,
  value : Float,
) -> Unit {
  f_constraint_set_transform__translation_y.set_f32(self.0, value)
}

///|
let f_constraint_set_transform__translation_z : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"translationZ", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#translationZ>
pub fn ConstraintSet_Transform::get_translation_z(
  self : ConstraintSet_Transform,
) -> Float {
  f_constraint_set_transform__translation_z.get_f32(self.0)
}

///|
pub fn ConstraintSet_Transform::set_translation_z(
  self : ConstraintSet_Transform,
  value : Float,
) -> Unit {
  f_constraint_set_transform__translation_z.set_f32(self.0, value)
}

///|
let m_constraint_set_transform__copy_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"copyFrom", b"(Landroidx/constraintlayout/widget/ConstraintSet$Transform;)V",
  false,
)

///|
/// Copy Transform from src
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#copyFrom(androidx.constraintlayout.widget.ConstraintSet.Transform)>
pub fn[T : IsConstraintSet_Transform] ConstraintSet_Transform::copy_from(
  self : ConstraintSet_Transform,
  src : T,
) -> Unit {
  m_constraint_set_transform__copy_from.invoke_void_obj(
    self.0,
    src.as_constraint_set_transform().as_jobject(),
  )
}

///|
let m_constraint_set_transform__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Transform", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Transform#Transform()>
pub fn ConstraintSet_Transform::new() -> ConstraintSet_Transform {
  let made = m_constraint_set_transform__new.invoke_new_0()
  match made {
    Some(obj) => ConstraintSet_Transform::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintSet_Transform::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintSet_Transform::cast(
  obj : T,
) -> ConstraintSet_Transform? {
  @JniRuntime.cast(obj.as_jobject())
}
