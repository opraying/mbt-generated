///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat>
/// java: androidx.core.view.ViewPropertyAnimatorCompat
pub struct ViewPropertyAnimatorCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorCompat with fn from_jobject(
  obj,
) {
  ViewPropertyAnimatorCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewPropertyAnimatorCompat with fn static_class_name() {
  Some(b"androidx/core/view/ViewPropertyAnimatorCompat")
}

///|
pub impl Eq for ViewPropertyAnimatorCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewPropertyAnimatorCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewPropertyAnimatorCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewPropertyAnimatorCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewPropertyAnimatorCompat with Eq::{equal, not_equal}

///|
pub extend ViewPropertyAnimatorCompat with Hash::{hash_combine, hash}

///|
pub extend ViewPropertyAnimatorCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewPropertyAnimatorCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewPropertyAnimatorCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewPropertyAnimatorCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewPropertyAnimatorCompat {
  fn as_view_property_animator_compat(Self) -> ViewPropertyAnimatorCompat
}

///|
pub impl IsViewPropertyAnimatorCompat for ViewPropertyAnimatorCompat with fn as_view_property_animator_compat(
  self,
) {
  self
}

///|
pub extend ViewPropertyAnimatorCompat with IsViewPropertyAnimatorCompat::{
  as_view_property_animator_compat,
}

///|
pub impl @JavaLang.IsObject for ViewPropertyAnimatorCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewPropertyAnimatorCompat with @JavaLang.IsObject::{as_object}

///|
let m_view_property_animator_compat__alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"alpha", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's alpha property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#alpha(float)>
pub fn ViewPropertyAnimatorCompat::alpha(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__alpha.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__alpha.invoke_obj(self.0, args)
  m_view_property_animator_compat__alpha.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__alpha_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"alphaBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's alpha property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#alphaBy(float)>
pub fn ViewPropertyAnimatorCompat::alpha_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__alpha_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__alpha_by.invoke_obj(self.0, args)
  m_view_property_animator_compat__alpha_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"cancel", b"()V", false,
)

///|
/// Cancels all property animations that are currently running or pending.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#cancel()>
pub fn ViewPropertyAnimatorCompat::cancel(
  self : ViewPropertyAnimatorCompat,
) -> Unit {
  m_view_property_animator_compat__cancel.invoke_void_0(self.0)
}

///|
let m_view_property_animator_compat__duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"getDuration", b"()J", false,
)

///|
/// Returns the current duration of property animations.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#getDuration()>
pub fn ViewPropertyAnimatorCompat::duration(
  self : ViewPropertyAnimatorCompat,
) -> Int64 {
  let value = m_view_property_animator_compat__duration.invoke_i64_0(self.0)
  value
}

///|
let m_view_property_animator_compat__interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"getInterpolator", b"()Landroid/view/animation/Interpolator;",
  false,
)

///|
/// Returns the timing interpolator that this animation uses.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#getInterpolator()>
pub fn ViewPropertyAnimatorCompat::interpolator(
  self : ViewPropertyAnimatorCompat,
) -> @AndroidViewAnimation.Interpolator? {
  let value = m_view_property_animator_compat__interpolator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidViewAnimation.Interpolator::from_jobject(obj))
  }
}

