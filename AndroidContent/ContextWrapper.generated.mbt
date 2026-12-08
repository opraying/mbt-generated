///|
/// Proxying implementation of Context that simply delegates all of its calls to another Context.
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper>
/// java: android.content.ContextWrapper
pub struct ContextWrapper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContextWrapper with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContextWrapper with fn from_jobject(obj) {
  ContextWrapper(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContextWrapper with fn static_class_name() {
  Some(b"android/content/ContextWrapper")
}

///|
pub impl Eq for ContextWrapper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContextWrapper with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContextWrapper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContextWrapper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContextWrapper with Eq::{equal, not_equal}

///|
pub extend ContextWrapper with Hash::{hash_combine, hash}

///|
pub extend ContextWrapper with Show::{output, to_string}

///|
pub impl @debug.Debug for ContextWrapper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContextWrapper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContextWrapper with @debug.Debug::{to_repr}

///|
pub(open) trait IsContextWrapper {
  fn as_context_wrapper(Self) -> ContextWrapper
}

///|
pub impl IsContextWrapper for ContextWrapper with fn as_context_wrapper(self) {
  self
}

///|
pub extend ContextWrapper with IsContextWrapper::{as_context_wrapper}

///|
pub impl IsContext for ContextWrapper with fn as_context(self) {
  Context::from_jobject(self.0)
}

///|
pub extend ContextWrapper with IsContext::{as_context}

///|
pub impl @JavaLang.IsObject for ContextWrapper with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContextWrapper with @JavaLang.IsObject::{as_object}

///|
let m_context_wrapper__application_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getApplicationContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn ContextWrapper::application_context(self : ContextWrapper) -> Context {
  let value = m_context_wrapper__application_context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
let m_context_wrapper__application_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getApplicationInfo", b"()Landroid/content/pm/ApplicationInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationInfo()>
pub fn ContextWrapper::application_info(
  self : ContextWrapper,
) -> @JniRuntime.JObject? {
  let value = m_context_wrapper__application_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_context_wrapper__assets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getAssets", b"()Landroid/content/res/AssetManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAssets()>
pub fn ContextWrapper::assets(
  self : ContextWrapper,
) -> @AndroidContentRes.AssetManager {
  let value = m_context_wrapper__assets.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.AssetManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.AssetManager::from_jobject(obj)
  }
}

///|
let m_context_wrapper__attach_base_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"attachBaseContext", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Set the base context for this ContextWrapper.
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#attachBaseContext(android.content.Context)>
pub fn[T : IsContext] ContextWrapper::attach_base_context(
  self : ContextWrapper,
  base : T,
) -> Unit {
  m_context_wrapper__attach_base_context.invoke_void_obj(
    self.0,
    base.as_context().as_jobject(),
  )
}

///|
let m_context_wrapper__attribution_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getAttributionSource", b"()Landroid/content/AttributionSource;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn ContextWrapper::attribution_source(
  self : ContextWrapper,
) -> AttributionSource raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_context_wrapper__attribution_source.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AttributionSource::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AttributionSource::from_jobject(obj)
  }
}

///|
pub fn ContextWrapper::attribution_source_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_wrapper__attribution_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getAttributionTag", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn ContextWrapper::attribution_tag(
  self : ContextWrapper,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_context_wrapper__attribution_tag.invoke_string_0(self.0)
  value
}

