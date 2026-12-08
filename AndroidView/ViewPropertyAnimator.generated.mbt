///|
/// This class enables automatic and optimized animation of select properties on View objects.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator>
/// java: android.view.ViewPropertyAnimator
pub struct ViewPropertyAnimator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimator with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimator with fn from_jobject(
  obj,
) {
  ViewPropertyAnimator(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimator with fn static_class_name() {
  Some(b"android/view/ViewPropertyAnimator")
}

///|
pub impl Eq for ViewPropertyAnimator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewPropertyAnimator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewPropertyAnimator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewPropertyAnimator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewPropertyAnimator with Eq::{equal, not_equal}

///|
pub extend ViewPropertyAnimator with Hash::{hash_combine, hash}

///|
pub extend ViewPropertyAnimator with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewPropertyAnimator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewPropertyAnimator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewPropertyAnimator with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewPropertyAnimator {
  fn as_view_property_animator(Self) -> ViewPropertyAnimator
}

///|
pub impl IsViewPropertyAnimator for ViewPropertyAnimator with fn as_view_property_animator(
  self,
) {
  self
}

///|
pub extend ViewPropertyAnimator with IsViewPropertyAnimator::{
  as_view_property_animator,
}

///|
pub impl @JavaLang.IsObject for ViewPropertyAnimator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewPropertyAnimator with @JavaLang.IsObject::{as_object}

///|
let m_view_property_animator__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"alpha", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's alpha property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#alpha(float)>
pub fn ViewPropertyAnimator::alpha(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__alpha.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__alpha.invoke_obj(self.0, args)
  m_view_property_animator__alpha.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__alpha_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"alphaBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's alpha property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#alphaBy(float)>
pub fn ViewPropertyAnimator::alpha_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__alpha_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__alpha_by.invoke_obj(self.0, args)
  m_view_property_animator__alpha_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"cancel", b"()V", false,
)

///|
/// Cancels all property animations that are currently running or pending.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#cancel()>
pub fn ViewPropertyAnimator::cancel(self : ViewPropertyAnimator) -> Unit {
  m_view_property_animator__cancel.invoke_void_0(self.0)
}

///|
let m_view_property_animator__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"getDuration", b"()J", false,
)

///|
/// Returns the current duration of property animations.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#getDuration()>
pub fn ViewPropertyAnimator::duration(self : ViewPropertyAnimator) -> Int64 {
  let value = m_view_property_animator__duration.invoke_i64_0(self.0)
  value
}

///|
let m_view_property_animator__interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"getInterpolator", b"()Landroid/animation/TimeInterpolator;",
  false,
)

