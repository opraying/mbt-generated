///|
/// Docs: <https://developer.android.com/reference/android/animation/StateListAnimator>
/// java: android.animation.StateListAnimator
pub struct StateListAnimator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StateListAnimator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StateListAnimator with fn from_jobject(obj) {
  StateListAnimator(obj)
}

///|
pub impl @JniRuntime.JavaObject for StateListAnimator with fn static_class_name() {
  Some(b"android/animation/StateListAnimator")
}

///|
pub impl Eq for StateListAnimator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StateListAnimator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StateListAnimator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateListAnimator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateListAnimator with Eq::{equal, not_equal}

///|
pub extend StateListAnimator with Hash::{hash_combine, hash}

///|
pub extend StateListAnimator with Show::{output, to_string}

///|
pub impl @debug.Debug for StateListAnimator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StateListAnimator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StateListAnimator with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateListAnimator {
  fn as_state_list_animator(Self) -> StateListAnimator
}

///|
pub impl IsStateListAnimator for StateListAnimator with fn as_state_list_animator(
  self,
) {
  self
}

///|
pub extend StateListAnimator with IsStateListAnimator::{as_state_list_animator}

///|
pub impl @JavaLang.IsCloneable for StateListAnimator with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend StateListAnimator with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for StateListAnimator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StateListAnimator with @JavaLang.IsObject::{as_object}

///|
let m_state_list_animator__add_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/StateListAnimator", b"addState", b"([ILandroid/animation/Animator;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/StateListAnimator#addState(int[],%20android.animation.Animator)>
pub fn[T : IsAnimator] StateListAnimator::add_state(
  self : StateListAnimator,
  specs : @JniRuntime.JIntArray,
  animator : T,
) -> Unit {
  m_state_list_animator__add_state.invoke_void_obj_obj(
    self.0,
    specs.as_jobject(),
    animator.as_animator().as_jobject(),
  )
}

///|
let m_state_list_animator__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/StateListAnimator", b"clone", b"()Landroid/animation/StateListAnimator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/StateListAnimator#clone()>
pub fn StateListAnimator::clone(self : StateListAnimator) -> StateListAnimator? {
  let value = m_state_list_animator__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(StateListAnimator::from_jobject(obj))
  }
}

///|
let m_state_list_animator__jump_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/StateListAnimator", b"jumpToCurrentState", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/StateListAnimator#jumpToCurrentState()>
pub fn StateListAnimator::jump_to_current_state(
  self : StateListAnimator,
) -> Unit {
  m_state_list_animator__jump_to_current_state.invoke_void_0(self.0)
}

///|
let m_state_list_animator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/StateListAnimator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/StateListAnimator#StateListAnimator()>
pub fn StateListAnimator::new() -> StateListAnimator {
  let made = m_state_list_animator__new.invoke_new_0()
  match made {
    Some(obj) => StateListAnimator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StateListAnimator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StateListAnimator::cast(
  obj : T,
) -> StateListAnimator? {
  @JniRuntime.cast(obj.as_jobject())
}
