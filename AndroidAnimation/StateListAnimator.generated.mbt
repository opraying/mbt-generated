/// Docs: <https://developer.android.com/reference/android/animation/StateListAnimator>
/// java: android.animation.StateListAnimator
pub struct StateListAnimator(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for StateListAnimator with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for StateListAnimator with from_jobject(obj) {
  StateListAnimator(obj)
}

pub impl @JniRuntime.JavaObject for StateListAnimator with static_class_name() {
  Some(b"android/animation/StateListAnimator")
}

pub impl Eq for StateListAnimator with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for StateListAnimator with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for StateListAnimator with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend StateListAnimator with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend StateListAnimator with Eq::{equal, not_equal}

pub extend StateListAnimator with Hash::{hash_combine, hash}

pub extend StateListAnimator with Show::{output, to_string}

pub impl @debug.Debug for StateListAnimator with to_repr(self) {
  @debug.Repr::opaque_("StateListAnimator", @debug.Repr::literal(self.0.to_string()))
}

pub extend StateListAnimator with @debug.Debug::{to_repr}

pub(open) trait IsStateListAnimator {
  as_state_list_animator(Self) -> StateListAnimator
}

pub impl IsStateListAnimator for StateListAnimator with as_state_list_animator(self) {
  self
}

pub extend StateListAnimator with IsStateListAnimator::{as_state_list_animator}

pub impl @JavaLang.IsCloneable for StateListAnimator with as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

pub extend StateListAnimator with @JavaLang.IsCloneable::{as_cloneable}

pub impl @JavaLang.IsObject for StateListAnimator with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend StateListAnimator with @JavaLang.IsObject::{as_object}

let m_state_list_animator__add_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/StateListAnimator", b"addState", b"([ILandroid/animation/Animator;)V", false)
/// Docs: <https://developer.android.com/reference/android/animation/StateListAnimator#addState(int[],%20android.animation.Animator)>
pub fn[T : IsAnimator] StateListAnimator::add_state(self : StateListAnimator, specs : @JniRuntime.JIntArray, animator : T) -> Unit {
  let args = m_state_list_animator__add_state.borrow_args(2)
  let held0 = specs.as_jobject()
  args.set_obj(0, held0)
  let held1 = animator.as_animator().as_jobject()
  args.set_obj(1, held1)
  m_state_list_animator__add_state.invoke_void(self.0, args)
  m_state_list_animator__add_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_state_list_animator__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/StateListAnimator", b"clone", b"()Landroid/animation/StateListAnimator;", false)
/// Docs: <https://developer.android.com/reference/android/animation/StateListAnimator#clone()>
pub fn StateListAnimator::clone(self : StateListAnimator) -> StateListAnimator? {
  let value = m_state_list_animator__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(StateListAnimator::from_jobject(obj))
  }
}

let m_state_list_animator__jump_to_current_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/StateListAnimator", b"jumpToCurrentState", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/animation/StateListAnimator#jumpToCurrentState()>
pub fn StateListAnimator::jump_to_current_state(self : StateListAnimator) -> Unit {
  m_state_list_animator__jump_to_current_state.invoke_void_0(self.0)
}

let m_state_list_animator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/animation/StateListAnimator", b"<init>", b"()V", false)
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

pub fn[T : @JniRuntime.JavaObject] StateListAnimator::cast(obj : T) -> StateListAnimator? {
  @JniRuntime.cast(obj.as_jobject())
}