///|
pub fn ContextWrapper::attribution_tag_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context_wrapper__base_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getBaseContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn ContextWrapper::base_context(self : ContextWrapper) -> Context? {
  let value = m_context_wrapper__base_context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_context_wrapper__bind_isolated_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"bindIsolatedService", b"(Landroid/content/Intent;ILjava/lang/String;Ljava/util/concurrent/Executor;Landroid/content/ServiceConnection;)Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindIsolatedService(android.content.Intent,%20int,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : IsIntent,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsServiceConnection,
] ContextWrapper::bind_isolated_service(
  self : ContextWrapper,
  service : T0,
  flags : Int32,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_context_wrapper__bind_isolated_service.borrow_args(5)
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  args.set_string(2, instance_name)
  let held3 = executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = conn.as_service_connection().as_jobject()
  args.set_obj(4, held4)
  let value = m_context_wrapper__bind_isolated_service.invoke_bool(self.0, args)
  args.drop_locals()
  m_context_wrapper__bind_isolated_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
pub fn ContextWrapper::bind_isolated_service_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_context_wrapper__bind_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"bindService", b"(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : IsIntent, T1 : IsServiceConnection] ContextWrapper::bind_service(
  self : ContextWrapper,
  service : T0,
  conn : T1,
  flags : Int32,
) -> Bool {
  let args = m_context_wrapper__bind_service.borrow_args(3)
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = conn.as_service_connection().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let value = m_context_wrapper__bind_service.invoke_bool(self.0, args)
  m_context_wrapper__bind_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_context_wrapper__bind_service_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"bindServiceAsUser", b"(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20int,%20android.os.UserHandle)>
pub fn[T0 : IsIntent, T1 : IsServiceConnection, T3 : @AndroidOs.IsUserHandle] ContextWrapper::bind_service_as_user(
  self : ContextWrapper,
  service : T0,
  conn : T1,
  flags : Int32,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_context_wrapper__bind_service_as_user.borrow_args(4)
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = conn.as_service_connection().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let held3 = user.as_user_handle().as_jobject()
  args.set_obj(3, held3)
  let value = m_context_wrapper__bind_service_as_user.invoke_bool(self.0, args)
  m_context_wrapper__bind_service_as_user.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn ContextWrapper::bind_service_as_user_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context_wrapper__bind_service_as_user_bind_service_flags_user_handle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"bindServiceAsUser", b"(Landroid/content/Intent;Landroid/content/ServiceConnection;Landroid/content/Context$BindServiceFlags;Landroid/os/UserHandle;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags,%20android.os.UserHandle)>
pub fn[
  T0 : IsIntent,
  T1 : IsServiceConnection,
  T2 : IsContext_BindServiceFlags,
  T3 : @AndroidOs.IsUserHandle,
] ContextWrapper::bind_service_as_user_bind_service_flags_user_handle(
  self : ContextWrapper,
  service : T0,
  conn : T1,
  flags : T2,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context_wrapper__bind_service_as_user_bind_service_flags_user_handle.borrow_args(
    4,
  )
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = conn.as_service_connection().as_jobject()
  args.set_obj(1, held1)
  let held2 = flags.as_context_bind_service_flags().as_jobject()
  args.set_obj(2, held2)
  let held3 = user.as_user_handle().as_jobject()
  args.set_obj(3, held3)
  let value = m_context_wrapper__bind_service_as_user_bind_service_flags_user_handle.invoke_bool(
    self.0,
    args,
  )
  m_context_wrapper__bind_service_as_user_bind_service_flags_user_handle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn ContextWrapper::bind_service_as_user_bind_service_flags_user_handle_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context_wrapper__bind_service_bind_service_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"bindService", b"(Landroid/content/Intent;Landroid/content/ServiceConnection;Landroid/content/Context$BindServiceFlags;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags)>
pub fn[T0 : IsIntent, T1 : IsServiceConnection, T2 : IsContext_BindServiceFlags] ContextWrapper::bind_service_bind_service_flags(
  self : ContextWrapper,
  service : T0,
  conn : T1,
  flags : T2,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context_wrapper__bind_service_bind_service_flags.borrow_args(3)
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = conn.as_service_connection().as_jobject()
  args.set_obj(1, held1)
  let held2 = flags.as_context_bind_service_flags().as_jobject()
  args.set_obj(2, held2)
  let value = m_context_wrapper__bind_service_bind_service_flags.invoke_bool(
    self.0,
    args,
  )
  m_context_wrapper__bind_service_bind_service_flags.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn ContextWrapper::bind_service_bind_service_flags_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context_wrapper__bind_service_bind_service_flags_executor_service_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"bindService", b"(Landroid/content/Intent;Landroid/content/Context$BindServiceFlags;Ljava/util/concurrent/Executor;Landroid/content/ServiceConnection;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : IsIntent,
  T1 : IsContext_BindServiceFlags,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsServiceConnection,
] ContextWrapper::bind_service_bind_service_flags_executor_service_connection(
  self : ContextWrapper,
  service : T0,
  flags : T1,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context_wrapper__bind_service_bind_service_flags_executor_service_connection.borrow_args(
    4,
  )
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = flags.as_context_bind_service_flags().as_jobject()
  args.set_obj(1, held1)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = conn.as_service_connection().as_jobject()
  args.set_obj(3, held3)
  let value = m_context_wrapper__bind_service_bind_service_flags_executor_service_connection.invoke_bool(
    self.0,
    args,
  )
  m_context_wrapper__bind_service_bind_service_flags_executor_service_connection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn ContextWrapper::bind_service_bind_service_flags_executor_service_connection_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context_wrapper__bind_service_int_executor_service_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"bindService", b"(Landroid/content/Intent;ILjava/util/concurrent/Executor;Landroid/content/ServiceConnection;)Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20int,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : IsIntent,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : IsServiceConnection,
] ContextWrapper::bind_service_int_executor_service_connection(
  self : ContextWrapper,
  service : T0,
  flags : Int32,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_context_wrapper__bind_service_int_executor_service_connection.borrow_args(
    4,
  )
  let held0 = service.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = conn.as_service_connection().as_jobject()
  args.set_obj(3, held3)
  let value = m_context_wrapper__bind_service_int_executor_service_connection.invoke_bool(
    self.0,
    args,
  )
  m_context_wrapper__bind_service_int_executor_service_connection.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn ContextWrapper::bind_service_int_executor_service_connection_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_context_wrapper__cache_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getCacheDir", b"()Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn ContextWrapper::cache_dir(self : ContextWrapper) -> @JavaIo.File {
  let value = m_context_wrapper__cache_dir.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.File::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.File::from_jobject(obj)
  }
}

///|
let m_context_wrapper__check_calling_or_self_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkCallingOrSelfPermission", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn ContextWrapper::check_calling_or_self_permission(
  self : ContextWrapper,
  permission : String,
) -> Int32 {
  let args = m_context_wrapper__check_calling_or_self_permission.borrow_args(1)
  args.set_string(0, permission)
  let value = m_context_wrapper__check_calling_or_self_permission.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__check_calling_or_self_permission.release_args()
  value
}

///|
let m_context_wrapper__check_calling_or_self_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkCallingOrSelfUriPermission", b"(Landroid/net/Uri;I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::check_calling_or_self_uri_permission(
  self : ContextWrapper,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  let value = m_context_wrapper__check_calling_or_self_uri_permission.invoke_i32_obj_i32(
    self.0,
    uri.as_uri().as_jobject(),
    mode_flags,
  )
  value
}

///|
let m_context_wrapper__check_calling_or_self_uri_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkCallingOrSelfUriPermissions", b"(Ljava/util/List;I)[I",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] ContextWrapper::check_calling_or_self_uri_permissions(
  self : ContextWrapper,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_context_wrapper__check_calling_or_self_uri_permissions.borrow_args(
    2,
  )
  let held0 = uris.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode_flags)
  let value = m_context_wrapper__check_calling_or_self_uri_permissions.invoke_obj(
    self.0,
    args,
  )
  m_context_wrapper__check_calling_or_self_uri_permissions.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn ContextWrapper::check_calling_or_self_uri_permissions_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_wrapper__check_calling_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkCallingPermission", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn ContextWrapper::check_calling_permission(
  self : ContextWrapper,
  permission : String,
) -> Int32 {
  let args = m_context_wrapper__check_calling_permission.borrow_args(1)
  args.set_string(0, permission)
  let value = m_context_wrapper__check_calling_permission.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__check_calling_permission.release_args()
  value
}

///|
let m_context_wrapper__check_calling_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkCallingUriPermission", b"(Landroid/net/Uri;I)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::check_calling_uri_permission(
  self : ContextWrapper,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  let value = m_context_wrapper__check_calling_uri_permission.invoke_i32_obj_i32(
    self.0,
    uri.as_uri().as_jobject(),
    mode_flags,
  )
  value
}

///|
let m_context_wrapper__check_calling_uri_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkCallingUriPermissions", b"(Ljava/util/List;I)[I",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] ContextWrapper::check_calling_uri_permissions(
  self : ContextWrapper,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_context_wrapper__check_calling_uri_permissions.borrow_args(2)
  let held0 = uris.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode_flags)
  let value = m_context_wrapper__check_calling_uri_permissions.invoke_obj(
    self.0,
    args,
  )
  m_context_wrapper__check_calling_uri_permissions.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn ContextWrapper::check_calling_uri_permissions_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_wrapper__check_content_uri_permission_full : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkContentUriPermissionFull", b"(Landroid/net/Uri;III)I",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkContentUriPermissionFull(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::check_content_uri_permission_full(
  self : ContextWrapper,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_context_wrapper__check_content_uri_permission_full.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  args.set_i32(3, mode_flags)
  let value = m_context_wrapper__check_content_uri_permission_full.invoke_i32(
    self.0,
    args,
  )
  m_context_wrapper__check_content_uri_permission_full.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn ContextWrapper::check_content_uri_permission_full_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_context_wrapper__check_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkPermission", b"(Ljava/lang/String;II)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn ContextWrapper::check_permission(
  self : ContextWrapper,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  let args = m_context_wrapper__check_permission.borrow_args(3)
  args.set_string(0, permission)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  let value = m_context_wrapper__check_permission.invoke_i32(self.0, args)
  args.drop_locals()
  m_context_wrapper__check_permission.release_args()
  value
}

///|
let m_context_wrapper__check_self_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkSelfPermission", b"(Ljava/lang/String;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn ContextWrapper::check_self_permission(
  self : ContextWrapper,
  permission : String,
) -> Int32 {
  let args = m_context_wrapper__check_self_permission.borrow_args(1)
  args.set_string(0, permission)
  let value = m_context_wrapper__check_self_permission.invoke_i32(self.0, args)
  args.drop_locals()
  m_context_wrapper__check_self_permission.release_args()
  value
}

///|
let m_context_wrapper__check_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkUriPermission", b"(Landroid/net/Uri;III)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::check_uri_permission(
  self : ContextWrapper,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  let args = m_context_wrapper__check_uri_permission.borrow_args(4)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  args.set_i32(3, mode_flags)
  let value = m_context_wrapper__check_uri_permission.invoke_i32(self.0, args)
  m_context_wrapper__check_uri_permission.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_context_wrapper__check_uri_permission_string_string_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkUriPermission", b"(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;III)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::check_uri_permission_string_string_int_int_int(
  self : ContextWrapper,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  let args = m_context_wrapper__check_uri_permission_string_string_int_int_int.borrow_args(
    6,
  )
  let held0 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, read_permission)
  args.set_string_opt(2, write_permission)
  args.set_i32(3, pid)
  args.set_i32(4, uid)
  args.set_i32(5, mode_flags)
  let value = m_context_wrapper__check_uri_permission_string_string_int_int_int.invoke_i32(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__check_uri_permission_string_string_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_context_wrapper__check_uri_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"checkUriPermissions", b"(Ljava/util/List;III)[I",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;III)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermissions(java.util.List,%20int,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] ContextWrapper::check_uri_permissions(
  self : ContextWrapper,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_context_wrapper__check_uri_permissions.borrow_args(4)
  let held0 = uris.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  args.set_i32(3, mode_flags)
  let value = m_context_wrapper__check_uri_permissions.invoke_obj(self.0, args)
  m_context_wrapper__check_uri_permissions.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn ContextWrapper::check_uri_permissions_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_wrapper__class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getClassLoader", b"()Ljava/lang/ClassLoader;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn ContextWrapper::class_loader(
  self : ContextWrapper,
) -> @JavaLang.ClassLoader {
  let value = m_context_wrapper__class_loader.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.ClassLoader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.ClassLoader::from_jobject(obj)
  }
}

///|
let m_context_wrapper__clear_wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"clearWallpaper", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn ContextWrapper::clear_wallpaper(
  self : ContextWrapper,
) -> Unit raise @JniRuntime.JniError {
  m_context_wrapper__clear_wallpaper.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_context_wrapper__code_cache_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getCodeCacheDir", b"()Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn ContextWrapper::code_cache_dir(self : ContextWrapper) -> @JavaIo.File? {
  let value = m_context_wrapper__code_cache_dir.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context_wrapper__content_resolver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getContentResolver", b"()Landroid/content/ContentResolver;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn ContextWrapper::content_resolver(
  self : ContextWrapper,
) -> ContentResolver {
  let value = m_context_wrapper__content_resolver.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ContentResolver::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ContentResolver::from_jobject(obj)
  }
}

///|
let m_context_wrapper__create_attribution_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"createAttributionContext", b"(Ljava/lang/String;)Landroid/content/Context;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn ContextWrapper::create_attribution_context(
  self : ContextWrapper,
  attribution_tag : String?,
) -> Context raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_context_wrapper__create_attribution_context.borrow_args(1)
  args.set_string_opt(0, attribution_tag)
  let value = m_context_wrapper__create_attribution_context.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__create_attribution_context.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
pub fn ContextWrapper::create_attribution_context_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context_wrapper__create_configuration_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"createConfigurationContext", b"(Landroid/content/res/Configuration;)Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ContextWrapper::create_configuration_context(
  self : ContextWrapper,
  override_configuration : T,
) -> Context? {
  let value = m_context_wrapper__create_configuration_context.invoke_obj_obj(
    self.0,
    override_configuration.as_configuration().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_context_wrapper__create_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"createContext", b"(Landroid/content/ContextParams;)Landroid/content/Context;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : IsContextParams] ContextWrapper::create_context(
  self : ContextWrapper,
  context_params : T,
) -> Context raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_context_wrapper__create_context.invoke_obj_obj(
    self.0,
    context_params.as_context_params().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
pub fn ContextWrapper::create_context_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_wrapper__create_context_for_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"createContextForSplit", b"(Ljava/lang/String;)Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn ContextWrapper::create_context_for_split(
  self : ContextWrapper,
  split_name : String,
) -> Context? raise @JniRuntime.JniError {
  let args = m_context_wrapper__create_context_for_split.borrow_args(1)
  args.set_string(0, split_name)
  let value = m_context_wrapper__create_context_for_split.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__create_context_for_split.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_context_wrapper__create_device_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"createDeviceContext", b"(I)Landroid/content/Context;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn ContextWrapper::create_device_context(
  self : ContextWrapper,
  device_id : Int32,
) -> Context raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_context_wrapper__create_device_context.invoke_obj_i32(
    self.0,
    device_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
pub fn ContextWrapper::create_device_context_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context_wrapper__create_device_protected_storage_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"createDeviceProtectedStorageContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn ContextWrapper::create_device_protected_storage_context(
  self : ContextWrapper,
) -> Context? {
  let value = m_context_wrapper__create_device_protected_storage_context.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_context_wrapper__create_display_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"createDisplayContext", b"(Landroid/view/Display;)Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDisplayContext(android.view.Display)>
pub fn ContextWrapper::create_display_context(
  self : ContextWrapper,
  display : @JniRuntime.JObject,
) -> Context? {
  let value = m_context_wrapper__create_display_context.invoke_obj_obj(
    self.0,
    display.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_context_wrapper__create_package_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"createPackageContext", b"(Ljava/lang/String;I)Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn ContextWrapper::create_package_context(
  self : ContextWrapper,
  package_name : String,
  flags : Int32,
) -> Context? raise @JniRuntime.JniError {
  let args = m_context_wrapper__create_package_context.borrow_args(2)
  args.set_string(0, package_name)
  args.set_i32(1, flags)
  let value = m_context_wrapper__create_package_context.invoke_obj(self.0, args)
  args.drop_locals()
  m_context_wrapper__create_package_context.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Context::from_jobject(obj))
  }
}

///|
let m_context_wrapper__create_window_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"createWindowContext", b"(ILandroid/os/Bundle;)Landroid/content/Context;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContextWrapper::create_window_context(
  self : ContextWrapper,
  type_ : Int32,
  options : T?,
) -> Context raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_context_wrapper__create_window_context.invoke_obj_i32_obj(
    self.0,
    type_,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
pub fn ContextWrapper::create_window_context_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context_wrapper__create_window_context_display_int_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"createWindowContext", b"(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(android.view.Display,%20int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContextWrapper::create_window_context_display_int_bundle(
  self : ContextWrapper,
  display : @JniRuntime.JObject,
  type_ : Int32,
  options : T?,
) -> Context raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_context_wrapper__create_window_context_display_int_bundle.borrow_args(
    3,
  )
  let held0 = display.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, type_)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_context_wrapper__create_window_context_display_int_bundle.invoke_obj(
    self.0,
    args,
  )
  m_context_wrapper__create_window_context_display_int_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Context::from_jobject(obj)
  }
}

