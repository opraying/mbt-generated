///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet.Builder>
/// java: android.animation.AnimatorSet$Builder
pub struct AnimatorSet_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimatorSet_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimatorSet_Builder with fn from_jobject(
  obj,
) {
  AnimatorSet_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimatorSet_Builder with fn static_class_name() {
  Some(b"android/animation/AnimatorSet$Builder")
}

///|
pub impl Eq for AnimatorSet_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimatorSet_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimatorSet_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimatorSet_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimatorSet_Builder with Eq::{equal, not_equal}

///|
pub extend AnimatorSet_Builder with Hash::{hash_combine, hash}

///|
pub extend AnimatorSet_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimatorSet_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnimatorSet_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimatorSet_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimatorSet_Builder {
  fn as_animator_set_builder(Self) -> AnimatorSet_Builder
}

///|
pub impl IsAnimatorSet_Builder for AnimatorSet_Builder with fn as_animator_set_builder(
  self,
) {
  self
}

///|
pub extend AnimatorSet_Builder with IsAnimatorSet_Builder::{
  as_animator_set_builder,
}

///|
pub impl @JavaLang.IsObject for AnimatorSet_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimatorSet_Builder with @JavaLang.IsObject::{as_object}

///|
let m_animator_set_builder__after : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet$Builder", b"after", b"(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet.Builder#after(android.animation.Animator)>
pub fn[T : IsAnimator] AnimatorSet_Builder::after(
  self : AnimatorSet_Builder,
  anim : T,
) -> AnimatorSet_Builder {
  let value = m_animator_set_builder__after.invoke_obj_obj(
    self.0,
    anim.as_animator().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimatorSet_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AnimatorSet_Builder::from_jobject(obj)
  }
}

///|
let m_animator_set_builder__after_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet$Builder", b"after", b"(J)Landroid/animation/AnimatorSet$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet.Builder#after(long)>
pub fn AnimatorSet_Builder::after_long(
  self : AnimatorSet_Builder,
  delay : Int64,
) -> AnimatorSet_Builder {
  let value = m_animator_set_builder__after_long.invoke_obj_i64(self.0, delay)
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimatorSet_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AnimatorSet_Builder::from_jobject(obj)
  }
}

///|
let m_animator_set_builder__before : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet$Builder", b"before", b"(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet.Builder#before(android.animation.Animator)>
pub fn[T : IsAnimator] AnimatorSet_Builder::before(
  self : AnimatorSet_Builder,
  anim : T,
) -> AnimatorSet_Builder {
  let value = m_animator_set_builder__before.invoke_obj_obj(
    self.0,
    anim.as_animator().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimatorSet_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AnimatorSet_Builder::from_jobject(obj)
  }
}

///|
let m_animator_set_builder__with_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/AnimatorSet$Builder", b"with", b"(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/AnimatorSet.Builder#with(android.animation.Animator)>
pub fn[T : IsAnimator] AnimatorSet_Builder::with_(
  self : AnimatorSet_Builder,
  anim : T,
) -> AnimatorSet_Builder {
  let value = m_animator_set_builder__with_.invoke_obj_obj(
    self.0,
    anim.as_animator().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimatorSet_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AnimatorSet_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimatorSet_Builder::cast(
  obj : T,
) -> AnimatorSet_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
