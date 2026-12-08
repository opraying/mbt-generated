///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow>
/// java: androidx.wear.watchface.WatchFaceService$WslFlow
pub struct WatchFaceService_WslFlow(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_WslFlow with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_WslFlow with fn from_jobject(
  obj,
) {
  WatchFaceService_WslFlow(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceService_WslFlow with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceService$WslFlow")
}

///|
pub impl Eq for WatchFaceService_WslFlow with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceService_WslFlow with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceService_WslFlow with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceService_WslFlow with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceService_WslFlow with Eq::{equal, not_equal}

///|
pub extend WatchFaceService_WslFlow with Hash::{hash_combine, hash}

///|
pub extend WatchFaceService_WslFlow with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceService_WslFlow with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceService_WslFlow",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceService_WslFlow with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceService_WslFlow {
  fn as_watch_face_service_wsl_flow(Self) -> WatchFaceService_WslFlow
}

///|
pub impl IsWatchFaceService_WslFlow for WatchFaceService_WslFlow with fn as_watch_face_service_wsl_flow(
  self,
) {
  self
}

///|
pub extend WatchFaceService_WslFlow with IsWatchFaceService_WslFlow::{
  as_watch_face_service_wsl_flow,
}

///|
pub impl @JavaLang.IsObject for WatchFaceService_WslFlow with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceService_WslFlow with @JavaLang.IsObject::{as_object}

///|
let f_watch_face_service_wsl_flow__i_watch_face_service : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"iWatchFaceService", b"Landroid/support/wearable/watchface/IWatchFaceService;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#iWatchFaceService>
pub fn WatchFaceService_WslFlow::get_i_watch_face_service(
  self : WatchFaceService_WslFlow,
) -> @AndroidSupportWearableWatchface.IWatchFaceService? {
  match f_watch_face_service_wsl_flow__i_watch_face_service.get_obj(self.0) {
    None => None
    Some(obj) =>
      Some(
        @AndroidSupportWearableWatchface.IWatchFaceService::from_jobject(obj),
      )
  }
}

///|
pub fn WatchFaceService_WslFlow::set_i_watch_face_service_field(
  self : WatchFaceService_WslFlow,
  value : @AndroidSupportWearableWatchface.IWatchFaceService,
) -> Unit {
  f_watch_face_service_wsl_flow__i_watch_face_service.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_watch_face_service_wsl_flow__complications_activated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"getComplicationsActivated",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#getComplicationsActivated()>
pub fn WatchFaceService_WslFlow::complications_activated(
  self : WatchFaceService_WslFlow,
) -> Bool {
  let value = m_watch_face_service_wsl_flow__complications_activated.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_watch_face_service_wsl_flow__i_watch_face_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"getIWatchFaceService", b"()Landroid/support/wearable/watchface/IWatchFaceService;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#getIWatchFaceService()>
pub fn WatchFaceService_WslFlow::i_watch_face_service(
  self : WatchFaceService_WslFlow,
) -> @AndroidSupportWearableWatchface.IWatchFaceService {
  let value = m_watch_face_service_wsl_flow__i_watch_face_service.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidSupportWearableWatchface.IWatchFaceService::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidSupportWearableWatchface.IWatchFaceService::from_jobject(obj)
  }
}

///|
let m_watch_face_service_wsl_flow__i_watch_face_service_initialized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"iWatchFaceServiceInitialized",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#iWatchFaceServiceInitialized()>
pub fn WatchFaceService_WslFlow::i_watch_face_service_initialized(
  self : WatchFaceService_WslFlow,
) -> Bool {
  let value = m_watch_face_service_wsl_flow__i_watch_face_service_initialized.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_watch_face_service_wsl_flow__last_active_complication_slots : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"getLastActiveComplicationSlots",
  b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#getLastActiveComplicationSlots()>
pub fn WatchFaceService_WslFlow::last_active_complication_slots(
  self : WatchFaceService_WslFlow,
) -> @JniRuntime.JIntArray? {
  let value = m_watch_face_service_wsl_flow__last_active_complication_slots.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_watch_face_service_wsl_flow__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"<init>", b"(Landroidx/wear/watchface/WatchFaceService$EngineWrapper;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#WslFlow(androidx.wear.watchface.WatchFaceService.EngineWrapper)>
pub fn[T : IsWatchFaceService_EngineWrapper] WatchFaceService_WslFlow::new(
  engine_wrapper : T,
) -> WatchFaceService_WslFlow {
  let made = m_watch_face_service_wsl_flow__new.invoke_new_obj(
    engine_wrapper.as_watch_face_service_engine_wrapper().as_jobject(),
  )
  match made {
    Some(obj) => WatchFaceService_WslFlow::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WatchFaceService_WslFlow::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_watch_face_service_wsl_flow__on_background_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"onBackgroundAction", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#onBackgroundAction(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WatchFaceService_WslFlow::on_background_action(
  self : WatchFaceService_WslFlow,
  extras : T,
) -> Unit {
  m_watch_face_service_wsl_flow__on_background_action.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_watch_face_service_wsl_flow__on_complication_slot_data_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"onComplicationSlotDataUpdate",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#onComplicationSlotDataUpdate(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WatchFaceService_WslFlow::on_complication_slot_data_update(
  self : WatchFaceService_WslFlow,
  extras : T,
) -> Unit {
  m_watch_face_service_wsl_flow__on_complication_slot_data_update.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_watch_face_service_wsl_flow__on_properties_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"onPropertiesChanged", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#onPropertiesChanged(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WatchFaceService_WslFlow::on_properties_changed(
  self : WatchFaceService_WslFlow,
  properties : T,
) -> Unit {
  m_watch_face_service_wsl_flow__on_properties_changed.invoke_void_obj(
    self.0,
    properties.as_bundle().as_jobject(),
  )
}

///|
let m_watch_face_service_wsl_flow__on_request_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"onRequestStyle", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#onRequestStyle()>
pub fn WatchFaceService_WslFlow::on_request_style(
  self : WatchFaceService_WslFlow,
) -> Unit {
  m_watch_face_service_wsl_flow__on_request_style.invoke_void_0(self.0)
}

///|
let m_watch_face_service_wsl_flow__on_set_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"onSetBinder", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#onSetBinder(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WatchFaceService_WslFlow::on_set_binder(
  self : WatchFaceService_WslFlow,
  extras : T,
) -> Unit {
  m_watch_face_service_wsl_flow__on_set_binder.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_watch_face_service_wsl_flow__pending_background_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"getPendingBackgroundAction",
  b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#getPendingBackgroundAction()>
pub fn WatchFaceService_WslFlow::pending_background_action(
  self : WatchFaceService_WslFlow,
) -> @AndroidOs.Bundle? {
  let value = m_watch_face_service_wsl_flow__pending_background_action.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_watch_face_service_wsl_flow__pending_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"getPendingProperties", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#getPendingProperties()>
pub fn WatchFaceService_WslFlow::pending_properties(
  self : WatchFaceService_WslFlow,
) -> @AndroidOs.Bundle? {
  let value = m_watch_face_service_wsl_flow__pending_properties.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_watch_face_service_wsl_flow__pending_set_watch_face_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"getPendingSetWatchFaceStyle",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#getPendingSetWatchFaceStyle()>
pub fn WatchFaceService_WslFlow::pending_set_watch_face_style(
  self : WatchFaceService_WslFlow,
) -> Bool {
  let value = m_watch_face_service_wsl_flow__pending_set_watch_face_style.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_watch_face_service_wsl_flow__pending_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"getPendingVisibilityChanged",
  b"()Ljava/lang/Boolean;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#getPendingVisibilityChanged()>
pub fn WatchFaceService_WslFlow::pending_visibility_changed(
  self : WatchFaceService_WslFlow,
) -> @JavaLang.Boolean? {
  let value = m_watch_face_service_wsl_flow__pending_visibility_changed.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Boolean::from_jobject(obj))
  }
}

///|
let m_watch_face_service_wsl_flow__request_watch_face_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"requestWatchFaceStyle",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#requestWatchFaceStyle()>
pub fn WatchFaceService_WslFlow::request_watch_face_style(
  self : WatchFaceService_WslFlow,
) -> Unit {
  m_watch_face_service_wsl_flow__request_watch_face_style.invoke_void_0(self.0)
}

///|
let m_watch_face_service_wsl_flow__set_active_complications : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"setActiveComplications",
  b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#setActiveComplications(int[])>
pub fn WatchFaceService_WslFlow::set_active_complications(
  self : WatchFaceService_WslFlow,
  complication_slot_ids : @JniRuntime.JIntArray,
) -> Unit {
  m_watch_face_service_wsl_flow__set_active_complications.invoke_void_obj(
    self.0,
    complication_slot_ids.as_jobject(),
  )
}

///|
let m_watch_face_service_wsl_flow__set_complications_activated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"setComplicationsActivated",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#setComplicationsActivated(boolean)>
pub fn WatchFaceService_WslFlow::set_complications_activated(
  self : WatchFaceService_WslFlow,
  arg0 : Bool,
) -> Unit {
  m_watch_face_service_wsl_flow__set_complications_activated.invoke_void_bool(
    self.0,
    arg0,
  )
}

///|
let m_watch_face_service_wsl_flow__set_default_complication_provider_with_fallbacks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"setDefaultComplicationProviderWithFallbacks",
  b"(ILjava/util/List;II)V", false,
)

///|
/// signature: (ILjava/util/List<Landroid/content/ComponentName;>;II)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#setDefaultComplicationProviderWithFallbacks(int,%20java.util.List,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] WatchFaceService_WslFlow::set_default_complication_provider_with_fallbacks(
  self : WatchFaceService_WslFlow,
  complication_slot_id : Int32,
  data_sources : T?,
  fallback_system_data_source : Int32,
  type_ : Int32,
) -> Unit {
  let args = m_watch_face_service_wsl_flow__set_default_complication_provider_with_fallbacks.borrow_args(
    4,
  )
  args.set_i32(0, complication_slot_id)
  let held1 = match data_sources {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, fallback_system_data_source)
  args.set_i32(3, type_)
  m_watch_face_service_wsl_flow__set_default_complication_provider_with_fallbacks.invoke_void(
    self.0,
    args,
  )
  m_watch_face_service_wsl_flow__set_default_complication_provider_with_fallbacks.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_watch_face_service_wsl_flow__set_i_watch_face_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"setIWatchFaceService", b"(Landroid/support/wearable/watchface/IWatchFaceService;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#setIWatchFaceService(android.support.wearable.watchface.IWatchFaceService)>
pub fn[T : @AndroidSupportWearableWatchface.IsIWatchFaceService] WatchFaceService_WslFlow::set_i_watch_face_service(
  self : WatchFaceService_WslFlow,
  arg0 : T,
) -> Unit {
  m_watch_face_service_wsl_flow__set_i_watch_face_service.invoke_void_obj(
    self.0,
    arg0.as_i_watch_face_service().as_jobject(),
  )
}

///|
let m_watch_face_service_wsl_flow__set_last_active_complication_slots : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"setLastActiveComplicationSlots",
  b"([I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#setLastActiveComplicationSlots(int[])>
pub fn WatchFaceService_WslFlow::set_last_active_complication_slots(
  self : WatchFaceService_WslFlow,
  arg0 : @JniRuntime.JIntArray?,
) -> Unit {
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  m_watch_face_service_wsl_flow__set_last_active_complication_slots.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_watch_face_service_wsl_flow__set_pending_background_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"setPendingBackgroundAction",
  b"(Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#setPendingBackgroundAction(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WatchFaceService_WslFlow::set_pending_background_action(
  self : WatchFaceService_WslFlow,
  arg0 : T?,
) -> Unit {
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_watch_face_service_wsl_flow__set_pending_background_action.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_watch_face_service_wsl_flow__set_pending_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"setPendingProperties", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#setPendingProperties(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] WatchFaceService_WslFlow::set_pending_properties(
  self : WatchFaceService_WslFlow,
  arg0 : T?,
) -> Unit {
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_watch_face_service_wsl_flow__set_pending_properties.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_watch_face_service_wsl_flow__set_pending_set_watch_face_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"setPendingSetWatchFaceStyle",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#setPendingSetWatchFaceStyle(boolean)>
pub fn WatchFaceService_WslFlow::set_pending_set_watch_face_style(
  self : WatchFaceService_WslFlow,
  arg0 : Bool,
) -> Unit {
  m_watch_face_service_wsl_flow__set_pending_set_watch_face_style.invoke_void_bool(
    self.0,
    arg0,
  )
}

///|
let m_watch_face_service_wsl_flow__set_pending_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"setPendingVisibilityChanged",
  b"(Ljava/lang/Boolean;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#setPendingVisibilityChanged(java.lang.Boolean)>
pub fn[T : @JavaLang.IsBoolean] WatchFaceService_WslFlow::set_pending_visibility_changed(
  self : WatchFaceService_WslFlow,
  arg0 : T?,
) -> Unit {
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_boolean().as_jobject()
  }
  m_watch_face_service_wsl_flow__set_pending_visibility_changed.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_watch_face_service_wsl_flow__set_system_api_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"setSystemApiVersion", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#setSystemApiVersion(int)>
pub fn WatchFaceService_WslFlow::set_system_api_version(
  self : WatchFaceService_WslFlow,
  arg0 : Int32,
) -> Unit {
  m_watch_face_service_wsl_flow__set_system_api_version.invoke_void_i32(
    self.0,
    arg0,
  )
}

///|
let m_watch_face_service_wsl_flow__set_watch_face_init_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"setWatchFaceInitStarted",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#setWatchFaceInitStarted(boolean)>
pub fn WatchFaceService_WslFlow::set_watch_face_init_started(
  self : WatchFaceService_WslFlow,
  arg0 : Bool,
) -> Unit {
  m_watch_face_service_wsl_flow__set_watch_face_init_started.invoke_void_bool(
    self.0,
    arg0,
  )
}

///|
let m_watch_face_service_wsl_flow__system_api_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"getSystemApiVersion", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#getSystemApiVersion()>
pub fn WatchFaceService_WslFlow::system_api_version(
  self : WatchFaceService_WslFlow,
) -> Int32 {
  let value = m_watch_face_service_wsl_flow__system_api_version.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_watch_face_service_wsl_flow__watch_face_init_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceService$WslFlow", b"getWatchFaceInitStarted",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceService.WslFlow#getWatchFaceInitStarted()>
pub fn WatchFaceService_WslFlow::watch_face_init_started(
  self : WatchFaceService_WslFlow,
) -> Bool {
  let value = m_watch_face_service_wsl_flow__watch_face_init_started.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceService_WslFlow::cast(
  obj : T,
) -> WatchFaceService_WslFlow? {
  @JniRuntime.cast(obj.as_jobject())
}
