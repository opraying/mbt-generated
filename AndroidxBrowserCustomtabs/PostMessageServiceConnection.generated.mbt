///|
/// A `ServiceConnection` for Custom Tabs providers to use while connecting to a `PostMessageService` on the client side.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection>
/// java: androidx.browser.customtabs.PostMessageServiceConnection
pub struct PostMessageServiceConnection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PostMessageServiceConnection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PostMessageServiceConnection with fn from_jobject(
  obj,
) {
  PostMessageServiceConnection(obj)
}

///|
pub impl @JniRuntime.JavaObject for PostMessageServiceConnection with fn static_class_name() {
  Some(b"androidx/browser/customtabs/PostMessageServiceConnection")
}

///|
pub impl Eq for PostMessageServiceConnection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PostMessageServiceConnection with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PostMessageServiceConnection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PostMessageServiceConnection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PostMessageServiceConnection with Eq::{equal, not_equal}

///|
pub extend PostMessageServiceConnection with Hash::{hash_combine, hash}

///|
pub extend PostMessageServiceConnection with Show::{output, to_string}

///|
pub impl @debug.Debug for PostMessageServiceConnection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PostMessageServiceConnection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PostMessageServiceConnection with @debug.Debug::{to_repr}

///|
pub(open) trait IsPostMessageServiceConnection {
  fn as_post_message_service_connection(Self) -> PostMessageServiceConnection
}

///|
pub impl IsPostMessageServiceConnection for PostMessageServiceConnection with fn as_post_message_service_connection(
  self,
) {
  self
}

///|
pub extend PostMessageServiceConnection with IsPostMessageServiceConnection::{
  as_post_message_service_connection,
}

///|
pub impl @AndroidContent.IsServiceConnection for PostMessageServiceConnection with fn as_service_connection(
  self,
) {
  @AndroidContent.ServiceConnection::from_jobject(self.0)
}

///|
pub extend PostMessageServiceConnection with @AndroidContent.IsServiceConnection::{
  as_service_connection,
}

///|
pub impl IsPostMessageBackend for PostMessageServiceConnection with fn as_post_message_backend(
  self,
) {
  PostMessageBackend::from_jobject(self.0)
}

///|
pub extend PostMessageServiceConnection with IsPostMessageBackend::{
  as_post_message_backend,
}

///|
pub impl @JavaLang.IsObject for PostMessageServiceConnection with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PostMessageServiceConnection with @JavaLang.IsObject::{as_object}

///|
let m_post_message_service_connection__bind_session_to_post_message_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"bindSessionToPostMessageService",
  b"(Landroid/content/Context;)Z", false,
)

///|
/// See `PostMessageServiceConnection#bindSessionToPostMessageService(Context, String)`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#bindSessionToPostMessageService(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PostMessageServiceConnection::bind_session_to_post_message_service(
  self : PostMessageServiceConnection,
  app_context : T,
) -> Bool {
  let value = m_post_message_service_connection__bind_session_to_post_message_service.invoke_bool_obj(
    self.0,
    app_context.as_context().as_jobject(),
  )
  value
}

///|
let m_post_message_service_connection__bind_session_to_post_message_service_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"bindSessionToPostMessageService",
  b"(Landroid/content/Context;Ljava/lang/String;)Z", false,
)

///|
/// Binds the browser side to the client app through the given `PostMessageService` name.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#bindSessionToPostMessageService(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] PostMessageServiceConnection::bind_session_to_post_message_service_string(
  self : PostMessageServiceConnection,
  context : T,
  package_name : String,
) -> Bool {
  let args = m_post_message_service_connection__bind_session_to_post_message_service_string.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, package_name)
  let value = m_post_message_service_connection__bind_session_to_post_message_service_string.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_post_message_service_connection__bind_session_to_post_message_service_string.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_post_message_service_connection__cleanup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"cleanup", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Cleans up any dependencies that this handler might have.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#cleanup(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PostMessageServiceConnection::cleanup(
  self : PostMessageServiceConnection,
  context : T,
) -> Unit {
  m_post_message_service_connection__cleanup.invoke_void_obj(
    self.0,
    context.as_context().as_jobject(),
  )
}

///|
let m_post_message_service_connection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"<init>", b"(Landroidx/browser/customtabs/CustomTabsSessionToken;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#PostMessageServiceConnection(androidx.browser.customtabs.CustomTabsSessionToken)>
pub fn[T : IsCustomTabsSessionToken] PostMessageServiceConnection::new(
  session : T,
) -> PostMessageServiceConnection {
  let made = m_post_message_service_connection__new.invoke_new_obj(
    session.as_custom_tabs_session_token().as_jobject(),
  )
  match made {
    Some(obj) => PostMessageServiceConnection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PostMessageServiceConnection::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_post_message_service_connection__notify_message_channel_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"notifyMessageChannelReady",
  b"(Landroid/os/Bundle;)Z", false,
)

///|
/// Records that the message channel has been created and notifies the client.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#notifyMessageChannelReady(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PostMessageServiceConnection::notify_message_channel_ready(
  self : PostMessageServiceConnection,
  extras : T?,
) -> Bool {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_post_message_service_connection__notify_message_channel_ready.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_post_message_service_connection__on_disconnect_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"onDisconnectChannel",
  b"(Landroid/content/Context;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#onDisconnectChannel(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PostMessageServiceConnection::on_disconnect_channel(
  self : PostMessageServiceConnection,
  app_context : T,
) -> Unit {
  m_post_message_service_connection__on_disconnect_channel.invoke_void_obj(
    self.0,
    app_context.as_context().as_jobject(),
  )
}

