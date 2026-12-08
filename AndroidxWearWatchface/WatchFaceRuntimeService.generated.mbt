///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceRuntimeService>
/// java: androidx.wear.watchface.WatchFaceRuntimeService
pub struct WatchFaceRuntimeService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceRuntimeService with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceRuntimeService with fn from_jobject(
  obj,
) {
  WatchFaceRuntimeService(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceRuntimeService with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceRuntimeService")
}

///|
pub impl Eq for WatchFaceRuntimeService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceRuntimeService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceRuntimeService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceRuntimeService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceRuntimeService with Eq::{equal, not_equal}

///|
pub extend WatchFaceRuntimeService with Hash::{hash_combine, hash}

///|
pub extend WatchFaceRuntimeService with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceRuntimeService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceRuntimeService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceRuntimeService with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceRuntimeService {
  fn as_watch_face_runtime_service(Self) -> WatchFaceRuntimeService
}

///|
pub impl IsWatchFaceRuntimeService for WatchFaceRuntimeService with fn as_watch_face_runtime_service(
  self,
) {
  self
}

///|
pub extend WatchFaceRuntimeService with IsWatchFaceRuntimeService::{
  as_watch_face_runtime_service,
}

///|
pub impl @AndroidApp.IsService for WatchFaceRuntimeService with fn as_service(
  self,
) {
  @AndroidApp.Service::from_jobject(self.0)
}

///|
pub extend WatchFaceRuntimeService with @AndroidApp.IsService::{as_service}

///|
pub impl @AndroidContent.IsComponentCallbacks for WatchFaceRuntimeService with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend WatchFaceRuntimeService with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for WatchFaceRuntimeService with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend WatchFaceRuntimeService with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for WatchFaceRuntimeService with fn as_context(
  self,
) {
  @AndroidContent.Context::from_jobject(self.0)
}

///|
pub extend WatchFaceRuntimeService with @AndroidContent.IsContext::{as_context}

///|
pub impl @AndroidContent.IsContextWrapper for WatchFaceRuntimeService with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.0)
}

///|
pub extend WatchFaceRuntimeService with @AndroidContent.IsContextWrapper::{
  as_context_wrapper,
}

///|
pub impl @AndroidServiceWallpaper.IsWallpaperService for WatchFaceRuntimeService with fn as_wallpaper_service(
  self,
) {
  @AndroidServiceWallpaper.WallpaperService::from_jobject(self.0)
}

///|
pub extend WatchFaceRuntimeService with @AndroidServiceWallpaper.IsWallpaperService::{
  as_wallpaper_service,
}

///|
pub impl IsWatchFaceService for WatchFaceRuntimeService with fn as_watch_face_service(
  self,
) {
  WatchFaceService::from_jobject(self.0)
}

///|
pub extend WatchFaceRuntimeService with IsWatchFaceService::{
  as_watch_face_service,
}

///|
pub impl @JavaLang.IsObject for WatchFaceRuntimeService with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceRuntimeService with @JavaLang.IsObject::{as_object}

///|
let m_watch_face_runtime_service__create_complication_slots_manager : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceRuntimeService", b"createComplicationSlotsManager",
  b"(Landroidx/wear/watchface/style/CurrentUserStyleRepository;)Landroidx/wear/watchface/ComplicationSlotsManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceRuntimeService#createComplicationSlotsManager(androidx.wear.watchface.style.CurrentUserStyleRepository)>
pub fn[T : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository] WatchFaceRuntimeService::create_complication_slots_manager(
  self : WatchFaceRuntimeService,
  current_user_style_repository : T,
) -> ComplicationSlotsManager {
  let value = m_watch_face_runtime_service__create_complication_slots_manager.invoke_obj_obj(
    self.0,
    current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlotsManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlotsManager::from_jobject(obj)
  }
}

///|
let m_watch_face_runtime_service__create_complication_slots_manager_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceRuntimeService", b"createComplicationSlotsManager",
  b"(Landroidx/wear/watchface/style/CurrentUserStyleRepository;Ljava/lang/String;)Landroidx/wear/watchface/ComplicationSlotsManager;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceRuntimeService#createComplicationSlotsManager(androidx.wear.watchface.style.CurrentUserStyleRepository,%20java.lang.String)>
