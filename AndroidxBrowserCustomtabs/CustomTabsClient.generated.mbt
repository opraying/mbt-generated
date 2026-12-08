///|
/// Class to communicate with a `CustomTabsService` and create `CustomTabsSession` from it.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient>
/// java: androidx.browser.customtabs.CustomTabsClient
pub struct CustomTabsClient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsClient with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsClient with fn from_jobject(obj) {
  CustomTabsClient(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsClient with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsClient")
}

///|
pub impl Eq for CustomTabsClient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsClient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsClient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsClient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsClient with Eq::{equal, not_equal}

///|
pub extend CustomTabsClient with Hash::{hash_combine, hash}

///|
pub extend CustomTabsClient with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsClient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsClient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsClient with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsClient {
  fn as_custom_tabs_client(Self) -> CustomTabsClient
}

///|
pub impl IsCustomTabsClient for CustomTabsClient with fn as_custom_tabs_client(
  self,
) {
  self
}

///|
pub extend CustomTabsClient with IsCustomTabsClient::{as_custom_tabs_client}

///|
pub impl @JavaLang.IsObject for CustomTabsClient with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsClient with @JavaLang.IsObject::{as_object}

///|
let m_custom_tabs_client__attach_auth_tab_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"attachAuthTabSession", b"(Landroidx/browser/auth/AuthTabSession$PendingSession;)Landroidx/browser/auth/AuthTabSession;",
  false,
)

///|
/// Associate `AuthTabSession.PendingSession` with the service and turn it into an `AuthTabSession`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#attachAuthTabSession(androidx.browser.auth.AuthTabSession.PendingSession)>
pub fn[T : @AndroidxBrowserAuth.IsAuthTabSession_PendingSession] CustomTabsClient::attach_auth_tab_session(
  self : CustomTabsClient,
  session : T,
) -> @AndroidxBrowserAuth.AuthTabSession? {
  let value = m_custom_tabs_client__attach_auth_tab_session.invoke_obj_obj(
    self.0,
    session.as_auth_tab_session_pending_session().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxBrowserAuth.AuthTabSession::from_jobject(obj))
  }
}

///|
let m_custom_tabs_client__attach_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"attachSession", b"(Landroidx/browser/customtabs/CustomTabsSession$PendingSession;)Landroidx/browser/customtabs/CustomTabsSession;",
  false,
)

///|
/// Associate `CustomTabsSession.PendingSession` with the service and turn it into a `CustomTabsSession`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#attachSession(androidx.browser.customtabs.CustomTabsSession.PendingSession)>
pub fn[T : IsCustomTabsSession_PendingSession] CustomTabsClient::attach_session(
  self : CustomTabsClient,
  session : T,
) -> CustomTabsSession? {
  let value = m_custom_tabs_client__attach_session.invoke_obj_obj(
    self.0,
    session.as_custom_tabs_session_pending_session().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CustomTabsSession::from_jobject(obj))
  }
}

///|
let m_custom_tabs_client__bind_custom_tabs_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"bindCustomTabsService", b"(Landroid/content/Context;Ljava/lang/String;Landroidx/browser/customtabs/CustomTabsServiceConnection;)Z",
  true,
)

///|
/// Bind to a `CustomTabsService` using the given package name and `ServiceConnection`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#bindCustomTabsService(android.content.Context,%20java.lang.String,%20androidx.browser.customtabs.CustomTabsServiceConnection)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsCustomTabsServiceConnection] CustomTabsClient::bind_custom_tabs_service(
  context : T0,
  package_name : String,
  connection : T2,
) -> Bool {
  let args = m_custom_tabs_client__bind_custom_tabs_service.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, package_name)
  let held2 = connection.as_custom_tabs_service_connection().as_jobject()
  args.set_obj(2, held2)
  let value = m_custom_tabs_client__bind_custom_tabs_service.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_custom_tabs_client__bind_custom_tabs_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_custom_tabs_client__bind_custom_tabs_service_preserve_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"bindCustomTabsServicePreservePriority",
  b"(Landroid/content/Context;Ljava/lang/String;Landroidx/browser/customtabs/CustomTabsServiceConnection;)Z",
  true,
)

