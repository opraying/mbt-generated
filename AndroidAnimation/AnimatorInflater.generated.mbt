///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorInflater>
/// java: android.animation.AnimatorInflater
pub struct AnimatorInflater(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimatorInflater with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimatorInflater with fn from_jobject(obj) {
  AnimatorInflater(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimatorInflater with fn static_class_name() {
  Some(b"android/animation/AnimatorInflater")
}

///|
pub impl Eq for AnimatorInflater with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimatorInflater with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimatorInflater with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimatorInflater with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimatorInflater with Eq::{equal, not_equal}

///|
pub extend AnimatorInflater with Hash::{hash_combine, hash}

///|
pub extend AnimatorInflater with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimatorInflater with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnimatorInflater",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimatorInflater with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimatorInflater {
  fn as_animator_inflater(Self) -> AnimatorInflater
}

///|
pub impl IsAnimatorInflater for AnimatorInflater with fn as_animator_inflater(
  self,
) {
  self
}

///|
pub extend AnimatorInflater with IsAnimatorInflater::{as_animator_inflater}

///|
pub impl @JavaLang.IsObject for AnimatorInflater with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimatorInflater with @JavaLang.IsObject::{as_object}

///|
let m_animator_inflater__load_animator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorInflater", b"loadAnimator", b"(Landroid/content/Context;I)Landroid/animation/Animator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorInflater#loadAnimator(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AnimatorInflater::load_animator(
  context : T,
  id : Int32,
) -> Animator? {
  let args = m_animator_inflater__load_animator.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_animator_inflater__load_animator.invoke_static_obj(args)
  m_animator_inflater__load_animator.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Animator::from_jobject(obj))
  }
}

///|
let m_animator_inflater__load_state_list_animator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorInflater", b"loadStateListAnimator", b"(Landroid/content/Context;I)Landroid/animation/StateListAnimator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorInflater#loadStateListAnimator(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AnimatorInflater::load_state_list_animator(
  context : T,
  id : Int32,
) -> StateListAnimator? {
  let args = m_animator_inflater__load_state_list_animator.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_animator_inflater__load_state_list_animator.invoke_static_obj(
    args,
  )
  m_animator_inflater__load_state_list_animator.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(StateListAnimator::from_jobject(obj))
  }
}

///|
let m_animator_inflater__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorInflater", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorInflater#AnimatorInflater()>
pub fn AnimatorInflater::new() -> AnimatorInflater {
  let made = m_animator_inflater__new.invoke_new_0()
  match made {
    Some(obj) => AnimatorInflater::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimatorInflater::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimatorInflater::cast(
  obj : T,
) -> AnimatorInflater? {
  @JniRuntime.cast(obj.as_jobject())
}
