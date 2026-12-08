///|
/// Docs: <https://developer.android.com/reference/android/animation/TimeAnimator.TimeListener>
/// java: android.animation.TimeAnimator$TimeListener
pub struct TimeAnimator_TimeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeAnimator_TimeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeAnimator_TimeListener with fn from_jobject(
  obj,
) {
  TimeAnimator_TimeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeAnimator_TimeListener with fn static_class_name() {
  Some(b"android/animation/TimeAnimator$TimeListener")
}

///|
pub impl Eq for TimeAnimator_TimeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeAnimator_TimeListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeAnimator_TimeListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeAnimator_TimeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeAnimator_TimeListener with Eq::{equal, not_equal}

///|
pub extend TimeAnimator_TimeListener with Hash::{hash_combine, hash}

///|
pub extend TimeAnimator_TimeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeAnimator_TimeListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeAnimator_TimeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeAnimator_TimeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeAnimator_TimeListener {
  fn as_time_animator_time_listener(Self) -> TimeAnimator_TimeListener
}

///|
pub impl IsTimeAnimator_TimeListener for TimeAnimator_TimeListener with fn as_time_animator_time_listener(
  self,
) {
  self
}

///|
pub extend TimeAnimator_TimeListener with IsTimeAnimator_TimeListener::{
  as_time_animator_time_listener,
}

///|
pub impl @JavaLang.IsObject for TimeAnimator_TimeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeAnimator_TimeListener with @JavaLang.IsObject::{as_object}

///|
let m_time_animator_time_listener__on_time_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/animation/TimeAnimator$TimeListener", b"onTimeUpdate", b"(Landroid/animation/TimeAnimator;JJ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/animation/TimeAnimator.TimeListener#onTimeUpdate(android.animation.TimeAnimator,%20long,%20long)>
pub fn[T : IsTimeAnimator] TimeAnimator_TimeListener::on_time_update(
  self : TimeAnimator_TimeListener,
  arg0 : T,
  arg1 : Int64,
  arg2 : Int64,
) -> Unit {
  let args = m_time_animator_time_listener__on_time_update.borrow_args(3)
  let held0 = arg0.as_time_animator().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, arg1)
  args.set_i64(2, arg2)
  m_time_animator_time_listener__on_time_update.invoke_void(self.0, args)
  m_time_animator_time_listener__on_time_update.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeAnimator_TimeListener::cast(
  obj : T,
) -> TimeAnimator_TimeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.animation.TimeAnimator$TimeListener.onTimeUpdate`.
pub fn TimeAnimator_TimeListener::implement(
  on_time_update : (TimeAnimator?, Int64, Int64) -> Unit raise?,
) -> TimeAnimator_TimeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/animation/TimeAnimator$TimeListener"],
    (__sig, __args) => {
      if __sig == "onTimeUpdate(Landroid/animation/TimeAnimator;JJ)V" &&
        __args.length() >= 3 {
        let __a0 : TimeAnimator? = match __args[0] {
          None => None
          Some(obj) => Some(TimeAnimator::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_long(__args[1])
        let __a2 = @JniRuntime.unbox_long(__args[2])
        on_time_update(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  TimeAnimator_TimeListener::from_jobject(__proxy)
}
