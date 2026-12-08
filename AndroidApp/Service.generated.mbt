///|
/// A Service is an application component representing either an application's desire to perform a longer-running operation while not interacting with the user or to supply functionality
/// Docs: <https://developer.android.com/reference/android/app/Service>
/// java: android.app.Service
pub struct Service(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Service with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Service with fn from_jobject(obj) {
  Service(obj)
}

///|
pub impl @JniRuntime.JavaObject for Service with fn static_class_name() {
  Some(b"android/app/Service")
}

///|
pub impl Eq for Service with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Service with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Service with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Service with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Service with Eq::{equal, not_equal}

///|
pub extend Service with Hash::{hash_combine, hash}

///|
pub extend Service with Show::{output, to_string}

///|
pub impl @debug.Debug for Service with fn to_repr(self) {
  @debug.Repr::opaque_("Service", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Service with @debug.Debug::{to_repr}

///|
pub(open) trait IsService {
  fn as_service(Self) -> Service
}

///|
pub impl IsService for Service with fn as_service(self) {
  self
}

///|
pub extend Service with IsService::{as_service}

///|
pub impl @AndroidContent.IsComponentCallbacks for Service with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend Service with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for Service with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend Service with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for Service with fn as_context(self) {
  @AndroidContent.Context::from_jobject(self.0)
}

///|
pub extend Service with @AndroidContent.IsContext::{as_context}

///|
pub impl @AndroidContent.IsContextWrapper for Service with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.0)
}

///|
pub extend Service with @AndroidContent.IsContextWrapper::{as_context_wrapper}

///|
pub impl @JavaLang.IsObject for Service with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Service with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#START_CONTINUATION_MASK>
pub const Service_START_CONTINUATION_MASK : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#START_FLAG_REDELIVERY>
pub const Service_START_FLAG_REDELIVERY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#START_FLAG_RETRY>
pub const Service_START_FLAG_RETRY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#START_NOT_STICKY>
pub const Service_START_NOT_STICKY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#START_REDELIVER_INTENT>
pub const Service_START_REDELIVER_INTENT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#START_STICKY>
pub const Service_START_STICKY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#START_STICKY_COMPATIBILITY>
pub const Service_START_STICKY_COMPATIBILITY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#STOP_FOREGROUND_DETACH>
pub const Service_STOP_FOREGROUND_DETACH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#STOP_FOREGROUND_LEGACY>
pub const Service_STOP_FOREGROUND_LEGACY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#STOP_FOREGROUND_REMOVE>
pub const Service_STOP_FOREGROUND_REMOVE : Int32 = 1

///|
let m_service__application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"getApplication", b"()Landroid/app/Application;", false,
)

///|
/// Return the application that owns this service.
/// Docs: <https://developer.android.com/reference/android/app/Service#getApplication()>
pub fn Service::application(self : Service) -> Application? {
  let value = m_service__application.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Application::from_jobject(obj))
  }
}

///|
let m_service__attach_base_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"attachBaseContext", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#attachBaseContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Service::attach_base_context(
  self : Service,
  new_base : T,
) -> Unit {
  m_service__attach_base_context.invoke_void_obj(
    self.0,
    new_base.as_context().as_jobject(),
  )
}

///|
let m_service__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"dump", b"(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V",
  false,
)

///|
/// Print the Service's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/Service#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] Service::dump(
  self : Service,
  fd : T0,
  writer : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  let args = m_service__dump.borrow_args(3)
  let held0 = fd.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = writer.as_print_writer().as_jobject()
  args.set_obj(1, held1)
  let held2 = args_.as_jobject()
  args.set_obj(2, held2)
  m_service__dump.invoke_void(self.0, args)
  m_service__dump.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_service__foreground_service_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"getForegroundServiceType", b"()I", false,
)

///|
/// If the service has become a foreground service by calling `#startForeground(int, Notification)` or `#startForeground(int, Notification, int)`, `#getForegroundServiceType()` returns
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#getForegroundServiceType()>
pub fn Service::foreground_service_type(
  self : Service,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_service__foreground_service_type.invoke_i32_0(self.0)
  value
}

