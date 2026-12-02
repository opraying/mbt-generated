/// Controller differential motion flings.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DifferentialMotionFlingController>
/// java: androidx.core.view.DifferentialMotionFlingController
pub struct DifferentialMotionFlingController(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DifferentialMotionFlingController with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DifferentialMotionFlingController with from_jobject(obj) {
  DifferentialMotionFlingController(obj)
}

pub impl @JniRuntime.JavaObject for DifferentialMotionFlingController with static_class_name() {
  Some(b"androidx/core/view/DifferentialMotionFlingController")
}

pub impl Eq for DifferentialMotionFlingController with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DifferentialMotionFlingController with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DifferentialMotionFlingController with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DifferentialMotionFlingController with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DifferentialMotionFlingController with Eq::{equal, not_equal}

pub extend DifferentialMotionFlingController with Hash::{hash_combine, hash}

pub extend DifferentialMotionFlingController with Show::{output, to_string}

pub impl @debug.Debug for DifferentialMotionFlingController with to_repr(self) {
  @debug.Repr::opaque_("DifferentialMotionFlingController", @debug.Repr::literal(self.0.to_string()))
}

pub extend DifferentialMotionFlingController with @debug.Debug::{to_repr}

pub(open) trait IsDifferentialMotionFlingController {
  as_differential_motion_fling_controller(Self) -> DifferentialMotionFlingController
}

pub impl IsDifferentialMotionFlingController for DifferentialMotionFlingController with as_differential_motion_fling_controller(self) {
  self
}

pub extend DifferentialMotionFlingController with IsDifferentialMotionFlingController::{as_differential_motion_fling_controller}

pub impl @JavaLang.IsObject for DifferentialMotionFlingController with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend DifferentialMotionFlingController with @JavaLang.IsObject::{as_object}

let m_differential_motion_fling_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/DifferentialMotionFlingController", b"<init>", b"(Landroid/content/Context;Landroidx/core/view/DifferentialMotionFlingTarget;)V", false)
/// Constructs an instance for a given `DifferentialMotionFlingTarget`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DifferentialMotionFlingController#DifferentialMotionFlingController(android.content.Context,%20androidx.core.view.DifferentialMotionFlingTarget)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsDifferentialMotionFlingTarget] DifferentialMotionFlingController::new(context : T0, target : T1) -> DifferentialMotionFlingController {
  let args = m_differential_motion_fling_controller__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = target.as_differential_motion_fling_target().as_jobject()
  args.set_obj(1, held1)
  let made = m_differential_motion_fling_controller__new.invoke_new(args)
  m_differential_motion_fling_controller__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DifferentialMotionFlingController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DifferentialMotionFlingController::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_differential_motion_fling_controller__on_motion_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/core/view/DifferentialMotionFlingController", b"onMotionEvent", b"(Landroid/view/MotionEvent;I)V", false)
/// Called to report when a differential motion happens on the View that's the target for fling.
/// Docs: <https://developer.android.com/reference/androidx/core/view/DifferentialMotionFlingController#onMotionEvent(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] DifferentialMotionFlingController::on_motion_event(self : DifferentialMotionFlingController, event : T, axis : Int) -> Unit {
  let args = m_differential_motion_fling_controller__on_motion_event.borrow_args(2)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, axis)
  m_differential_motion_fling_controller__on_motion_event.invoke_void(self.0, args)
  m_differential_motion_fling_controller__on_motion_event.release_args()
  @JniRuntime.keepalive(held0)
}

pub fn[T : @JniRuntime.JavaObject] DifferentialMotionFlingController::cast(obj : T) -> DifferentialMotionFlingController? {
  @JniRuntime.cast(obj.as_jobject())
}