///|
let m_view_property_animator_compat__rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"rotation", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's rotation property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#rotation(float)>
pub fn ViewPropertyAnimatorCompat::rotation(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__rotation.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__rotation.invoke_obj(self.0, args)
  m_view_property_animator_compat__rotation.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__rotation_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"rotationBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's rotation property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#rotationBy(float)>
pub fn ViewPropertyAnimatorCompat::rotation_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__rotation_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__rotation_by.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__rotation_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__rotation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"rotationX", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's rotationX property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#rotationX(float)>
pub fn ViewPropertyAnimatorCompat::rotation_x(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__rotation_x.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__rotation_x.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__rotation_x.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__rotation_x_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"rotationXBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's rotationX property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#rotationXBy(float)>
pub fn ViewPropertyAnimatorCompat::rotation_x_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__rotation_x_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__rotation_x_by.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__rotation_x_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__rotation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"rotationY", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's rotationY property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#rotationY(float)>
pub fn ViewPropertyAnimatorCompat::rotation_y(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__rotation_y.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__rotation_y.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__rotation_y.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__rotation_y_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"rotationYBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's rotationY property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#rotationYBy(float)>
pub fn ViewPropertyAnimatorCompat::rotation_y_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__rotation_y_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__rotation_y_by.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__rotation_y_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__scale_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"scaleX", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's scaleX property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#scaleX(float)>
pub fn ViewPropertyAnimatorCompat::scale_x(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__scale_x.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__scale_x.invoke_obj(self.0, args)
  m_view_property_animator_compat__scale_x.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__scale_x_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"scaleXBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's scaleX property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#scaleXBy(float)>
pub fn ViewPropertyAnimatorCompat::scale_x_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__scale_x_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__scale_x_by.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__scale_x_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__scale_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"scaleY", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's scaleY property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#scaleY(float)>
pub fn ViewPropertyAnimatorCompat::scale_y(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__scale_y.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__scale_y.invoke_obj(self.0, args)
  m_view_property_animator_compat__scale_y.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__scale_y_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"scaleYBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's scaleY property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#scaleYBy(float)>
pub fn ViewPropertyAnimatorCompat::scale_y_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__scale_y_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__scale_y_by.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__scale_y_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__set_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"setDuration", b"(J)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// Sets the duration for the underlying animator that animates the requested properties.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#setDuration(long)>
pub fn ViewPropertyAnimatorCompat::set_duration(
  self : ViewPropertyAnimatorCompat,
  value : Int64,
) -> ViewPropertyAnimatorCompat {
  let value = m_view_property_animator_compat__set_duration.invoke_obj_i64(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__set_interpolator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"setInterpolator", b"(Landroid/view/animation/Interpolator;)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// Sets the interpolator for the underlying animator that animates the requested properties.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#setInterpolator(android.view.animation.Interpolator)>
pub fn[T : @AndroidViewAnimation.IsInterpolator] ViewPropertyAnimatorCompat::set_interpolator(
  self : ViewPropertyAnimatorCompat,
  value : T?,
) -> ViewPropertyAnimatorCompat {
  let held0 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_interpolator().as_jobject()
  }
  let value = m_view_property_animator_compat__set_interpolator.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__set_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"setListener", b"(Landroidx/core/view/ViewPropertyAnimatorListener;)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// Sets a listener for events in the underlying Animators that run the property animations.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#setListener(androidx.core.view.ViewPropertyAnimatorListener)>
pub fn[T : IsViewPropertyAnimatorListener] ViewPropertyAnimatorCompat::set_listener(
  self : ViewPropertyAnimatorCompat,
  listener : T?,
) -> ViewPropertyAnimatorCompat {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_property_animator_listener().as_jobject()
  }
  let value = m_view_property_animator_compat__set_listener.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__set_start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"setStartDelay", b"(J)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// Sets the startDelay for the underlying animator that animates the requested properties.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#setStartDelay(long)>
pub fn ViewPropertyAnimatorCompat::set_start_delay(
  self : ViewPropertyAnimatorCompat,
  value : Int64,
) -> ViewPropertyAnimatorCompat {
  let value = m_view_property_animator_compat__set_start_delay.invoke_obj_i64(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__set_update_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"setUpdateListener", b"(Landroidx/core/view/ViewPropertyAnimatorUpdateListener;)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// Sets a listener for update events in the underlying Animator that runs the property animations.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#setUpdateListener(androidx.core.view.ViewPropertyAnimatorUpdateListener)>
pub fn[T : IsViewPropertyAnimatorUpdateListener] ViewPropertyAnimatorCompat::set_update_listener(
  self : ViewPropertyAnimatorCompat,
  listener : T?,
) -> ViewPropertyAnimatorCompat {
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view_property_animator_update_listener().as_jobject()
  }
  let value = m_view_property_animator_compat__set_update_listener.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"start", b"()V", false,
)

///|
/// Starts the currently pending property animations immediately.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#start()>
pub fn ViewPropertyAnimatorCompat::start(
  self : ViewPropertyAnimatorCompat,
) -> Unit {
  m_view_property_animator_compat__start.invoke_void_0(self.0)
}

///|
let m_view_property_animator_compat__start_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"getStartDelay", b"()J", false,
)

///|
/// Returns the current startDelay of property animations.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#getStartDelay()>
pub fn ViewPropertyAnimatorCompat::start_delay(
  self : ViewPropertyAnimatorCompat,
) -> Int64 {
  let value = m_view_property_animator_compat__start_delay.invoke_i64_0(self.0)
  value
}

///|
let m_view_property_animator_compat__translation_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"translationX", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's translationX property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#translationX(float)>
pub fn ViewPropertyAnimatorCompat::translation_x(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__translation_x.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__translation_x.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__translation_x.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__translation_x_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"translationXBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's translationX property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#translationXBy(float)>
pub fn ViewPropertyAnimatorCompat::translation_x_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__translation_x_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__translation_x_by.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__translation_x_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__translation_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"translationY", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's translationY property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#translationY(float)>
pub fn ViewPropertyAnimatorCompat::translation_y(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__translation_y.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__translation_y.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__translation_y.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__translation_y_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"translationYBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's translationY property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#translationYBy(float)>
pub fn ViewPropertyAnimatorCompat::translation_y_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__translation_y_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__translation_y_by.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__translation_y_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__translation_z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"translationZ", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's translationZ property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#translationZ(float)>
pub fn ViewPropertyAnimatorCompat::translation_z(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__translation_z.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__translation_z.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__translation_z.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__translation_z_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"translationZBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's translationZ property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#translationZBy(float)>
pub fn ViewPropertyAnimatorCompat::translation_z_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__translation_z_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__translation_z_by.invoke_obj(
    self.0,
    args,
  )
  m_view_property_animator_compat__translation_z_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__with_end_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"withEndAction", b"(Ljava/lang/Runnable;)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// Specifies an action to take place when the next animation ends.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#withEndAction(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ViewPropertyAnimatorCompat::with_end_action(
  self : ViewPropertyAnimatorCompat,
  runnable : T,
) -> ViewPropertyAnimatorCompat? {
  let value = m_view_property_animator_compat__with_end_action.invoke_obj_obj(
    self.0,
    runnable.as_runnable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ViewPropertyAnimatorCompat::from_jobject(obj))
  }
}

///|
let m_view_property_animator_compat__with_layer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"withLayer", b"()Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// The View associated with this ViewPropertyAnimator will have its `View#setLayerType(int, Paint) layer type` set to `View#LAYER_TYPE_HARDWARE` for the duration of the next animation.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#withLayer()>
pub fn ViewPropertyAnimatorCompat::with_layer(
  self : ViewPropertyAnimatorCompat,
) -> ViewPropertyAnimatorCompat {
  let value = m_view_property_animator_compat__with_layer.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__with_start_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"withStartAction", b"(Ljava/lang/Runnable;)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// Specifies an action to take place when the next animation runs.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#withStartAction(java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] ViewPropertyAnimatorCompat::with_start_action(
  self : ViewPropertyAnimatorCompat,
  runnable : T,
) -> ViewPropertyAnimatorCompat? {
  let value = m_view_property_animator_compat__with_start_action.invoke_obj_obj(
    self.0,
    runnable.as_runnable().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ViewPropertyAnimatorCompat::from_jobject(obj))
  }
}

///|
let m_view_property_animator_compat__x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"x", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's x property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#x(float)>
pub fn ViewPropertyAnimatorCompat::x(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__x.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__x.invoke_obj(self.0, args)
  m_view_property_animator_compat__x.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__x_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"xBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's x property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#xBy(float)>
pub fn ViewPropertyAnimatorCompat::x_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__x_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__x_by.invoke_obj(self.0, args)
  m_view_property_animator_compat__x_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"y", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's y property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#y(float)>
pub fn ViewPropertyAnimatorCompat::y(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__y.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__y.invoke_obj(self.0, args)
  m_view_property_animator_compat__y.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__y_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"yBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's y property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#yBy(float)>
pub fn ViewPropertyAnimatorCompat::y_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__y_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__y_by.invoke_obj(self.0, args)
  m_view_property_animator_compat__y_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__z : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"z", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's z property to be animated to the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#z(float)>
pub fn ViewPropertyAnimatorCompat::z(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__z.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__z.invoke_obj(self.0, args)
  m_view_property_animator_compat__z.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
let m_view_property_animator_compat__z_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewPropertyAnimatorCompat", b"zBy", b"(F)Landroidx/core/view/ViewPropertyAnimatorCompat;",
  false,
)

///|
/// This method will cause the View's z property to be animated by the specified value.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewPropertyAnimatorCompat#zBy(float)>
pub fn ViewPropertyAnimatorCompat::z_by(
  self : ViewPropertyAnimatorCompat,
  value : Float,
) -> ViewPropertyAnimatorCompat {
  let args = m_view_property_animator_compat__z_by.borrow_args(1)
  args.set_f32(0, value)
  let value = m_view_property_animator_compat__z_by.invoke_obj(self.0, args)
  m_view_property_animator_compat__z_by.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ViewPropertyAnimatorCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ViewPropertyAnimatorCompat::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewPropertyAnimatorCompat::cast(
  obj : T,
) -> ViewPropertyAnimatorCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
