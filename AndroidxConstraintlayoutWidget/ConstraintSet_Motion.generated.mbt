///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion>
/// java: androidx.constraintlayout.widget.ConstraintSet$Motion
pub struct ConstraintSet_Motion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Motion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Motion with fn from_jobject(
  obj,
) {
  ConstraintSet_Motion(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Motion with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintSet$Motion")
}

///|
pub impl Eq for ConstraintSet_Motion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintSet_Motion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintSet_Motion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintSet_Motion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintSet_Motion with Eq::{equal, not_equal}

///|
pub extend ConstraintSet_Motion with Hash::{hash_combine, hash}

///|
pub extend ConstraintSet_Motion with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintSet_Motion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintSet_Motion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintSet_Motion with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintSet_Motion {
  fn as_constraint_set_motion(Self) -> ConstraintSet_Motion
}

///|
pub impl IsConstraintSet_Motion for ConstraintSet_Motion with fn as_constraint_set_motion(
  self,
) {
  self
}

///|
pub extend ConstraintSet_Motion with IsConstraintSet_Motion::{
  as_constraint_set_motion,
}

///|
pub impl @JavaLang.IsObject for ConstraintSet_Motion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintSet_Motion with @JavaLang.IsObject::{as_object}

///|
let f_constraint_set_motion__m_animate_circle_angle_to : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mAnimateCircleAngleTo",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mAnimateCircleAngleTo>
pub fn ConstraintSet_Motion::get_m_animate_circle_angle_to(
  self : ConstraintSet_Motion,
) -> Int32 {
  f_constraint_set_motion__m_animate_circle_angle_to.get_i32(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_animate_circle_angle_to(
  self : ConstraintSet_Motion,
  value : Int32,
) -> Unit {
  f_constraint_set_motion__m_animate_circle_angle_to.set_i32(self.0, value)
}

///|
let f_constraint_set_motion__m_animate_relative_to : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mAnimateRelativeTo",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mAnimateRelativeTo>
pub fn ConstraintSet_Motion::get_m_animate_relative_to(
  self : ConstraintSet_Motion,
) -> Int32 {
  f_constraint_set_motion__m_animate_relative_to.get_i32(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_animate_relative_to(
  self : ConstraintSet_Motion,
  value : Int32,
) -> Unit {
  f_constraint_set_motion__m_animate_relative_to.set_i32(self.0, value)
}

///|
let f_constraint_set_motion__m_apply : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mApply", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mApply>
pub fn ConstraintSet_Motion::get_m_apply(self : ConstraintSet_Motion) -> Bool {
  f_constraint_set_motion__m_apply.get_bool(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_apply(
  self : ConstraintSet_Motion,
  value : Bool,
) -> Unit {
  f_constraint_set_motion__m_apply.set_bool(self.0, value)
}

///|
let f_constraint_set_motion__m_draw_path : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mDrawPath", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mDrawPath>
pub fn ConstraintSet_Motion::get_m_draw_path(
  self : ConstraintSet_Motion,
) -> Int32 {
  f_constraint_set_motion__m_draw_path.get_i32(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_draw_path(
  self : ConstraintSet_Motion,
  value : Int32,
) -> Unit {
  f_constraint_set_motion__m_draw_path.set_i32(self.0, value)
}

///|
let f_constraint_set_motion__m_motion_stagger : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mMotionStagger", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mMotionStagger>
pub fn ConstraintSet_Motion::get_m_motion_stagger(
  self : ConstraintSet_Motion,
) -> Float {
  f_constraint_set_motion__m_motion_stagger.get_f32(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_motion_stagger(
  self : ConstraintSet_Motion,
  value : Float,
) -> Unit {
  f_constraint_set_motion__m_motion_stagger.set_f32(self.0, value)
}

///|
let f_constraint_set_motion__m_path_motion_arc : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mPathMotionArc", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mPathMotionArc>
pub fn ConstraintSet_Motion::get_m_path_motion_arc(
  self : ConstraintSet_Motion,
) -> Int32 {
  f_constraint_set_motion__m_path_motion_arc.get_i32(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_path_motion_arc(
  self : ConstraintSet_Motion,
  value : Int32,
) -> Unit {
  f_constraint_set_motion__m_path_motion_arc.set_i32(self.0, value)
}

///|
let f_constraint_set_motion__m_path_rotate : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mPathRotate", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mPathRotate>
pub fn ConstraintSet_Motion::get_m_path_rotate(
  self : ConstraintSet_Motion,
) -> Float {
  f_constraint_set_motion__m_path_rotate.get_f32(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_path_rotate(
  self : ConstraintSet_Motion,
  value : Float,
) -> Unit {
  f_constraint_set_motion__m_path_rotate.set_f32(self.0, value)
}

///|
let f_constraint_set_motion__m_polar_relative_to : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mPolarRelativeTo",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mPolarRelativeTo>
pub fn ConstraintSet_Motion::get_m_polar_relative_to(
  self : ConstraintSet_Motion,
) -> Int32 {
  f_constraint_set_motion__m_polar_relative_to.get_i32(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_polar_relative_to(
  self : ConstraintSet_Motion,
  value : Int32,
) -> Unit {
  f_constraint_set_motion__m_polar_relative_to.set_i32(self.0, value)
}

///|
let f_constraint_set_motion__m_quantize_interpolator_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mQuantizeInterpolatorID",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mQuantizeInterpolatorID>
pub fn ConstraintSet_Motion::get_m_quantize_interpolator_id(
  self : ConstraintSet_Motion,
) -> Int32 {
  f_constraint_set_motion__m_quantize_interpolator_id.get_i32(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_quantize_interpolator_id(
  self : ConstraintSet_Motion,
  value : Int32,
) -> Unit {
  f_constraint_set_motion__m_quantize_interpolator_id.set_i32(self.0, value)
}

///|
let f_constraint_set_motion__m_quantize_interpolator_string : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mQuantizeInterpolatorString",
  b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mQuantizeInterpolatorString>
pub fn ConstraintSet_Motion::get_m_quantize_interpolator_string(
  self : ConstraintSet_Motion,
) -> String? {
  match
    f_constraint_set_motion__m_quantize_interpolator_string.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ConstraintSet_Motion::set_m_quantize_interpolator_string(
  self : ConstraintSet_Motion,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_constraint_set_motion__m_quantize_interpolator_string.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_constraint_set_motion__m_quantize_interpolator_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mQuantizeInterpolatorType",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mQuantizeInterpolatorType>
pub fn ConstraintSet_Motion::get_m_quantize_interpolator_type(
  self : ConstraintSet_Motion,
) -> Int32 {
  f_constraint_set_motion__m_quantize_interpolator_type.get_i32(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_quantize_interpolator_type(
  self : ConstraintSet_Motion,
  value : Int32,
) -> Unit {
  f_constraint_set_motion__m_quantize_interpolator_type.set_i32(self.0, value)
}

///|
let f_constraint_set_motion__m_quantize_motion_phase : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mQuantizeMotionPhase",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mQuantizeMotionPhase>
pub fn ConstraintSet_Motion::get_m_quantize_motion_phase(
  self : ConstraintSet_Motion,
) -> Float {
  f_constraint_set_motion__m_quantize_motion_phase.get_f32(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_quantize_motion_phase(
  self : ConstraintSet_Motion,
  value : Float,
) -> Unit {
  f_constraint_set_motion__m_quantize_motion_phase.set_f32(self.0, value)
}

///|
let f_constraint_set_motion__m_quantize_motion_steps : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mQuantizeMotionSteps",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mQuantizeMotionSteps>
pub fn ConstraintSet_Motion::get_m_quantize_motion_steps(
  self : ConstraintSet_Motion,
) -> Int32 {
  f_constraint_set_motion__m_quantize_motion_steps.get_i32(self.0)
}

///|
pub fn ConstraintSet_Motion::set_m_quantize_motion_steps(
  self : ConstraintSet_Motion,
  value : Int32,
) -> Unit {
  f_constraint_set_motion__m_quantize_motion_steps.set_i32(self.0, value)
}

///|
let f_constraint_set_motion__m_transition_easing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"mTransitionEasing",
  b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#mTransitionEasing>
pub fn ConstraintSet_Motion::get_m_transition_easing(
  self : ConstraintSet_Motion,
) -> String? {
  match f_constraint_set_motion__m_transition_easing.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ConstraintSet_Motion::set_m_transition_easing(
  self : ConstraintSet_Motion,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_constraint_set_motion__m_transition_easing.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_constraint_set_motion__copy_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"copyFrom", b"(Landroidx/constraintlayout/widget/ConstraintSet$Motion;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#copyFrom(androidx.constraintlayout.widget.ConstraintSet.Motion)>
pub fn[T : IsConstraintSet_Motion] ConstraintSet_Motion::copy_from(
  self : ConstraintSet_Motion,
  src : T,
) -> Unit {
  m_constraint_set_motion__copy_from.invoke_void_obj(
    self.0,
    src.as_constraint_set_motion().as_jobject(),
  )
}

///|
let m_constraint_set_motion__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Motion", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Motion#Motion()>
pub fn ConstraintSet_Motion::new() -> ConstraintSet_Motion {
  let made = m_constraint_set_motion__new.invoke_new_0()
  match made {
    Some(obj) => ConstraintSet_Motion::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintSet_Motion::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintSet_Motion::cast(
  obj : T,
) -> ConstraintSet_Motion? {
  @JniRuntime.cast(obj.as_jobject())
}
