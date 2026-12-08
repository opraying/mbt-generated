///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/StateSet>
/// java: androidx.constraintlayout.widget.StateSet
pub struct StateSet(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateSet with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateSet with fn from_jobject(obj) {
  StateSet(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateSet with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/StateSet")
}

///|
pub impl Eq for StateSet with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateSet with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateSet with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateSet with Eq::{equal, not_equal}

///|
pub extend StateSet with Hash::{hash_combine, hash}

///|
pub extend StateSet with Show::{output, to_string}

///|
pub impl @debug.Debug for StateSet with fn to_repr(self) {
  @debug.Repr::opaque_("StateSet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StateSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateSet {
  fn as_state_set(Self) -> StateSet
}

///|
pub impl IsStateSet for StateSet with fn as_state_set(self) {
  self
}

///|
pub extend StateSet with IsStateSet::{as_state_set}

///|
pub impl @JavaLang.IsObject for StateSet with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StateSet with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/StateSet#TAG>
pub const StateSet_TAG : String = "ConstraintLayoutStates"

///|
let m_state_set__convert_to_constraint_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/StateSet", b"convertToConstraintSet", b"(IIFF)I",
  false,
)

///|
/// converts a state to a constraintSet
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/StateSet#convertToConstraintSet(int,%20int,%20float,%20float)>
pub fn StateSet::convert_to_constraint_set(
  self : StateSet,
  current_constrain_sett_id : Int32,
  state_id : Int32,
  width : Float,
  height : Float,
) -> Int32 {
  let args = m_state_set__convert_to_constraint_set.borrow_args(4)
  args.set_i32(0, current_constrain_sett_id)
  args.set_i32(1, state_id)
  args.set_f32(2, width)
  args.set_f32(3, height)
  let value = m_state_set__convert_to_constraint_set.invoke_i32(self.0, args)
  m_state_set__convert_to_constraint_set.release_args()
  value
}

///|
let m_state_set__needs_to_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/StateSet", b"needsToChange", b"(IFF)Z", false,
)

///|
/// will the layout need to change
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/StateSet#needsToChange(int,%20float,%20float)>
pub fn StateSet::needs_to_change(
  self : StateSet,
  id : Int32,
  width : Float,
  height : Float,
) -> Bool {
  let args = m_state_set__needs_to_change.borrow_args(3)
  args.set_i32(0, id)
  args.set_f32(1, width)
  args.set_f32(2, height)
  let value = m_state_set__needs_to_change.invoke_bool(self.0, args)
  m_state_set__needs_to_change.release_args()
  value
}

///|
let m_state_set__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/StateSet", b"<init>", b"(Landroid/content/Context;Lorg/xmlpull/v1/XmlPullParser;)V",
  false,
)

///|
/// Parse a StateSet
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/StateSet#StateSet(android.content.Context,%20org.xmlpull.v1.XmlPullParser)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @OrgXmlpullV1.IsXmlPullParser] StateSet::new(
  context : T0,
  parser : T1,
) -> StateSet {
  let args = m_state_set__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = parser.as_xml_pull_parser().as_jobject()
  args.set_obj(1, held1)
  let made = m_state_set__new.invoke_new(args)
  m_state_set__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => StateSet::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StateSet::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_state_set__set_on_constraints_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/StateSet", b"setOnConstraintsChanged", b"(Landroidx/constraintlayout/widget/ConstraintsChangedListener;)V",
  false,
)

///|
/// listen for changes in constraintSet
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/StateSet#setOnConstraintsChanged(androidx.constraintlayout.widget.ConstraintsChangedListener)>
pub fn[T : IsConstraintsChangedListener] StateSet::set_on_constraints_changed(
  self : StateSet,
  constraints_changed_listener : T,
) -> Unit {
  m_state_set__set_on_constraints_changed.invoke_void_obj(
    self.0,
    constraints_changed_listener.as_constraints_changed_listener().as_jobject(),
  )
}

///|
let m_state_set__state_get_constraint_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/StateSet", b"stateGetConstraintID", b"(III)I",
  false,
)

///|
/// Get the constraint id for a state
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/StateSet#stateGetConstraintID(int,%20int,%20int)>
pub fn StateSet::state_get_constraint_id(
  self : StateSet,
  id : Int32,
  width : Int32,
  height : Int32,
) -> Int32 {
  let args = m_state_set__state_get_constraint_id.borrow_args(3)
  args.set_i32(0, id)
  args.set_i32(1, width)
  args.set_i32(2, height)
  let value = m_state_set__state_get_constraint_id.invoke_i32(self.0, args)
  m_state_set__state_get_constraint_id.release_args()
  value
}

///|
let m_state_set__update_constraints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/StateSet", b"updateConstraints", b"(IIFF)I",
  false,
)

///|
/// Update the Constraints
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/StateSet#updateConstraints(int,%20int,%20float,%20float)>
pub fn StateSet::update_constraints(
  self : StateSet,
  current_id : Int32,
  id : Int32,
  width : Float,
  height : Float,
) -> Int32 {
  let args = m_state_set__update_constraints.borrow_args(4)
  args.set_i32(0, current_id)
  args.set_i32(1, id)
  args.set_f32(2, width)
  args.set_f32(3, height)
  let value = m_state_set__update_constraints.invoke_i32(self.0, args)
  m_state_set__update_constraints.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StateSet::cast(obj : T) -> StateSet? {
  @JniRuntime.cast(obj.as_jobject())
}
