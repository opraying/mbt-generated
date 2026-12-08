///|
/// Helper class for receiving notifications from the SensorManager when the orientation of the device has changed.
/// Docs: <https://developer.android.com/reference/android/view/OrientationListener>
/// java: android.view.OrientationListener
pub struct OrientationListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OrientationListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OrientationListener with fn from_jobject(
  obj,
) {
  OrientationListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for OrientationListener with fn static_class_name() {
  Some(b"android/view/OrientationListener")
}

///|
pub impl Eq for OrientationListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OrientationListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OrientationListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OrientationListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OrientationListener with Eq::{equal, not_equal}

///|
pub extend OrientationListener with Hash::{hash_combine, hash}

///|
pub extend OrientationListener with Show::{output, to_string}

///|
pub impl @debug.Debug for OrientationListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OrientationListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OrientationListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsOrientationListener {
  fn as_orientation_listener(Self) -> OrientationListener
}

///|
pub impl IsOrientationListener for OrientationListener with fn as_orientation_listener(
  self,
) {
  self
}

///|
pub extend OrientationListener with IsOrientationListener::{
  as_orientation_listener,
}

///|
pub impl @AndroidHardware.IsSensorListener for OrientationListener with fn as_sensor_listener(
  self,
) {
  @AndroidHardware.SensorListener::from_jobject(self.0)
}

///|
pub extend OrientationListener with @AndroidHardware.IsSensorListener::{
  as_sensor_listener,
}

///|
pub impl @JavaLang.IsObject for OrientationListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OrientationListener with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/OrientationListener#ORIENTATION_UNKNOWN>
pub const OrientationListener_ORIENTATION_UNKNOWN : Int32 = -1

///|
let m_orientation_listener__disable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationListener", b"disable", b"()V", false,
)

///|
/// Disables the OrientationListener.
/// Docs: <https://developer.android.com/reference/android/view/OrientationListener#disable()>
pub fn OrientationListener::disable(self : OrientationListener) -> Unit {
  m_orientation_listener__disable.invoke_void_0(self.0)
}

///|
let m_orientation_listener__enable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationListener", b"enable", b"()V", false,
)

///|
/// Enables the OrientationListener so it will monitor the sensor and call `#onOrientationChanged` when the device orientation changes.
/// Docs: <https://developer.android.com/reference/android/view/OrientationListener#enable()>
pub fn OrientationListener::enable(self : OrientationListener) -> Unit {
  m_orientation_listener__enable.invoke_void_0(self.0)
}

///|
let m_orientation_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationListener", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Creates a new OrientationListener.
/// Docs: <https://developer.android.com/reference/android/view/OrientationListener#OrientationListener(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] OrientationListener::new(
  context : T,
) -> OrientationListener {
  let made = m_orientation_listener__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => OrientationListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OrientationListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_orientation_listener__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationListener", b"<init>", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Creates a new OrientationListener.
/// Docs: <https://developer.android.com/reference/android/view/OrientationListener#OrientationListener(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] OrientationListener::new_int(
  context : T,
  rate : Int32,
) -> OrientationListener {
  let args = m_orientation_listener__new_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, rate)
  let made = m_orientation_listener__new_int.invoke_new(args)
  m_orientation_listener__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => OrientationListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OrientationListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_orientation_listener__on_accuracy_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationListener", b"onAccuracyChanged", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/OrientationListener#onAccuracyChanged(int,%20int)>
pub fn OrientationListener::on_accuracy_changed(
  self : OrientationListener,
  sensor : Int32,
  accuracy : Int32,
) -> Unit {
  m_orientation_listener__on_accuracy_changed.invoke_void_i32_i32(
    self.0,
    sensor,
    accuracy,
  )
}

///|
let m_orientation_listener__on_orientation_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationListener", b"onOrientationChanged", b"(I)V", false,
)

///|
/// Look at `android.view.OrientationEventListener#onOrientationChanged` for method description and usage
/// Docs: <https://developer.android.com/reference/android/view/OrientationListener#onOrientationChanged(int)>
pub fn OrientationListener::on_orientation_changed(
  self : OrientationListener,
  orientation : Int32,
) -> Unit {
  m_orientation_listener__on_orientation_changed.invoke_void_i32(
    self.0,
    orientation,
  )
}

///|
let m_orientation_listener__on_sensor_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationListener", b"onSensorChanged", b"(I[F)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/OrientationListener#onSensorChanged(int,%20float[])>
pub fn OrientationListener::on_sensor_changed(
  self : OrientationListener,
  sensor : Int32,
  values : @JniRuntime.JFloatArray,
) -> Unit {
  m_orientation_listener__on_sensor_changed.invoke_void_i32_obj(
    self.0,
    sensor,
    values.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OrientationListener::cast(
  obj : T,
) -> OrientationListener? {
  @JniRuntime.cast(obj.as_jobject())
}
