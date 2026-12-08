///|
/// The listener for handling MessagePort events.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessagePortCompat.WebMessageCallbackCompat>
/// java: androidx.webkit.WebMessagePortCompat$WebMessageCallbackCompat
pub struct WebMessagePortCompat_WebMessageCallbackCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebMessagePortCompat_WebMessageCallbackCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebMessagePortCompat_WebMessageCallbackCompat with fn from_jobject(
  obj,
) {
  WebMessagePortCompat_WebMessageCallbackCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebMessagePortCompat_WebMessageCallbackCompat with fn static_class_name() {
  Some(b"androidx/webkit/WebMessagePortCompat$WebMessageCallbackCompat")
}

///|
pub impl Eq for WebMessagePortCompat_WebMessageCallbackCompat with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WebMessagePortCompat_WebMessageCallbackCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebMessagePortCompat_WebMessageCallbackCompat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebMessagePortCompat_WebMessageCallbackCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebMessagePortCompat_WebMessageCallbackCompat with Eq::{
  equal,
  not_equal,
}

///|
pub extend WebMessagePortCompat_WebMessageCallbackCompat with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WebMessagePortCompat_WebMessageCallbackCompat with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WebMessagePortCompat_WebMessageCallbackCompat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebMessagePortCompat_WebMessageCallbackCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebMessagePortCompat_WebMessageCallbackCompat with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWebMessagePortCompat_WebMessageCallbackCompat {
  fn as_web_message_port_compat_web_message_callback_compat(Self) -> WebMessagePortCompat_WebMessageCallbackCompat
}

///|
pub impl IsWebMessagePortCompat_WebMessageCallbackCompat for WebMessagePortCompat_WebMessageCallbackCompat with fn as_web_message_port_compat_web_message_callback_compat(
  self,
) {
  self
}

///|
pub extend WebMessagePortCompat_WebMessageCallbackCompat with IsWebMessagePortCompat_WebMessageCallbackCompat::{
  as_web_message_port_compat_web_message_callback_compat,
}

///|
pub impl @JavaLang.IsObject for WebMessagePortCompat_WebMessageCallbackCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebMessagePortCompat_WebMessageCallbackCompat with @JavaLang.IsObject::{
  as_object,
}

///|
let m_web_message_port_compat_web_message_callback_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessagePortCompat$WebMessageCallbackCompat", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessagePortCompat.WebMessageCallbackCompat#WebMessageCallbackCompat()>
pub fn WebMessagePortCompat_WebMessageCallbackCompat::new() -> WebMessagePortCompat_WebMessageCallbackCompat {
  let made = m_web_message_port_compat_web_message_callback_compat__new.invoke_new_0()
  match made {
    Some(obj) =>
      WebMessagePortCompat_WebMessageCallbackCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebMessagePortCompat_WebMessageCallbackCompat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_web_message_port_compat_web_message_callback_compat__on_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebMessagePortCompat$WebMessageCallbackCompat", b"onMessage",
  b"(Landroidx/webkit/WebMessagePortCompat;Landroidx/webkit/WebMessageCompat;)V",
  false,
)

///|
/// Message callback for receiving onMessage events.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebMessagePortCompat.WebMessageCallbackCompat#onMessage(androidx.webkit.WebMessagePortCompat,%20androidx.webkit.WebMessageCompat)>
pub fn[T0 : IsWebMessagePortCompat, T1 : IsWebMessageCompat] WebMessagePortCompat_WebMessageCallbackCompat::on_message(
  self : WebMessagePortCompat_WebMessageCallbackCompat,
  port : T0,
  message : T1,
) -> Unit {
  m_web_message_port_compat_web_message_callback_compat__on_message.invoke_void_obj_obj(
    self.0,
    port.as_web_message_port_compat().as_jobject(),
    message.as_web_message_compat().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WebMessagePortCompat_WebMessageCallbackCompat::cast(
  obj : T,
) -> WebMessagePortCompat_WebMessageCallbackCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