///|
let m_post_message_service_connection__on_notify_message_channel_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"onNotifyMessageChannelReady",
  b"(Landroid/os/Bundle;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#onNotifyMessageChannelReady(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PostMessageServiceConnection::on_notify_message_channel_ready(
  self : PostMessageServiceConnection,
  extras : T?,
) -> Bool {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_post_message_service_connection__on_notify_message_channel_ready.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_post_message_service_connection__on_post_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"onPostMessage",
  b"(Ljava/lang/String;Landroid/os/Bundle;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#onPostMessage(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PostMessageServiceConnection::on_post_message(
  self : PostMessageServiceConnection,
  message : String,
  extras : T?,
) -> Bool {
  let args = m_post_message_service_connection__on_post_message.borrow_args(2)
  args.set_string(0, message)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_post_message_service_connection__on_post_message.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_post_message_service_connection__on_post_message.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_post_message_service_connection__on_post_message_service_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"onPostMessageServiceConnected",
  b"()V", false,
)

///|
/// Called when the `PostMessageService` connection is established.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#onPostMessageServiceConnected()>
pub fn PostMessageServiceConnection::on_post_message_service_connected(
  self : PostMessageServiceConnection,
) -> Unit {
  m_post_message_service_connection__on_post_message_service_connected.invoke_void_0(
    self.0,
  )
}

///|
let m_post_message_service_connection__on_post_message_service_disconnected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"onPostMessageServiceDisconnected",
  b"()V", false,
)

///|
/// Called when the connection is lost with the `PostMessageService`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#onPostMessageServiceDisconnected()>
pub fn PostMessageServiceConnection::on_post_message_service_disconnected(
  self : PostMessageServiceConnection,
) -> Unit {
  m_post_message_service_connection__on_post_message_service_disconnected.invoke_void_0(
    self.0,
  )
}

///|
let m_post_message_service_connection__on_service_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"onServiceConnected",
  b"(Landroid/content/ComponentName;Landroid/os/IBinder;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#onServiceConnected(android.content.ComponentName,%20android.os.IBinder)>
pub fn[T0 : @AndroidContent.IsComponentName, T1 : @AndroidOs.IsIBinder] PostMessageServiceConnection::on_service_connected(
  self : PostMessageServiceConnection,
  name : T0,
  service : T1,
) -> Unit {
  m_post_message_service_connection__on_service_connected.invoke_void_obj_obj(
    self.0,
    name.as_component_name().as_jobject(),
    service.as_i_binder().as_jobject(),
  )
}

///|
let m_post_message_service_connection__on_service_disconnected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"onServiceDisconnected",
  b"(Landroid/content/ComponentName;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#onServiceDisconnected(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] PostMessageServiceConnection::on_service_disconnected(
  self : PostMessageServiceConnection,
  name : T,
) -> Unit {
  m_post_message_service_connection__on_service_disconnected.invoke_void_obj(
    self.0,
    name.as_component_name().as_jobject(),
  )
}

///|
let m_post_message_service_connection__post_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"postMessage", b"(Ljava/lang/String;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Posts a message to the client.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#postMessage(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] PostMessageServiceConnection::post_message(
  self : PostMessageServiceConnection,
  message : String,
  extras : T?,
) -> Bool {
  let args = m_post_message_service_connection__post_message.borrow_args(2)
  args.set_string(0, message)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_post_message_service_connection__post_message.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_post_message_service_connection__post_message.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_post_message_service_connection__set_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"setPackageName",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the package name unique to the session.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#setPackageName(java.lang.String)>
pub fn PostMessageServiceConnection::set_package_name(
  self : PostMessageServiceConnection,
  package_name : String,
) -> Unit {
  let args = m_post_message_service_connection__set_package_name.borrow_args(1)
  args.set_string(0, package_name)
  m_post_message_service_connection__set_package_name.invoke_void(self.0, args)
  args.drop_locals()
  m_post_message_service_connection__set_package_name.release_args()
}

///|
let m_post_message_service_connection__unbind_from_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/PostMessageServiceConnection", b"unbindFromContext",
  b"(Landroid/content/Context;)V", false,
)

///|
/// Unbinds this service connection from the given context.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/PostMessageServiceConnection#unbindFromContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] PostMessageServiceConnection::unbind_from_context(
  self : PostMessageServiceConnection,
  context : T,
) -> Unit {
  m_post_message_service_connection__unbind_from_context.invoke_void_obj(
    self.0,
    context.as_context().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PostMessageServiceConnection::cast(
  obj : T,
) -> PostMessageServiceConnection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called when the binding to this connection is dead.
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection#onBindingDied(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] PostMessageServiceConnection::on_binding_died(
  self : PostMessageServiceConnection,
  name : T,
) -> Unit {
  self.as_service_connection().on_binding_died(name)
}

///|
/// Called when the service being bound has returned `null` from its `android.app.Service#onBind(Intent) onBind()` method.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ServiceConnection#onNullBinding(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] PostMessageServiceConnection::on_null_binding(
  self : PostMessageServiceConnection,
  name : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_service_connection().on_null_binding(name)
}
