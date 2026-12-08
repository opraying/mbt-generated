///|
/// Abstracts a receiver of postMessage events.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageBackend>
/// java: androidx.browser.customtabs.PostMessageBackend
pub struct PostMessageBackend(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PostMessageBackend with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PostMessageBackend with fn from_jobject(obj) {
  PostMessageBackend(obj)
}

///|
pub impl @JniRuntime.JavaObject for PostMessageBackend with fn static_class_name() {
  Some(b"androidx/browser/customtabs/PostMessageBackend")
}

///|
pub impl Eq for PostMessageBackend with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PostMessageBackend with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PostMessageBackend with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PostMessageBackend with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PostMessageBackend with Eq::{equal, not_equal}

///|
pub extend PostMessageBackend with Hash::{hash_combine, hash}

///|
pub extend PostMessageBackend with Show::{output, to_string}

///|
pub impl @debug.Debug for PostMessageBackend with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PostMessageBackend",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PostMessageBackend with @debug.Debug::{to_repr}

///|
pub(open) trait IsPostMessageBackend {
  fn as_post_message_backend(Self) -> PostMessageBackend
}

///|
pub impl IsPostMessageBackend for PostMessageBackend with fn as_post_message_backend(
  self,
) {
  self
}

///|
pub extend PostMessageBackend with IsPostMessageBackend::{
  as_post_message_backend,
}

///|
pub impl @JavaLang.IsObject for PostMessageBackend with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PostMessageBackend with @JavaLang.IsObject::{as_object}

///|
let m_post_message_backend__on_disconnect_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageBackend", b"onDisconnectChannel", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Notifies the client that the channel has been disconnected.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageBackend#onDisconnectChannel(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PostMessageBackend::on_disconnect_channel(
  self : PostMessageBackend,
  app_context : T,
) -> Unit {
  m_post_message_backend__on_disconnect_channel.invoke_void_obj(
    self.0,
    app_context.as_context().as_jobject(),
  )
}

///|
let m_post_message_backend__on_notify_message_channel_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageBackend", b"onNotifyMessageChannelReady",
  b"(Landroid/os/Bundle;)Z", false,
)

///|
/// Notifies the client that the postMessage channel is ready to be used.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageBackend#onNotifyMessageChannelReady(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PostMessageBackend::on_notify_message_channel_ready(
  self : PostMessageBackend,
  extras : T?,
) -> Bool {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_post_message_backend__on_notify_message_channel_ready.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_post_message_backend__on_post_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageBackend", b"onPostMessage", b"(Ljava/lang/String;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Posts a message to the client.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageBackend#onPostMessage(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PostMessageBackend::on_post_message(
  self : PostMessageBackend,
  message : String,
  extras : T?,
) -> Bool {
  let args = m_post_message_backend__on_post_message.borrow_args(2)
  args.set_string(0, message)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_post_message_backend__on_post_message.invoke_bool(self.0, args)
  args.drop_locals()
  m_post_message_backend__on_post_message.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PostMessageBackend::cast(
  obj : T,
) -> PostMessageBackend? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.PostMessageBackend`.
pub fn PostMessageBackend::implement(
  on_post_message? : (String, @AndroidOs.Bundle?) -> Bool raise?,
  on_notify_message_channel_ready? : (@AndroidOs.Bundle?) -> Bool raise?,
  on_disconnect_channel? : (@AndroidContent.Context) -> Unit raise?,
) -> PostMessageBackend raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/PostMessageBackend"],
    (__sig, __args) => {
      if __sig == "onPostMessage(Ljava/lang/String;Landroid/os/Bundle;)Z" &&
        __args.length() >= 2 {
        match on_post_message {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : String = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                ""
              }
              Some(obj) => obj.as_string()
            }
            let __a1 : @AndroidOs.Bundle? = match __args[1] {
              None => None
              Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1)))
          }
        }
      } else if __sig == "onNotifyMessageChannelReady(Landroid/os/Bundle;)Z" &&
        __args.length() >= 1 {
        match on_notify_message_channel_ready {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @AndroidOs.Bundle? = match __args[0] {
              None => None
              Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
            }
            Some(@JniRuntime.box_bool(__cb(__a0)))
          }
        }
      } else if __sig == "onDisconnectChannel(Landroid/content/Context;)V" &&
        __args.length() >= 1 {
        match on_disconnect_channel {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidContent.Context = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @AndroidContent.Context::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  PostMessageBackend::from_jobject(__proxy)
}