///|
pub fn ContextWrapper::create_window_context_display_int_bundle_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_wrapper__data_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getDataDir", b"()Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn ContextWrapper::data_dir(self : ContextWrapper) -> @JavaIo.File? {
  let value = m_context_wrapper__data_dir.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context_wrapper__database_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"databaseList", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn ContextWrapper::database_list(
  self : ContextWrapper,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_context_wrapper__database_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context_wrapper__delete_database : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"deleteDatabase", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn ContextWrapper::delete_database(
  self : ContextWrapper,
  name : String,
) -> Bool {
  let args = m_context_wrapper__delete_database.borrow_args(1)
  args.set_string(0, name)
  let value = m_context_wrapper__delete_database.invoke_bool(self.0, args)
  args.drop_locals()
  m_context_wrapper__delete_database.release_args()
  value
}

///|
let m_context_wrapper__delete_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"deleteFile", b"(Ljava/lang/String;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn ContextWrapper::delete_file(
  self : ContextWrapper,
  name : String,
) -> Bool {
  let args = m_context_wrapper__delete_file.borrow_args(1)
  args.set_string(0, name)
  let value = m_context_wrapper__delete_file.invoke_bool(self.0, args)
  args.drop_locals()
  m_context_wrapper__delete_file.release_args()
  value
}

///|
let m_context_wrapper__delete_shared_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"deleteSharedPreferences", b"(Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn ContextWrapper::delete_shared_preferences(
  self : ContextWrapper,
  name : String,
) -> Bool {
  let args = m_context_wrapper__delete_shared_preferences.borrow_args(1)
  args.set_string(0, name)
  let value = m_context_wrapper__delete_shared_preferences.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__delete_shared_preferences.release_args()
  value
}

///|
let m_context_wrapper__device_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getDeviceId", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn ContextWrapper::device_id(
  self : ContextWrapper,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_context_wrapper__device_id.invoke_i32_0(self.0)
  value
}

///|
pub fn ContextWrapper::device_id_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context_wrapper__display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getDisplay", b"()Landroid/view/Display;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDisplay()>
pub fn ContextWrapper::display(
  self : ContextWrapper,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_context_wrapper__display.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn ContextWrapper::display_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context_wrapper__enforce_calling_or_self_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"enforceCallingOrSelfPermission", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn ContextWrapper::enforce_calling_or_self_permission(
  self : ContextWrapper,
  permission : String,
  message : String?,
) -> Unit {
  let args = m_context_wrapper__enforce_calling_or_self_permission.borrow_args(
    2,
  )
  args.set_string(0, permission)
  args.set_string_opt(1, message)
  m_context_wrapper__enforce_calling_or_self_permission.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__enforce_calling_or_self_permission.release_args()
}

///|
let m_context_wrapper__enforce_calling_or_self_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"enforceCallingOrSelfUriPermission", b"(Landroid/net/Uri;ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::enforce_calling_or_self_uri_permission(
  self : ContextWrapper,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  let args = m_context_wrapper__enforce_calling_or_self_uri_permission.borrow_args(
    3,
  )
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode_flags)
  args.set_string(2, message)
  m_context_wrapper__enforce_calling_or_self_uri_permission.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__enforce_calling_or_self_uri_permission.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context_wrapper__enforce_calling_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"enforceCallingPermission", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn ContextWrapper::enforce_calling_permission(
  self : ContextWrapper,
  permission : String,
  message : String?,
) -> Unit {
  let args = m_context_wrapper__enforce_calling_permission.borrow_args(2)
  args.set_string(0, permission)
  args.set_string_opt(1, message)
  m_context_wrapper__enforce_calling_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__enforce_calling_permission.release_args()
}