///|
/// Returns the timing interpolator that this animation uses.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#getInterpolator()>
pub fn ViewPropertyAnimator::interpolator(
  self : ViewPropertyAnimator,
) -> @JniRuntime.JObject? {
  let value = m_view_property_animator__interpolator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_view_property_animator__rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"rotation", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's rotation property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#rotation(float)>
pub fn ViewPropertyAnimator::rotation(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__rotation.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__rotation.invoke_obj(self.0, args)
  m_view_property_animator__rotation.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__rotation_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"rotationBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's rotation property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#rotationBy(float)>
pub fn ViewPropertyAnimator::rotation_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__rotation_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__rotation_by.invoke_obj(self.0, args)
  m_view_property_animator__rotation_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__rotation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"rotationX", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's rotationX property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#rotationX(float)>
pub fn ViewPropertyAnimator::rotation_x(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__rotation_x.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__rotation_x.invoke_obj(self.0, args)
  m_view_property_animator__rotation_x.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__rotation_x_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"rotationXBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's rotationX property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#rotationXBy(float)>
pub fn ViewPropertyAnimator::rotation_x_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__rotation_x_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__rotation_x_by.invoke_obj(self.0, args)
  m_view_property_animator__rotation_x_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__rotation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"rotationY", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's rotationY property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#rotationY(float)>
pub fn ViewPropertyAnimator::rotation_y(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__rotation_y.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__rotation_y.invoke_obj(self.0, args)
  m_view_property_animator__rotation_y.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__rotation_y_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"rotationYBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's rotationY property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#rotationYBy(float)>
pub fn ViewPropertyAnimator::rotation_y_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__rotation_y_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__rotation_y_by.invoke_obj(self.0, args)
  m_view_property_animator__rotation_y_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"scaleX", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's scaleX property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#scaleX(float)>
pub fn ViewPropertyAnimator::scale_x(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__scale_x.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__scale_x.invoke_obj(self.0, args)
  m_view_property_animator__scale_x.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__scale_x_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"scaleXBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's scaleX property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#scaleXBy(float)>
pub fn ViewPropertyAnimator::scale_x_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__scale_x_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__scale_x_by.invoke_obj(self.0, args)
  m_view_property_animator__scale_x_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"scaleY", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's scaleY property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#scaleY(float)>
pub fn ViewPropertyAnimator::scale_y(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__scale_y.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__scale_y.invoke_obj(self.0, args)
  m_view_property_animator__scale_y.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__scale_y_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"scaleYBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's scaleY property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#scaleYBy(float)>
pub fn ViewPropertyAnimator::scale_y_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__scale_y_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__scale_y_by.invoke_obj(self.0, args)
  m_view_property_animator__scale_y_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"setDuration", b"(J)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// Sets the duration for the underlying animator that animates the requested properties.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#setDuration(long)>
pub fn ViewPropertyAnimator::set_duration(
  self : ViewPropertyAnimator,
  duration : Int64,
) -> ViewPropertyAnimator {
  let value = m_view_property_animator__set_duration.invoke_obj_i64(
    self.0,
    duration,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__set_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"setInterpolator", b"(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// Sets the interpolator for the underlying animator that animates the requested properties.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#setInterpolator(android.animation.TimeInterpolator)>
pub fn ViewPropertyAnimator::set_interpolator(
  self : ViewPropertyAnimator,
  interpolator : @JniRuntime.JObject,
) -> ViewPropertyAnimator {
  let value = m_view_property_animator__set_interpolator.invoke_obj_obj(
    self.0,
    interpolator.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__set_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"setListener", b"(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// Sets a listener for events in the underlying Animators that run the property animations.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#setListener(android.animation.Animator.AnimatorListener)>
pub fn ViewPropertyAnimator::set_listener(
  self : ViewPropertyAnimator,
  listener : @JniRuntime.JObject?,
) -> ViewPropertyAnimator {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  let value = m_view_property_animator__set_listener.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__set_start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"setStartDelay", b"(J)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// Sets the startDelay for the underlying animator that animates the requested properties.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#setStartDelay(long)>
pub fn ViewPropertyAnimator::set_start_delay(
  self : ViewPropertyAnimator,
  start_delay : Int64,
) -> ViewPropertyAnimator {
  let value = m_view_property_animator__set_start_delay.invoke_obj_i64(
    self.0,
    start_delay,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__set_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"setUpdateListener", b"(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// Sets a listener for update events in the underlying ValueAnimator that runs the property animations.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#setUpdateListener(android.animation.ValueAnimator.AnimatorUpdateListener)>
pub fn ViewPropertyAnimator::set_update_listener(
  self : ViewPropertyAnimator,
  listener : @JniRuntime.JObject?,
) -> ViewPropertyAnimator {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  let value = m_view_property_animator__set_update_listener.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"start", b"()V", false,
)

///|
/// Starts the currently pending property animations immediately.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#start()>
pub fn ViewPropertyAnimator::start(self : ViewPropertyAnimator) -> Unit {
  m_view_property_animator__start.invoke_void_0(self.0)
}

///|
let m_view_property_animator__start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"getStartDelay", b"()J", false,
)

///|
/// Returns the current startDelay of property animations.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#getStartDelay()>
pub fn ViewPropertyAnimator::start_delay(self : ViewPropertyAnimator) -> Int64 {
  let value = m_view_property_animator__start_delay.invoke_i64_0(self.0)
  value
}

///|
let m_view_property_animator__translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"translationX", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's translationX property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#translationX(float)>
pub fn ViewPropertyAnimator::translation_x(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__translation_x.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__translation_x.invoke_obj(self.0, args)
  m_view_property_animator__translation_x.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__translation_x_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"translationXBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's translationX property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#translationXBy(float)>
pub fn ViewPropertyAnimator::translation_x_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__translation_x_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__translation_x_by.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator__translation_x_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"translationY", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's translationY property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#translationY(float)>
pub fn ViewPropertyAnimator::translation_y(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__translation_y.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__translation_y.invoke_obj(self.0, args)
  m_view_property_animator__translation_y.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__translation_y_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"translationYBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's translationY property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#translationYBy(float)>
pub fn ViewPropertyAnimator::translation_y_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__translation_y_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__translation_y_by.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator__translation_y_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"translationZ", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's translationZ property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#translationZ(float)>
pub fn ViewPropertyAnimator::translation_z(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__translation_z.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__translation_z.invoke_obj(self.0, args)
  m_view_property_animator__translation_z.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__translation_z_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"translationZBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's translationZ property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#translationZBy(float)>
pub fn ViewPropertyAnimator::translation_z_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__translation_z_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__translation_z_by.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator__translation_z_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__with_end_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"withEndAction", b"(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// Specifies an action to take place when the next animation ends.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#withEndAction(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ViewPropertyAnimator::with_end_action(
  self : ViewPropertyAnimator,
  runnable : T,
) -> ViewPropertyAnimator {
  let value = m_view_property_animator__with_end_action.invoke_obj_obj(
    self.0,
    runnable.as_runnable().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__with_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"withLayer", b"()Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// The View associated with this ViewPropertyAnimator will have its `View#setLayerType(int, android.graphics.Paint) layer type` set to `View#LAYER_TYPE_HARDWARE` for the duration of the
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#withLayer()>
pub fn ViewPropertyAnimator::with_layer(
  self : ViewPropertyAnimator,
) -> ViewPropertyAnimator {
  let value = m_view_property_animator__with_layer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__with_start_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"withStartAction", b"(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// Specifies an action to take place when the next animation runs.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#withStartAction(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ViewPropertyAnimator::with_start_action(
  self : ViewPropertyAnimator,
  runnable : T,
) -> ViewPropertyAnimator {
  let value = m_view_property_animator__with_start_action.invoke_obj_obj(
    self.0,
    runnable.as_runnable().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"x", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's x property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#x(float)>
pub fn ViewPropertyAnimator::x(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__x.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__x.invoke_obj(self.0, args)
  m_view_property_animator__x.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__x_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"xBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's x property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#xBy(float)>
pub fn ViewPropertyAnimator::x_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__x_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__x_by.invoke_obj(self.0, args)
  m_view_property_animator__x_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"y", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's y property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#y(float)>
pub fn ViewPropertyAnimator::y(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__y.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__y.invoke_obj(self.0, args)
  m_view_property_animator__y.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__y_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"yBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's y property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#yBy(float)>
pub fn ViewPropertyAnimator::y_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__y_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__y_by.invoke_obj(self.0, args)
  m_view_property_animator__y_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"z", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's z property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#z(float)>
pub fn ViewPropertyAnimator::z(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__z.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__z.invoke_obj(self.0, args)
  m_view_property_animator__z.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
let m_view_property_animator__z_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewPropertyAnimator", b"zBy", b"(F)Landroid/view/ViewPropertyAnimator;",
  false,
)

///|
/// This method will cause the View's z property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/android/view/ViewPropertyAnimator#zBy(float)>
pub fn ViewPropertyAnimator::z_by(
  self : ViewPropertyAnimator,
  value : Float,
) -> ViewPropertyAnimator {
  let args = m_view_property_animator__z_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator__z_by.invoke_obj(self.0, args)
  m_view_property_animator__z_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimator::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewPropertyAnimator::cast(
  obj : T,
) -> ViewPropertyAnimator? {
  @JniRuntime.cast(obj.as_jobject())
}