pub fn[T : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository] WatchFaceRuntimeService::create_complication_slots_manager_string(
  self : WatchFaceRuntimeService,
  arg0 : T,
  arg1 : String,
) -> ComplicationSlotsManager {
  let args = m_watch_face_runtime_service__create_complication_slots_manager_string.borrow_args(
    2,
  )
  let held0 = arg0.as_current_user_style_repository().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  let value = m_watch_face_runtime_service__create_complication_slots_manager_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_watch_face_runtime_service__create_complication_slots_manager_string.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlotsManager::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationSlotsManager::from_jobject(obj)
  }
}

///|
let m_watch_face_runtime_service__create_user_style_flavors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceRuntimeService", b"createUserStyleFlavors",
  b"(Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/ComplicationSlotsManager;)Landroidx/wear/watchface/style/UserStyleFlavors;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceRuntimeService#createUserStyleFlavors(androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.ComplicationSlotsManager)>
pub fn[
  T0 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T1 : IsComplicationSlotsManager,
] WatchFaceRuntimeService::create_user_style_flavors(
  self : WatchFaceRuntimeService,
  current_user_style_repository : T0,
  complication_slots_manager : T1,
) -> @AndroidxWearWatchfaceStyle.UserStyleFlavors {
  let value = m_watch_face_runtime_service__create_user_style_flavors.invoke_obj_obj_obj(
    self.0,
    current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject(),
    complication_slots_manager.as_complication_slots_manager().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyle.UserStyleFlavors::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxWearWatchfaceStyle.UserStyleFlavors::from_jobject(obj)
  }
}

///|
let m_watch_face_runtime_service__create_user_style_flavors_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceRuntimeService", b"createUserStyleFlavors",
  b"(Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/ComplicationSlotsManager;Ljava/lang/String;)Landroidx/wear/watchface/style/UserStyleFlavors;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceRuntimeService#createUserStyleFlavors(androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.ComplicationSlotsManager,%20java.lang.String)>
pub fn[
  T0 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T1 : IsComplicationSlotsManager,
] WatchFaceRuntimeService::create_user_style_flavors_string(
  self : WatchFaceRuntimeService,
  arg0 : T0,
  arg1 : T1,
  arg2 : String,
) -> @AndroidxWearWatchfaceStyle.UserStyleFlavors {
  let args = m_watch_face_runtime_service__create_user_style_flavors_string.borrow_args(
    3,
  )
  let held0 = arg0.as_current_user_style_repository().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_complication_slots_manager().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, arg2)
  let value = m_watch_face_runtime_service__create_user_style_flavors_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_watch_face_runtime_service__create_user_style_flavors_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyle.UserStyleFlavors::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxWearWatchfaceStyle.UserStyleFlavors::from_jobject(obj)
  }
}

///|
let m_watch_face_runtime_service__create_user_style_schema : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceRuntimeService", b"createUserStyleSchema", b"()Landroidx/wear/watchface/style/UserStyleSchema;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceRuntimeService#createUserStyleSchema()>
pub fn WatchFaceRuntimeService::create_user_style_schema(
  self : WatchFaceRuntimeService,
) -> @AndroidxWearWatchfaceStyle.UserStyleSchema {
  let value = m_watch_face_runtime_service__create_user_style_schema.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyle.UserStyleSchema::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxWearWatchfaceStyle.UserStyleSchema::from_jobject(obj)
  }
}

///|
let m_watch_face_runtime_service__create_user_style_schema_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceRuntimeService", b"createUserStyleSchema", b"(Ljava/lang/String;)Landroidx/wear/watchface/style/UserStyleSchema;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceRuntimeService#createUserStyleSchema(java.lang.String)>
pub fn WatchFaceRuntimeService::create_user_style_schema_string(
  self : WatchFaceRuntimeService,
  arg0 : String,
) -> @AndroidxWearWatchfaceStyle.UserStyleSchema {
  let args = m_watch_face_runtime_service__create_user_style_schema_string.borrow_args(
    1,
  )
  args.set_string(0, arg0)
  let value = m_watch_face_runtime_service__create_user_style_schema_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_watch_face_runtime_service__create_user_style_schema_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyle.UserStyleSchema::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxWearWatchfaceStyle.UserStyleSchema::from_jobject(obj)
  }
}

