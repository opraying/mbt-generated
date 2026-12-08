///|
/// Represents an entity that may be flung by a differential motion or an entity that initiates fling on a target View.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DifferentialMotionFlingTarget>
/// java: androidx.core.view.DifferentialMotionFlingTarget
pub struct DifferentialMotionFlingTarget(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DifferentialMotionFlingTarget with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DifferentialMotionFlingTarget with fn from_jobject(
  obj,
) {
  DifferentialMotionFlingTarget(obj)
}

///|
pub impl @JniRuntime.JavaObject for DifferentialMotionFlingTarget with fn static_class_name() {
  Some(b"androidx/core/view/DifferentialMotionFlingTarget")
}

///|
pub impl Eq for DifferentialMotionFlingTarget with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DifferentialMotionFlingTarget with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DifferentialMotionFlingTarget with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DifferentialMotionFlingTarget with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DifferentialMotionFlingTarget with Eq::{equal, not_equal}

///|
pub extend DifferentialMotionFlingTarget with Hash::{hash_combine, hash}

///|
pub extend DifferentialMotionFlingTarget with Show::{output, to_string}

///|
pub impl @debug.Debug for DifferentialMotionFlingTarget with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DifferentialMotionFlingTarget",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DifferentialMotionFlingTarget with @debug.Debug::{to_repr}

///|
pub(open) trait IsDifferentialMotionFlingTarget {
  fn as_differential_motion_fling_target(Self) -> DifferentialMotionFlingTarget
}

///|
pub impl IsDifferentialMotionFlingTarget for DifferentialMotionFlingTarget with fn as_differential_motion_fling_target(
  self,
) {
  self
}

///|
pub extend DifferentialMotionFlingTarget with IsDifferentialMotionFlingTarget::{
  as_differential_motion_fling_target,
}

///|
pub impl @JavaLang.IsObject for DifferentialMotionFlingTarget with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DifferentialMotionFlingTarget with @JavaLang.IsObject::{as_object}

///|
let m_differential_motion_fling_target__scaled_scroll_factor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DifferentialMotionFlingTarget", b"getScaledScrollFactor",
  b"()F", false,
)

///|
/// Returns the scaled scroll factor to be used for differential motions.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DifferentialMotionFlingTarget#getScaledScrollFactor()>
pub fn DifferentialMotionFlingTarget::scaled_scroll_factor(
  self : DifferentialMotionFlingTarget,
) -> Float {
  let value = m_differential_motion_fling_target__scaled_scroll_factor.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_differential_motion_fling_target__start_differential_motion_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DifferentialMotionFlingTarget", b"startDifferentialMotionFling",
  b"(F)Z", false,
)

///|
/// Start flinging on the target View by a given velocity.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DifferentialMotionFlingTarget#startDifferentialMotionFling(float)>
pub fn DifferentialMotionFlingTarget::start_differential_motion_fling(
  self : DifferentialMotionFlingTarget,
  velocity : Float,
) -> Bool {
  let args = m_differential_motion_fling_target__start_differential_motion_fling.borrow_args(
    1,
  )
  args.set_f32(0, velocity)
  let value = m_differential_motion_fling_target__start_differential_motion_fling.invoke_bool(
    self.0,
    args,
  )
  m_differential_motion_fling_target__start_differential_motion_fling.release_args()
  value
}

///|
let m_differential_motion_fling_target__stop_differential_motion_fling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/DifferentialMotionFlingTarget", b"stopDifferentialMotionFling",
  b"()V", false,
)

///|
/// Stop any ongoing fling on the target View that is caused by a differential motion.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DifferentialMotionFlingTarget#stopDifferentialMotionFling()>
pub fn DifferentialMotionFlingTarget::stop_differential_motion_fling(
  self : DifferentialMotionFlingTarget,
) -> Unit {
  m_differential_motion_fling_target__stop_differential_motion_fling.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DifferentialMotionFlingTarget::cast(
  obj : T,
) -> DifferentialMotionFlingTarget? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.DifferentialMotionFlingTarget`.
pub fn DifferentialMotionFlingTarget::implement(
  start_differential_motion_fling? : (Float) -> Bool raise?,
  stop_differential_motion_fling? : () -> Unit raise?,
  scaled_scroll_factor? : () -> Float raise?,
) -> DifferentialMotionFlingTarget raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/DifferentialMotionFlingTarget"],
    (__sig, __args) => {
      if __sig == "startDifferentialMotionFling(F)Z" && __args.length() >= 1 {
        match start_differential_motion_fling {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_float(__args[0])
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "stopDifferentialMotionFling()V" {
        match stop_differential_motion_fling {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "getScaledScrollFactor()F" {
        match scaled_scroll_factor {
          None => Some(@JniRuntime.box_float((0.0 : Float)))
          Some(__cb) => Some(@JniRuntime.box_float(__cb()))
        }
      } else {
        None
      }
    },
  )
  DifferentialMotionFlingTarget::from_jobject(__proxy)
}