///|
pub fn Service::foreground_service_type_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_service__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#Service()>
pub fn Service::new() -> Service {
  let made = m_service__new.invoke_new_0()
  match made {
    Some(obj) => Service::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Service::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_service__on_bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onBind", b"(Landroid/content/Intent;)Landroid/os/IBinder;",
  false,
)

///|
/// Return the communication channel to the service.
/// Docs: <https://developer.android.com/reference/android/app/Service#onBind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Service::on_bind(
  self : Service,
  intent : T,
) -> @AndroidOs.IBinder? {
  let value = m_service__on_bind.invoke_obj_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_service__on_configuration_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onConfigurationChanged", b"(Landroid/content/res/Configuration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Service::on_configuration_changed(
  self : Service,
  new_config : T,
) -> Unit {
  m_service__on_configuration_changed.invoke_void_obj(
    self.0,
    new_config.as_configuration().as_jobject(),
  )
}

///|
let m_service__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onCreate", b"()V", false,
)

///|
/// Called by the system when the service is first created.
/// Docs: <https://developer.android.com/reference/android/app/Service#onCreate()>
pub fn Service::on_create(self : Service) -> Unit {
  m_service__on_create.invoke_void_0(self.0)
}

///|
let m_service__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onDestroy", b"()V", false,
)

///|
/// Called by the system to notify a Service that it is no longer used and is being removed.
/// Docs: <https://developer.android.com/reference/android/app/Service#onDestroy()>
pub fn Service::on_destroy(self : Service) -> Unit {
  m_service__on_destroy.invoke_void_0(self.0)
}

///|
let m_service__on_low_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onLowMemory", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onLowMemory()>
pub fn Service::on_low_memory(self : Service) -> Unit {
  m_service__on_low_memory.invoke_void_0(self.0)
}

///|
let m_service__on_rebind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onRebind", b"(Landroid/content/Intent;)V", false,
)

///|
/// Called when new clients have connected to the service, after it had previously been notified that all had disconnected in its `#onUnbind`.
/// Docs: <https://developer.android.com/reference/android/app/Service#onRebind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Service::on_rebind(
  self : Service,
  intent : T,
) -> Unit {
  m_service__on_rebind.invoke_void_obj(self.0, intent.as_intent().as_jobject())
}

///|
let m_service__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onStart", b"(Landroid/content/Intent;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onStart(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] Service::on_start(
  self : Service,
  intent : T,
  start_id : Int32,
) -> Unit {
  m_service__on_start.invoke_void_obj_i32(
    self.0,
    intent.as_intent().as_jobject(),
    start_id,
  )
}

///|
let m_service__on_start_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onStartCommand", b"(Landroid/content/Intent;II)I", false,
)

///|
/// Called by the system every time a client explicitly starts the service by calling `android.content.Context#startService`, providing the arguments it supplied and a unique integer token
/// Docs: <https://developer.android.com/reference/android/app/Service#onStartCommand(android.content.Intent,%20int,%20int)>
pub fn[T : @AndroidContent.IsIntent] Service::on_start_command(
  self : Service,
  intent : T,
  flags : Int32,
  start_id : Int32,
) -> Int32 {
  let args = m_service__on_start_command.borrow_args(3)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  args.set_i32(2, start_id)
  let value = m_service__on_start_command.invoke_i32(self.0, args)
  m_service__on_start_command.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_service__on_task_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onTaskRemoved", b"(Landroid/content/Intent;)V", false,
)

///|
/// This is called if the service is currently running and the user has removed a task that comes from the service's application.
/// Docs: <https://developer.android.com/reference/android/app/Service#onTaskRemoved(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Service::on_task_removed(
  self : Service,
  root_intent : T,
) -> Unit {
  m_service__on_task_removed.invoke_void_obj(
    self.0,
    root_intent.as_intent().as_jobject(),
  )
}

///|
let m_service__on_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onTimeout", b"(I)V", false,
)

///|
/// Callback called on timeout for `ServiceInfo#FOREGROUND_SERVICE_TYPE_SHORT_SERVICE`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#onTimeout(int)>
pub fn Service::on_timeout(
  self : Service,
  start_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_service__on_timeout.invoke_void_i32(self.0, start_id)
}

///|
pub fn Service::on_timeout_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_service__on_timeout_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onTimeout", b"(II)V", false,
)

///|
/// Callback called when a particular foreground service type has timed out.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#onTimeout(int,%20int)>
pub fn Service::on_timeout_int(
  self : Service,
  start_id : Int32,
  fgs_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_service__on_timeout_int.invoke_void_i32_i32(self.0, start_id, fgs_type)
}

///|
pub fn Service::on_timeout_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_service__on_trim_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onTrimMemory", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onTrimMemory(int)>
pub fn Service::on_trim_memory(self : Service, level : Int32) -> Unit {
  m_service__on_trim_memory.invoke_void_i32(self.0, level)
}

///|
let m_service__on_unbind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onUnbind", b"(Landroid/content/Intent;)Z", false,
)