///|
/// Bind to a `CustomTabsService` using the given package name and `ServiceConnection`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#bindCustomTabsServicePreservePriority(android.content.Context,%20java.lang.String,%20androidx.browser.customtabs.CustomTabsServiceConnection)>
pub fn[T0 : @AndroidContent.IsContext, T2 : IsCustomTabsServiceConnection] CustomTabsClient::bind_custom_tabs_service_preserve_priority(
  context : T0,
  package_name : String,
  connection : T2,
) -> Bool {
  let args = m_custom_tabs_client__bind_custom_tabs_service_preserve_priority.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, package_name)
  let held2 = connection.as_custom_tabs_service_connection().as_jobject()
  args.set_obj(2, held2)
  let value = m_custom_tabs_client__bind_custom_tabs_service_preserve_priority.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_custom_tabs_client__bind_custom_tabs_service_preserve_priority.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_custom_tabs_client__connect_and_initialize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"connectAndInitialize", b"(Landroid/content/Context;Ljava/lang/String;)Z",
  true,
)

///|
/// Connects to the Custom Tabs warmup service, and initializes the browser.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#connectAndInitialize(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] CustomTabsClient::connect_and_initialize(
  context : T,
  package_name : String,
) -> Bool {
  let args = m_custom_tabs_client__connect_and_initialize.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, package_name)
  let value = m_custom_tabs_client__connect_and_initialize.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_custom_tabs_client__connect_and_initialize.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_custom_tabs_client__create_pending_auth_tab_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"createPendingAuthTabSession",
  b"(Landroid/content/Context;I)Landroidx/browser/auth/AuthTabSession$PendingSession;",
  true,
)

///|
/// Creates a new pending session without a callback.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#createPendingAuthTabSession(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] CustomTabsClient::create_pending_auth_tab_session(
  context : T,
  id : Int32,
) -> @AndroidxBrowserAuth.AuthTabSession_PendingSession {
  let args = m_custom_tabs_client__create_pending_auth_tab_session.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_custom_tabs_client__create_pending_auth_tab_session.invoke_static_obj(
    args,
  )
  m_custom_tabs_client__create_pending_auth_tab_session.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxBrowserAuth.AuthTabSession_PendingSession::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxBrowserAuth.AuthTabSession_PendingSession::from_jobject(obj)
  }
}

///|
let m_custom_tabs_client__create_pending_auth_tab_session_executor_auth_tab_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"createPendingAuthTabSession",
  b"(Landroid/content/Context;ILjava/util/concurrent/Executor;Landroidx/browser/auth/AuthTabCallback;)Landroidx/browser/auth/AuthTabSession$PendingSession;",
  true,
)

///|
/// Creates a new pending session with a callback.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#createPendingAuthTabSession(android.content.Context,%20int,%20java.util.concurrent.Executor,%20androidx.browser.auth.AuthTabCallback)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidxBrowserAuth.IsAuthTabCallback,
] CustomTabsClient::create_pending_auth_tab_session_executor_auth_tab_callback(
  context : T0,
  id : Int32,
  executor : T2,
  callback : T3,
) -> @AndroidxBrowserAuth.AuthTabSession_PendingSession {
  let args = m_custom_tabs_client__create_pending_auth_tab_session_executor_auth_tab_callback.borrow_args(
    4,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = callback.as_auth_tab_callback().as_jobject()
  args.set_obj(3, held3)
  let value = m_custom_tabs_client__create_pending_auth_tab_session_executor_auth_tab_callback.invoke_static_obj(
    args,
  )
  m_custom_tabs_client__create_pending_auth_tab_session_executor_auth_tab_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxBrowserAuth.AuthTabSession_PendingSession::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxBrowserAuth.AuthTabSession_PendingSession::from_jobject(obj)
  }
}

///|
let m_custom_tabs_client__extra_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"extraCommand", b"(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Can be used as a channel between the Custom Tabs client and the provider to do something that is not part of the API yet.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#extraCommand(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsClient::extra_command(
  self : CustomTabsClient,
  command_name : String,
  args_ : T?,
) -> @AndroidOs.Bundle? {
  let args = m_custom_tabs_client__extra_command.borrow_args(2)
  args.set_string(0, command_name)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_custom_tabs_client__extra_command.invoke_obj(self.0, args)
  args.drop_locals()
  m_custom_tabs_client__extra_command.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_custom_tabs_client__get_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"getPackageName", b"(Landroid/content/Context;Ljava/util/List;)Ljava/lang/String;",
  true,
)

