///|
/// Docs: <https://developer.android.com/reference/android/location/OnNmeaMessageListener>
/// java: android.location.OnNmeaMessageListener
pub struct OnNmeaMessageListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnNmeaMessageListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnNmeaMessageListener with fn from_jobject(
  obj,
) {
  OnNmeaMessageListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnNmeaMessageListener with fn static_class_name() {
  Some(b"android/location/OnNmeaMessageListener")
}

///|
pub impl Eq for OnNmeaMessageListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnNmeaMessageListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnNmeaMessageListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnNmeaMessageListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnNmeaMessageListener with Eq::{equal, not_equal}

///|
pub extend OnNmeaMessageListener with Hash::{hash_combine, hash}

///|
pub extend OnNmeaMessageListener with Show::{output, to_string}

///|
pub impl @debug.Debug for OnNmeaMessageListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnNmeaMessageListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnNmeaMessageListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnNmeaMessageListener {
  fn as_on_nmea_message_listener(Self) -> OnNmeaMessageListener
}

///|
pub impl IsOnNmeaMessageListener for OnNmeaMessageListener with fn as_on_nmea_message_listener(
  self,
) {
  self
}

///|
pub extend OnNmeaMessageListener with IsOnNmeaMessageListener::{
  as_on_nmea_message_listener,
}

///|
pub impl @JavaLang.IsObject for OnNmeaMessageListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnNmeaMessageListener with @JavaLang.IsObject::{as_object}

///|
let m_on_nmea_message_listener__on_nmea_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/OnNmeaMessageListener", b"onNmeaMessage", b"(Ljava/lang/String;J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/OnNmeaMessageListener#onNmeaMessage(java.lang.String,%20long)>
pub fn OnNmeaMessageListener::on_nmea_message(
  self : OnNmeaMessageListener,
  arg0 : String,
  arg1 : Int64,
) -> Unit {
  let args = m_on_nmea_message_listener__on_nmea_message.borrow_args(2)
  args.set_string(0, arg0)
  args.set_i64(1, arg1)
  m_on_nmea_message_listener__on_nmea_message.invoke_void(self.0, args)
  args.drop_locals()
  m_on_nmea_message_listener__on_nmea_message.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] OnNmeaMessageListener::cast(
  obj : T,
) -> OnNmeaMessageListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.location.OnNmeaMessageListener.onNmeaMessage`.
pub fn OnNmeaMessageListener::implement(
  on_nmea_message : (String?, Int64) -> Unit raise?,
) -> OnNmeaMessageListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/location/OnNmeaMessageListener"],
    (__sig, __args) => {
      if __sig == "onNmeaMessage(Ljava/lang/String;J)V" && __args.length() >= 2 {
        let __a0 : String? = match __args[0] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        let __a1 = @JniRuntime.unbox_long(__args[1])
        on_nmea_message(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  OnNmeaMessageListener::from_jobject(__proxy)
}
