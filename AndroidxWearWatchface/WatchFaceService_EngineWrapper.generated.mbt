///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper>
/// java: androidx.wear.watchface.WatchFaceService$EngineWrapper
pub struct WatchFaceService_EngineWrapper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_EngineWrapper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_EngineWrapper with fn from_jobject(
  obj,
) {
  WatchFaceService_EngineWrapper(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_EngineWrapper with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceService$EngineWrapper")
}

///|
pub impl Eq for WatchFaceService_EngineWrapper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceService_EngineWrapper with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceService_EngineWrapper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceService_EngineWrapper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceService_EngineWrapper with Eq::{equal, not_equal}

///|
pub extend WatchFaceService_EngineWrapper with Hash::{hash_combine, hash}

///|
pub extend WatchFaceService_EngineWrapper with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceService_EngineWrapper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceService_EngineWrapper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceService_EngineWrapper with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceService_EngineWrapper {
  fn as_watch_face_service_engine_wrapper(Self) -> WatchFaceService_EngineWrapper
}

///|
pub impl IsWatchFaceService_EngineWrapper for WatchFaceService_EngineWrapper with fn as_watch_face_service_engine_wrapper(
  self,
) {
  self
}

///|
pub extend WatchFaceService_EngineWrapper with IsWatchFaceService_EngineWrapper::{
  as_watch_face_service_engine_wrapper,
}

///|
pub impl @AndroidServiceWallpaper.IsWallpaperService_Engine for WatchFaceService_EngineWrapper with fn as_wallpaper_service_engine(
  self,
) {
  @AndroidServiceWallpaper.WallpaperService_Engine::from_jobject(self.0)
}

///|
pub extend WatchFaceService_EngineWrapper with @AndroidServiceWallpaper.IsWallpaperService_Engine::{
  as_wallpaper_service_engine,
}

///|
pub impl @AndroidViewAccessibility.IsAccessibilityManager_AccessibilityStateChangeListener for WatchFaceService_EngineWrapper with fn as_accessibility_manager_accessibility_state_change_listener(
  self,
) {
  @AndroidViewAccessibility.AccessibilityManager_AccessibilityStateChangeListener::from_jobject(
    self.0,
  )
}

///|
pub extend WatchFaceService_EngineWrapper with @AndroidViewAccessibility.IsAccessibilityManager_AccessibilityStateChangeListener::{
  as_accessibility_manager_accessibility_state_change_listener,
}

///|
pub impl IsWatchFaceHostApi for WatchFaceService_EngineWrapper with fn as_watch_face_host_api(
  self,
) {
  WatchFaceHostApi::from_jobject(self.0)
}

///|
pub extend WatchFaceService_EngineWrapper with IsWatchFaceHostApi::{
  as_watch_face_host_api,
}

///|
pub impl @JavaLang.IsObject for WatchFaceService_EngineWrapper with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceService_EngineWrapper with @JavaLang.IsObject::{as_object}

///|
let f_watch_face_service_engine_wrapper__ambient_update_wakelock : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"ambientUpdateWakelock",
  b"Landroid/os/PowerManager$WakeLock;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#ambientUpdateWakelock>
pub fn WatchFaceService_EngineWrapper::get_ambient_update_wakelock(
  self : WatchFaceService_EngineWrapper,
) -> @AndroidOs.PowerManager_WakeLock? {
  match
    f_watch_face_service_engine_wrapper__ambient_update_wakelock.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.PowerManager_WakeLock::from_jobject(obj))
  }
}