///|
/// Returns the preferred package to use for Custom Tabs, preferring the default VIEW handler.
/// signature: (Landroid/content/Context;Ljava/util/List<Ljava/lang/String;>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#getPackageName(android.content.Context,%20java.util.List)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaUtil.IsList] CustomTabsClient::get_package_name(
  context : T0,
  packages : T1?,
) -> String? {
  let args = m_custom_tabs_client__get_package_name.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match packages {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_custom_tabs_client__get_package_name.invoke_static_string(args)
  m_custom_tabs_client__get_package_name.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_custom_tabs_client__get_package_name_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"getPackageName", b"(Landroid/content/Context;Ljava/util/List;Z)Ljava/lang/String;",
  true,
)

///|
/// Returns the preferred package to use for Custom Tabs.
/// signature: (Landroid/content/Context;Ljava/util/List<Ljava/lang/String;>;Z)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#getPackageName(android.content.Context,%20java.util.List,%20boolean)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaUtil.IsList] CustomTabsClient::get_package_name_bool(
  context : T0,
  packages : T1?,
  ignore_default : Bool,
) -> String? {
  let args = m_custom_tabs_client__get_package_name_bool.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match packages {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_bool(2, ignore_default)
  let value = m_custom_tabs_client__get_package_name_bool.invoke_static_string(
    args,
  )
  m_custom_tabs_client__get_package_name_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_custom_tabs_client__is_auth_tab_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"isAuthTabSupported", b"(Landroid/content/Context;Ljava/lang/String;)Z",
  true,
)

///|
/// Checks whether the Custom Tabs provider supports Auth Tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#isAuthTabSupported(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] CustomTabsClient::is_auth_tab_supported(
  context : T,
  provider : String,
) -> Bool {
  let args = m_custom_tabs_client__is_auth_tab_supported.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, provider)
  let value = m_custom_tabs_client__is_auth_tab_supported.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_custom_tabs_client__is_auth_tab_supported.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_custom_tabs_client__is_ephemeral_browsing_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"isEphemeralBrowsingSupported",
  b"(Landroid/content/Context;Ljava/lang/String;)Z", true,
)

///|
/// Checks whether the Custom Tabs provider supports Ephemeral Browsing.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#isEphemeralBrowsingSupported(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] CustomTabsClient::is_ephemeral_browsing_supported(
  context : T,
  provider : String,
) -> Bool {
  let args = m_custom_tabs_client__is_ephemeral_browsing_supported.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, provider)
  let value = m_custom_tabs_client__is_ephemeral_browsing_supported.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_custom_tabs_client__is_ephemeral_browsing_supported.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_custom_tabs_client__is_set_network_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"isSetNetworkSupported", b"(Landroid/content/Context;Ljava/lang/String;)Z",
  true,
)

///|
/// Check whether the Custom Tabs provider supports multi-network feature CustomTabsIntent.Builder#setNetwork}, i.e.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#isSetNetworkSupported(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] CustomTabsClient::is_set_network_supported(
  context : T,
  provider : String,
) -> Bool {
  let args = m_custom_tabs_client__is_set_network_supported.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, provider)
  let value = m_custom_tabs_client__is_set_network_supported.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_custom_tabs_client__is_set_network_supported.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_custom_tabs_client__new_auth_tab_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"newAuthTabSession", b"(Landroidx/browser/auth/AuthTabCallback;Ljava/util/concurrent/Executor;)Landroidx/browser/auth/AuthTabSession;",
  false,
)

///|
/// Creates a new session through an ICustomTabsService with the optional callback.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#newAuthTabSession(androidx.browser.auth.AuthTabCallback,%20java.util.concurrent.Executor)>
pub fn[
  T0 : @AndroidxBrowserAuth.IsAuthTabCallback,
  T1 : @JavaUtilConcurrent.IsExecutor,
] CustomTabsClient::new_auth_tab_session(
  self : CustomTabsClient,
  callback : T0?,
  executor : T1?,
) -> @AndroidxBrowserAuth.AuthTabSession? {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_auth_tab_callback().as_jobject()
  }
  let held1 = match executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  let value = m_custom_tabs_client__new_auth_tab_session.invoke_obj_obj_obj(
    self.0,
    held0,
    held1,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidxBrowserAuth.AuthTabSession::from_jobject(obj))
  }
}