///|
let m_context_wrapper__enforce_calling_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"enforceCallingUriPermission", b"(Landroid/net/Uri;ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::enforce_calling_uri_permission(
  self : ContextWrapper,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  let args = m_context_wrapper__enforce_calling_uri_permission.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mode_flags)
  args.set_string(2, message)
  m_context_wrapper__enforce_calling_uri_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__enforce_calling_uri_permission.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context_wrapper__enforce_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"enforcePermission", b"(Ljava/lang/String;IILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn ContextWrapper::enforce_permission(
  self : ContextWrapper,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  let args = m_context_wrapper__enforce_permission.borrow_args(4)
  args.set_string(0, permission)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  args.set_string_opt(3, message)
  m_context_wrapper__enforce_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__enforce_permission.release_args()
}

///|
let m_context_wrapper__enforce_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"enforceUriPermission", b"(Landroid/net/Uri;IIILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::enforce_uri_permission(
  self : ContextWrapper,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String,
) -> Unit {
  let args = m_context_wrapper__enforce_uri_permission.borrow_args(5)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  args.set_i32(3, mode_flags)
  args.set_string(4, message)
  m_context_wrapper__enforce_uri_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__enforce_uri_permission.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context_wrapper__enforce_uri_permission_string_string_int_int_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"enforceUriPermission", b"(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::enforce_uri_permission_string_string_int_int_int_string(
  self : ContextWrapper,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String?,
) -> Unit {
  let args = m_context_wrapper__enforce_uri_permission_string_string_int_int_int_string.borrow_args(
    7,
  )
  let held0 = match uri {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, read_permission)
  args.set_string_opt(2, write_permission)
  args.set_i32(3, pid)
  args.set_i32(4, uid)
  args.set_i32(5, mode_flags)
  args.set_string_opt(6, message)
  m_context_wrapper__enforce_uri_permission_string_string_int_int_int_string.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__enforce_uri_permission_string_string_int_int_int_string.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context_wrapper__external_cache_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getExternalCacheDir", b"()Ljava/io/File;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn ContextWrapper::external_cache_dir(
  self : ContextWrapper,
) -> @JavaIo.File? {
  let value = m_context_wrapper__external_cache_dir.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context_wrapper__external_cache_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getExternalCacheDirs", b"()[Ljava/io/File;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn ContextWrapper::external_cache_dirs(
  self : ContextWrapper,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  let value = m_context_wrapper__external_cache_dirs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context_wrapper__external_media_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getExternalMediaDirs", b"()[Ljava/io/File;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn ContextWrapper::external_media_dirs(
  self : ContextWrapper,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  let value = m_context_wrapper__external_media_dirs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context_wrapper__file_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"fileList", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn ContextWrapper::file_list(
  self : ContextWrapper,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_context_wrapper__file_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context_wrapper__files_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getFilesDir", b"()Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn ContextWrapper::files_dir(self : ContextWrapper) -> @JavaIo.File {
  let value = m_context_wrapper__files_dir.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.File::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.File::from_jobject(obj)
  }
}

///|
let m_context_wrapper__get_database_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getDatabasePath", b"(Ljava/lang/String;)Ljava/io/File;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn ContextWrapper::get_database_path(
  self : ContextWrapper,
  name : String,
) -> @JavaIo.File? {
  let args = m_context_wrapper__get_database_path.borrow_args(1)
  args.set_string(0, name)
  let value = m_context_wrapper__get_database_path.invoke_obj(self.0, args)
  args.drop_locals()
  m_context_wrapper__get_database_path.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context_wrapper__get_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getDir", b"(Ljava/lang/String;I)Ljava/io/File;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn ContextWrapper::get_dir(
  self : ContextWrapper,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  let args = m_context_wrapper__get_dir.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, mode)
  let value = m_context_wrapper__get_dir.invoke_obj(self.0, args)
  args.drop_locals()
  m_context_wrapper__get_dir.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context_wrapper__get_external_files_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getExternalFilesDir", b"(Ljava/lang/String;)Ljava/io/File;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn ContextWrapper::get_external_files_dir(
  self : ContextWrapper,
  type_ : String?,
) -> @JavaIo.File? {
  let args = m_context_wrapper__get_external_files_dir.borrow_args(1)
  args.set_string_opt(0, type_)
  let value = m_context_wrapper__get_external_files_dir.invoke_obj(self.0, args)
  args.drop_locals()
  m_context_wrapper__get_external_files_dir.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context_wrapper__get_external_files_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getExternalFilesDirs", b"(Ljava/lang/String;)[Ljava/io/File;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn ContextWrapper::get_external_files_dirs(
  self : ContextWrapper,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  let args = m_context_wrapper__get_external_files_dirs.borrow_args(1)
  args.set_string(0, type_)
  let value = m_context_wrapper__get_external_files_dirs.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__get_external_files_dirs.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context_wrapper__get_file_stream_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getFileStreamPath", b"(Ljava/lang/String;)Ljava/io/File;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn ContextWrapper::get_file_stream_path(
  self : ContextWrapper,
  name : String,
) -> @JavaIo.File? {
  let args = m_context_wrapper__get_file_stream_path.borrow_args(1)
  args.set_string(0, name)
  let value = m_context_wrapper__get_file_stream_path.invoke_obj(self.0, args)
  args.drop_locals()
  m_context_wrapper__get_file_stream_path.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context_wrapper__get_shared_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getSharedPreferences", b"(Ljava/lang/String;I)Landroid/content/SharedPreferences;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn ContextWrapper::get_shared_preferences(
  self : ContextWrapper,
  name : String,
  mode : Int32,
) -> SharedPreferences {
  let args = m_context_wrapper__get_shared_preferences.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, mode)
  let value = m_context_wrapper__get_shared_preferences.invoke_obj(self.0, args)
  args.drop_locals()
  m_context_wrapper__get_shared_preferences.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SharedPreferences::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SharedPreferences::from_jobject(obj)
  }
}

///|
let m_context_wrapper__get_system_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getSystemService", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemService(java.lang.String)>
pub fn ContextWrapper::get_system_service(
  self : ContextWrapper,
  name : String,
) -> @JavaLang.Object? {
  let args = m_context_wrapper__get_system_service.borrow_args(1)
  args.set_string(0, name)
  let value = m_context_wrapper__get_system_service.invoke_obj(self.0, args)
  args.drop_locals()
  m_context_wrapper__get_system_service.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_context_wrapper__get_system_service_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getSystemServiceName", b"(Ljava/lang/Class;)Ljava/lang/String;",
  false,
)

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemServiceName(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] ContextWrapper::get_system_service_name(
  self : ContextWrapper,
  service_class : T,
) -> String? {
  let value = m_context_wrapper__get_system_service_name.invoke_string_obj(
    self.0,
    service_class.as_class().as_jobject(),
  )
  value
}

///|
let m_context_wrapper__grant_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"grantUriPermission", b"(Ljava/lang/String;Landroid/net/Uri;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::grant_uri_permission(
  self : ContextWrapper,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  let args = m_context_wrapper__grant_uri_permission.borrow_args(3)
  args.set_string(0, to_package)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, mode_flags)
  m_context_wrapper__grant_uri_permission.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__grant_uri_permission.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_context_wrapper__is_device_protected_storage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"isDeviceProtectedStorage", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn ContextWrapper::is_device_protected_storage(
  self : ContextWrapper,
) -> Bool {
  let value = m_context_wrapper__is_device_protected_storage.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_context_wrapper__is_restricted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"isRestricted", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn ContextWrapper::is_restricted(self : ContextWrapper) -> Bool {
  let value = m_context_wrapper__is_restricted.invoke_bool_0(self.0)
  value
}

///|
let m_context_wrapper__is_ui_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"isUiContext", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn ContextWrapper::is_ui_context(
  self : ContextWrapper,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_context_wrapper__is_ui_context.invoke_bool_0(self.0)
  value
}

///|
pub fn ContextWrapper::is_ui_context_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_wrapper__main_executor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getMainExecutor", b"()Ljava/util/concurrent/Executor;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn ContextWrapper::main_executor(
  self : ContextWrapper,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_context_wrapper__main_executor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilConcurrent.Executor::from_jobject(obj))
  }
}

///|
pub fn ContextWrapper::main_executor_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_context_wrapper__main_looper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getMainLooper", b"()Landroid/os/Looper;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn ContextWrapper::main_looper(self : ContextWrapper) -> @AndroidOs.Looper {
  let value = m_context_wrapper__main_looper.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Looper::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Looper::from_jobject(obj)
  }
}

///|
let m_context_wrapper__move_database_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"moveDatabaseFrom", b"(Landroid/content/Context;Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : IsContext] ContextWrapper::move_database_from(
  self : ContextWrapper,
  source_context : T,
  name : String,
) -> Bool {
  let args = m_context_wrapper__move_database_from.borrow_args(2)
  let held0 = source_context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_context_wrapper__move_database_from.invoke_bool(self.0, args)
  args.drop_locals()
  m_context_wrapper__move_database_from.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_context_wrapper__move_shared_preferences_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"moveSharedPreferencesFrom", b"(Landroid/content/Context;Ljava/lang/String;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : IsContext] ContextWrapper::move_shared_preferences_from(
  self : ContextWrapper,
  source_context : T,
  name : String,
) -> Bool {
  let args = m_context_wrapper__move_shared_preferences_from.borrow_args(2)
  let held0 = source_context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_context_wrapper__move_shared_preferences_from.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__move_shared_preferences_from.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_context_wrapper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#ContextWrapper(android.content.Context)>
pub fn[T : IsContext] ContextWrapper::new(base : T) -> ContextWrapper {
  let made = m_context_wrapper__new.invoke_new_obj(
    base.as_context().as_jobject(),
  )
  match made {
    Some(obj) => ContextWrapper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContextWrapper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_context_wrapper__no_backup_files_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getNoBackupFilesDir", b"()Ljava/io/File;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn ContextWrapper::no_backup_files_dir(
  self : ContextWrapper,
) -> @JavaIo.File? {
  let value = m_context_wrapper__no_backup_files_dir.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context_wrapper__obb_dir : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getObbDir", b"()Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn ContextWrapper::obb_dir(self : ContextWrapper) -> @JavaIo.File? {
  let value = m_context_wrapper__obb_dir.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.File::from_jobject(obj))
  }
}

///|
let m_context_wrapper__obb_dirs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getObbDirs", b"()[Ljava/io/File;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn ContextWrapper::obb_dirs(
  self : ContextWrapper,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  let value = m_context_wrapper__obb_dirs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_context_wrapper__op_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getOpPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn ContextWrapper::op_package_name(
  self : ContextWrapper,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_context_wrapper__op_package_name.invoke_string_0(self.0)
  value
}

///|
pub fn ContextWrapper::op_package_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_context_wrapper__open_file_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"openFileInput", b"(Ljava/lang/String;)Ljava/io/FileInputStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn ContextWrapper::open_file_input(
  self : ContextWrapper,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  let args = m_context_wrapper__open_file_input.borrow_args(1)
  args.set_string(0, name)
  let value = m_context_wrapper__open_file_input.invoke_obj(self.0, args)
  args.drop_locals()
  m_context_wrapper__open_file_input.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileInputStream::from_jobject(obj))
  }
}

///|
let m_context_wrapper__open_file_output : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"openFileOutput", b"(Ljava/lang/String;I)Ljava/io/FileOutputStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn ContextWrapper::open_file_output(
  self : ContextWrapper,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  let args = m_context_wrapper__open_file_output.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, mode)
  let value = m_context_wrapper__open_file_output.invoke_obj(self.0, args)
  args.drop_locals()
  m_context_wrapper__open_file_output.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileOutputStream::from_jobject(obj))
  }
}

///|
let m_context_wrapper__open_or_create_database : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"openOrCreateDatabase", b"(Ljava/lang/String;ILandroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/sqlite/SQLiteDatabase;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openOrCreateDatabase(java.lang.String,%20int,%20android.database.sqlite.SQLiteDatabase.CursorFactory)>
pub fn ContextWrapper::open_or_create_database(
  self : ContextWrapper,
  name : String,
  mode : Int32,
  factory : @JniRuntime.JObject,
) -> @JniRuntime.JObject? {
  let args = m_context_wrapper__open_or_create_database.borrow_args(3)
  args.set_string(0, name)
  args.set_i32(1, mode)
  let held2 = factory.as_jobject()
  args.set_obj(2, held2)
  let value = m_context_wrapper__open_or_create_database.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__open_or_create_database.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_context_wrapper__open_or_create_database_database_error_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"openOrCreateDatabase", b"(Ljava/lang/String;ILandroid/database/sqlite/SQLiteDatabase$CursorFactory;Landroid/database/DatabaseErrorHandler;)Landroid/database/sqlite/SQLiteDatabase;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openOrCreateDatabase(java.lang.String,%20int,%20android.database.sqlite.SQLiteDatabase.CursorFactory,%20android.database.DatabaseErrorHandler)>
pub fn ContextWrapper::open_or_create_database_database_error_handler(
  self : ContextWrapper,
  name : String,
  mode : Int32,
  factory : @JniRuntime.JObject,
  error_handler : @JniRuntime.JObject?,
) -> @JniRuntime.JObject? {
  let args = m_context_wrapper__open_or_create_database_database_error_handler.borrow_args(
    4,
  )
  args.set_string(0, name)
  args.set_i32(1, mode)
  let held2 = factory.as_jobject()
  args.set_obj(2, held2)
  let held3 = match error_handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_context_wrapper__open_or_create_database_database_error_handler.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__open_or_create_database_database_error_handler.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_context_wrapper__package_code_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getPackageCodePath", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn ContextWrapper::package_code_path(self : ContextWrapper) -> String? {
  let value = m_context_wrapper__package_code_path.invoke_string_0(self.0)
  value
}

///|
let m_context_wrapper__package_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getPackageManager", b"()Landroid/content/pm/PackageManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageManager()>
pub fn ContextWrapper::package_manager(
  self : ContextWrapper,
) -> @JniRuntime.JObject {
  let value = m_context_wrapper__package_manager.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObject::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObject::from_jobject(obj)
  }
}

///|
let m_context_wrapper__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn ContextWrapper::package_name(self : ContextWrapper) -> String {
  let value = m_context_wrapper__package_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_context_wrapper__package_resource_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getPackageResourcePath", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn ContextWrapper::package_resource_path(self : ContextWrapper) -> String? {
  let value = m_context_wrapper__package_resource_path.invoke_string_0(self.0)
  value
}

///|
let m_context_wrapper__params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getParams", b"()Landroid/content/ContextParams;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn ContextWrapper::params(
  self : ContextWrapper,
) -> ContextParams? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_context_wrapper__params.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ContextParams::from_jobject(obj))
  }
}