///|
pub fn WatchFaceService_EngineWrapper::set_ambient_update_wakelock(
  self : WatchFaceService_EngineWrapper,
  value : @AndroidOs.PowerManager_WakeLock,
) -> Unit {
  f_watch_face_service_engine_wrapper__ambient_update_wakelock.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_watch_face_service_engine_wrapper__interactive_instance_id : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"interactiveInstanceId",
  b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#interactiveInstanceId>
pub fn WatchFaceService_EngineWrapper::get_interactive_instance_id(
  self : WatchFaceService_EngineWrapper,
) -> String? {
  match
    f_watch_face_service_engine_wrapper__interactive_instance_id.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn WatchFaceService_EngineWrapper::set_interactive_instance_id(
  self : WatchFaceService_EngineWrapper,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_watch_face_service_engine_wrapper__interactive_instance_id.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let m_watch_face_service_engine_wrapper__add_watch_face_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"addWatchFaceListener",
  b"(Landroidx/wear/watchface/control/IWatchfaceListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#addWatchFaceListener(androidx.wear.watchface.control.IWatchfaceListener)>
pub fn[T : @AndroidxWearWatchfaceControl.IsIWatchfaceListener] WatchFaceService_EngineWrapper::add_watch_face_listener(
  self : WatchFaceService_EngineWrapper,
  listener : T,
) -> Unit {
  m_watch_face_service_engine_wrapper__add_watch_face_listener.invoke_void_obj(
    self.0,
    listener.as_i_watchface_listener().as_jobject(),
  )
}

///|
let m_watch_face_service_engine_wrapper__background_thread_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getBackgroundThreadHandler",
  b"()Landroid/os/Handler;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getBackgroundThreadHandler()>
pub fn WatchFaceService_EngineWrapper::background_thread_handler(
  self : WatchFaceService_EngineWrapper,
) -> @AndroidOs.Handler {
  let value = m_watch_face_service_engine_wrapper__background_thread_handler.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Handler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Handler::from_jobject(obj)
  }
}

///|
let m_watch_face_service_engine_wrapper__complication_denied_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getComplicationDeniedIntent",
  b"()Landroid/content/Intent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getComplicationDeniedIntent()>
pub fn WatchFaceService_EngineWrapper::complication_denied_intent(
  self : WatchFaceService_EngineWrapper,
) -> @AndroidContent.Intent? {
  let value = m_watch_face_service_engine_wrapper__complication_denied_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_watch_face_service_engine_wrapper__complication_rationale_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getComplicationRationaleIntent",
  b"()Landroid/content/Intent;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getComplicationRationaleIntent()>
pub fn WatchFaceService_EngineWrapper::complication_rationale_intent(
  self : WatchFaceService_EngineWrapper,
) -> @AndroidContent.Intent? {
  let value = m_watch_face_service_engine_wrapper__complication_rationale_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let m_watch_face_service_engine_wrapper__component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getComponentName",
  b"()Landroid/content/ComponentName;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getComponentName()>
pub fn WatchFaceService_EngineWrapper::component_name(
  self : WatchFaceService_EngineWrapper,
) -> @AndroidContent.ComponentName {
  let value = m_watch_face_service_engine_wrapper__component_name.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.ComponentName::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.ComponentName::from_jobject(obj)
  }
}

///|
let m_watch_face_service_engine_wrapper__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getContext", b"()Landroid/content/Context;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getContext()>
pub fn WatchFaceService_EngineWrapper::context(
  self : WatchFaceService_EngineWrapper,
) -> @AndroidContent.Context {
  let value = m_watch_face_service_engine_wrapper__context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

///|
let m_watch_face_service_engine_wrapper__deferred_validation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getDeferredValidation",
  b"()Lkotlinx/coroutines/CompletableDeferred;", false,
)

///|
/// signature: ()Lkotlinx/coroutines/CompletableDeferred<Lkotlin/Unit;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getDeferredValidation()>
pub fn WatchFaceService_EngineWrapper::deferred_validation(
  self : WatchFaceService_EngineWrapper,
) -> @KotlinxCoroutines.CompletableDeferred[@Kotlin.JUnit] {
  let value = m_watch_face_service_engine_wrapper__deferred_validation.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutines.CompletableDeferred::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutines.CompletableDeferred::from_jobject(obj)
  }
}

///|
let m_watch_face_service_engine_wrapper__deferred_watch_face_impl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getDeferredWatchFaceImpl",
  b"()Lkotlinx/coroutines/CompletableDeferred;", false,
)

///|
/// signature: ()Lkotlinx/coroutines/CompletableDeferred<Landroidx/wear/watchface/WatchFaceImpl;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getDeferredWatchFaceImpl()>
pub fn WatchFaceService_EngineWrapper::deferred_watch_face_impl(
  self : WatchFaceService_EngineWrapper,
) -> @KotlinxCoroutines.CompletableDeferred[WatchFaceImpl] {
  let value = m_watch_face_service_engine_wrapper__deferred_watch_face_impl.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutines.CompletableDeferred::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @KotlinxCoroutines.CompletableDeferred::from_jobject(obj)
  }
}

