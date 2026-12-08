///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider.Default>
/// java: androidx.wear.tiles.TileProvider$Default
pub struct TileProvider_Default(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileProvider_Default with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileProvider_Default with fn from_jobject(
  obj,
) {
  TileProvider_Default(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileProvider_Default with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileProvider$Default")
}

///|
pub impl Eq for TileProvider_Default with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileProvider_Default with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileProvider_Default with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileProvider_Default with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileProvider_Default with Eq::{equal, not_equal}

///|
pub extend TileProvider_Default with Hash::{hash_combine, hash}

///|
pub extend TileProvider_Default with Show::{output, to_string}

///|
pub impl @debug.Debug for TileProvider_Default with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileProvider_Default",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileProvider_Default with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileProvider_Default {
  fn as_tile_provider_default(Self) -> TileProvider_Default
}

///|
pub impl IsTileProvider_Default for TileProvider_Default with fn as_tile_provider_default(
  self,
) {
  self
}

///|
pub extend TileProvider_Default with IsTileProvider_Default::{
  as_tile_provider_default,
}

///|
pub impl @AndroidOs.IsIInterface for TileProvider_Default with fn as_i_interface(
  self,
) {
  @AndroidOs.IInterface::from_jobject(self.0)
}

///|
pub extend TileProvider_Default with @AndroidOs.IsIInterface::{as_i_interface}

///|
pub impl IsTileProvider for TileProvider_Default with fn as_tile_provider(self) {
  TileProvider::from_jobject(self.0)
}

///|
pub extend TileProvider_Default with IsTileProvider::{as_tile_provider}

///|
pub impl @JavaLang.IsObject for TileProvider_Default with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileProvider_Default with @JavaLang.IsObject::{as_object}

///|
let m_tile_provider_default__api_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider$Default", b"getApiVersion", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider.Default#getApiVersion()>
pub fn TileProvider_Default::api_version(
  self : TileProvider_Default,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_tile_provider_default__api_version.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_tile_provider_default__as_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider$Default", b"asBinder", b"()Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider.Default#asBinder()>
pub fn TileProvider_Default::as_binder(
  self : TileProvider_Default,
) -> @AndroidOs.IBinder? {
  let value = m_tile_provider_default__as_binder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_tile_provider_default__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider$Default", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider.Default#Default()>
pub fn TileProvider_Default::new() -> TileProvider_Default {
  let made = m_tile_provider_default__new.invoke_new_0()
  match made {
    Some(obj) => TileProvider_Default::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileProvider_Default::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tile_provider_default__on_resources_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider$Default", b"onResourcesRequest", b"(ILandroidx/wear/tiles/ResourcesRequestData;Landroidx/wear/tiles/ResourcesCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider.Default#onResourcesRequest(int,%20androidx.wear.tiles.ResourcesRequestData,%20androidx.wear.tiles.ResourcesCallback)>
pub fn[T1 : IsResourcesRequestData, T2 : IsResourcesCallback] TileProvider_Default::on_resources_request(
  self : TileProvider_Default,
  id : Int32,
  request_data : T1,
  callback : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_tile_provider_default__on_resources_request.borrow_args(3)
  args.set_i32(0, id)
  let held1 = request_data.as_resources_request_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_resources_callback().as_jobject()
  args.set_obj(2, held2)
  m_tile_provider_default__on_resources_request.invoke_void(self.0, args)
  m_tile_provider_default__on_resources_request.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_tile_provider_default__on_tile_add_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider$Default", b"onTileAddEvent", b"(Landroidx/wear/tiles/TileAddEventData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider.Default#onTileAddEvent(androidx.wear.tiles.TileAddEventData)>
pub fn[T : IsTileAddEventData] TileProvider_Default::on_tile_add_event(
  self : TileProvider_Default,
  request_data : T,
) -> Unit raise @JniRuntime.JniError {
  m_tile_provider_default__on_tile_add_event.invoke_void_obj(
    self.0,
    request_data.as_tile_add_event_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_tile_provider_default__on_tile_enter_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider$Default", b"onTileEnterEvent", b"(Landroidx/wear/tiles/TileEnterEventData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider.Default#onTileEnterEvent(androidx.wear.tiles.TileEnterEventData)>
pub fn[T : IsTileEnterEventData] TileProvider_Default::on_tile_enter_event(
  self : TileProvider_Default,
  request_data : T,
) -> Unit raise @JniRuntime.JniError {
  m_tile_provider_default__on_tile_enter_event.invoke_void_obj(
    self.0,
    request_data.as_tile_enter_event_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_tile_provider_default__on_tile_leave_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider$Default", b"onTileLeaveEvent", b"(Landroidx/wear/tiles/TileLeaveEventData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider.Default#onTileLeaveEvent(androidx.wear.tiles.TileLeaveEventData)>
pub fn[T : IsTileLeaveEventData] TileProvider_Default::on_tile_leave_event(
  self : TileProvider_Default,
  request_data : T,
) -> Unit raise @JniRuntime.JniError {
  m_tile_provider_default__on_tile_leave_event.invoke_void_obj(
    self.0,
    request_data.as_tile_leave_event_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_tile_provider_default__on_tile_remove_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider$Default", b"onTileRemoveEvent", b"(Landroidx/wear/tiles/TileRemoveEventData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider.Default#onTileRemoveEvent(androidx.wear.tiles.TileRemoveEventData)>
pub fn[T : IsTileRemoveEventData] TileProvider_Default::on_tile_remove_event(
  self : TileProvider_Default,
  request_data : T,
) -> Unit raise @JniRuntime.JniError {
  m_tile_provider_default__on_tile_remove_event.invoke_void_obj(
    self.0,
    request_data.as_tile_remove_event_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_tile_provider_default__on_tile_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider$Default", b"onTileRequest", b"(ILandroidx/wear/tiles/TileRequestData;Landroidx/wear/tiles/TileCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider.Default#onTileRequest(int,%20androidx.wear.tiles.TileRequestData,%20androidx.wear.tiles.TileCallback)>
pub fn[T1 : IsTileRequestData, T2 : IsTileCallback] TileProvider_Default::on_tile_request(
  self : TileProvider_Default,
  id : Int32,
  request_data : T1,
  callback : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_tile_provider_default__on_tile_request.borrow_args(3)
  args.set_i32(0, id)
  let held1 = request_data.as_tile_request_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_tile_callback().as_jobject()
  args.set_obj(2, held2)
  m_tile_provider_default__on_tile_request.invoke_void(self.0, args)
  m_tile_provider_default__on_tile_request.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] TileProvider_Default::cast(
  obj : T,
) -> TileProvider_Default? {
  @JniRuntime.cast(obj.as_jobject())
}