///|
pub fn ContextWrapper::params_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_wrapper__peek_wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"peekWallpaper", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn ContextWrapper::peek_wallpaper(
  self : ContextWrapper,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_context_wrapper__peek_wallpaper.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_context_wrapper__register_component_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"registerComponentCallbacks", b"(Landroid/content/ComponentCallbacks;)V",
  false,
)

///|
/// Add a new `ComponentCallbacks` to the base application of the Context, which will be called at the same times as the ComponentCallbacks methods of activities and other components are
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : IsComponentCallbacks] ContextWrapper::register_component_callbacks(
  self : ContextWrapper,
  callback : T,
) -> Unit {
  m_context_wrapper__register_component_callbacks.invoke_void_obj(
    self.0,
    callback.as_component_callbacks().as_jobject(),
  )
}

///|
let m_context_wrapper__register_device_id_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"registerDeviceIdChangeListener", b"(Ljava/util/concurrent/Executor;Ljava/util/function/IntConsumer;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] ContextWrapper::register_device_id_change_listener(
  self : ContextWrapper,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_context_wrapper__register_device_id_change_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_int_consumer().as_jobject(),
  )
}

///|
pub fn ContextWrapper::register_device_id_change_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context_wrapper__register_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"registerReceiver", b"(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter)>
pub fn[T0 : IsBroadcastReceiver, T1 : IsIntentFilter] ContextWrapper::register_receiver(
  self : ContextWrapper,
  receiver : T0?,
  filter : T1,
) -> Intent? {
  let held0 = match receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  let value = m_context_wrapper__register_receiver.invoke_obj_obj_obj(
    self.0,
    held0,
    filter.as_intent_filter().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_context_wrapper__register_receiver_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"registerReceiver", b"(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20int)>
pub fn[T0 : IsBroadcastReceiver, T1 : IsIntentFilter] ContextWrapper::register_receiver_int(
  self : ContextWrapper,
  receiver : T0?,
  filter : T1,
  flags : Int32,
) -> Intent? {
  let args = m_context_wrapper__register_receiver_int.borrow_args(3)
  let held0 = match receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = filter.as_intent_filter().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  let value = m_context_wrapper__register_receiver_int.invoke_obj(self.0, args)
  m_context_wrapper__register_receiver_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_context_wrapper__register_receiver_string_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"registerReceiver", b"(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler)>
pub fn[T0 : IsBroadcastReceiver, T1 : IsIntentFilter, T3 : @AndroidOs.IsHandler] ContextWrapper::register_receiver_string_handler(
  self : ContextWrapper,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
) -> Intent? {
  let args = m_context_wrapper__register_receiver_string_handler.borrow_args(4)
  let held0 = match receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = filter.as_intent_filter().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, broadcast_permission)
  let held3 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_context_wrapper__register_receiver_string_handler.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__register_receiver_string_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_context_wrapper__register_receiver_string_handler_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"registerReceiver", b"(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler,%20int)>
pub fn[T0 : IsBroadcastReceiver, T1 : IsIntentFilter, T3 : @AndroidOs.IsHandler] ContextWrapper::register_receiver_string_handler_int(
  self : ContextWrapper,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
  flags : Int32,
) -> Intent? {
  let args = m_context_wrapper__register_receiver_string_handler_int.borrow_args(
    5,
  )
  let held0 = match receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = filter.as_intent_filter().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, broadcast_permission)
  let held3 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, flags)
  let value = m_context_wrapper__register_receiver_string_handler_int.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__register_receiver_string_handler_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(Intent::from_jobject(obj))
  }
}