///|
let m_custom_tabs_client__new_auth_tab_session_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"newAuthTabSession", b"(Landroidx/browser/auth/AuthTabCallback;Ljava/util/concurrent/Executor;I)Landroidx/browser/auth/AuthTabSession;",
  false,
)

///|
/// Creates a new session through an ICustomTabsService with the optional callback.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#newAuthTabSession(androidx.browser.auth.AuthTabCallback,%20java.util.concurrent.Executor,%20int)>
pub fn[
  T0 : @AndroidxBrowserAuth.IsAuthTabCallback,
  T1 : @JavaUtilConcurrent.IsExecutor,
] CustomTabsClient::new_auth_tab_session_int(
  self : CustomTabsClient,
  callback : T0?,
  executor : T1?,
  id : Int32,
) -> @AndroidxBrowserAuth.AuthTabSession? {
  let args = m_custom_tabs_client__new_auth_tab_session_int.borrow_args(3)
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_auth_tab_callback().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, id)
  let value = m_custom_tabs_client__new_auth_tab_session_int.invoke_obj(
    self.0,
    args,
  )
  m_custom_tabs_client__new_auth_tab_session_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidxBrowserAuth.AuthTabSession::from_jobject(obj))
  }
}

///|
let m_custom_tabs_client__new_pending_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"newPendingSession", b"(Landroid/content/Context;Landroidx/browser/customtabs/CustomTabsCallback;I)Landroidx/browser/customtabs/CustomTabsSession$PendingSession;",
  true,
)

///|
/// Creates a new pending session with an optional callback.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#newPendingSession(android.content.Context,%20androidx.browser.customtabs.CustomTabsCallback,%20int)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsCustomTabsCallback] CustomTabsClient::new_pending_session(
  context : T0,
  callback : T1?,
  id : Int32,
) -> CustomTabsSession_PendingSession {
  let args = m_custom_tabs_client__new_pending_session.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_custom_tabs_callback().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, id)
  let value = m_custom_tabs_client__new_pending_session.invoke_static_obj(args)
  m_custom_tabs_client__new_pending_session.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsSession_PendingSession::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsSession_PendingSession::from_jobject(obj)
  }
}

///|
let m_custom_tabs_client__new_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"newSession", b"(Landroidx/browser/customtabs/CustomTabsCallback;)Landroidx/browser/customtabs/CustomTabsSession;",
  false,
)

///|
/// Creates a new session through an ICustomTabsService with the optional callback.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#newSession(androidx.browser.customtabs.CustomTabsCallback)>
pub fn[T : IsCustomTabsCallback] CustomTabsClient::new_session(
  self : CustomTabsClient,
  callback : T?,
) -> CustomTabsSession? {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_custom_tabs_callback().as_jobject()
  }
  let value = m_custom_tabs_client__new_session.invoke_obj_obj(self.0, held0)
  match value {
    None => None
    Some(obj) => Some(CustomTabsSession::from_jobject(obj))
  }
}

///|
let m_custom_tabs_client__new_session_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"newSession", b"(Landroidx/browser/customtabs/CustomTabsCallback;I)Landroidx/browser/customtabs/CustomTabsSession;",
  false,
)

///|
/// Creates a new session or updates a callback for the existing session through an ICustomTabsService.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#newSession(androidx.browser.customtabs.CustomTabsCallback,%20int)>
pub fn[T : IsCustomTabsCallback] CustomTabsClient::new_session_int(
  self : CustomTabsClient,
  callback : T?,
  id : Int32,
) -> CustomTabsSession? {
  let args = m_custom_tabs_client__new_session_int.borrow_args(2)
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_custom_tabs_callback().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, id)
  let value = m_custom_tabs_client__new_session_int.invoke_obj(self.0, args)
  m_custom_tabs_client__new_session_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(CustomTabsSession::from_jobject(obj))
  }
}

///|
let m_custom_tabs_client__warmup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsClient", b"warmup", b"(J)Z", false,
)

///|
/// Warm up the browser process.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsClient#warmup(long)>
pub fn CustomTabsClient::warmup(self : CustomTabsClient, flags : Int64) -> Bool {
  let args = m_custom_tabs_client__warmup.borrow_args(1)
  args.set_i64(0, flags)
  let value = m_custom_tabs_client__warmup.invoke_bool(self.0, args)
  m_custom_tabs_client__warmup.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsClient::cast(
  obj : T,
) -> CustomTabsClient? {
  @JniRuntime.cast(obj.as_jobject())
}