///|
let m_watch_face_runtime_service__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceRuntimeService", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceRuntimeService#WatchFaceRuntimeService()>
pub fn WatchFaceRuntimeService::new() -> WatchFaceRuntimeService {
  let made = m_watch_face_runtime_service__new.invoke_new_0()
  match made {
    Some(obj) => WatchFaceRuntimeService::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFaceRuntimeService::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceRuntimeService::cast(
  obj : T,
) -> WatchFaceRuntimeService? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService#getResourcesContext(java.lang.String)>
pub fn WatchFaceRuntimeService::get_resources_context(
  self : WatchFaceRuntimeService,
  runtime_package : String,
) -> @AndroidContent.Context {
  self.as_watch_face_service().get_resources_context(runtime_package)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService#getXmlWatchFaceResourceId()>
pub fn WatchFaceRuntimeService::xml_watch_face_resource_id(
  self : WatchFaceRuntimeService,
) -> Int32 {
  self.as_watch_face_service().xml_watch_face_resource_id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService#getComplicationSlotInflationFactory()>
pub fn WatchFaceRuntimeService::complication_slot_inflation_factory(
  self : WatchFaceRuntimeService,
) -> ComplicationSlotInflationFactory? {
  self.as_watch_face_service().complication_slot_inflation_factory()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService#getComplicationSlotInflationFactory(androidx.wear.watchface.style.CurrentUserStyleRepository)>
pub fn[T : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository] WatchFaceRuntimeService::get_complication_slot_inflation_factory(
  self : WatchFaceRuntimeService,
  current_user_style_repository : T,
) -> ComplicationSlotInflationFactory {
  self
  .as_watch_face_service()
  .get_complication_slot_inflation_factory(current_user_style_repository)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService#onCreateEngine()>
pub fn WatchFaceRuntimeService::on_create_engine(
  self : WatchFaceRuntimeService,
) -> @AndroidServiceWallpaper.WallpaperService_Engine {
  self.as_watch_face_service().on_create_engine()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService#getUiThreadHandler()>
pub fn WatchFaceRuntimeService::ui_thread_handler(
  self : WatchFaceRuntimeService,
) -> @AndroidOs.Handler {
  self.as_watch_face_service().ui_thread_handler()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService#forceIsVisibleForTesting()>
pub fn WatchFaceRuntimeService::force_is_visible_for_testing(
  self : WatchFaceRuntimeService,
) -> Bool {
  self.as_watch_face_service().force_is_visible_for_testing()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService#getBackgroundThreadHandler()>
pub fn WatchFaceRuntimeService::background_thread_handler(
  self : WatchFaceRuntimeService,
) -> @AndroidOs.Handler {
  self.as_watch_face_service().background_thread_handler()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService#getSystemTimeProvider()>
pub fn WatchFaceRuntimeService::system_time_provider(
  self : WatchFaceRuntimeService,
) -> WatchFaceService_SystemTimeProvider {
  self.as_watch_face_service().system_time_provider()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService#getWallpaperSurfaceHolderOverride()>
pub fn WatchFaceRuntimeService::wallpaper_surface_holder_override(
  self : WatchFaceRuntimeService,
) -> @AndroidView.SurfaceHolder? {
  self.as_watch_face_service().wallpaper_surface_holder_override()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] WatchFaceRuntimeService::dump(
  self : WatchFaceRuntimeService,
  fd : T0,
  writer : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_watch_face_service().dump(fd, writer, args_)
}

///|
/// Return the application that owns this service.
/// Docs: <https://developer.android.com/reference/android/app/Service#getApplication()>
pub fn WatchFaceRuntimeService::application(
  self : WatchFaceRuntimeService,
) -> @AndroidApp.Application? {
  self.as_service().application()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onStart(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::on_start(
  self : WatchFaceRuntimeService,
  intent : T,
  start_id : Int32,
) -> Unit {
  self.as_service().on_start(intent, start_id)
}

///|
/// Called by the system every time a client explicitly starts the service by calling `android.content.Context#startService`, providing the arguments it supplied and a unique integer token
/// Docs: <https://developer.android.com/reference/android/app/Service#onStartCommand(android.content.Intent,%20int,%20int)>
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::on_start_command(
  self : WatchFaceRuntimeService,
  intent : T,
  flags : Int32,
  start_id : Int32,
) -> Int32 {
  self.as_service().on_start_command(intent, flags, start_id)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] WatchFaceRuntimeService::on_configuration_changed(
  self : WatchFaceRuntimeService,
  new_config : T,
) -> Unit {
  self.as_service().on_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onLowMemory()>
pub fn WatchFaceRuntimeService::on_low_memory(
  self : WatchFaceRuntimeService,
) -> Unit {
  self.as_service().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onTrimMemory(int)>
pub fn WatchFaceRuntimeService::on_trim_memory(
  self : WatchFaceRuntimeService,
  level : Int32,
) -> Unit {
  self.as_service().on_trim_memory(level)
}

///|
/// Called when all clients have disconnected from a particular interface published by the service.
/// Docs: <https://developer.android.com/reference/android/app/Service#onUnbind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::on_unbind(
  self : WatchFaceRuntimeService,
  intent : T,
) -> Bool {
  self.as_service().on_unbind(intent)
}

///|
/// Called when new clients have connected to the service, after it had previously been notified that all had disconnected in its `#onUnbind`.
/// Docs: <https://developer.android.com/reference/android/app/Service#onRebind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::on_rebind(
  self : WatchFaceRuntimeService,
  intent : T,
) -> Unit {
  self.as_service().on_rebind(intent)
}

///|
/// This is called if the service is currently running and the user has removed a task that comes from the service's application.
/// Docs: <https://developer.android.com/reference/android/app/Service#onTaskRemoved(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::on_task_removed(
  self : WatchFaceRuntimeService,
  root_intent : T,
) -> Unit {
  self.as_service().on_task_removed(root_intent)
}

///|
/// Stop the service, if it was previously started.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelf()>
pub fn WatchFaceRuntimeService::stop_self(
  self : WatchFaceRuntimeService,
) -> Unit {
  self.as_service().stop_self()
}

///|
/// Old version of `#stopSelfResult` that doesn't return a result.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelf(int)>
pub fn WatchFaceRuntimeService::stop_self_int(
  self : WatchFaceRuntimeService,
  start_id : Int32,
) -> Unit {
  self.as_service().stop_self_int(start_id)
}

///|
/// Stop the service if the most recent time it was started was startId.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelfResult(int)>
pub fn WatchFaceRuntimeService::stop_self_result(
  self : WatchFaceRuntimeService,
  start_id : Int32,
) -> Bool {
  self.as_service().stop_self_result(start_id)
}

///|
/// If your service is started (running through `Context#startService(Intent)`), then also make this service run in the foreground, supplying the ongoing notification to be shown to the
/// Docs: <https://developer.android.com/reference/android/app/Service#startForeground(int,%20android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] WatchFaceRuntimeService::start_foreground(
  self : WatchFaceRuntimeService,
  id : Int32,
  notification : T,
) -> Unit {
  self.as_service().start_foreground(id, notification)
}

///|
/// An overloaded version of `#startForeground(int, Notification)` with additional foregroundServiceType parameter.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#startForeground(int,%20android.app.Notification,%20int)>
pub fn[T : @AndroidApp.IsNotification] WatchFaceRuntimeService::start_foreground_int(
  self : WatchFaceRuntimeService,
  id : Int32,
  notification : T,
  foreground_service_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_service()
  .start_foreground_int(id, notification, foreground_service_type)
}

///|
/// Legacy version of `#stopForeground(int)`.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopForeground(boolean)>
pub fn WatchFaceRuntimeService::stop_foreground(
  self : WatchFaceRuntimeService,
  remove_notification : Bool,
) -> Unit {
  self.as_service().stop_foreground(remove_notification)
}

///|
/// Remove this service from foreground state, allowing it to be killed if more memory is needed.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopForeground(int)>
pub fn WatchFaceRuntimeService::stop_foreground_int(
  self : WatchFaceRuntimeService,
  notification_behavior : Int32,
) -> Unit {
  self.as_service().stop_foreground_int(notification_behavior)
}

///|
/// If the service has become a foreground service by calling `#startForeground(int, Notification)` or `#startForeground(int, Notification, int)`, `#getForegroundServiceType()` returns
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#getForegroundServiceType()>
pub fn WatchFaceRuntimeService::foreground_service_type(
  self : WatchFaceRuntimeService,
) -> Int32 raise @JniRuntime.JniError {
  self.as_service().foreground_service_type()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#attachBaseContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WatchFaceRuntimeService::attach_base_context(
  self : WatchFaceRuntimeService,
  new_base : T,
) -> Unit {
  self.as_service().attach_base_context(new_base)
}

///|
/// Callback called on timeout for `ServiceInfo#FOREGROUND_SERVICE_TYPE_SHORT_SERVICE`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#onTimeout(int)>
pub fn WatchFaceRuntimeService::on_timeout(
  self : WatchFaceRuntimeService,
  start_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_service().on_timeout(start_id)
}

///|
/// Callback called when a particular foreground service type has timed out.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#onTimeout(int,%20int)>
pub fn WatchFaceRuntimeService::on_timeout_int(
  self : WatchFaceRuntimeService,
  start_id : Int32,
  fgs_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_service().on_timeout_int(start_id, fgs_type)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn WatchFaceRuntimeService::base_context(
  self : WatchFaceRuntimeService,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().base_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAssets()>
pub fn WatchFaceRuntimeService::assets(
  self : WatchFaceRuntimeService,
) -> @AndroidContentRes.AssetManager {
  self.as_context_wrapper().assets()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getResources()>
pub fn WatchFaceRuntimeService::resources(
  self : WatchFaceRuntimeService,
) -> @AndroidContentRes.Resources {
  self.as_context_wrapper().resources()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn WatchFaceRuntimeService::content_resolver(
  self : WatchFaceRuntimeService,
) -> @AndroidContent.ContentResolver {
  self.as_context_wrapper().content_resolver()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn WatchFaceRuntimeService::main_looper(
  self : WatchFaceRuntimeService,
) -> @AndroidOs.Looper {
  self.as_context_wrapper().main_looper()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn WatchFaceRuntimeService::main_executor(
  self : WatchFaceRuntimeService,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  self.as_context_wrapper().main_executor()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn WatchFaceRuntimeService::application_context(
  self : WatchFaceRuntimeService,
) -> @AndroidContent.Context {
  self.as_context_wrapper().application_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setTheme(int)>
pub fn WatchFaceRuntimeService::set_theme(
  self : WatchFaceRuntimeService,
  resid : Int32,
) -> Unit {
  self.as_context_wrapper().set_theme(resid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getTheme()>
pub fn WatchFaceRuntimeService::theme(
  self : WatchFaceRuntimeService,
) -> @AndroidContentRes.Resources_Theme {
  self.as_context_wrapper().theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn WatchFaceRuntimeService::class_loader(
  self : WatchFaceRuntimeService,
) -> @JavaLang.ClassLoader {
  self.as_context_wrapper().class_loader()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn WatchFaceRuntimeService::package_name(
  self : WatchFaceRuntimeService,
) -> String {
  self.as_context_wrapper().package_name()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn WatchFaceRuntimeService::op_package_name(
  self : WatchFaceRuntimeService,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().op_package_name()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn WatchFaceRuntimeService::attribution_tag(
  self : WatchFaceRuntimeService,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_tag()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn WatchFaceRuntimeService::params(
  self : WatchFaceRuntimeService,
) -> @AndroidContent.ContextParams? raise @JniRuntime.JniError {
  self.as_context_wrapper().params()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn WatchFaceRuntimeService::package_resource_path(
  self : WatchFaceRuntimeService,
) -> String? {
  self.as_context_wrapper().package_resource_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn WatchFaceRuntimeService::package_code_path(
  self : WatchFaceRuntimeService,
) -> String? {
  self.as_context_wrapper().package_code_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn WatchFaceRuntimeService::get_shared_preferences(
  self : WatchFaceRuntimeService,
  name : String,
  mode : Int32,
) -> @AndroidContent.SharedPreferences {
  self.as_context_wrapper().get_shared_preferences(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] WatchFaceRuntimeService::move_shared_preferences_from(
  self : WatchFaceRuntimeService,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_shared_preferences_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn WatchFaceRuntimeService::delete_shared_preferences(
  self : WatchFaceRuntimeService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_shared_preferences(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn WatchFaceRuntimeService::open_file_input(
  self : WatchFaceRuntimeService,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_input(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn WatchFaceRuntimeService::open_file_output(
  self : WatchFaceRuntimeService,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_output(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn WatchFaceRuntimeService::delete_file(
  self : WatchFaceRuntimeService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_file(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn WatchFaceRuntimeService::get_file_stream_path(
  self : WatchFaceRuntimeService,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_file_stream_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn WatchFaceRuntimeService::file_list(
  self : WatchFaceRuntimeService,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().file_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn WatchFaceRuntimeService::data_dir(
  self : WatchFaceRuntimeService,
) -> @JavaIo.File? {
  self.as_context_wrapper().data_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn WatchFaceRuntimeService::files_dir(
  self : WatchFaceRuntimeService,
) -> @JavaIo.File {
  self.as_context_wrapper().files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn WatchFaceRuntimeService::no_backup_files_dir(
  self : WatchFaceRuntimeService,
) -> @JavaIo.File? {
  self.as_context_wrapper().no_backup_files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn WatchFaceRuntimeService::get_external_files_dir(
  self : WatchFaceRuntimeService,
  type_ : String?,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_external_files_dir(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn WatchFaceRuntimeService::get_external_files_dirs(
  self : WatchFaceRuntimeService,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().get_external_files_dirs(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn WatchFaceRuntimeService::obb_dir(
  self : WatchFaceRuntimeService,
) -> @JavaIo.File? {
  self.as_context_wrapper().obb_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn WatchFaceRuntimeService::obb_dirs(
  self : WatchFaceRuntimeService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().obb_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn WatchFaceRuntimeService::cache_dir(
  self : WatchFaceRuntimeService,
) -> @JavaIo.File {
  self.as_context_wrapper().cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn WatchFaceRuntimeService::code_cache_dir(
  self : WatchFaceRuntimeService,
) -> @JavaIo.File? {
  self.as_context_wrapper().code_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn WatchFaceRuntimeService::external_cache_dir(
  self : WatchFaceRuntimeService,
) -> @JavaIo.File? {
  self.as_context_wrapper().external_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn WatchFaceRuntimeService::external_cache_dirs(
  self : WatchFaceRuntimeService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_cache_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn WatchFaceRuntimeService::external_media_dirs(
  self : WatchFaceRuntimeService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_media_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn WatchFaceRuntimeService::get_dir(
  self : WatchFaceRuntimeService,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_dir(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] WatchFaceRuntimeService::move_database_from(
  self : WatchFaceRuntimeService,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_database_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn WatchFaceRuntimeService::delete_database(
  self : WatchFaceRuntimeService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_database(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn WatchFaceRuntimeService::get_database_path(
  self : WatchFaceRuntimeService,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_database_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn WatchFaceRuntimeService::database_list(
  self : WatchFaceRuntimeService,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().database_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn WatchFaceRuntimeService::wallpaper(
  self : WatchFaceRuntimeService,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn WatchFaceRuntimeService::peek_wallpaper(
  self : WatchFaceRuntimeService,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().peek_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn WatchFaceRuntimeService::wallpaper_desired_minimum_width(
  self : WatchFaceRuntimeService,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn WatchFaceRuntimeService::wallpaper_desired_minimum_height(
  self : WatchFaceRuntimeService,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] WatchFaceRuntimeService::set_wallpaper(
  self : WatchFaceRuntimeService,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper(bitmap)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] WatchFaceRuntimeService::set_wallpaper_input_stream(
  self : WatchFaceRuntimeService,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper_input_stream(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn WatchFaceRuntimeService::clear_wallpaper(
  self : WatchFaceRuntimeService,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().clear_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::start_activity(
  self : WatchFaceRuntimeService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().start_activity(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] WatchFaceRuntimeService::start_activity_bundle(
  self : WatchFaceRuntimeService,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_context_wrapper().start_activity_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[])>
pub fn WatchFaceRuntimeService::start_activities(
  self : WatchFaceRuntimeService,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Unit {
  self.as_context_wrapper().start_activities(intents)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WatchFaceRuntimeService::start_activities_bundle(
  self : WatchFaceRuntimeService,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T?,
) -> Unit {
  self.as_context_wrapper().start_activities_bundle(intents, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] WatchFaceRuntimeService::start_intent_sender(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::start_intent_sender_bundle(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::send_broadcast(
  self : WatchFaceRuntimeService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::send_broadcast_string(
  self : WatchFaceRuntimeService,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_broadcast_string(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] WatchFaceRuntimeService::send_broadcast_string_bundle(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::send_ordered_broadcast(
  self : WatchFaceRuntimeService,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_ordered_broadcast(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] WatchFaceRuntimeService::send_ordered_broadcast_bundle(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : WatchFaceRuntimeService,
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
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] WatchFaceRuntimeService::send_broadcast_as_user(
  self : WatchFaceRuntimeService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] WatchFaceRuntimeService::send_broadcast_as_user_string(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::send_ordered_broadcast_as_user(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::send_sticky_broadcast(
  self : WatchFaceRuntimeService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast(intent)
}

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] WatchFaceRuntimeService::send_sticky_broadcast_bundle(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::send_sticky_ordered_broadcast(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::remove_sticky_broadcast(
  self : WatchFaceRuntimeService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] WatchFaceRuntimeService::send_sticky_broadcast_as_user(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::send_sticky_ordered_broadcast_as_user(
  self : WatchFaceRuntimeService,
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
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] WatchFaceRuntimeService::remove_sticky_broadcast_as_user(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::register_receiver(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::register_receiver_int(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::register_receiver_string_handler(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::register_receiver_string_handler_int(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidContent.IsBroadcastReceiver] WatchFaceRuntimeService::unregister_receiver(
  self : WatchFaceRuntimeService,
  receiver : T,
) -> Unit {
  self.as_context_wrapper().unregister_receiver(receiver)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::start_service(
  self : WatchFaceRuntimeService,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::start_foreground_service(
  self : WatchFaceRuntimeService,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_foreground_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::stop_service(
  self : WatchFaceRuntimeService,
  name : T,
) -> Bool {
  self.as_context_wrapper().stop_service(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidContent.IsServiceConnection] WatchFaceRuntimeService::bind_service(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::bind_service_bind_service_flags(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::bind_service_int_executor_service_connection(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::bind_service_bind_service_flags_executor_service_connection(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::bind_isolated_service(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::bind_service_as_user(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::bind_service_as_user_bind_service_flags_user_handle(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidContent.IsServiceConnection] WatchFaceRuntimeService::update_service_group(
  self : WatchFaceRuntimeService,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().update_service_group(conn, group, importance)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : @AndroidContent.IsServiceConnection] WatchFaceRuntimeService::unbind_service(
  self : WatchFaceRuntimeService,
  conn : T,
) -> Unit {
  self.as_context_wrapper().unbind_service(conn)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] WatchFaceRuntimeService::start_instrumentation(
  self : WatchFaceRuntimeService,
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
pub fn WatchFaceRuntimeService::get_system_service(
  self : WatchFaceRuntimeService,
  name : String,
) -> @JavaLang.Object? {
  self.as_context_wrapper().get_system_service(name)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemServiceName(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] WatchFaceRuntimeService::get_system_service_name(
  self : WatchFaceRuntimeService,
  service_class : T,
) -> String? {
  self.as_context_wrapper().get_system_service_name(service_class)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn WatchFaceRuntimeService::check_permission(
  self : WatchFaceRuntimeService,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  self.as_context_wrapper().check_permission(permission, pid, uid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn WatchFaceRuntimeService::check_calling_permission(
  self : WatchFaceRuntimeService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn WatchFaceRuntimeService::check_calling_or_self_permission(
  self : WatchFaceRuntimeService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_or_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn WatchFaceRuntimeService::check_self_permission(
  self : WatchFaceRuntimeService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn WatchFaceRuntimeService::enforce_permission(
  self : WatchFaceRuntimeService,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_permission(permission, pid, uid, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn WatchFaceRuntimeService::enforce_calling_permission(
  self : WatchFaceRuntimeService,
  permission : String,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_calling_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn WatchFaceRuntimeService::enforce_calling_or_self_permission(
  self : WatchFaceRuntimeService,
  permission : String,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::grant_uri_permission(
  self : WatchFaceRuntimeService,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().grant_uri_permission(to_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::revoke_uri_permission(
  self : WatchFaceRuntimeService,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().revoke_uri_permission(uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::revoke_uri_permission_string_uri_int(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::check_uri_permission(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::check_content_uri_permission_full(
  self : WatchFaceRuntimeService,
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
pub fn[T : @JavaUtil.IsList] WatchFaceRuntimeService::check_uri_permissions(
  self : WatchFaceRuntimeService,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_uri_permissions(uris, pid, uid, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::check_calling_uri_permission(
  self : WatchFaceRuntimeService,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_calling_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] WatchFaceRuntimeService::check_calling_uri_permissions(
  self : WatchFaceRuntimeService,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_calling_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::check_calling_or_self_uri_permission(
  self : WatchFaceRuntimeService,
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
pub fn[T : @JavaUtil.IsList] WatchFaceRuntimeService::check_calling_or_self_uri_permissions(
  self : WatchFaceRuntimeService,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::check_uri_permission_string_string_int_int_int(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::enforce_uri_permission(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::enforce_calling_uri_permission(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::enforce_calling_or_self_uri_permission(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidNet.IsUri] WatchFaceRuntimeService::enforce_uri_permission_string_string_int_int_int_string(
  self : WatchFaceRuntimeService,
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
pub fn[T : @JavaUtil.IsCollection] WatchFaceRuntimeService::revoke_self_permissions_on_kill(
  self : WatchFaceRuntimeService,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().revoke_self_permissions_on_kill(permissions)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn WatchFaceRuntimeService::create_package_context(
  self : WatchFaceRuntimeService,
  package_name : String,
  flags : Int32,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_package_context(package_name, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn WatchFaceRuntimeService::create_context_for_split(
  self : WatchFaceRuntimeService,
  split_name : String,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context_for_split(split_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] WatchFaceRuntimeService::create_configuration_context(
  self : WatchFaceRuntimeService,
  override_configuration : T,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_configuration_context(override_configuration)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn WatchFaceRuntimeService::create_device_context(
  self : WatchFaceRuntimeService,
  device_id : Int32,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_device_context(device_id)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WatchFaceRuntimeService::create_window_context(
  self : WatchFaceRuntimeService,
  type_ : Int32,
  options : T?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_window_context(type_, options)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : @AndroidContent.IsContextParams] WatchFaceRuntimeService::create_context(
  self : WatchFaceRuntimeService,
  context_params : T,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context(context_params)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn WatchFaceRuntimeService::create_attribution_context(
  self : WatchFaceRuntimeService,
  attribution_tag : String?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_attribution_context(attribution_tag)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn WatchFaceRuntimeService::attribution_source(
  self : WatchFaceRuntimeService,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_source()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn WatchFaceRuntimeService::is_restricted(
  self : WatchFaceRuntimeService,
) -> Bool {
  self.as_context_wrapper().is_restricted()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn WatchFaceRuntimeService::device_id(
  self : WatchFaceRuntimeService,
) -> Int32 raise @JniRuntime.JniError {
  self.as_context_wrapper().device_id()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] WatchFaceRuntimeService::register_device_id_change_listener(
  self : WatchFaceRuntimeService,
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
pub fn[T : @JavaUtilFunction.IsIntConsumer] WatchFaceRuntimeService::unregister_device_id_change_listener(
  self : WatchFaceRuntimeService,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().unregister_device_id_change_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn WatchFaceRuntimeService::create_device_protected_storage_context(
  self : WatchFaceRuntimeService,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_device_protected_storage_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn WatchFaceRuntimeService::is_device_protected_storage(
  self : WatchFaceRuntimeService,
) -> Bool {
  self.as_context_wrapper().is_device_protected_storage()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn WatchFaceRuntimeService::is_ui_context(
  self : WatchFaceRuntimeService,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().is_ui_context()
}

///|
/// Add a new `ComponentCallbacks` to the base application of the Context, which will be called at the same times as the ComponentCallbacks methods of activities and other components are
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] WatchFaceRuntimeService::register_component_callbacks(
  self : WatchFaceRuntimeService,
  callback : T,
) -> Unit {
  self.as_context_wrapper().register_component_callbacks(callback)
}

///|
/// Remove a `ComponentCallbacks` object that was previously registered with `#registerComponentCallbacks(ComponentCallbacks)`.
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] WatchFaceRuntimeService::unregister_component_callbacks(
  self : WatchFaceRuntimeService,
  callback : T,
) -> Unit {
  self.as_context_wrapper().unregister_component_callbacks(callback)
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn WatchFaceRuntimeService::get_text(
  self : WatchFaceRuntimeService,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn WatchFaceRuntimeService::get_string(
  self : WatchFaceRuntimeService,
  res_id : Int32,
) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn WatchFaceRuntimeService::get_string_array_object(
  self : WatchFaceRuntimeService,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn WatchFaceRuntimeService::get_color(
  self : WatchFaceRuntimeService,
  id : Int32,
) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn WatchFaceRuntimeService::get_drawable(
  self : WatchFaceRuntimeService,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn WatchFaceRuntimeService::get_color_state_list(
  self : WatchFaceRuntimeService,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn WatchFaceRuntimeService::obtain_styled_attributes(
  self : WatchFaceRuntimeService,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn WatchFaceRuntimeService::obtain_styled_attributes_int_array_int(
  self : WatchFaceRuntimeService,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] WatchFaceRuntimeService::obtain_styled_attributes_attribute_set_array_int(
  self : WatchFaceRuntimeService,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] WatchFaceRuntimeService::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : WatchFaceRuntimeService,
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
pub fn[T : @AndroidContent.IsIntent] WatchFaceRuntimeService::send_broadcast_with_multiple_permissions(
  self : WatchFaceRuntimeService,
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
] WatchFaceRuntimeService::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : WatchFaceRuntimeService,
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
pub fn[T : @JniRuntime.JavaObject] WatchFaceRuntimeService::get_system_service_class(
  self : WatchFaceRuntimeService,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn WatchFaceRuntimeService::revoke_self_permission_on_kill(
  self : WatchFaceRuntimeService,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}
