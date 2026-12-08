///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager>
/// java: androidx.wear.watchface.ComplicationSlotsManager
pub struct ComplicationSlotsManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotsManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotsManager with fn from_jobject(
  obj,
) {
  ComplicationSlotsManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationSlotsManager with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationSlotsManager")
}

///|
pub impl Eq for ComplicationSlotsManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationSlotsManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationSlotsManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationSlotsManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationSlotsManager with Eq::{equal, not_equal}

///|
pub extend ComplicationSlotsManager with Hash::{hash_combine, hash}

///|
pub extend ComplicationSlotsManager with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationSlotsManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationSlotsManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationSlotsManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationSlotsManager {
  fn as_complication_slots_manager(Self) -> ComplicationSlotsManager
}

///|
pub impl IsComplicationSlotsManager for ComplicationSlotsManager with fn as_complication_slots_manager(
  self,
) {
  self
}

///|
pub extend ComplicationSlotsManager with IsComplicationSlotsManager::{
  as_complication_slots_manager,
}

///|
pub impl @JavaLang.IsObject for ComplicationSlotsManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationSlotsManager with @JavaLang.IsObject::{as_object}

///|
let f_complication_slots_manager__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"Companion", b"Landroidx/wear/watchface/ComplicationSlotsManager$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#Companion>
pub fn ComplicationSlotsManager::get_companion() -> ComplicationSlotsManager_Companion {
  match f_complication_slots_manager__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationSlotsManager_Companion::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ComplicationSlotsManager_Companion::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#TAG>
pub const ComplicationSlotsManager_TAG : String = "ComplicationSlotsManager"

///|
let f_complication_slots_manager__renderer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"renderer", b"Landroidx/wear/watchface/Renderer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#renderer>
pub fn ComplicationSlotsManager::get_renderer(
  self : ComplicationSlotsManager,
) -> Renderer? {
  match f_complication_slots_manager__renderer.get_obj(self.0) {
    None => None
    Some(obj) => Some(Renderer::from_jobject(obj))
  }
}

///|
pub fn ComplicationSlotsManager::set_renderer(
  self : ComplicationSlotsManager,
  value : Renderer,
) -> Unit {
  f_complication_slots_manager__renderer.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_complication_slots_manager__watch_face_host_api : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"watchFaceHostApi", b"Landroidx/wear/watchface/WatchFaceHostApi;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#watchFaceHostApi>
pub fn ComplicationSlotsManager::get_watch_face_host_api(
  self : ComplicationSlotsManager,
) -> WatchFaceHostApi? {
  match f_complication_slots_manager__watch_face_host_api.get_obj(self.0) {
    None => None
    Some(obj) => Some(WatchFaceHostApi::from_jobject(obj))
  }
}

///|
pub fn ComplicationSlotsManager::set_watch_face_host_api(
  self : ComplicationSlotsManager,
  value : WatchFaceHostApi,
) -> Unit {
  f_complication_slots_manager__watch_face_host_api.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_complication_slots_manager__watch_state : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"watchState", b"Landroidx/wear/watchface/WatchState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#watchState>
pub fn ComplicationSlotsManager::get_watch_state(
  self : ComplicationSlotsManager,
) -> WatchState? {
  match f_complication_slots_manager__watch_state.get_obj(self.0) {
    None => None
    Some(obj) => Some(WatchState::from_jobject(obj))
  }
}

///|
pub fn ComplicationSlotsManager::set_watch_state_field(
  self : ComplicationSlotsManager,
  value : WatchState,
) -> Unit {
  f_complication_slots_manager__watch_state.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_complication_slots_manager__add_tap_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"addTapListener", b"(Landroidx/wear/watchface/ComplicationSlotsManager$TapCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#addTapListener(androidx.wear.watchface.ComplicationSlotsManager.TapCallback)>
pub fn[T : IsComplicationSlotsManager_TapCallback] ComplicationSlotsManager::add_tap_listener(
  self : ComplicationSlotsManager,
  tap_callback : T,
) -> Unit {
  m_complication_slots_manager__add_tap_listener.invoke_void_obj(
    self.0,
    tap_callback.as_complication_slots_manager_tap_callback().as_jobject(),
  )
}

///|
let m_complication_slots_manager__background_complication_slot : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"getBackgroundComplicationSlot",
  b"()Landroidx/wear/watchface/ComplicationSlot;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#getBackgroundComplicationSlot()>
pub fn ComplicationSlotsManager::background_complication_slot(
  self : ComplicationSlotsManager,
) -> ComplicationSlot? {
  let value = m_complication_slots_manager__background_complication_slot.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationSlot::from_jobject(obj))
  }
}

///|
let m_complication_slots_manager__complication_slots : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"getComplicationSlots", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Landroidx/wear/watchface/ComplicationSlot;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#getComplicationSlots()>
pub fn ComplicationSlotsManager::complication_slots(
  self : ComplicationSlotsManager,
) -> @JavaUtil.Map[@JavaLang.Integer, ComplicationSlot] {
  let value = m_complication_slots_manager__complication_slots.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_complication_slots_manager__config_extras_change_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"getConfigExtrasChangeCallback",
  b"()Landroidx/wear/watchface/WatchFace$ComplicationSlotConfigExtrasChangeCallback;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#getConfigExtrasChangeCallback()>
pub fn ComplicationSlotsManager::config_extras_change_callback(
  self : ComplicationSlotsManager,
) -> WatchFace_ComplicationSlotConfigExtrasChangeCallback? {
  let value = m_complication_slots_manager__config_extras_change_callback.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        WatchFace_ComplicationSlotConfigExtrasChangeCallback::from_jobject(obj),
      )
  }
}

///|
let m_complication_slots_manager__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ComplicationSlotsManager::equals(
  self : ComplicationSlotsManager,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_complication_slots_manager__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_complication_slots_manager__freeze_slot_for_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"freezeSlotForEdit", b"(ILandroidx/wear/watchface/complications/ComplicationDataSourceInfo;Landroidx/wear/watchface/complications/ComplicationDataSourceInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#freezeSlotForEdit(int,%20androidx.wear.watchface.complications.ComplicationDataSourceInfo,%20androidx.wear.watchface.complications.ComplicationDataSourceInfo)>
pub fn[
  T1 : @AndroidxWearWatchfaceComplications.IsComplicationDataSourceInfo,
  T2 : @AndroidxWearWatchfaceComplications.IsComplicationDataSourceInfo,
] ComplicationSlotsManager::freeze_slot_for_edit(
  self : ComplicationSlotsManager,
  slot_id : Int32,
  from : T1?,
  to : T2?,
) -> Unit {
  let args = m_complication_slots_manager__freeze_slot_for_edit.borrow_args(3)
  args.set_i32(0, slot_id)
  let held1 = match from {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_data_source_info().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match to {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_complication_data_source_info().as_jobject()
  }
  args.set_obj(2, held2)
  m_complication_slots_manager__freeze_slot_for_edit.invoke_void(self.0, args)
  m_complication_slots_manager__freeze_slot_for_edit.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_complication_slots_manager__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"get", b"(I)Landroidx/wear/watchface/ComplicationSlot;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#get(int)>
pub fn ComplicationSlotsManager::get(
  self : ComplicationSlotsManager,
  id : Int32,
) -> ComplicationSlot? {
  let value = m_complication_slots_manager__get.invoke_obj_i32(self.0, id)
  match value {
    None => None
    Some(obj) => Some(ComplicationSlot::from_jobject(obj))
  }
}

///|
let m_complication_slots_manager__get_complication_slot_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"getComplicationSlotAt",
  b"(II)Landroidx/wear/watchface/ComplicationSlot;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#getComplicationSlotAt(int,%20int)>
pub fn ComplicationSlotsManager::get_complication_slot_at(
  self : ComplicationSlotsManager,
  x : Int32,
  y : Int32,
) -> ComplicationSlot? {
  let value = m_complication_slots_manager__get_complication_slot_at.invoke_obj_i32_i32(
    self.0,
    x,
    y,
  )
  match value {
    None => None
    Some(obj) => Some(ComplicationSlot::from_jobject(obj))
  }
}

///|
let m_complication_slots_manager__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#hashCode()>
pub fn ComplicationSlotsManager::hash_code(
  self : ComplicationSlotsManager,
) -> Int32 {
  let value = m_complication_slots_manager__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_complication_slots_manager__last_complication_tap_down_events : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"getLastComplicationTapDownEvents",
  b"()Ljava/util/Map;", false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Landroidx/wear/watchface/TapEvent;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#getLastComplicationTapDownEvents()>
pub fn ComplicationSlotsManager::last_complication_tap_down_events(
  self : ComplicationSlotsManager,
) -> @JavaUtil.Map[@JavaLang.Integer, TapEvent] {
  let value = m_complication_slots_manager__last_complication_tap_down_events.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_complication_slots_manager__listen_for_style_changes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"listenForStyleChanges",
  b"(Lkotlinx/coroutines/CoroutineScope;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#listenForStyleChanges(kotlinx.coroutines.CoroutineScope)>
pub fn[T : @KotlinxCoroutines.IsCoroutineScope] ComplicationSlotsManager::listen_for_style_changes(
  self : ComplicationSlotsManager,
  coroutine_scope : T,
) -> Unit {
  m_complication_slots_manager__listen_for_style_changes.invoke_void_obj(
    self.0,
    coroutine_scope.as_coroutine_scope().as_jobject(),
  )
}

///|
let m_complication_slots_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"<init>", b"(Ljava/util/Collection;Landroidx/wear/watchface/style/CurrentUserStyleRepository;)V",
  false,
)

///|
/// signature: (Ljava/util/Collection<Landroidx/wear/watchface/ComplicationSlot;>;Landroidx/wear/watchface/style/CurrentUserStyleRepository;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#ComplicationSlotsManager(java.util.Collection,%20androidx.wear.watchface.style.CurrentUserStyleRepository)>
pub fn[
  T0 : @JavaUtil.IsCollection,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
] ComplicationSlotsManager::new(
  complication_slot_collection : T0,
  current_user_style_repository : T1,
) -> ComplicationSlotsManager {
  let args = m_complication_slots_manager__new.borrow_args(2)
  let held0 = complication_slot_collection.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_complication_slots_manager__new.invoke_new(args)
  m_complication_slots_manager__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ComplicationSlotsManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationSlotsManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_complication_slots_manager__new_renderer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"<init>", b"(Ljava/util/Collection;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/Renderer;)V",
  false,
)

///|
/// signature: (Ljava/util/Collection<Landroidx/wear/watchface/ComplicationSlot;>;Landroidx/wear/watchface/style/CurrentUserStyleRepository;Landroidx/wear/watchface/Renderer;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#ComplicationSlotsManager(java.util.Collection,%20androidx.wear.watchface.style.CurrentUserStyleRepository,%20androidx.wear.watchface.Renderer)>
pub fn[
  T0 : @JavaUtil.IsCollection,
  T1 : @AndroidxWearWatchfaceStyle.IsCurrentUserStyleRepository,
  T2 : IsRenderer,
] ComplicationSlotsManager::new_renderer(
  complication_slot_collection : T0,
  current_user_style_repository : T1,
  renderer : T2,
) -> ComplicationSlotsManager {
  let args = m_complication_slots_manager__new_renderer.borrow_args(3)
  let held0 = complication_slot_collection.as_collection().as_jobject()
  args.set_obj(0, held0)
  let held1 = current_user_style_repository
    .as_current_user_style_repository()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = renderer.as_renderer().as_jobject()
  args.set_obj(2, held2)
  let made = m_complication_slots_manager__new_renderer.invoke_new(args)
  m_complication_slots_manager__new_renderer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ComplicationSlotsManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ComplicationSlotsManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_complication_slots_manager__remove_tap_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"removeTapListener", b"(Landroidx/wear/watchface/ComplicationSlotsManager$TapCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#removeTapListener(androidx.wear.watchface.ComplicationSlotsManager.TapCallback)>
pub fn[T : IsComplicationSlotsManager_TapCallback] ComplicationSlotsManager::remove_tap_listener(
  self : ComplicationSlotsManager,
  tap_callback : T,
) -> Unit {
  m_complication_slots_manager__remove_tap_listener.invoke_void_obj(
    self.0,
    tap_callback.as_complication_slots_manager_tap_callback().as_jobject(),
  )
}

///|
let m_complication_slots_manager__set_config_extras_change_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"setConfigExtrasChangeCallback",
  b"(Landroidx/wear/watchface/WatchFace$ComplicationSlotConfigExtrasChangeCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#setConfigExtrasChangeCallback(androidx.wear.watchface.WatchFace.ComplicationSlotConfigExtrasChangeCallback)>
pub fn[T : IsWatchFace_ComplicationSlotConfigExtrasChangeCallback] ComplicationSlotsManager::set_config_extras_change_callback(
  self : ComplicationSlotsManager,
  arg0 : T?,
) -> Unit {
  let held0 = match arg0 {
    None => @JniRuntime.null_object()
    Some(obj) =>
      obj
      .as_watch_face_complication_slot_config_extras_change_callback()
      .as_jobject()
  }
  m_complication_slots_manager__set_config_extras_change_callback.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_complication_slots_manager__set_watch_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"setWatchState", b"(Landroidx/wear/watchface/WatchState;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#setWatchState(androidx.wear.watchface.WatchState)>
pub fn[T : IsWatchState] ComplicationSlotsManager::set_watch_state(
  self : ComplicationSlotsManager,
  arg0 : T,
) -> Unit {
  m_complication_slots_manager__set_watch_state.invoke_void_obj(
    self.0,
    arg0.as_watch_state().as_jobject(),
  )
}

///|
let m_complication_slots_manager__unfreeze_all_slots_for_edit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"unfreezeAllSlotsForEdit",
  b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#unfreezeAllSlotsForEdit(boolean)>
pub fn ComplicationSlotsManager::unfreeze_all_slots_for_edit(
  self : ComplicationSlotsManager,
  clear_data : Bool,
) -> Unit {
  m_complication_slots_manager__unfreeze_all_slots_for_edit.invoke_void_bool(
    self.0,
    clear_data,
  )
}

///|
let m_complication_slots_manager__watch_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationSlotsManager", b"getWatchState", b"()Landroidx/wear/watchface/WatchState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationSlotsManager#getWatchState()>
pub fn ComplicationSlotsManager::watch_state(
  self : ComplicationSlotsManager,
) -> WatchState {
  let value = m_complication_slots_manager__watch_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchState::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationSlotsManager::cast(
  obj : T,
) -> ComplicationSlotsManager? {
  @JniRuntime.cast(obj.as_jobject())
}
