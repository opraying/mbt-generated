///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStates>
/// java: androidx.constraintlayout.widget.ConstraintLayoutStates
pub struct ConstraintLayoutStates(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintLayoutStates with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintLayoutStates with fn from_jobject(
  obj,
) {
  ConstraintLayoutStates(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintLayoutStates with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintLayoutStates")
}

///|
pub impl Eq for ConstraintLayoutStates with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintLayoutStates with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintLayoutStates with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintLayoutStates with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintLayoutStates with Eq::{equal, not_equal}

///|
pub extend ConstraintLayoutStates with Hash::{hash_combine, hash}

///|
pub extend ConstraintLayoutStates with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintLayoutStates with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintLayoutStates",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintLayoutStates with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintLayoutStates {
  fn as_constraint_layout_states(Self) -> ConstraintLayoutStates
}

///|
pub impl IsConstraintLayoutStates for ConstraintLayoutStates with fn as_constraint_layout_states(
  self,
) {
  self
}

///|
pub extend ConstraintLayoutStates with IsConstraintLayoutStates::{
  as_constraint_layout_states,
}

///|
pub impl @JavaLang.IsObject for ConstraintLayoutStates with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintLayoutStates with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStates#TAG>
pub const ConstraintLayoutStates_TAG : String = "ConstraintLayoutStates"

///|
let m_constraint_layout_states__needs_to_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStates", b"needsToChange", b"(IFF)Z",
  false,
)

///|
/// Return true if it needs to change
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStates#needsToChange(int,%20float,%20float)>
pub fn ConstraintLayoutStates::needs_to_change(
  self : ConstraintLayoutStates,
  id : Int32,
  width : Float,
  height : Float,
) -> Bool {
  let args = m_constraint_layout_states__needs_to_change.borrow_args(3)
  args.set_i32(0, id)
  args.set_f32(1, width)
  args.set_f32(2, height)
  let value = m_constraint_layout_states__needs_to_change.invoke_bool(
    self.0,
    args,
  )
  m_constraint_layout_states__needs_to_change.release_args()
  value
}

///|
let m_constraint_layout_states__set_on_constraints_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStates", b"setOnConstraintsChanged",
  b"(Landroidx/constraintlayout/widget/ConstraintsChangedListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStates#setOnConstraintsChanged(androidx.constraintlayout.widget.ConstraintsChangedListener)>
pub fn[T : IsConstraintsChangedListener] ConstraintLayoutStates::set_on_constraints_changed(
  self : ConstraintLayoutStates,
  constraints_changed_listener : T,
) -> Unit {
  m_constraint_layout_states__set_on_constraints_changed.invoke_void_obj(
    self.0,
    constraints_changed_listener.as_constraints_changed_listener().as_jobject(),
  )
}

///|
let m_constraint_layout_states__update_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayoutStates", b"updateConstraints",
  b"(IFF)V", false,
)

///|
/// updateConstraints for the view with the id and width and height
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayoutStates#updateConstraints(int,%20float,%20float)>
pub fn ConstraintLayoutStates::update_constraints(
  self : ConstraintLayoutStates,
  id : Int32,
  width : Float,
  height : Float,
) -> Unit {
  let args = m_constraint_layout_states__update_constraints.borrow_args(3)
  args.set_i32(0, id)
  args.set_f32(1, width)
  args.set_f32(2, height)
  m_constraint_layout_states__update_constraints.invoke_void(self.0, args)
  m_constraint_layout_states__update_constraints.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintLayoutStates::cast(
  obj : T,
) -> ConstraintLayoutStates? {
  @JniRuntime.cast(obj.as_jobject())
}