///|
/// Called when all clients have disconnected from a particular interface published by the service.
/// Docs: <https://developer.android.com/reference/android/app/Service#onUnbind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Service::on_unbind(
  self : Service,
  intent : T,
) -> Bool {
  let value = m_service__on_unbind.invoke_bool_obj(
    self.0,
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_service__start_foreground : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"startForeground", b"(ILandroid/app/Notification;)V",
  false,
)

///|
/// If your service is started (running through `Context#startService(Intent)`), then also make this service run in the foreground, supplying the ongoing notification to be shown to the
/// Docs: <https://developer.android.com/reference/android/app/Service#startForeground(int,%20android.app.Notification)>
pub fn[T : IsNotification] Service::start_foreground(
  self : Service,
  id : Int32,
  notification : T,
) -> Unit {
  m_service__start_foreground.invoke_void_i32_obj(
    self.0,
    id,
    notification.as_notification().as_jobject(),
  )
}

///|
let m_service__start_foreground_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"startForeground", b"(ILandroid/app/Notification;I)V",
  false,
)

///|
/// An overloaded version of `#startForeground(int, Notification)` with additional foregroundServiceType parameter.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#startForeground(int,%20android.app.Notification,%20int)>
pub fn[T : IsNotification] Service::start_foreground_int(
  self : Service,
  id : Int32,
  notification : T,
  foreground_service_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_service__start_foreground_int.borrow_args(3)
  args.set_i32(0, id)
  let held1 = notification.as_notification().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, foreground_service_type)
  m_service__start_foreground_int.invoke_void(self.0, args)
  m_service__start_foreground_int.release_args()
  @JniRuntime.keepalive(held1)
}

///|
pub fn Service::start_foreground_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_service__stop_foreground : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"stopForeground", b"(Z)V", false,
)

///|
/// Legacy version of `#stopForeground(int)`.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopForeground(boolean)>
pub fn Service::stop_foreground(
  self : Service,
  remove_notification : Bool,
) -> Unit {
  m_service__stop_foreground.invoke_void_bool(self.0, remove_notification)
}

///|
let m_service__stop_foreground_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"stopForeground", b"(I)V", false,
)

///|
/// Remove this service from foreground state, allowing it to be killed if more memory is needed.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopForeground(int)>
pub fn Service::stop_foreground_int(
  self : Service,
  notification_behavior : Int32,
) -> Unit {
  m_service__stop_foreground_int.invoke_void_i32(self.0, notification_behavior)
}

///|
let m_service__stop_self : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"stopSelf", b"()V", false,
)

///|
/// Stop the service, if it was previously started.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelf()>
pub fn Service::stop_self(self : Service) -> Unit {
  m_service__stop_self.invoke_void_0(self.0)
}

///|
let m_service__stop_self_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"stopSelf", b"(I)V", false,
)

///|
/// Old version of `#stopSelfResult` that doesn't return a result.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelf(int)>
pub fn Service::stop_self_int(self : Service, start_id : Int32) -> Unit {
  m_service__stop_self_int.invoke_void_i32(self.0, start_id)
}

///|
let m_service__stop_self_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"stopSelfResult", b"(I)Z", false,
)

