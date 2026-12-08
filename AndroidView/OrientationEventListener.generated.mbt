///|
/// Helper class for receiving notifications from the SensorManager when the orientation of the device has changed.
/// Docs: <https://developer.android.com/reference/android/view/OrientationEventListener>
/// java: android.view.OrientationEventListener
pub struct OrientationEventListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OrientationEventListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OrientationEventListener with fn from_jobject(
  obj,
) {
  OrientationEventListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for OrientationEventListener with fn static_class_name() {
  Some(b"android/view/OrientationEventListener")
}

///|
pub impl Eq for OrientationEventListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OrientationEventListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OrientationEventListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OrientationEventListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OrientationEventListener with Eq::{equal, not_equal}

///|
pub extend OrientationEventListener with Hash::{hash_combine, hash}

///|
pub extend OrientationEventListener with Show::{output, to_string}

///|
pub impl @debug.Debug for OrientationEventListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OrientationEventListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OrientationEventListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsOrientationEventListener {
  fn as_orientation_event_listener(Self) -> OrientationEventListener
}

///|
pub impl IsOrientationEventListener for OrientationEventListener with fn as_orientation_event_listener(
  self,
) {
  self
}

///|
pub extend OrientationEventListener with IsOrientationEventListener::{
  as_orientation_event_listener,
}

///|
pub impl @JavaLang.IsObject for OrientationEventListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OrientationEventListener with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/OrientationEventListener#ORIENTATION_UNKNOWN>
pub const OrientationEventListener_ORIENTATION_UNKNOWN : Int32 = -1

///|
let m_orientation_event_listener__can_detect_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationEventListener", b"canDetectOrientation", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/OrientationEventListener#canDetectOrientation()>
pub fn OrientationEventListener::can_detect_orientation(
  self : OrientationEventListener,
) -> Bool {
  let value = m_orientation_event_listener__can_detect_orientation.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_orientation_event_listener__disable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationEventListener", b"disable", b"()V", false,
)

///|
/// Disables the OrientationEventListener.
/// Docs: <https://developer.android.com/reference/android/view/OrientationEventListener#disable()>
pub fn OrientationEventListener::disable(
  self : OrientationEventListener,
) -> Unit {
  m_orientation_event_listener__disable.invoke_void_0(self.0)
}

///|
let m_orientation_event_listener__enable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationEventListener", b"enable", b"()V", false,
)

///|
/// Enables the OrientationEventListener so it will monitor the sensor and call `#onOrientationChanged` when the device orientation changes.
/// Docs: <https://developer.android.com/reference/android/view/OrientationEventListener#enable()>
pub fn OrientationEventListener::enable(
  self : OrientationEventListener,
) -> Unit {
  m_orientation_event_listener__enable.invoke_void_0(self.0)
}

///|
let m_orientation_event_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationEventListener", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Creates a new OrientationEventListener.
/// Docs: <https://developer.android.com/reference/android/view/OrientationEventListener#OrientationEventListener(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] OrientationEventListener::new(
  context : T,
) -> OrientationEventListener {
  let made = m_orientation_event_listener__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => OrientationEventListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OrientationEventListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_orientation_event_listener__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationEventListener", b"<init>", b"(Landroid/content/Context;I)V",
  false,
)

///|
/// Creates a new OrientationEventListener.
/// Docs: <https://developer.android.com/reference/android/view/OrientationEventListener#OrientationEventListener(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] OrientationEventListener::new_int(
  context : T,
  rate : Int32,
) -> OrientationEventListener {
  let args = m_orientation_event_listener__new_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, rate)
  let made = m_orientation_event_listener__new_int.invoke_new(args)
  m_orientation_event_listener__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => OrientationEventListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OrientationEventListener::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_orientation_event_listener__on_orientation_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/OrientationEventListener", b"onOrientationChanged", b"(I)V", false,
)

///|
/// Called when the orientation of the device has changed.
/// Docs: <https://developer.android.com/reference/android/view/OrientationEventListener#onOrientationChanged(int)>
pub fn OrientationEventListener::on_orientation_changed(
  self : OrientationEventListener,
  orientation : Int32,
) -> Unit {
  m_orientation_event_listener__on_orientation_changed.invoke_void_i32(
    self.0,
    orientation,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] OrientationEventListener::cast(
  obj : T,
) -> OrientationEventListener? {
  @JniRuntime.cast(obj.as_jobject())
}
