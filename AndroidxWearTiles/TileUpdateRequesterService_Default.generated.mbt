///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService.Default>
/// java: androidx.wear.tiles.TileUpdateRequesterService$Default
pub struct TileUpdateRequesterService_Default(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequesterService_Default with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequesterService_Default with fn from_jobject(
  obj,
) {
  TileUpdateRequesterService_Default(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequesterService_Default with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileUpdateRequesterService$Default")
}

///|
pub impl Eq for TileUpdateRequesterService_Default with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileUpdateRequesterService_Default with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileUpdateRequesterService_Default with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileUpdateRequesterService_Default with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileUpdateRequesterService_Default with Eq::{equal, not_equal}

///|
pub extend TileUpdateRequesterService_Default with Hash::{hash_combine, hash}

///|
pub extend TileUpdateRequesterService_Default with Show::{output, to_string}

///|
pub impl @debug.Debug for TileUpdateRequesterService_Default with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TileUpdateRequesterService_Default",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileUpdateRequesterService_Default with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileUpdateRequesterService_Default {
  fn as_tile_update_requester_service_default(Self) -> TileUpdateRequesterService_Default
}

///|
pub impl IsTileUpdateRequesterService_Default for TileUpdateRequesterService_Default with fn as_tile_update_requester_service_default(
  self,
) {
  self
}

///|
pub extend TileUpdateRequesterService_Default with IsTileUpdateRequesterService_Default::{
  as_tile_update_requester_service_default,
}

///|
pub impl @AndroidOs.IsIInterface for TileUpdateRequesterService_Default with fn as_i_interface(
  self,
) {
  @AndroidOs.IInterface::from_jobject(self.0)
}

///|
pub extend TileUpdateRequesterService_Default with @AndroidOs.IsIInterface::{
  as_i_interface,
}

///|
pub impl IsTileUpdateRequesterService for TileUpdateRequesterService_Default with fn as_tile_update_requester_service(
  self,
) {
  TileUpdateRequesterService::from_jobject(self.0)
}

///|
pub extend TileUpdateRequesterService_Default with IsTileUpdateRequesterService::{
  as_tile_update_requester_service,
}

///|
pub impl @JavaLang.IsObject for TileUpdateRequesterService_Default with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileUpdateRequesterService_Default with @JavaLang.IsObject::{
  as_object,
}

///|
let m_tile_update_requester_service_default__api_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileUpdateRequesterService$Default", b"getApiVersion", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService.Default#getApiVersion()>
pub fn TileUpdateRequesterService_Default::api_version(
  self : TileUpdateRequesterService_Default,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_tile_update_requester_service_default__api_version.invoke_i32_0(
    self.0,
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_tile_update_requester_service_default__as_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileUpdateRequesterService$Default", b"asBinder", b"()Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService.Default#asBinder()>
pub fn TileUpdateRequesterService_Default::as_binder(
  self : TileUpdateRequesterService_Default,
) -> @AndroidOs.IBinder? {
  let value = m_tile_update_requester_service_default__as_binder.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
let m_tile_update_requester_service_default__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileUpdateRequesterService$Default", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService.Default#Default()>
pub fn TileUpdateRequesterService_Default::new() -> TileUpdateRequesterService_Default {
  let made = m_tile_update_requester_service_default__new.invoke_new_0()
  match made {
    Some(obj) => TileUpdateRequesterService_Default::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileUpdateRequesterService_Default::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_tile_update_requester_service_default__request_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileUpdateRequesterService$Default", b"requestUpdate", b"(Landroid/content/ComponentName;Landroidx/wear/tiles/TileUpdateRequestData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService.Default#requestUpdate(android.content.ComponentName,%20androidx.wear.tiles.TileUpdateRequestData)>
pub fn[T0 : @AndroidContent.IsComponentName, T1 : IsTileUpdateRequestData] TileUpdateRequesterService_Default::request_update(
  self : TileUpdateRequesterService_Default,
  component : T0,
  update_data : T1,
) -> Unit raise @JniRuntime.JniError {
  m_tile_update_requester_service_default__request_update.invoke_void_obj_obj(
    self.0,
    component.as_component_name().as_jobject(),
    update_data.as_tile_update_request_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] TileUpdateRequesterService_Default::cast(
  obj : T,
) -> TileUpdateRequesterService_Default? {
  @JniRuntime.cast(obj.as_jobject())
}
