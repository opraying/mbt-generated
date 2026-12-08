///|
/// Callback interface you can use when instantiating a Handler to avoid having to implement your own subclass of Handler.
/// Docs: <https://developer.android.com/reference/android/os/Handler.Callback>
/// java: android.os.Handler$Callback
pub struct Handler_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Handler_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Handler_Callback with fn from_jobject(obj) {
  Handler_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for Handler_Callback with fn static_class_name() {
  Some(b"android/os/Handler$Callback")
}

///|
pub impl Eq for Handler_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Handler_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Handler_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Handler_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Handler_Callback with Eq::{equal, not_equal}

///|
pub extend Handler_Callback with Hash::{hash_combine, hash}

///|
pub extend Handler_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for Handler_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Handler_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Handler_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsHandler_Callback {
  fn as_handler_callback(Self) -> Handler_Callback
}

///|
pub impl IsHandler_Callback for Handler_Callback with fn as_handler_callback(
  self,
) {
  self
}

///|
pub extend Handler_Callback with IsHandler_Callback::{as_handler_callback}

///|
pub impl @JavaLang.IsObject for Handler_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Handler_Callback with @JavaLang.IsObject::{as_object}

///|
let m_handler_callback__handle_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Handler$Callback", b"handleMessage", b"(Landroid/os/Message;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/Handler.Callback#handleMessage(android.os.Message)>
pub fn[T : IsMessage] Handler_Callback::handle_message(
  self : Handler_Callback,
  msg : T,
) -> Bool {
  let value = m_handler_callback__handle_message.invoke_bool_obj(
    self.0,
    msg.as_message().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Handler_Callback::cast(
  obj : T,
) -> Handler_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.Handler$Callback.handleMessage`.
pub fn Handler_Callback::implement(
  handle_message : (Message) -> Bool raise?,
) -> Handler_Callback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/os/Handler$Callback"], (
    __sig,
    __args,
  ) => {
    if __sig == "handleMessage(Landroid/os/Message;)Z" && __args.length() >= 1 {
      let __a0 : Message = match __args[0] {
        None => {
          @JniRuntime.abort_null()
          Message::from_jobject(@JniRuntime.null_object())
        }
        Some(obj) => Message::from_jobject(obj)
      }
      Some(@JniRuntime.box_bool(handle_message(__a0)))
    } else {
      None
    }
  })
  Handler_Callback::from_jobject(__proxy)
}
