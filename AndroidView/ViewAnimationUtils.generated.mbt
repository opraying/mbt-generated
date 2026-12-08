///|
/// Defines common utilities for working with View's animations.
/// Docs: <https://developer.android.com/reference/android/view/ViewAnimationUtils>
/// java: android.view.ViewAnimationUtils
pub struct ViewAnimationUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewAnimationUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewAnimationUtils with fn from_jobject(obj) {
  ViewAnimationUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewAnimationUtils with fn static_class_name() {
  Some(b"android/view/ViewAnimationUtils")
}

///|
pub impl Eq for ViewAnimationUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewAnimationUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewAnimationUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewAnimationUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewAnimationUtils with Eq::{equal, not_equal}

///|
pub extend ViewAnimationUtils with Hash::{hash_combine, hash}

///|
pub extend ViewAnimationUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewAnimationUtils with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewAnimationUtils",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewAnimationUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewAnimationUtils {
  fn as_view_animation_utils(Self) -> ViewAnimationUtils
}

///|
pub impl IsViewAnimationUtils for ViewAnimationUtils with fn as_view_animation_utils(
  self,
) {
  self
}

///|
pub extend ViewAnimationUtils with IsViewAnimationUtils::{
  as_view_animation_utils,
}

///|
pub impl @JavaLang.IsObject for ViewAnimationUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewAnimationUtils with @JavaLang.IsObject::{as_object}

///|
let m_view_animation_utils__create_circular_reveal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewAnimationUtils", b"createCircularReveal", b"(Landroid/view/View;IIFF)Landroid/animation/Animator;",
  true,
)

///|
/// Returns an Animator which can animate a clipping circle.
/// Docs: <https://developer.android.com/reference/android/view/ViewAnimationUtils#createCircularReveal(android.view.View,%20int,%20int,%20float,%20float)>
pub fn[T : IsView] ViewAnimationUtils::create_circular_reveal(
  view : T,
  center_x : Int32,
  center_y : Int32,
  start_radius : Float,
  end_radius : Float,
) -> @JniRuntime.JObject? {
  let args = m_view_animation_utils__create_circular_reveal.borrow_args(5)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, center_x)
  args.set_i32(2, center_y)
  args.set_f32(3, start_radius)
  args.set_f32(4, end_radius)
  let value = m_view_animation_utils__create_circular_reveal.invoke_static_obj(
    args,
  )
  m_view_animation_utils__create_circular_reveal.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewAnimationUtils::cast(
  obj : T,
) -> ViewAnimationUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