///|
let m_context_wrapper__remove_sticky_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"removeStickyBroadcast", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcast(android.content.Intent)>
pub fn[T : IsIntent] ContextWrapper::remove_sticky_broadcast(
  self : ContextWrapper,
  intent : T,
) -> Unit {
  m_context_wrapper__remove_sticky_broadcast.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_context_wrapper__remove_sticky_broadcast_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"removeStickyBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsUserHandle] ContextWrapper::remove_sticky_broadcast_as_user(
  self : ContextWrapper,
  intent : T0,
  user : T1,
) -> Unit {
  m_context_wrapper__remove_sticky_broadcast_as_user.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    user.as_user_handle().as_jobject(),
  )
}

///|
let m_context_wrapper__resources : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getResources", b"()Landroid/content/res/Resources;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getResources()>
pub fn ContextWrapper::resources(
  self : ContextWrapper,
) -> @AndroidContentRes.Resources {
  let value = m_context_wrapper__resources.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Resources::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContentRes.Resources::from_jobject(obj)
  }
}

///|
let m_context_wrapper__revoke_self_permissions_on_kill : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"revokeSelfPermissionsOnKill", b"(Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeSelfPermissionsOnKill(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] ContextWrapper::revoke_self_permissions_on_kill(
  self : ContextWrapper,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_context_wrapper__revoke_self_permissions_on_kill.invoke_void_obj(
    self.0,
    permissions.as_collection().as_jobject(),
  )
}

///|
pub fn ContextWrapper::revoke_self_permissions_on_kill_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_context_wrapper__revoke_uri_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"revokeUriPermission", b"(Landroid/net/Uri;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::revoke_uri_permission(
  self : ContextWrapper,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  m_context_wrapper__revoke_uri_permission.invoke_void_obj_i32(
    self.0,
    uri.as_uri().as_jobject(),
    mode_flags,
  )
}

///|
let m_context_wrapper__revoke_uri_permission_string_uri_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"revokeUriPermission", b"(Ljava/lang/String;Landroid/net/Uri;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] ContextWrapper::revoke_uri_permission_string_uri_int(
  self : ContextWrapper,
  target_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  let args = m_context_wrapper__revoke_uri_permission_string_uri_int.borrow_args(
    3,
  )
  args.set_string(0, target_package)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, mode_flags)
  m_context_wrapper__revoke_uri_permission_string_uri_int.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__revoke_uri_permission_string_uri_int.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_context_wrapper__send_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendBroadcast", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent)>
pub fn[T : IsIntent] ContextWrapper::send_broadcast(
  self : ContextWrapper,
  intent : T,
) -> Unit {
  m_context_wrapper__send_broadcast.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_context_wrapper__send_broadcast_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsUserHandle] ContextWrapper::send_broadcast_as_user(
  self : ContextWrapper,
  intent : T0,
  user : T1,
) -> Unit {
  m_context_wrapper__send_broadcast_as_user.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    user.as_user_handle().as_jobject(),
  )
}

///|
let m_context_wrapper__send_broadcast_as_user_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsUserHandle] ContextWrapper::send_broadcast_as_user_string(
  self : ContextWrapper,
  intent : T0,
  user : T1,
  receiver_permission : String,
) -> Unit {
  let args = m_context_wrapper__send_broadcast_as_user_string.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, receiver_permission)
  m_context_wrapper__send_broadcast_as_user_string.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__send_broadcast_as_user_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_context_wrapper__send_broadcast_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : IsIntent] ContextWrapper::send_broadcast_string(
  self : ContextWrapper,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  let args = m_context_wrapper__send_broadcast_string.borrow_args(2)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  m_context_wrapper__send_broadcast_string.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__send_broadcast_string.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context_wrapper__send_broadcast_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : IsIntent, T2 : @AndroidOs.IsBundle] ContextWrapper::send_broadcast_string_bundle(
  self : ContextWrapper,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context_wrapper__send_broadcast_string_bundle.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_context_wrapper__send_broadcast_string_bundle.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__send_broadcast_string_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn ContextWrapper::send_broadcast_string_bundle_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context_wrapper__send_ordered_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendOrderedBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : IsIntent] ContextWrapper::send_ordered_broadcast(
  self : ContextWrapper,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  let args = m_context_wrapper__send_ordered_broadcast.borrow_args(2)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  m_context_wrapper__send_ordered_broadcast.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__send_ordered_broadcast.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_context_wrapper__send_ordered_broadcast_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendOrderedBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T3 : IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] ContextWrapper::send_ordered_broadcast_as_user(
  self : ContextWrapper,
  intent : T0,
  user : T1,
  receiver_permission : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit {
  let args = m_context_wrapper__send_ordered_broadcast_as_user.borrow_args(8)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, receiver_permission)
  let held3 = match result_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, initial_code)
  args.set_string_opt(6, initial_data)
  let held7 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(7, held7)
  m_context_wrapper__send_ordered_broadcast_as_user.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__send_ordered_broadcast_as_user.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
}

///|
let m_context_wrapper__send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendOrderedBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T2 : IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] ContextWrapper::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : ContextWrapper,
  intent : T0,
  receiver_permission : String?,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  let args = m_context_wrapper__send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle.borrow_args(
    7,
  )
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  let held2 = match result_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, initial_code)
  args.set_string_opt(5, initial_data)
  let held6 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(6, held6)
  m_context_wrapper__send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
}

///|
let m_context_wrapper__send_ordered_broadcast_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendOrderedBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : IsIntent, T2 : @AndroidOs.IsBundle] ContextWrapper::send_ordered_broadcast_bundle(
  self : ContextWrapper,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context_wrapper__send_ordered_broadcast_bundle.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  m_context_wrapper__send_ordered_broadcast_bundle.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__send_ordered_broadcast_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
pub fn ContextWrapper::send_ordered_broadcast_bundle_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context_wrapper__send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendOrderedBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;Landroid/os/Bundle;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T2 : @AndroidOs.IsBundle,
  T3 : IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] ContextWrapper::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : ContextWrapper,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_context_wrapper__send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle.borrow_args(
    8,
  )
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  let held2 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match result_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, initial_code)
  args.set_string_opt(6, initial_data)
  let held7 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(7, held7)
  m_context_wrapper__send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
}

