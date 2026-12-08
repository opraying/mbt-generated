///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Constraint>
/// java: androidx.constraintlayout.widget.ConstraintSet$Constraint
pub struct ConstraintSet_Constraint(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Constraint with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Constraint with fn from_jobject(
  obj,
) {
  ConstraintSet_Constraint(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Constraint with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintSet$Constraint")
}

///|
pub impl Eq for ConstraintSet_Constraint with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintSet_Constraint with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintSet_Constraint with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintSet_Constraint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintSet_Constraint with Eq::{equal, not_equal}

///|
pub extend ConstraintSet_Constraint with Hash::{hash_combine, hash}

///|
pub extend ConstraintSet_Constraint with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintSet_Constraint with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintSet_Constraint",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintSet_Constraint with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintSet_Constraint {
  fn as_constraint_set_constraint(Self) -> ConstraintSet_Constraint
}

///|
pub impl IsConstraintSet_Constraint for ConstraintSet_Constraint with fn as_constraint_set_constraint(
  self,
) {
  self
}

///|
pub extend ConstraintSet_Constraint with IsConstraintSet_Constraint::{
  as_constraint_set_constraint,
}

///|
pub impl @JavaLang.IsObject for ConstraintSet_Constraint with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintSet_Constraint with @JavaLang.IsObject::{as_object}

///|
let f_constraint_set_constraint__layout : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Constraint", b"layout", b"Landroidx/constraintlayout/widget/ConstraintSet$Layout;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Constraint#layout>
pub fn ConstraintSet_Constraint::get_layout(
  self : ConstraintSet_Constraint,
) -> ConstraintSet_Layout? {
  match f_constraint_set_constraint__layout.get_obj(self.0) {
    None => None
    Some(obj) => Some(ConstraintSet_Layout::from_jobject(obj))
  }
}

///|
let f_constraint_set_constraint__m_custom_constraints : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Constraint", b"mCustomConstraints",
  b"Ljava/util/HashMap;", false,
)

///|
/// signature: Ljava/util/HashMap<Ljava/lang/String;Landroidx/constraintlayout/widget/ConstraintAttribute;>;
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Constraint#mCustomConstraints>
pub fn ConstraintSet_Constraint::get_m_custom_constraints(
  self : ConstraintSet_Constraint,
) -> @JavaUtil.HashMap[@JniRuntime.JObject, @JniRuntime.JObject]? {
  match f_constraint_set_constraint__m_custom_constraints.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.HashMap::from_jobject(obj))
  }
}

///|
pub fn ConstraintSet_Constraint::set_m_custom_constraints(
  self : ConstraintSet_Constraint,
  value : @JavaUtil.HashMap[@JniRuntime.JObject, @JniRuntime.JObject],
) -> Unit {
  f_constraint_set_constraint__m_custom_constraints.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_constraint_set_constraint__motion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Constraint", b"motion", b"Landroidx/constraintlayout/widget/ConstraintSet$Motion;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Constraint#motion>
pub fn ConstraintSet_Constraint::get_motion(
  self : ConstraintSet_Constraint,
) -> ConstraintSet_Motion? {
  match f_constraint_set_constraint__motion.get_obj(self.0) {
    None => None
    Some(obj) => Some(ConstraintSet_Motion::from_jobject(obj))
  }
}

///|
let f_constraint_set_constraint__property_set : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Constraint", b"propertySet", b"Landroidx/constraintlayout/widget/ConstraintSet$PropertySet;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Constraint#propertySet>
pub fn ConstraintSet_Constraint::get_property_set(
  self : ConstraintSet_Constraint,
) -> ConstraintSet_PropertySet? {
  match f_constraint_set_constraint__property_set.get_obj(self.0) {
    None => None
    Some(obj) => Some(ConstraintSet_PropertySet::from_jobject(obj))
  }
}

///|
let f_constraint_set_constraint__transform : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Constraint", b"transform", b"Landroidx/constraintlayout/widget/ConstraintSet$Transform;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Constraint#transform>
pub fn ConstraintSet_Constraint::get_transform(
  self : ConstraintSet_Constraint,
) -> ConstraintSet_Transform? {
  match f_constraint_set_constraint__transform.get_obj(self.0) {
    None => None
    Some(obj) => Some(ConstraintSet_Transform::from_jobject(obj))
  }
}

///|
let m_constraint_set_constraint__apply_delta : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Constraint", b"applyDelta", b"(Landroidx/constraintlayout/widget/ConstraintSet$Constraint;)V",
  false,
)

///|
/// Apply a delta to a constraint
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Constraint#applyDelta(androidx.constraintlayout.widget.ConstraintSet.Constraint)>
pub fn[T : IsConstraintSet_Constraint] ConstraintSet_Constraint::apply_delta(
  self : ConstraintSet_Constraint,
  c : T,
) -> Unit {
  m_constraint_set_constraint__apply_delta.invoke_void_obj(
    self.0,
    c.as_constraint_set_constraint().as_jobject(),
  )
}

///|
let m_constraint_set_constraint__apply_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Constraint", b"applyTo", b"(Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;)V",
  false,
)

///|
/// apply ConstraintSet to the layout params
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Constraint#applyTo(androidx.constraintlayout.widget.ConstraintLayout.LayoutParams)>
pub fn[T : IsConstraintLayout_LayoutParams] ConstraintSet_Constraint::apply_to(
  self : ConstraintSet_Constraint,
  param : T,
) -> Unit {
  m_constraint_set_constraint__apply_to.invoke_void_obj(
    self.0,
    param.as_constraint_layout_layout_params().as_jobject(),
  )
}

///|
let m_constraint_set_constraint__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Constraint", b"clone", b"()Landroidx/constraintlayout/widget/ConstraintSet$Constraint;",
  false,
)

///|
/// Return a copy of the Constraint
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Constraint#clone()>
pub fn ConstraintSet_Constraint::clone(
  self : ConstraintSet_Constraint,
) -> ConstraintSet_Constraint? {
  let value = m_constraint_set_constraint__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ConstraintSet_Constraint::from_jobject(obj))
  }
}

///|
let m_constraint_set_constraint__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Constraint", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Constraint#Constraint()>
pub fn ConstraintSet_Constraint::new() -> ConstraintSet_Constraint {
  let made = m_constraint_set_constraint__new.invoke_new_0()
  match made {
    Some(obj) => ConstraintSet_Constraint::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintSet_Constraint::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraint_set_constraint__print_delta : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Constraint", b"printDelta", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Apply a delta file
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Constraint#printDelta(java.lang.String)>
pub fn ConstraintSet_Constraint::print_delta(
  self : ConstraintSet_Constraint,
  tag : String,
) -> Unit {
  let args = m_constraint_set_constraint__print_delta.borrow_args(1)
  args.set_string(0, tag)
  m_constraint_set_constraint__print_delta.invoke_void(self.0, args)
  args.drop_locals()
  m_constraint_set_constraint__print_delta.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintSet_Constraint::cast(
  obj : T,
) -> ConstraintSet_Constraint? {
  @JniRuntime.cast(obj.as_jobject())
}
