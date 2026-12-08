///|
/// Interface for receiving a callback when the process hosting an IBinder has gone away.
/// Docs: <https://developer.android.com/reference/android/os/IBinder.DeathRecipient>
/// java: android.os.IBinder$DeathRecipient
pub struct IBinder_DeathRecipient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IBinder_DeathRecipient with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IBinder_DeathRecipient with fn from_jobject(
  obj,
) {
  IBinder_DeathRecipient(obj)
}

///|
pub impl @JniRuntime.JavaObject for IBinder_DeathRecipient with fn static_class_name() {
  Some(b"android/os/IBinder$DeathRecipient")
}

///|
pub impl Eq for IBinder_DeathRecipient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IBinder_DeathRecipient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IBinder_DeathRecipient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IBinder_DeathRecipient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IBinder_DeathRecipient with Eq::{equal, not_equal}

///|
pub extend IBinder_DeathRecipient with Hash::{hash_combine, hash}

///|
pub extend IBinder_DeathRecipient with Show::{output, to_string}

///|
pub impl @debug.Debug for IBinder_DeathRecipient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IBinder_DeathRecipient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IBinder_DeathRecipient with @debug.Debug::{to_repr}

///|
pub(open) trait IsIBinder_DeathRecipient {
  fn as_i_binder_death_recipient(Self) -> IBinder_DeathRecipient
}

///|
pub impl IsIBinder_DeathRecipient for IBinder_DeathRecipient with fn as_i_binder_death_recipient(
  self,
) {
  self
}

///|
pub extend IBinder_DeathRecipient with IsIBinder_DeathRecipient::{
  as_i_binder_death_recipient,
}

///|
pub impl @JavaLang.IsObject for IBinder_DeathRecipient with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IBinder_DeathRecipient with @JavaLang.IsObject::{as_object}

///|
let m_i_binder_death_recipient__binder_died : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/IBinder$DeathRecipient", b"binderDied", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/IBinder.DeathRecipient#binderDied()>
pub fn IBinder_DeathRecipient::binder_died(
  self : IBinder_DeathRecipient,
) -> Unit {
  m_i_binder_death_recipient__binder_died.invoke_void_0(self.0)
}

///|
let m_i_binder_death_recipient__binder_died_i_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/IBinder$DeathRecipient", b"binderDied", b"(Landroid/os/IBinder;)V",
  false,
)

///|
/// Interface for receiving a callback when the process hosting an IBinder has gone away.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/IBinder.DeathRecipient#binderDied(android.os.IBinder)>
pub fn[T : IsIBinder] IBinder_DeathRecipient::binder_died_i_binder(
  self : IBinder_DeathRecipient,
  who : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_i_binder_death_recipient__binder_died_i_binder.invoke_void_obj(
    self.0,
    who.as_i_binder().as_jobject(),
  )
}

///|
pub fn IBinder_DeathRecipient::binder_died_i_binder_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] IBinder_DeathRecipient::cast(
  obj : T,
) -> IBinder_DeathRecipient? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.IBinder$DeathRecipient.binderDied`.
pub fn IBinder_DeathRecipient::implement(
  binder_died : () -> Unit raise?,
) -> IBinder_DeathRecipient raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/os/IBinder$DeathRecipient"],
    (__sig, _args) => {
      if __sig == "binderDied()V" {
        binder_died()
        None
      } else {
        None
      }
    },
  )
  IBinder_DeathRecipient::from_jobject(__proxy)
}
