///|
/// Base class for Binder interfaces.
/// Docs: <https://developer.android.com/reference/android/os/IInterface>
/// java: android.os.IInterface
pub struct IInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IInterface with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IInterface with fn from_jobject(obj) {
  IInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for IInterface with fn static_class_name() {
  Some(b"android/os/IInterface")
}

///|
pub impl Eq for IInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IInterface with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IInterface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IInterface with Eq::{equal, not_equal}

///|
pub extend IInterface with Hash::{hash_combine, hash}

///|
pub extend IInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for IInterface with fn to_repr(self) {
  @debug.Repr::opaque_("IInterface", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsIInterface {
  fn as_i_interface(Self) -> IInterface
}

///|
pub impl IsIInterface for IInterface with fn as_i_interface(self) {
  self
}

///|
pub extend IInterface with IsIInterface::{as_i_interface}

///|
pub impl @JavaLang.IsObject for IInterface with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IInterface with @JavaLang.IsObject::{as_object}

///|
let m_i_interface__as_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/IInterface", b"asBinder", b"()Landroid/os/IBinder;", false,
)

///|
/// Retrieve the Binder object associated with this interface.
/// Docs: <https://developer.android.com/reference/android/os/IInterface#asBinder()>
pub fn IInterface::as_binder(self : IInterface) -> IBinder? {
  let value = m_i_interface__as_binder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(IBinder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IInterface::cast(obj : T) -> IInterface? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.IInterface.asBinder`.
pub fn IInterface::implement(
  as_binder : () -> IBinder? raise?,
) -> IInterface raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/os/IInterface"], (
    __sig,
    _args,
  ) => {
    if __sig == "asBinder()Landroid/os/IBinder;" {
      match as_binder() {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  IInterface::from_jobject(__proxy)
}