///|
pub fn ContextWrapper::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context_wrapper__send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendOrderedBroadcast", b"(Landroid/content/Intent;ILjava/lang/String;Ljava/lang/String;Landroid/content/BroadcastReceiver;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20int,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20java.lang.String,%20android.os.Bundle,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T4 : IsBroadcastReceiver,
  T5 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
  T8 : @AndroidOs.IsBundle,
] ContextWrapper::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : ContextWrapper,
  intent : T0,
  initial_code : Int32,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T4?,
  scheduler : T5?,
  initial_data : String?,
  initial_extras : T7?,
  options : T8?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_context_wrapper__send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle.borrow_args(
    9,
  )
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, initial_code)
  args.set_string_opt(2, receiver_permission)
  args.set_string_opt(3, receiver_app_op)
  let held4 = match result_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(4, held4)
  let held5 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(5, held5)
  args.set_string_opt(6, initial_data)
  let held7 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(7, held7)
  let held8 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(8, held8)
  m_context_wrapper__send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  @JniRuntime.keepalive(held7)
  @JniRuntime.keepalive(held8)
}

///|
pub fn ContextWrapper::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context_wrapper__send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendOrderedBroadcast", b"(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T3 : IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] ContextWrapper::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : ContextWrapper,
  intent : T0,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_context_wrapper__send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle.borrow_args(
    8,
  )
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, receiver_permission)
  args.set_string_opt(2, receiver_app_op)
  let held3 = match result_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_i32(5, initial_code)
  args.set_string_opt(6, initial_data)
  let held7 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(7, held7)
  m_context_wrapper__send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held7)
}

///|
pub fn ContextWrapper::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_context_wrapper__send_sticky_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendStickyBroadcast", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent)>
pub fn[T : IsIntent] ContextWrapper::send_sticky_broadcast(
  self : ContextWrapper,
  intent : T,
) -> Unit {
  m_context_wrapper__send_sticky_broadcast.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_context_wrapper__send_sticky_broadcast_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendStickyBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsUserHandle] ContextWrapper::send_sticky_broadcast_as_user(
  self : ContextWrapper,
  intent : T0,
  user : T1,
) -> Unit {
  m_context_wrapper__send_sticky_broadcast_as_user.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    user.as_user_handle().as_jobject(),
  )
}

///|
let m_context_wrapper__send_sticky_broadcast_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendStickyBroadcast", b"(Landroid/content/Intent;Landroid/os/Bundle;)V",
  false,
)

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsBundle] ContextWrapper::send_sticky_broadcast_bundle(
  self : ContextWrapper,
  intent : T0,
  options : T1?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_context_wrapper__send_sticky_broadcast_bundle.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    held1,
  )
}

///|
pub fn ContextWrapper::send_sticky_broadcast_bundle_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_context_wrapper__send_sticky_ordered_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendStickyOrderedBroadcast", b"(Landroid/content/Intent;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcast(android.content.Intent,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T1 : IsBroadcastReceiver,
  T2 : @AndroidOs.IsHandler,
  T5 : @AndroidOs.IsBundle,
] ContextWrapper::send_sticky_ordered_broadcast(
  self : ContextWrapper,
  intent : T0,
  result_receiver : T1?,
  scheduler : T2?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T5?,
) -> Unit {
  let args = m_context_wrapper__send_sticky_ordered_broadcast.borrow_args(6)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = match result_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, initial_code)
  args.set_string_opt(4, initial_data)
  let held5 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(5, held5)
  m_context_wrapper__send_sticky_ordered_broadcast.invoke_void(self.0, args)
  args.drop_locals()
  m_context_wrapper__send_sticky_ordered_broadcast.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held5)
}

///|
let m_context_wrapper__send_sticky_ordered_broadcast_as_user : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"sendStickyOrderedBroadcastAsUser", b"(Landroid/content/Intent;Landroid/os/UserHandle;Landroid/content/BroadcastReceiver;Landroid/os/Handler;ILjava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T2 : IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] ContextWrapper::send_sticky_ordered_broadcast_as_user(
  self : ContextWrapper,
  intent : T0,
  user : T1,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  let args = m_context_wrapper__send_sticky_ordered_broadcast_as_user.borrow_args(
    7,
  )
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  let held1 = user.as_user_handle().as_jobject()
  args.set_obj(1, held1)
  let held2 = match result_receiver {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_broadcast_receiver().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match scheduler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(3, held3)
  args.set_i32(4, initial_code)
  args.set_string_opt(5, initial_data)
  let held6 = match initial_extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(6, held6)
  m_context_wrapper__send_sticky_ordered_broadcast_as_user.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_context_wrapper__send_sticky_ordered_broadcast_as_user.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held6)
}

///|
let m_context_wrapper__set_theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"setTheme", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setTheme(int)>
pub fn ContextWrapper::set_theme(self : ContextWrapper, resid : Int32) -> Unit {
  m_context_wrapper__set_theme.invoke_void_i32(self.0, resid)
}

///|
let m_context_wrapper__set_wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"setWallpaper", b"(Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] ContextWrapper::set_wallpaper(
  self : ContextWrapper,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  m_context_wrapper__set_wallpaper.invoke_void_obj(
    self.0,
    bitmap.as_bitmap().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_context_wrapper__set_wallpaper_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"setWallpaper", b"(Ljava/io/InputStream;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] ContextWrapper::set_wallpaper_input_stream(
  self : ContextWrapper,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  m_context_wrapper__set_wallpaper_input_stream.invoke_void_obj(
    self.0,
    data.as_input_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_context_wrapper__start_activities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"startActivities", b"([Landroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[])>
pub fn ContextWrapper::start_activities(
  self : ContextWrapper,
  intents : @JniRuntime.JObjectArray[Intent],
) -> Unit {
  m_context_wrapper__start_activities.invoke_void_obj(
    self.0,
    intents.as_jobject(),
  )
}

///|
let m_context_wrapper__start_activities_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"startActivities", b"([Landroid/content/Intent;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContextWrapper::start_activities_bundle(
  self : ContextWrapper,
  intents : @JniRuntime.JObjectArray[Intent],
  options : T?,
) -> Unit {
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_context_wrapper__start_activities_bundle.invoke_void_obj_obj(
    self.0,
    intents.as_jobject(),
    held1,
  )
}

///|
let m_context_wrapper__start_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"startActivity", b"(Landroid/content/Intent;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent)>
pub fn[T : IsIntent] ContextWrapper::start_activity(
  self : ContextWrapper,
  intent : T,
) -> Unit {
  m_context_wrapper__start_activity.invoke_void_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
}

///|
let m_context_wrapper__start_activity_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"startActivity", b"(Landroid/content/Intent;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : IsIntent, T1 : @AndroidOs.IsBundle] ContextWrapper::start_activity_bundle(
  self : ContextWrapper,
  intent : T0,
  options : T1?,
) -> Unit {
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_context_wrapper__start_activity_bundle.invoke_void_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
    held1,
  )
}

///|
let m_context_wrapper__start_foreground_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"startForegroundService", b"(Landroid/content/Intent;)Landroid/content/ComponentName;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : IsIntent] ContextWrapper::start_foreground_service(
  self : ContextWrapper,
  service : T,
) -> ComponentName? {
  let value = m_context_wrapper__start_foreground_service.invoke_obj_obj(
    self.0,
    service.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ComponentName::from_jobject(obj))
  }
}