///|
let m_watch_face_service_engine_wrapper__initial_user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getInitialUserStyle",
  b"()Landroidx/wear/watchface/style/data/UserStyleWireFormat;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getInitialUserStyle()>
pub fn WatchFaceService_EngineWrapper::initial_user_style(
  self : WatchFaceService_EngineWrapper,
) -> @AndroidxWearWatchfaceStyleData.UserStyleWireFormat? {
  let value = m_watch_face_service_engine_wrapper__initial_user_style.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearWatchfaceStyleData.UserStyleWireFormat::from_jobject(obj),
      )
  }
}

///|
let m_watch_face_service_engine_wrapper__invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"invalidate", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#invalidate()>
pub fn WatchFaceService_EngineWrapper::invalidate(
  self : WatchFaceService_EngineWrapper,
) -> Unit {
  m_watch_face_service_engine_wrapper__invalidate.invoke_void_0(self.0)
}

///|
let m_watch_face_service_engine_wrapper__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"<init>", b"(Landroidx/wear/watchface/WatchFaceService;Landroid/os/Handler;Landroid/os/Handler;Landroid/content/ComponentName;)V",
  false,
)

///|
/// signature: (Landroid/os/Handler;Landroid/os/Handler;Landroid/content/ComponentName;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#EngineWrapper(androidx.wear.watchface.WatchFaceService,%20android.os.Handler,%20android.os.Handler,%20android.content.ComponentName)>
pub fn[
  T0 : IsWatchFaceService,
  T1 : @AndroidOs.IsHandler,
  T2 : @AndroidOs.IsHandler,
  T3 : @AndroidContent.IsComponentName,
] WatchFaceService_EngineWrapper::new(
  arg0 : T0,
  ui_thread_handler : T1,
  background_thread_handler : T2?,
  headless_component_name : T3,
) -> WatchFaceService_EngineWrapper {
  let args = m_watch_face_service_engine_wrapper__new.borrow_args(4)
  let held0 = arg0.as_watch_face_service().as_jobject()
  args.set_obj(0, held0)
  let held1 = ui_thread_handler.as_handler().as_jobject()
  args.set_obj(1, held1)
  let held2 = match background_thread_handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = headless_component_name.as_component_name().as_jobject()
  args.set_obj(3, held3)
  let made = m_watch_face_service_engine_wrapper__new.invoke_new(args)
  m_watch_face_service_engine_wrapper__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => WatchFaceService_EngineWrapper::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFaceService_EngineWrapper::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_face_service_engine_wrapper__on_accessibility_state_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"onAccessibilityStateChanged",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#onAccessibilityStateChanged(boolean)>
pub fn WatchFaceService_EngineWrapper::on_accessibility_state_changed(
  self : WatchFaceService_EngineWrapper,
  is_enabled : Bool,
) -> Unit {
  m_watch_face_service_engine_wrapper__on_accessibility_state_changed.invoke_void_bool(
    self.0,
    is_enabled,
  )
}

///|
let m_watch_face_service_engine_wrapper__on_action_time_tick : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"onActionTimeTick",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#onActionTimeTick()>
pub fn WatchFaceService_EngineWrapper::on_action_time_tick(
  self : WatchFaceService_EngineWrapper,
) -> Unit {
  m_watch_face_service_engine_wrapper__on_action_time_tick.invoke_void_0(self.0)
}

///|
let m_watch_face_service_engine_wrapper__on_apply_window_insets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"onApplyWindowInsets",
  b"(Landroid/view/WindowInsets;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#onApplyWindowInsets(android.view.WindowInsets)>
pub fn[T : @AndroidView.IsWindowInsets] WatchFaceService_EngineWrapper::on_apply_window_insets(
  self : WatchFaceService_EngineWrapper,
  insets : T?,
) -> Unit {
  let held0 = match insets {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_window_insets().as_jobject()
  }
  m_watch_face_service_engine_wrapper__on_apply_window_insets.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_watch_face_service_engine_wrapper__on_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"onCommand", b"(Ljava/lang/String;IIILandroid/os/Bundle;Z)Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#onCommand(java.lang.String,%20int,%20int,%20int,%20android.os.Bundle,%20boolean)>
pub fn[T : @AndroidOs.IsBundle] WatchFaceService_EngineWrapper::on_command(
  self : WatchFaceService_EngineWrapper,
  action : String?,
  x : Int32,
  y : Int32,
  z : Int32,
  extras : T?,
  result_requested : Bool,
) -> @AndroidOs.Bundle? {
  let args = m_watch_face_service_engine_wrapper__on_command.borrow_args(6)
  args.set_string_opt(0, action)
  args.set_i32(1, x)
  args.set_i32(2, y)
  args.set_i32(3, z)
  let held4 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(4, held4)
  args.set_bool(5, result_requested)
  let value = m_watch_face_service_engine_wrapper__on_command.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_watch_face_service_engine_wrapper__on_command.release_args()
  @JniRuntime.keepalive(held4)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_watch_face_service_engine_wrapper__on_create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"onCreate", b"(Landroid/view/SurfaceHolder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#onCreate(android.view.SurfaceHolder)>
pub fn[T : @AndroidView.IsSurfaceHolder] WatchFaceService_EngineWrapper::on_create(
  self : WatchFaceService_EngineWrapper,
  holder : T,
) -> Unit {
  m_watch_face_service_engine_wrapper__on_create.invoke_void_obj(
    self.0,
    holder.as_surface_holder().as_jobject(),
  )
}

///|
let m_watch_face_service_engine_wrapper__on_destroy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"onDestroy", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#onDestroy()>
pub fn WatchFaceService_EngineWrapper::on_destroy(
  self : WatchFaceService_EngineWrapper,
) -> Unit {
  m_watch_face_service_engine_wrapper__on_destroy.invoke_void_0(self.0)
}

///|
let m_watch_face_service_engine_wrapper__on_surface_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"onSurfaceChanged",
  b"(Landroid/view/SurfaceHolder;III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#onSurfaceChanged(android.view.SurfaceHolder,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsSurfaceHolder] WatchFaceService_EngineWrapper::on_surface_changed(
  self : WatchFaceService_EngineWrapper,
  holder : T,
  format : Int32,
  width : Int32,
  height : Int32,
) -> Unit {
  let args = m_watch_face_service_engine_wrapper__on_surface_changed.borrow_args(
    4,
  )
  let held0 = holder.as_surface_holder().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  args.set_i32(2, width)
  args.set_i32(3, height)
  m_watch_face_service_engine_wrapper__on_surface_changed.invoke_void(
    self.0,
    args,
  )
  m_watch_face_service_engine_wrapper__on_surface_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_watch_face_service_engine_wrapper__on_surface_destroyed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"onSurfaceDestroyed",
  b"(Landroid/view/SurfaceHolder;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#onSurfaceDestroyed(android.view.SurfaceHolder)>
pub fn[T : @AndroidView.IsSurfaceHolder] WatchFaceService_EngineWrapper::on_surface_destroyed(
  self : WatchFaceService_EngineWrapper,
  holder : T,
) -> Unit {
  m_watch_face_service_engine_wrapper__on_surface_destroyed.invoke_void_obj(
    self.0,
    holder.as_surface_holder().as_jobject(),
  )
}

///|
let m_watch_face_service_engine_wrapper__on_surface_redraw_needed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"onSurfaceRedrawNeeded",
  b"(Landroid/view/SurfaceHolder;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#onSurfaceRedrawNeeded(android.view.SurfaceHolder)>
pub fn[T : @AndroidView.IsSurfaceHolder] WatchFaceService_EngineWrapper::on_surface_redraw_needed(
  self : WatchFaceService_EngineWrapper,
  holder : T,
) -> Unit {
  m_watch_face_service_engine_wrapper__on_surface_redraw_needed.invoke_void_obj(
    self.0,
    holder.as_surface_holder().as_jobject(),
  )
}

///|
let m_watch_face_service_engine_wrapper__on_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"onVisibilityChanged",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#onVisibilityChanged(boolean)>
pub fn WatchFaceService_EngineWrapper::on_visibility_changed(
  self : WatchFaceService_EngineWrapper,
  visible : Bool,
) -> Unit {
  m_watch_face_service_engine_wrapper__on_visibility_changed.invoke_void_bool(
    self.0,
    visible,
  )
}

///|
let m_watch_face_service_engine_wrapper__on_watch_face_colors_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"onWatchFaceColorsChanged",
  b"(Landroidx/wear/watchface/WatchFaceColors;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#onWatchFaceColorsChanged(androidx.wear.watchface.WatchFaceColors)>
pub fn[T : IsWatchFaceColors] WatchFaceService_EngineWrapper::on_watch_face_colors_changed(
  self : WatchFaceService_EngineWrapper,
  watch_face_colors : T?,
) -> Unit {
  let held0 = match watch_face_colors {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_watch_face_colors().as_jobject()
  }
  m_watch_face_service_engine_wrapper__on_watch_face_colors_changed.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_watch_face_service_engine_wrapper__post_invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"postInvalidate", b"(Ljava/time/Duration;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#postInvalidate(java.time.Duration)>
pub fn[T : @JavaTime.IsDuration] WatchFaceService_EngineWrapper::post_invalidate(
  self : WatchFaceService_EngineWrapper,
  delay : T,
) -> Unit {
  m_watch_face_service_engine_wrapper__post_invalidate.invoke_void_obj(
    self.0,
    delay.as_duration().as_jobject(),
  )
}

///|
let m_watch_face_service_engine_wrapper__remove_watch_face_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"removeWatchFaceListener",
  b"(Landroidx/wear/watchface/control/IWatchfaceListener;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#removeWatchFaceListener(androidx.wear.watchface.control.IWatchfaceListener)>
pub fn[T : @AndroidxWearWatchfaceControl.IsIWatchfaceListener] WatchFaceService_EngineWrapper::remove_watch_face_listener(
  self : WatchFaceService_EngineWrapper,
  listener : T,
) -> Unit {
  m_watch_face_service_engine_wrapper__remove_watch_face_listener.invoke_void_obj(
    self.0,
    listener.as_i_watchface_listener().as_jobject(),
  )
}

///|
let m_watch_face_service_engine_wrapper__send_preview_image_needs_update_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"sendPreviewImageNeedsUpdateRequest",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#sendPreviewImageNeedsUpdateRequest()>
pub fn WatchFaceService_EngineWrapper::send_preview_image_needs_update_request(
  self : WatchFaceService_EngineWrapper,
) -> Unit {
  m_watch_face_service_engine_wrapper__send_preview_image_needs_update_request.invoke_void_0(
    self.0,
  )
}

///|
let m_watch_face_service_engine_wrapper__set_active_complication_slots : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"setActiveComplicationSlots",
  b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#setActiveComplicationSlots(int[])>
pub fn WatchFaceService_EngineWrapper::set_active_complication_slots(
  self : WatchFaceService_EngineWrapper,
  complication_slot_ids : @JniRuntime.JIntArray,
) -> Unit {
  m_watch_face_service_engine_wrapper__set_active_complication_slots.invoke_void_obj(
    self.0,
    complication_slot_ids.as_jobject(),
  )
}

///|
let m_watch_face_service_engine_wrapper__set_default_complication_data_source_with_fallbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"setDefaultComplicationDataSourceWithFallbacks",
  b"(ILjava/util/List;II)V", false,
)

///|
/// signature: (ILjava/util/List<Landroid/content/ComponentName;>;II)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#setDefaultComplicationDataSourceWithFallbacks(int,%20java.util.List,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] WatchFaceService_EngineWrapper::set_default_complication_data_source_with_fallbacks(
  self : WatchFaceService_EngineWrapper,
  complication_slot_id : Int32,
  data_sources : T?,
  fallback_system_provider : Int32,
  type_ : Int32,
) -> Unit {
  let args = m_watch_face_service_engine_wrapper__set_default_complication_data_source_with_fallbacks.borrow_args(
    4,
  )
  args.set_i32(0, complication_slot_id)
  let held1 = match data_sources {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, fallback_system_provider)
  args.set_i32(3, type_)
  m_watch_face_service_engine_wrapper__set_default_complication_data_source_with_fallbacks.invoke_void(
    self.0,
    args,
  )
  m_watch_face_service_engine_wrapper__set_default_complication_data_source_with_fallbacks.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_watch_face_service_engine_wrapper__set_deferred_validation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"setDeferredValidation",
  b"(Lkotlinx/coroutines/CompletableDeferred;)V", false,
)

///|
/// signature: (Lkotlinx/coroutines/CompletableDeferred<Lkotlin/Unit;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#setDeferredValidation(kotlinx.coroutines.CompletableDeferred)>
pub fn[T : @KotlinxCoroutines.IsCompletableDeferred] WatchFaceService_EngineWrapper::set_deferred_validation(
  self : WatchFaceService_EngineWrapper,
  arg0 : T,
) -> Unit {
  m_watch_face_service_engine_wrapper__set_deferred_validation.invoke_void_obj(
    self.0,
    arg0.as_completable_deferred().as_jobject(),
  )
}

///|
let m_watch_face_service_engine_wrapper__set_user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"setUserStyle", b"(Landroidx/wear/watchface/style/data/UserStyleWireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#setUserStyle(androidx.wear.watchface.style.data.UserStyleWireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsUserStyleWireFormat] WatchFaceService_EngineWrapper::set_user_style(
  self : WatchFaceService_EngineWrapper,
  user_style : T,
) -> Unit {
  m_watch_face_service_engine_wrapper__set_user_style.invoke_void_obj(
    self.0,
    user_style.as_user_style_wire_format().as_jobject(),
  )
}

///|
let m_watch_face_service_engine_wrapper__system_time_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getSystemTimeProvider",
  b"()Landroidx/wear/watchface/WatchFaceService$SystemTimeProvider;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getSystemTimeProvider()>
pub fn WatchFaceService_EngineWrapper::system_time_provider(
  self : WatchFaceService_EngineWrapper,
) -> WatchFaceService_SystemTimeProvider {
  let value = m_watch_face_service_engine_wrapper__system_time_provider.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchFaceService_SystemTimeProvider::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WatchFaceService_SystemTimeProvider::from_jobject(obj)
  }
}

