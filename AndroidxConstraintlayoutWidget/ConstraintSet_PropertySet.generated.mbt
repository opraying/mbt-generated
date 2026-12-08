///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.PropertySet>
/// java: androidx.constraintlayout.widget.ConstraintSet$PropertySet
pub struct ConstraintSet_PropertySet(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_PropertySet with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_PropertySet with fn from_jobject(
  obj,
) {
  ConstraintSet_PropertySet(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_PropertySet with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintSet$PropertySet")
}

///|
pub impl Eq for ConstraintSet_PropertySet with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintSet_PropertySet with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintSet_PropertySet with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintSet_PropertySet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintSet_PropertySet with Eq::{equal, not_equal}

///|
pub extend ConstraintSet_PropertySet with Hash::{hash_combine, hash}

///|
pub extend ConstraintSet_PropertySet with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintSet_PropertySet with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintSet_PropertySet",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintSet_PropertySet with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintSet_PropertySet {
  fn as_constraint_set_property_set(Self) -> ConstraintSet_PropertySet
}

///|
pub impl IsConstraintSet_PropertySet for ConstraintSet_PropertySet with fn as_constraint_set_property_set(
  self,
) {
  self
}

///|
pub extend ConstraintSet_PropertySet with IsConstraintSet_PropertySet::{
  as_constraint_set_property_set,
}

///|
pub impl @JavaLang.IsObject for ConstraintSet_PropertySet with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintSet_PropertySet with @JavaLang.IsObject::{as_object}

///|
let f_constraint_set_property_set__alpha : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$PropertySet", b"alpha", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.PropertySet#alpha>
pub fn ConstraintSet_PropertySet::get_alpha(
  self : ConstraintSet_PropertySet,
) -> Float {
  f_constraint_set_property_set__alpha.get_f32(self.0)
}

///|
pub fn ConstraintSet_PropertySet::set_alpha(
  self : ConstraintSet_PropertySet,
  value : Float,
) -> Unit {
  f_constraint_set_property_set__alpha.set_f32(self.0, value)
}

///|
let f_constraint_set_property_set__m_apply : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$PropertySet", b"mApply", b"Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.PropertySet#mApply>
pub fn ConstraintSet_PropertySet::get_m_apply(
  self : ConstraintSet_PropertySet,
) -> Bool {
  f_constraint_set_property_set__m_apply.get_bool(self.0)
}

///|
pub fn ConstraintSet_PropertySet::set_m_apply(
  self : ConstraintSet_PropertySet,
  value : Bool,
) -> Unit {
  f_constraint_set_property_set__m_apply.set_bool(self.0, value)
}

///|
let f_constraint_set_property_set__m_progress : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$PropertySet", b"mProgress", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.PropertySet#mProgress>
pub fn ConstraintSet_PropertySet::get_m_progress(
  self : ConstraintSet_PropertySet,
) -> Float {
  f_constraint_set_property_set__m_progress.get_f32(self.0)
}

///|
pub fn ConstraintSet_PropertySet::set_m_progress(
  self : ConstraintSet_PropertySet,
  value : Float,
) -> Unit {
  f_constraint_set_property_set__m_progress.set_f32(self.0, value)
}

///|
let f_constraint_set_property_set__m_visibility_mode : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$PropertySet", b"mVisibilityMode",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.PropertySet#mVisibilityMode>
pub fn ConstraintSet_PropertySet::get_m_visibility_mode(
  self : ConstraintSet_PropertySet,
) -> Int32 {
  f_constraint_set_property_set__m_visibility_mode.get_i32(self.0)
}

///|
pub fn ConstraintSet_PropertySet::set_m_visibility_mode(
  self : ConstraintSet_PropertySet,
  value : Int32,
) -> Unit {
  f_constraint_set_property_set__m_visibility_mode.set_i32(self.0, value)
}

///|
let f_constraint_set_property_set__visibility : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$PropertySet", b"visibility", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.PropertySet#visibility>
pub fn ConstraintSet_PropertySet::get_visibility(
  self : ConstraintSet_PropertySet,
) -> Int32 {
  f_constraint_set_property_set__visibility.get_i32(self.0)
}

///|
pub fn ConstraintSet_PropertySet::set_visibility(
  self : ConstraintSet_PropertySet,
  value : Int32,
) -> Unit {
  f_constraint_set_property_set__visibility.set_i32(self.0, value)
}

///|
let m_constraint_set_property_set__copy_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$PropertySet", b"copyFrom", b"(Landroidx/constraintlayout/widget/ConstraintSet$PropertySet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.PropertySet#copyFrom(androidx.constraintlayout.widget.ConstraintSet.PropertySet)>
pub fn[T : IsConstraintSet_PropertySet] ConstraintSet_PropertySet::copy_from(
  self : ConstraintSet_PropertySet,
  src : T,
) -> Unit {
  m_constraint_set_property_set__copy_from.invoke_void_obj(
    self.0,
    src.as_constraint_set_property_set().as_jobject(),
  )
}

///|
let m_constraint_set_property_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$PropertySet", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.PropertySet#PropertySet()>
pub fn ConstraintSet_PropertySet::new() -> ConstraintSet_PropertySet {
  let made = m_constraint_set_property_set__new.invoke_new_0()
  match made {
    Some(obj) => ConstraintSet_PropertySet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintSet_PropertySet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintSet_PropertySet::cast(
  obj : T,
) -> ConstraintSet_PropertySet? {
  @JniRuntime.cast(obj.as_jobject())
}
