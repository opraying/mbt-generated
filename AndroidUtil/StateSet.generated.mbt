///|
/// State sets are arrays of positive ints where each element represents the state of a `android.view.View` (e.g.
/// Docs: <https://developer.android.com/reference/android/util/StateSet>
/// java: android.util.StateSet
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
  Some(b"android/util/StateSet")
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
let f_state_set__nothing : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/StateSet", b"NOTHING", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/StateSet#NOTHING>
pub fn StateSet::get_nothing() -> @JniRuntime.JIntArray? {
  match f_state_set__nothing.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let f_state_set__wild_card : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/StateSet", b"WILD_CARD", b"[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/StateSet#WILD_CARD>
pub fn StateSet::get_wild_card() -> @JniRuntime.JIntArray? {
  match f_state_set__wild_card.get_static_obj() {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_state_set__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/StateSet", b"dump", b"([I)Ljava/lang/String;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/StateSet#dump(int[])>
pub fn StateSet::dump(states : @JniRuntime.JIntArray) -> String? {
  let value = m_state_set__dump.invoke_static_string_obj(states.as_jobject())
  value
}

///|
let m_state_set__is_wild_card : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/StateSet", b"isWildCard", b"([I)Z", true,
)

///|
/// Return whether the stateSetOrSpec is matched by all StateSets.
/// Docs: <https://developer.android.com/reference/android/util/StateSet#isWildCard(int[])>
pub fn StateSet::is_wild_card(
  state_set_or_spec : @JniRuntime.JIntArray,
) -> Bool {
  let value = m_state_set__is_wild_card.invoke_static_bool_obj(
    state_set_or_spec.as_jobject(),
  )
  value
}

///|
let m_state_set__state_set_matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/StateSet", b"stateSetMatches", b"([I[I)Z", true,
)

///|
/// Return whether the stateSet matches the desired stateSpec.
/// Docs: <https://developer.android.com/reference/android/util/StateSet#stateSetMatches(int[],%20int[])>
pub fn StateSet::state_set_matches(
  state_spec : @JniRuntime.JIntArray,
  state_set : @JniRuntime.JIntArray,
) -> Bool {
  let args = m_state_set__state_set_matches.borrow_args(2)
  let held0 = state_spec.as_jobject()
  args.set_obj(0, held0)
  let held1 = state_set.as_jobject()
  args.set_obj(1, held1)
  let value = m_state_set__state_set_matches.invoke_static_bool(args)
  m_state_set__state_set_matches.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_state_set__state_set_matches_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/StateSet", b"stateSetMatches", b"([II)Z", true,
)

///|
/// Return whether the state matches the desired stateSpec.
/// Docs: <https://developer.android.com/reference/android/util/StateSet#stateSetMatches(int[],%20int)>
pub fn StateSet::state_set_matches_int(
  state_spec : @JniRuntime.JIntArray,
  state : Int32,
) -> Bool {
  let args = m_state_set__state_set_matches_int.borrow_args(2)
  let held0 = state_spec.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, state)
  let value = m_state_set__state_set_matches_int.invoke_static_bool(args)
  m_state_set__state_set_matches_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_state_set__trim_state_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/StateSet", b"trimStateSet", b"([II)[I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/StateSet#trimStateSet(int[],%20int)>
pub fn StateSet::trim_state_set(
  states : @JniRuntime.JIntArray,
  new_size : Int32,
) -> @JniRuntime.JIntArray? {
  let args = m_state_set__trim_state_set.borrow_args(2)
  let held0 = states.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, new_size)
  let value = m_state_set__trim_state_set.invoke_static_obj(args)
  m_state_set__trim_state_set.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StateSet::cast(obj : T) -> StateSet? {
  @JniRuntime.cast(obj.as_jobject())
}
