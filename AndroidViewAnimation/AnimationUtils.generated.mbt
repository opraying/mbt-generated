///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationUtils>
/// java: android.view.animation.AnimationUtils
pub struct AnimationUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationUtils with fn from_jobject(obj) {
  AnimationUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationUtils with fn static_class_name() {
  Some(b"android/view/animation/AnimationUtils")
}

///|
pub impl Eq for AnimationUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationUtils with Eq::{equal, not_equal}

///|
pub extend AnimationUtils with Hash::{hash_combine, hash}

///|
pub extend AnimationUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimationUtils with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnimationUtils",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationUtils {
  fn as_animation_utils(Self) -> AnimationUtils
}

///|
pub impl IsAnimationUtils for AnimationUtils with fn as_animation_utils(self) {
  self
}

///|
pub extend AnimationUtils with IsAnimationUtils::{as_animation_utils}

///|
pub impl @JavaLang.IsObject for AnimationUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationUtils with @JavaLang.IsObject::{as_object}

///|
let m_animation_utils__current_animation_time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationUtils", b"currentAnimationTimeMillis", b"()J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationUtils#currentAnimationTimeMillis()>
pub fn AnimationUtils::current_animation_time_millis() -> Int64 {
  let value = m_animation_utils__current_animation_time_millis.invoke_static_i64_0()
  value
}

///|
let m_animation_utils__load_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationUtils", b"loadAnimation", b"(Landroid/content/Context;I)Landroid/view/animation/Animation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationUtils#loadAnimation(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AnimationUtils::load_animation(
  context : T,
  id : Int32,
) -> Animation? {
  let args = m_animation_utils__load_animation.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_animation_utils__load_animation.invoke_static_obj(args)
  m_animation_utils__load_animation.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Animation::from_jobject(obj))
  }
}

///|
let m_animation_utils__load_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationUtils", b"loadInterpolator", b"(Landroid/content/Context;I)Landroid/view/animation/Interpolator;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationUtils#loadInterpolator(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AnimationUtils::load_interpolator(
  context : T,
  id : Int32,
) -> Interpolator? {
  let args = m_animation_utils__load_interpolator.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_animation_utils__load_interpolator.invoke_static_obj(args)
  m_animation_utils__load_interpolator.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Interpolator::from_jobject(obj))
  }
}

///|
let m_animation_utils__load_layout_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationUtils", b"loadLayoutAnimation", b"(Landroid/content/Context;I)Landroid/view/animation/LayoutAnimationController;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationUtils#loadLayoutAnimation(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AnimationUtils::load_layout_animation(
  context : T,
  id : Int32,
) -> LayoutAnimationController? {
  let args = m_animation_utils__load_layout_animation.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_animation_utils__load_layout_animation.invoke_static_obj(args)
  m_animation_utils__load_layout_animation.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(LayoutAnimationController::from_jobject(obj))
  }
}

///|
let m_animation_utils__make_in_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationUtils", b"makeInAnimation", b"(Landroid/content/Context;Z)Landroid/view/animation/Animation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationUtils#makeInAnimation(android.content.Context,%20boolean)>
pub fn[T : @AndroidContent.IsContext] AnimationUtils::make_in_animation(
  c : T,
  from_left : Bool,
) -> Animation? {
  let args = m_animation_utils__make_in_animation.borrow_args(2)
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, from_left)
  let value = m_animation_utils__make_in_animation.invoke_static_obj(args)
  m_animation_utils__make_in_animation.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Animation::from_jobject(obj))
  }
}

///|
let m_animation_utils__make_in_child_bottom_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationUtils", b"makeInChildBottomAnimation", b"(Landroid/content/Context;)Landroid/view/animation/Animation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationUtils#makeInChildBottomAnimation(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AnimationUtils::make_in_child_bottom_animation(
  c : T,
) -> Animation? {
  let value = m_animation_utils__make_in_child_bottom_animation.invoke_static_obj_obj(
    c.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Animation::from_jobject(obj))
  }
}

///|
let m_animation_utils__make_out_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationUtils", b"makeOutAnimation", b"(Landroid/content/Context;Z)Landroid/view/animation/Animation;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationUtils#makeOutAnimation(android.content.Context,%20boolean)>
pub fn[T : @AndroidContent.IsContext] AnimationUtils::make_out_animation(
  c : T,
  to_right : Bool,
) -> Animation? {
  let args = m_animation_utils__make_out_animation.borrow_args(2)
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, to_right)
  let value = m_animation_utils__make_out_animation.invoke_static_obj(args)
  m_animation_utils__make_out_animation.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Animation::from_jobject(obj))
  }
}

///|
let m_animation_utils__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/animation/AnimationUtils", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/animation/AnimationUtils#AnimationUtils()>
pub fn AnimationUtils::new() -> AnimationUtils {
  let made = m_animation_utils__new.invoke_new_0()
  match made {
    Some(obj) => AnimationUtils::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimationUtils::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimationUtils::cast(
  obj : T,
) -> AnimationUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