///|
/// Stop the service if the most recent time it was started was startId.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelfResult(int)>
pub fn Service::stop_self_result(self : Service, start_id : Int32) -> Bool {
  let value = m_service__stop_self_result.invoke_bool_i32(self.0, start_id)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Service::cast(obj : T) -> Service? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn Service::base_context(self : Service) -> @AndroidContent.Context? {
  self.as_context_wrapper().base_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAssets()>
pub fn Service::assets(self : Service) -> @AndroidContentRes.AssetManager {
  self.as_context_wrapper().assets()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getResources()>
pub fn Service::resources(self : Service) -> @AndroidContentRes.Resources {
  self.as_context_wrapper().resources()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn Service::content_resolver(
  self : Service,
) -> @AndroidContent.ContentResolver {
  self.as_context_wrapper().content_resolver()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn Service::main_looper(self : Service) -> @AndroidOs.Looper {
  self.as_context_wrapper().main_looper()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn Service::main_executor(
  self : Service,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  self.as_context_wrapper().main_executor()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn Service::application_context(self : Service) -> @AndroidContent.Context {
  self.as_context_wrapper().application_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setTheme(int)>
pub fn Service::set_theme(self : Service, resid : Int32) -> Unit {
  self.as_context_wrapper().set_theme(resid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getTheme()>
pub fn Service::theme(self : Service) -> @AndroidContentRes.Resources_Theme {
  self.as_context_wrapper().theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn Service::class_loader(self : Service) -> @JavaLang.ClassLoader {
  self.as_context_wrapper().class_loader()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn Service::package_name(self : Service) -> String {
  self.as_context_wrapper().package_name()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn Service::op_package_name(
  self : Service,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().op_package_name()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn Service::attribution_tag(
  self : Service,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_tag()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn Service::params(
  self : Service,
) -> @AndroidContent.ContextParams? raise @JniRuntime.JniError {
  self.as_context_wrapper().params()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn Service::package_resource_path(self : Service) -> String? {
  self.as_context_wrapper().package_resource_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn Service::package_code_path(self : Service) -> String? {
  self.as_context_wrapper().package_code_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn Service::get_shared_preferences(
  self : Service,
  name : String,
  mode : Int32,
) -> @AndroidContent.SharedPreferences {
  self.as_context_wrapper().get_shared_preferences(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] Service::move_shared_preferences_from(
  self : Service,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_shared_preferences_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn Service::delete_shared_preferences(
  self : Service,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_shared_preferences(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn Service::open_file_input(
  self : Service,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_input(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn Service::open_file_output(
  self : Service,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_output(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn Service::delete_file(self : Service, name : String) -> Bool {
  self.as_context_wrapper().delete_file(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn Service::get_file_stream_path(
  self : Service,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_file_stream_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn Service::file_list(
  self : Service,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().file_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn Service::data_dir(self : Service) -> @JavaIo.File? {
  self.as_context_wrapper().data_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn Service::files_dir(self : Service) -> @JavaIo.File {
  self.as_context_wrapper().files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn Service::no_backup_files_dir(self : Service) -> @JavaIo.File? {
  self.as_context_wrapper().no_backup_files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn Service::get_external_files_dir(
  self : Service,
  type_ : String?,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_external_files_dir(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn Service::get_external_files_dirs(
  self : Service,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().get_external_files_dirs(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn Service::obb_dir(self : Service) -> @JavaIo.File? {
  self.as_context_wrapper().obb_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn Service::obb_dirs(
  self : Service,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().obb_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn Service::cache_dir(self : Service) -> @JavaIo.File {
  self.as_context_wrapper().cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn Service::code_cache_dir(self : Service) -> @JavaIo.File? {
  self.as_context_wrapper().code_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn Service::external_cache_dir(self : Service) -> @JavaIo.File? {
  self.as_context_wrapper().external_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn Service::external_cache_dirs(
  self : Service,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_cache_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn Service::external_media_dirs(
  self : Service,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_media_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn Service::get_dir(
  self : Service,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_dir(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] Service::move_database_from(
  self : Service,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_database_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn Service::delete_database(self : Service, name : String) -> Bool {
  self.as_context_wrapper().delete_database(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn Service::get_database_path(
  self : Service,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_database_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn Service::database_list(
  self : Service,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().database_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn Service::wallpaper(self : Service) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn Service::peek_wallpaper(
  self : Service,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().peek_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn Service::wallpaper_desired_minimum_width(self : Service) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn Service::wallpaper_desired_minimum_height(self : Service) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] Service::set_wallpaper(
  self : Service,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper(bitmap)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] Service::set_wallpaper_input_stream(
  self : Service,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper_input_stream(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn Service::clear_wallpaper(
  self : Service,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().clear_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Service::start_activity(
  self : Service,
  intent : T,
) -> Unit {
  self.as_context_wrapper().start_activity(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] Service::start_activity_bundle(
  self : Service,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_context_wrapper().start_activity_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[])>
pub fn Service::start_activities(
  self : Service,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Unit {
  self.as_context_wrapper().start_activities(intents)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Service::start_activities_bundle(
  self : Service,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T?,
) -> Unit {
  self.as_context_wrapper().start_activities_bundle(intents, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] Service::start_intent_sender(
  self : Service,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .start_intent_sender(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T1 : @AndroidContent.IsIntent,
  T5 : @AndroidOs.IsBundle,
] Service::start_intent_sender_bundle(
  self : Service,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T5?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .start_intent_sender_bundle(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Service::send_broadcast(
  self : Service,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] Service::send_broadcast_string(
  self : Service,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_broadcast_string(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] Service::send_broadcast_string_bundle(
  self : Service,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_broadcast_string_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] Service::send_ordered_broadcast(
  self : Service,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_ordered_broadcast(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] Service::send_ordered_broadcast_bundle(
  self : Service,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] Service::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : Service,
  intent : T0,
  receiver_permission : String?,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, result_receiver, scheduler, initial_code, initial_data,
    initial_extras,
  )
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] Service::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : Service,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, options, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] Service::send_broadcast_as_user(
  self : Service,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] Service::send_broadcast_as_user_string(
  self : Service,
  intent : T0,
  user : T1,
  receiver_permission : String,
) -> Unit {
  self
  .as_context_wrapper()
  .send_broadcast_as_user_string(intent, user, receiver_permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] Service::send_ordered_broadcast_as_user(
  self : Service,
  intent : T0,
  user : T1,
  receiver_permission : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_as_user(
    intent, user, receiver_permission, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] Service::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : Service,
  intent : T0,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, receiver_app_op, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20int,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20java.lang.String,%20android.os.Bundle,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T4 : @AndroidContent.IsBroadcastReceiver,
  T5 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
  T8 : @AndroidOs.IsBundle,
] Service::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : Service,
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
  self
  .as_context_wrapper()
  .send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
    intent, initial_code, receiver_permission, receiver_app_op, result_receiver,
    scheduler, initial_data, initial_extras, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Service::send_sticky_broadcast(
  self : Service,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast(intent)
}

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] Service::send_sticky_broadcast_bundle(
  self : Service,
  intent : T0,
  options : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().send_sticky_broadcast_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcast(android.content.Intent,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsBroadcastReceiver,
  T2 : @AndroidOs.IsHandler,
  T5 : @AndroidOs.IsBundle,
] Service::send_sticky_ordered_broadcast(
  self : Service,
  intent : T0,
  result_receiver : T1?,
  scheduler : T2?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T5?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast(
    intent, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Service::remove_sticky_broadcast(
  self : Service,
  intent : T,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] Service::send_sticky_broadcast_as_user(
  self : Service,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] Service::send_sticky_ordered_broadcast_as_user(
  self : Service,
  intent : T0,
  user : T1,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast_as_user(
    intent, user, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] Service::remove_sticky_broadcast_as_user(
  self : Service,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] Service::register_receiver(
  self : Service,
  receiver : T0?,
  filter : T1,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver(receiver, filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] Service::register_receiver_int(
  self : Service,
  receiver : T0?,
  filter : T1,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver_int(receiver, filter, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] Service::register_receiver_string_handler(
  self : Service,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler(
    receiver, filter, broadcast_permission, scheduler,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] Service::register_receiver_string_handler_int(
  self : Service,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler_int(
    receiver, filter, broadcast_permission, scheduler, flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterReceiver(android.content.BroadcastReceiver)>
pub fn[T : @AndroidContent.IsBroadcastReceiver] Service::unregister_receiver(
  self : Service,
  receiver : T,
) -> Unit {
  self.as_context_wrapper().unregister_receiver(receiver)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Service::start_service(
  self : Service,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Service::start_foreground_service(
  self : Service,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_foreground_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Service::stop_service(
  self : Service,
  name : T,
) -> Bool {
  self.as_context_wrapper().stop_service(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidContent.IsServiceConnection] Service::bind_service(
  self : Service,
  service : T0,
  conn : T1,
  flags : Int32,
) -> Bool {
  self.as_context_wrapper().bind_service(service, conn, flags)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
] Service::bind_service_bind_service_flags(
  self : Service,
  service : T0,
  conn : T1,
  flags : T2,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags(service, conn, flags)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20int,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] Service::bind_service_int_executor_service_connection(
  self : Service,
  service : T0,
  flags : Int32,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_int_executor_service_connection(service, flags, executor, conn)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] Service::bind_service_bind_service_flags_executor_service_connection(
  self : Service,
  service : T0,
  flags : T1,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags_executor_service_connection(
    service, flags, executor, conn,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindIsolatedService(android.content.Intent,%20int,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] Service::bind_isolated_service(
  self : Service,
  service : T0,
  flags : Int32,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_isolated_service(service, flags, instance_name, executor, conn)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20int,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T3 : @AndroidOs.IsUserHandle,
] Service::bind_service_as_user(
  self : Service,
  service : T0,
  conn : T1,
  flags : Int32,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().bind_service_as_user(service, conn, flags, user)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @AndroidOs.IsUserHandle,
] Service::bind_service_as_user_bind_service_flags_user_handle(
  self : Service,
  service : T0,
  conn : T1,
  flags : T2,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_as_user_bind_service_flags_user_handle(
    service, conn, flags, user,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#updateServiceGroup(android.content.ServiceConnection,%20int,%20int)>
pub fn[T : @AndroidContent.IsServiceConnection] Service::update_service_group(
  self : Service,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().update_service_group(conn, group, importance)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : @AndroidContent.IsServiceConnection] Service::unbind_service(
  self : Service,
  conn : T,
) -> Unit {
  self.as_context_wrapper().unbind_service(conn)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] Service::start_instrumentation(
  self : Service,
  class_name : T0,
  profile_file : String?,
  arguments : T2?,
) -> Bool {
  self
  .as_context_wrapper()
  .start_instrumentation(class_name, profile_file, arguments)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemService(java.lang.String)>
pub fn Service::get_system_service(
  self : Service,
  name : String,
) -> @JavaLang.Object? {
  self.as_context_wrapper().get_system_service(name)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemServiceName(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] Service::get_system_service_name(
  self : Service,
  service_class : T,
) -> String? {
  self.as_context_wrapper().get_system_service_name(service_class)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn Service::check_permission(
  self : Service,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  self.as_context_wrapper().check_permission(permission, pid, uid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn Service::check_calling_permission(
  self : Service,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn Service::check_calling_or_self_permission(
  self : Service,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_or_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn Service::check_self_permission(
  self : Service,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn Service::enforce_permission(
  self : Service,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_permission(permission, pid, uid, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn Service::enforce_calling_permission(
  self : Service,
  permission : String,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_calling_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn Service::enforce_calling_or_self_permission(
  self : Service,
  permission : String,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Service::grant_uri_permission(
  self : Service,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().grant_uri_permission(to_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Service::revoke_uri_permission(
  self : Service,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().revoke_uri_permission(uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Service::revoke_uri_permission_string_uri_int(
  self : Service,
  target_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self
  .as_context_wrapper()
  .revoke_uri_permission_string_uri_int(target_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] Service::check_uri_permission(
  self : Service,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_uri_permission(uri, pid, uid, mode_flags)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkContentUriPermissionFull(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] Service::check_content_uri_permission_full(
  self : Service,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_content_uri_permission_full(uri, pid, uid, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;III)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermissions(java.util.List,%20int,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] Service::check_uri_permissions(
  self : Service,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_uri_permissions(uris, pid, uid, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Service::check_calling_uri_permission(
  self : Service,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_calling_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] Service::check_calling_uri_permissions(
  self : Service,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_calling_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] Service::check_calling_or_self_uri_permission(
  self : Service,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] Service::check_calling_or_self_uri_permissions(
  self : Service,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] Service::check_uri_permission_string_string_int_int_int(
  self : Service,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_uri_permission_string_string_int_int_int(
    uri, read_permission, write_permission, pid, uid, mode_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Service::enforce_uri_permission(
  self : Service,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission(uri, pid, uid, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Service::enforce_calling_uri_permission(
  self : Service,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Service::enforce_calling_or_self_uri_permission(
  self : Service,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] Service::enforce_uri_permission_string_string_int_int_int_string(
  self : Service,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission_string_string_int_int_int_string(
    uri, read_permission, write_permission, pid, uid, mode_flags, message,
  )
}

///|
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeSelfPermissionsOnKill(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] Service::revoke_self_permissions_on_kill(
  self : Service,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().revoke_self_permissions_on_kill(permissions)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn Service::create_package_context(
  self : Service,
  package_name : String,
  flags : Int32,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_package_context(package_name, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn Service::create_context_for_split(
  self : Service,
  split_name : String,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context_for_split(split_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] Service::create_configuration_context(
  self : Service,
  override_configuration : T,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_configuration_context(override_configuration)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn Service::create_device_context(
  self : Service,
  device_id : Int32,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_device_context(device_id)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] Service::create_window_context(
  self : Service,
  type_ : Int32,
  options : T?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_window_context(type_, options)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : @AndroidContent.IsContextParams] Service::create_context(
  self : Service,
  context_params : T,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context(context_params)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn Service::create_attribution_context(
  self : Service,
  attribution_tag : String?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_attribution_context(attribution_tag)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn Service::attribution_source(
  self : Service,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_source()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn Service::is_restricted(self : Service) -> Bool {
  self.as_context_wrapper().is_restricted()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn Service::device_id(self : Service) -> Int32 raise @JniRuntime.JniError {
  self.as_context_wrapper().device_id()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] Service::register_device_id_change_listener(
  self : Service,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .register_device_id_change_listener(executor, listener)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterDeviceIdChangeListener(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] Service::unregister_device_id_change_listener(
  self : Service,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().unregister_device_id_change_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn Service::create_device_protected_storage_context(
  self : Service,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_device_protected_storage_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn Service::is_device_protected_storage(self : Service) -> Bool {
  self.as_context_wrapper().is_device_protected_storage()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn Service::is_ui_context(
  self : Service,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().is_ui_context()
}

///|
/// Add a new `ComponentCallbacks` to the base application of the Context, which will be called at the same times as the ComponentCallbacks methods of activities and other components are
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] Service::register_component_callbacks(
  self : Service,
  callback : T,
) -> Unit {
  self.as_context_wrapper().register_component_callbacks(callback)
}

///|
/// Remove a `ComponentCallbacks` object that was previously registered with `#registerComponentCallbacks(ComponentCallbacks)`.
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] Service::unregister_component_callbacks(
  self : Service,
  callback : T,
) -> Unit {
  self.as_context_wrapper().unregister_component_callbacks(callback)
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn Service::get_text(
  self : Service,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn Service::get_string(self : Service, res_id : Int32) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn Service::get_string_array_object(
  self : Service,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn Service::get_color(self : Service, id : Int32) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn Service::get_drawable(
  self : Service,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn Service::get_color_state_list(
  self : Service,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn Service::obtain_styled_attributes(
  self : Service,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn Service::obtain_styled_attributes_int_array_int(
  self : Service,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] Service::obtain_styled_attributes_attribute_set_array_int(
  self : Service,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] Service::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : Service,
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
pub fn[T : @AndroidContent.IsIntent] Service::send_broadcast_with_multiple_permissions(
  self : Service,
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
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] Service::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : Service,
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
pub fn[T : @JniRuntime.JavaObject] Service::get_system_service_class(
  self : Service,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn Service::revoke_self_permission_on_kill(
  self : Service,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}

///|
/// MoonBit side of `mbt.sub.android.app.Service`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait ServiceImpl {
  fn on_create(Self, Service) -> Unit raise = _
  fn on_start_command(Self, Service, @AndroidContent.Intent?, Int32, Int32) -> Int32 raise = _
  fn on_destroy(Self, Service) -> Unit raise = _
  fn on_trim_memory(Self, Service, Int32) -> Unit raise = _
  fn on_bind(Self, Service, @AndroidContent.Intent?) -> @AndroidOs.IBinder? raise
  fn on_task_removed(Self, Service, @AndroidContent.Intent?) -> Unit raise = _
}

///|
let m_service_super_on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onCreate", b"()V", false,
)

///|
/// Calls `super.onCreate` non-virtually on `android.app.Service`.
pub fn Service::super_on_create(
  self : Service,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/app/Service") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_service_super_on_create.invoke_nonvirtual_void(self.0, super_cls, args)
  @JniRuntime.check_jni()
}

///|
let m_service_super_on_start_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onStartCommand", b"(Landroid/content/Intent;II)I", false,
)

///|
/// Calls `super.onStartCommand` non-virtually on `android.app.Service`.
pub fn Service::super_on_start_command(
  self : Service,
  a0 : @AndroidContent.Intent?,
  a1 : Int32,
  a2 : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/app/Service") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_service_super_on_start_command.borrow_args(3)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, a1)
  args.set_i32(2, a2)
  let value = m_service_super_on_start_command.invoke_nonvirtual_i32(
    self.0,
    super_cls,
    args,
  )
  m_service_super_on_start_command.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_service_super_on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onDestroy", b"()V", false,
)

///|
/// Calls `super.onDestroy` non-virtually on `android.app.Service`.
pub fn Service::super_on_destroy(
  self : Service,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/app/Service") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = @JniRuntime.Args::make(0)
  m_service_super_on_destroy.invoke_nonvirtual_void(self.0, super_cls, args)
  @JniRuntime.check_jni()
}

///|
let m_service_super_on_trim_memory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onTrimMemory", b"(I)V", false,
)

///|
/// Calls `super.onTrimMemory` non-virtually on `android.app.Service`.
pub fn Service::super_on_trim_memory(
  self : Service,
  a0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/app/Service") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_service_super_on_trim_memory.borrow_args(1)
  args.set_i32(0, a0)
  m_service_super_on_trim_memory.invoke_nonvirtual_void(self.0, super_cls, args)
  m_service_super_on_trim_memory.release_args()
  @JniRuntime.check_jni()
}

///|
let m_service_super_on_task_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Service", b"onTaskRemoved", b"(Landroid/content/Intent;)V", false,
)

///|
/// Calls `super.onTaskRemoved` non-virtually on `android.app.Service`.
pub fn Service::super_on_task_removed(
  self : Service,
  a0 : @AndroidContent.Intent?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match @JniRuntime.cached_class(b"android/app/Service") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_service_super_on_task_removed.borrow_args(1)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  m_service_super_on_task_removed.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_service_super_on_task_removed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
/// Java already ran `super.onCreate`.
impl ServiceImpl with fn on_create(_self, _host) {
  ()
}

///|
/// Calls `super.onStartCommand`.
impl ServiceImpl with fn on_start_command(_self, host, a0, a1, a2) {
  Service::super_on_start_command(host, a0, a1, a2)
}

///|
/// Java already ran `super.onDestroy`.
impl ServiceImpl with fn on_destroy(_self, _host) {
  ()
}

///|
/// Java already ran `super.onTrimMemory`.
impl ServiceImpl with fn on_trim_memory(_self, _host, _a0) {
  ()
}

///|
/// Java already ran `super.onTaskRemoved`.
impl ServiceImpl with fn on_task_removed(_self, _host, _a0) {
  ()
}

///|
fn dispatch_service_impl(
  target : &ServiceImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : Service = Service::from_jobject(obj)
  match key {
    "on_create" => {
      target.on_create(host)
      None
    }
    "on_start_command" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = @JniRuntime.unbox_int(args[3])
      Some(@JniRuntime.box_int(target.on_start_command(host, a0, a1, a2)))
    }
    "on_destroy" => {
      target.on_destroy(host)
      None
    }
    "on_trim_memory" => {
      let a0 = @JniRuntime.unbox_int(args[1])
      target.on_trim_memory(host, a0)
      None
    }
    "on_bind" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
      }
      match target.on_bind(host, a0) {
        None => None
        Some(value) => Some(value.as_jobject())
      }
    }
    "on_task_removed" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
      }
      target.on_task_removed(host, a0)
      None
    }
    _ => None
  }
}

///|
fn dispatch_service_impl_fast(
  target : &ServiceImpl,
  obj : @JniRuntime.JObject,
  key : String,
  obj0 : @JniRuntime.JObject?,
  a0 : Int32,
  a1 : Int32,
  a2 : Int32,
  a3 : Int32,
  a4 : Int32,
) -> Int32 raise {
  ignore(obj0)
  ignore(a0)
  ignore(a1)
  ignore(a2)
  ignore(a3)
  ignore(a4)
  let host : Service = Service::from_jobject(obj)
  match key {
    "on_create" => {
      target.on_create(host)
      0
    }
    "on_destroy" => {
      target.on_destroy(host)
      0
    }
    "on_trim_memory" => {
      target.on_trim_memory(host, a0)
      0
    }
    "on_task_removed" => {
      let arg0 = match obj0 {
        None => None
        Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
      }
      target.on_task_removed(host, arg0)
      0
    }
    _ => 0
  }
}

///|
let m_service_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/app/Service", b"<init>", b"(J)V", false,
)

///|
/// A new `mbt.sub.android.app.Service` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn Service::from_impl(
  target : &ServiceImpl,
) -> Service raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override_fast(
    (obj, key, args) => dispatch_service_impl(target, obj, key, args),
    (obj, key, obj0, a0, a1, a2, a3, a4) => {
      dispatch_service_impl_fast(target, obj, key, obj0, a0, a1, a2, a3, a4)
    },
  )
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_service_impl_new.invoke_new(args)
  match made {
    Some(obj) => Service::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.app.Service` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `Service::replace_impl_factory` to swap it.
pub fn Service::register_impl_factory(
  make : (Service) -> &ServiceImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory("mbt/sub/android/app/Service", obj => {
    let target = make(Service::from_jobject(obj))
    @JniRuntime.pin_override_fast(
      (stub, key, args) => dispatch_service_impl(target, stub, key, args),
      (stub, key, obj0, a0, a1, a2, a3, a4) => {
        dispatch_service_impl_fast(target, stub, key, obj0, a0, a1, a2, a3, a4)
      },
    )
  })
}

///|
/// Installs `make` as the factory of `mbt.sub.android.app.Service`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn Service::replace_impl_factory(
  make : (Service) -> &ServiceImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory("mbt/sub/android/app/Service", obj => {
    let target = make(Service::from_jobject(obj))
    @JniRuntime.pin_override_fast(
      (stub, key, args) => dispatch_service_impl(target, stub, key, args),
      (stub, key, obj0, a0, a1, a2, a3, a4) => {
        dispatch_service_impl_fast(target, stub, key, obj0, a0, a1, a2, a3, a4)
      },
    )
  })
}

///|
/// `mbt.sub.android.app.Service`, for `Class` arguments and manifests.
pub fn Service::impl_class_name() -> String {
  "mbt.sub.android.app.Service"
}