///|
let m_context_wrapper__start_instrumentation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"startInstrumentation", b"(Landroid/content/ComponentName;Ljava/lang/String;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : IsComponentName, T2 : @AndroidOs.IsBundle] ContextWrapper::start_instrumentation(
  self : ContextWrapper,
  class_name : T0,
  profile_file : String?,
  arguments : T2?,
) -> Bool {
  let args = m_context_wrapper__start_instrumentation.borrow_args(3)
  let held0 = class_name.as_component_name().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, profile_file)
  let held2 = match arguments {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_context_wrapper__start_instrumentation.invoke_bool(self.0, args)
  args.drop_locals()
  m_context_wrapper__start_instrumentation.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_context_wrapper__start_intent_sender : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"startIntentSender", b"(Landroid/content/IntentSender;Landroid/content/Intent;III)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : IsIntentSender, T1 : IsIntent] ContextWrapper::start_intent_sender(
  self : ContextWrapper,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_context_wrapper__start_intent_sender.borrow_args(5)
  let held0 = intent.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags_mask)
  args.set_i32(3, flags_values)
  args.set_i32(4, extra_flags)
  m_context_wrapper__start_intent_sender.invoke_void(self.0, args)
  m_context_wrapper__start_intent_sender.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_context_wrapper__start_intent_sender_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"startIntentSender", b"(Landroid/content/IntentSender;Landroid/content/Intent;IIILandroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[T0 : IsIntentSender, T1 : IsIntent, T5 : @AndroidOs.IsBundle] ContextWrapper::start_intent_sender_bundle(
  self : ContextWrapper,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T5?,
) -> Unit raise @JniRuntime.JniError {
  let args = m_context_wrapper__start_intent_sender_bundle.borrow_args(6)
  let held0 = intent.as_intent_sender().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fill_in_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags_mask)
  args.set_i32(3, flags_values)
  args.set_i32(4, extra_flags)
  let held5 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(5, held5)
  m_context_wrapper__start_intent_sender_bundle.invoke_void(self.0, args)
  m_context_wrapper__start_intent_sender_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held5)
  @JniRuntime.check_jni()
}

///|
let m_context_wrapper__start_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"startService", b"(Landroid/content/Intent;)Landroid/content/ComponentName;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : IsIntent] ContextWrapper::start_service(
  self : ContextWrapper,
  service : T,
) -> ComponentName? {
  let value = m_context_wrapper__start_service.invoke_obj_obj(
    self.0,
    service.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ComponentName::from_jobject(obj))
  }
}

///|
let m_context_wrapper__stop_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"stopService", b"(Landroid/content/Intent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : IsIntent] ContextWrapper::stop_service(
  self : ContextWrapper,
  name : T,
) -> Bool {
  let value = m_context_wrapper__stop_service.invoke_bool_obj(
    self.0,
    name.as_intent().as_jobject(),
  )
  value
}

///|
let m_context_wrapper__theme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getTheme", b"()Landroid/content/res/Resources$Theme;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getTheme()>
pub fn ContextWrapper::theme(
  self : ContextWrapper,
) -> @AndroidContentRes.Resources_Theme {
  let value = m_context_wrapper__theme.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContentRes.Resources_Theme::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidContentRes.Resources_Theme::from_jobject(obj)
  }
}

///|
let m_context_wrapper__unbind_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"unbindService", b"(Landroid/content/ServiceConnection;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : IsServiceConnection] ContextWrapper::unbind_service(
  self : ContextWrapper,
  conn : T,
) -> Unit {
  m_context_wrapper__unbind_service.invoke_void_obj(
    self.0,
    conn.as_service_connection().as_jobject(),
  )
}

///|
let m_context_wrapper__unregister_component_callbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"unregisterComponentCallbacks", b"(Landroid/content/ComponentCallbacks;)V",
  false,
)

///|
/// Remove a `ComponentCallbacks` object that was previously registered with `#registerComponentCallbacks(ComponentCallbacks)`.
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : IsComponentCallbacks] ContextWrapper::unregister_component_callbacks(
  self : ContextWrapper,
  callback : T,
) -> Unit {
  m_context_wrapper__unregister_component_callbacks.invoke_void_obj(
    self.0,
    callback.as_component_callbacks().as_jobject(),
  )
}

///|
let m_context_wrapper__unregister_device_id_change_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"unregisterDeviceIdChangeListener", b"(Ljava/util/function/IntConsumer;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterDeviceIdChangeListener(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] ContextWrapper::unregister_device_id_change_listener(
  self : ContextWrapper,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_context_wrapper__unregister_device_id_change_listener.invoke_void_obj(
    self.0,
    listener.as_int_consumer().as_jobject(),
  )
}

///|
pub fn ContextWrapper::unregister_device_id_change_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_context_wrapper__unregister_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"unregisterReceiver", b"(Landroid/content/BroadcastReceiver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterReceiver(android.content.BroadcastReceiver)>
pub fn[T : IsBroadcastReceiver] ContextWrapper::unregister_receiver(
  self : ContextWrapper,
  receiver : T,
) -> Unit {
  m_context_wrapper__unregister_receiver.invoke_void_obj(
    self.0,
    receiver.as_broadcast_receiver().as_jobject(),
  )
}

///|
let m_context_wrapper__update_service_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"updateServiceGroup", b"(Landroid/content/ServiceConnection;II)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#updateServiceGroup(android.content.ServiceConnection,%20int,%20int)>
pub fn[T : IsServiceConnection] ContextWrapper::update_service_group(
  self : ContextWrapper,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_context_wrapper__update_service_group.invoke_void_obj_i32_i32(
    self.0,
    conn.as_service_connection().as_jobject(),
    group,
    importance,
  )
}

///|
pub fn ContextWrapper::update_service_group_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_context_wrapper__wallpaper : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getWallpaper", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn ContextWrapper::wallpaper(
  self : ContextWrapper,
) -> @AndroidGraphicsDrawable.Drawable? {
  let value = m_context_wrapper__wallpaper.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
let m_context_wrapper__wallpaper_desired_minimum_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getWallpaperDesiredMinimumHeight", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn ContextWrapper::wallpaper_desired_minimum_height(
  self : ContextWrapper,
) -> Int32 {
  let value = m_context_wrapper__wallpaper_desired_minimum_height.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_context_wrapper__wallpaper_desired_minimum_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContextWrapper", b"getWallpaperDesiredMinimumWidth", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn ContextWrapper::wallpaper_desired_minimum_width(
  self : ContextWrapper,
) -> Int32 {
  let value = m_context_wrapper__wallpaper_desired_minimum_width.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ContextWrapper::cast(
  obj : T,
) -> ContextWrapper? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn ContextWrapper::get_text(
  self : ContextWrapper,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn ContextWrapper::get_string(
  self : ContextWrapper,
  res_id : Int32,
) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn ContextWrapper::get_string_array_object(
  self : ContextWrapper,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn ContextWrapper::get_color(self : ContextWrapper, id : Int32) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn ContextWrapper::get_drawable(
  self : ContextWrapper,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn ContextWrapper::get_color_state_list(
  self : ContextWrapper,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn ContextWrapper::obtain_styled_attributes(
  self : ContextWrapper,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn ContextWrapper::obtain_styled_attributes_int_array_int(
  self : ContextWrapper,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] ContextWrapper::obtain_styled_attributes_attribute_set_array_int(
  self : ContextWrapper,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] ContextWrapper::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : ContextWrapper,
  set : T?,
  attrs : @JniRuntime.JIntArray,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> @AndroidContentRes.TypedArray {
  self
  .as_context()
  .obtain_styled_attributes_attribute_set_array_int_int_int(
    set, attrs, def_style_attr, def_style_res,
  )
}

///|
/// Broadcast the given intent to all interested BroadcastReceivers, allowing an array of required permissions to be enforced.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcastWithMultiplePermissions(android.content.Intent,%20java.lang.String[])>
pub fn[T : IsIntent] ContextWrapper::send_broadcast_with_multiple_permissions(
  self : ContextWrapper,
  intent : T,
  receiver_permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context()
  .send_broadcast_with_multiple_permissions(intent, receiver_permissions)
}

///|
/// See `#bindIsolatedService(Intent, int, String, Executor,ServiceConnection)` Call `BindServiceFlags#of(long)` to obtain a BindServiceFlags object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindIsolatedService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : IsIntent,
  T1 : IsContext_BindServiceFlags,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsServiceConnection,
] ContextWrapper::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : ContextWrapper,
  service : T0,
  flags : T1,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context()
  .bind_isolated_service_bind_service_flags_string_executor_service_connection(
    service, flags, instance_name, executor, conn,
  )
}

///|
/// Return the handle to a system-level service by class.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/content/Context#getSystemService(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] ContextWrapper::get_system_service_class(
  self : ContextWrapper,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn ContextWrapper::revoke_self_permission_on_kill(
  self : ContextWrapper,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}
