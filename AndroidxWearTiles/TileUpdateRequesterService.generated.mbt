///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService>
/// java: androidx.wear.tiles.TileUpdateRequesterService
pub struct TileUpdateRequesterService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequesterService with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequesterService with fn from_jobject(
  obj,
) {
  TileUpdateRequesterService(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequesterService with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileUpdateRequesterService")
}

///|
pub impl Eq for TileUpdateRequesterService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileUpdateRequesterService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileUpdateRequesterService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileUpdateRequesterService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileUpdateRequesterService with Eq::{equal, not_equal}

///|
pub extend TileUpdateRequesterService with Hash::{hash_combine, hash}

///|
pub extend TileUpdateRequesterService with Show::{output, to_string}

///|
pub impl @debug.Debug for TileUpdateRequesterService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileUpdateRequesterService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileUpdateRequesterService with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileUpdateRequesterService {
  fn as_tile_update_requester_service(Self) -> TileUpdateRequesterService
}

///|
pub impl IsTileUpdateRequesterService for TileUpdateRequesterService with fn as_tile_update_requester_service(
  self,
) {
  self
}

///|
pub extend TileUpdateRequesterService with IsTileUpdateRequesterService::{
  as_tile_update_requester_service,
}

///|
pub impl @AndroidOs.IsIInterface for TileUpdateRequesterService with fn as_i_interface(
  self,
) {
  @AndroidOs.IInterface::from_jobject(self.0)
}

///|
pub extend TileUpdateRequesterService with @AndroidOs.IsIInterface::{
  as_i_interface,
}

///|
pub impl @JavaLang.IsObject for TileUpdateRequesterService with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileUpdateRequesterService with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService#API_VERSION>
pub const TileUpdateRequesterService_API_VERSION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService#DESCRIPTOR>
pub const TileUpdateRequesterService_DESCRIPTOR : String = "androidx.wear.tiles.TileUpdateRequesterService"

///|
let m_tile_update_requester_service__api_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileUpdateRequesterService", b"getApiVersion", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService#getApiVersion()>
pub fn TileUpdateRequesterService::api_version(
  self : TileUpdateRequesterService,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_tile_update_requester_service__api_version.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_tile_update_requester_service__request_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileUpdateRequesterService", b"requestUpdate", b"(Landroid/content/ComponentName;Landroidx/wear/tiles/TileUpdateRequestData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequesterService#requestUpdate(android.content.ComponentName,%20androidx.wear.tiles.TileUpdateRequestData)>
pub fn[T0 : @AndroidContent.IsComponentName, T1 : IsTileUpdateRequestData] TileUpdateRequesterService::request_update(
  self : TileUpdateRequesterService,
  component : T0,
  updateData : T1,
) -> Unit raise @JniRuntime.JniError {
  m_tile_update_requester_service__request_update.invoke_void_obj_obj(
    self.0,
    component.as_component_name().as_jobject(),
    updateData.as_tile_update_request_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] TileUpdateRequesterService::cast(
  obj : T,
) -> TileUpdateRequesterService? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieve the Binder object associated with this interface.
/// Docs: <https://developer.android.com/reference/android/os/IInterface#asBinder()>
pub fn TileUpdateRequesterService::as_binder(
  self : TileUpdateRequesterService,
) -> @AndroidOs.IBinder? {
  self.as_i_interface().as_binder()
}

///|
/// Proxy implementing `androidx.wear.tiles.TileUpdateRequesterService`.
pub fn TileUpdateRequesterService::implement(
  api_version? : () -> Int32 raise?,
  request_update? : (@AndroidContent.ComponentName?, TileUpdateRequestData?) -> Unit raise?,
  as_binder? : () -> @AndroidOs.IBinder? raise?,
) -> TileUpdateRequesterService raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/tiles/TileUpdateRequesterService"],
    (__sig, __args) => {
      if __sig == "getApiVersion()I" {
        match api_version {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig ==
        "requestUpdate(Landroid/content/ComponentName;Landroidx/wear/tiles/TileUpdateRequestData;)V" &&
        __args.length() >= 2 {
        match request_update {
          None => None
          Some(__cb) => {
            let __a0 : @AndroidContent.ComponentName? = match __args[0] {
              None => None
              Some(obj) =>
                Some(@AndroidContent.ComponentName::from_jobject(obj))
            }
            let __a1 : TileUpdateRequestData? = match __args[1] {
              None => None
              Some(obj) => Some(TileUpdateRequestData::from_jobject(obj))
            }
            __cb(__a0, __a1)
            None
          }
        }
      } else if __sig == "asBinder()Landroid/os/IBinder;" {
        match as_binder {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  TileUpdateRequesterService::from_jobject(__proxy)
}
