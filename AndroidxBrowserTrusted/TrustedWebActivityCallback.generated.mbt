///|
/// A callback class for browser to get messages from client app.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityCallback>
/// java: androidx.browser.trusted.TrustedWebActivityCallback
pub struct TrustedWebActivityCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityCallback with fn from_jobject(
  obj,
) {
  TrustedWebActivityCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebActivityCallback with fn static_class_name() {
  Some(b"androidx/browser/trusted/TrustedWebActivityCallback")
}

///|
pub impl Eq for TrustedWebActivityCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebActivityCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebActivityCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebActivityCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebActivityCallback with Eq::{equal, not_equal}

///|
pub extend TrustedWebActivityCallback with Hash::{hash_combine, hash}

///|
pub extend TrustedWebActivityCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustedWebActivityCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TrustedWebActivityCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebActivityCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustedWebActivityCallback {
  fn as_trusted_web_activity_callback(Self) -> TrustedWebActivityCallback
}

///|
pub impl IsTrustedWebActivityCallback for TrustedWebActivityCallback with fn as_trusted_web_activity_callback(
  self,
) {
  self
}

///|
pub extend TrustedWebActivityCallback with IsTrustedWebActivityCallback::{
  as_trusted_web_activity_callback,
}

///|
pub impl @JavaLang.IsObject for TrustedWebActivityCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebActivityCallback with @JavaLang.IsObject::{as_object}

///|
let m_trusted_web_activity_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityCallback#TrustedWebActivityCallback()>
pub fn TrustedWebActivityCallback::new() -> TrustedWebActivityCallback {
  let made = m_trusted_web_activity_callback__new.invoke_new_0()
  match made {
    Some(obj) => TrustedWebActivityCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TrustedWebActivityCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_trusted_web_activity_callback__on_extra_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/trusted/TrustedWebActivityCallback", b"onExtraCallback", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Free-form callback that may be provided by the implementation.
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/TrustedWebActivityCallback#onExtraCallback(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] TrustedWebActivityCallback::on_extra_callback(
  self : TrustedWebActivityCallback,
  callback_name : String,
  args_ : T?,
) -> Unit {
  let args = m_trusted_web_activity_callback__on_extra_callback.borrow_args(2)
  args.set_string(0, callback_name)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  m_trusted_web_activity_callback__on_extra_callback.invoke_void(self.0, args)
  args.drop_locals()
  m_trusted_web_activity_callback__on_extra_callback.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustedWebActivityCallback::cast(
  obj : T,
) -> TrustedWebActivityCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