///|
let m_watch_face_service_engine_wrapper__ui_thread_coroutine_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getUiThreadCoroutineScope",
  b"()Lkotlinx/coroutines/CoroutineScope;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getUiThreadCoroutineScope()>
pub fn WatchFaceService_EngineWrapper::ui_thread_coroutine_scope(
  self : WatchFaceService_EngineWrapper,
) -> @KotlinxCoroutines.CoroutineScope {
  let value = m_watch_face_service_engine_wrapper__ui_thread_coroutine_scope.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @KotlinxCoroutines.CoroutineScope::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @KotlinxCoroutines.CoroutineScope::from_jobject(obj)
  }
}

///|
let m_watch_face_service_engine_wrapper__ui_thread_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getUiThreadHandler",
  b"()Landroid/os/Handler;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getUiThreadHandler()>
pub fn WatchFaceService_EngineWrapper::ui_thread_handler(
  self : WatchFaceService_EngineWrapper,
) -> @AndroidOs.Handler {
  let value = m_watch_face_service_engine_wrapper__ui_thread_handler.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Handler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Handler::from_jobject(obj)
  }
}

///|
let m_watch_face_service_engine_wrapper__update_content_description_labels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"updateContentDescriptionLabels",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#updateContentDescriptionLabels()>
pub fn WatchFaceService_EngineWrapper::update_content_description_labels(
  self : WatchFaceService_EngineWrapper,
) -> Unit {
  m_watch_face_service_engine_wrapper__update_content_description_labels.invoke_void_0(
    self.0,
  )
}

///|
let m_watch_face_service_engine_wrapper__wear_sdk_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$EngineWrapper", b"getWearSdkVersion",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.EngineWrapper#getWearSdkVersion()>
pub fn WatchFaceService_EngineWrapper::wear_sdk_version(
  self : WatchFaceService_EngineWrapper,
) -> Int32 {
  let value = m_watch_face_service_engine_wrapper__wear_sdk_version.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceService_EngineWrapper::cast(
  obj : T,
) -> WatchFaceService_EngineWrapper? {
  @JniRuntime.cast(obj.as_jobject())
}
