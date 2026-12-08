///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider>
/// java: androidx.wear.tiles.TileProvider
pub struct TileProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileProvider with fn from_jobject(obj) {
  TileProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileProvider with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileProvider")
}

///|
pub impl Eq for TileProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileProvider with Eq::{equal, not_equal}

///|
pub extend TileProvider with Hash::{hash_combine, hash}

///|
pub extend TileProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for TileProvider with fn to_repr(self) {
  @debug.Repr::opaque_("TileProvider", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TileProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileProvider {
  fn as_tile_provider(Self) -> TileProvider
}

///|
pub impl IsTileProvider for TileProvider with fn as_tile_provider(self) {
  self
}

///|
pub extend TileProvider with IsTileProvider::{as_tile_provider}

///|
pub impl @AndroidOs.IsIInterface for TileProvider with fn as_i_interface(self) {
  @AndroidOs.IInterface::from_jobject(self.0)
}

///|
pub extend TileProvider with @AndroidOs.IsIInterface::{as_i_interface}

///|
pub impl @JavaLang.IsObject for TileProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileProvider with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider#API_VERSION>
pub const TileProvider_API_VERSION : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider#DESCRIPTOR>
pub const TileProvider_DESCRIPTOR : String = "androidx.wear.tiles.TileProvider"

///|
let m_tile_provider__api_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider", b"getApiVersion", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider#getApiVersion()>
pub fn TileProvider::api_version(
  self : TileProvider,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_tile_provider__api_version.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_tile_provider__on_resources_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider", b"onResourcesRequest", b"(ILandroidx/wear/tiles/ResourcesRequestData;Landroidx/wear/tiles/ResourcesCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider#onResourcesRequest(int,%20androidx.wear.tiles.ResourcesRequestData,%20androidx.wear.tiles.ResourcesCallback)>
pub fn[T1 : IsResourcesRequestData, T2 : IsResourcesCallback] TileProvider::on_resources_request(
  self : TileProvider,
  tile_id : Int32,
  request_params : T1,
  callback : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_tile_provider__on_resources_request.borrow_args(3)
  args.set_i32(0, tile_id)
  let held1 = request_params.as_resources_request_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_resources_callback().as_jobject()
  args.set_obj(2, held2)
  m_tile_provider__on_resources_request.invoke_void(self.0, args)
  m_tile_provider__on_resources_request.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_tile_provider__on_tile_add_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider", b"onTileAddEvent", b"(Landroidx/wear/tiles/TileAddEventData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider#onTileAddEvent(androidx.wear.tiles.TileAddEventData)>
pub fn[T : IsTileAddEventData] TileProvider::on_tile_add_event(
  self : TileProvider,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  m_tile_provider__on_tile_add_event.invoke_void_obj(
    self.0,
    data.as_tile_add_event_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_tile_provider__on_tile_enter_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider", b"onTileEnterEvent", b"(Landroidx/wear/tiles/TileEnterEventData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider#onTileEnterEvent(androidx.wear.tiles.TileEnterEventData)>
pub fn[T : IsTileEnterEventData] TileProvider::on_tile_enter_event(
  self : TileProvider,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  m_tile_provider__on_tile_enter_event.invoke_void_obj(
    self.0,
    data.as_tile_enter_event_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_tile_provider__on_tile_leave_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider", b"onTileLeaveEvent", b"(Landroidx/wear/tiles/TileLeaveEventData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider#onTileLeaveEvent(androidx.wear.tiles.TileLeaveEventData)>
pub fn[T : IsTileLeaveEventData] TileProvider::on_tile_leave_event(
  self : TileProvider,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  m_tile_provider__on_tile_leave_event.invoke_void_obj(
    self.0,
    data.as_tile_leave_event_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_tile_provider__on_tile_remove_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider", b"onTileRemoveEvent", b"(Landroidx/wear/tiles/TileRemoveEventData;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider#onTileRemoveEvent(androidx.wear.tiles.TileRemoveEventData)>
pub fn[T : IsTileRemoveEventData] TileProvider::on_tile_remove_event(
  self : TileProvider,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  m_tile_provider__on_tile_remove_event.invoke_void_obj(
    self.0,
    data.as_tile_remove_event_data().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_tile_provider__on_tile_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileProvider", b"onTileRequest", b"(ILandroidx/wear/tiles/TileRequestData;Landroidx/wear/tiles/TileCallback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileProvider#onTileRequest(int,%20androidx.wear.tiles.TileRequestData,%20androidx.wear.tiles.TileCallback)>
pub fn[T1 : IsTileRequestData, T2 : IsTileCallback] TileProvider::on_tile_request(
  self : TileProvider,
  tile_id : Int32,
  request_params : T1,
  callback : T2,
) -> Unit raise @JniRuntime.JniError {
  let args = m_tile_provider__on_tile_request.borrow_args(3)
  args.set_i32(0, tile_id)
  let held1 = request_params.as_tile_request_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_tile_callback().as_jobject()
  args.set_obj(2, held2)
  m_tile_provider__on_tile_request.invoke_void(self.0, args)
  m_tile_provider__on_tile_request.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] TileProvider::cast(obj : T) -> TileProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Retrieve the Binder object associated with this interface.
/// Docs: <https://developer.android.com/reference/android/os/IInterface#asBinder()>
pub fn TileProvider::as_binder(self : TileProvider) -> @AndroidOs.IBinder? {
  self.as_i_interface().as_binder()
}

///|
/// Proxy implementing `androidx.wear.tiles.TileProvider`.
pub fn TileProvider::implement(
  api_version? : () -> Int32 raise?,
  on_tile_request? : (Int32, TileRequestData?, TileCallback?) -> Unit raise?,
  on_resources_request? : (Int32, ResourcesRequestData?, ResourcesCallback?) -> Unit raise?,
  on_tile_add_event? : (TileAddEventData?) -> Unit raise?,
  on_tile_remove_event? : (TileRemoveEventData?) -> Unit raise?,
  on_tile_enter_event? : (TileEnterEventData?) -> Unit raise?,
  on_tile_leave_event? : (TileLeaveEventData?) -> Unit raise?,
  as_binder? : () -> @AndroidOs.IBinder? raise?,
) -> TileProvider raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/tiles/TileProvider"],
    (__sig, __args) => {
      if __sig == "getApiVersion()I" {
        match api_version {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig ==
        "onTileRequest(ILandroidx/wear/tiles/TileRequestData;Landroidx/wear/tiles/TileCallback;)V" &&
        __args.length() >= 3 {
        match on_tile_request {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 : TileRequestData? = match __args[1] {
              None => None
              Some(obj) => Some(TileRequestData::from_jobject(obj))
            }
            let __a2 : TileCallback? = match __args[2] {
              None => None
              Some(obj) => Some(TileCallback::from_jobject(obj))
            }
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else if __sig ==
        "onResourcesRequest(ILandroidx/wear/tiles/ResourcesRequestData;Landroidx/wear/tiles/ResourcesCallback;)V" &&
        __args.length() >= 3 {
        match on_resources_request {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            let __a1 : ResourcesRequestData? = match __args[1] {
              None => None
              Some(obj) => Some(ResourcesRequestData::from_jobject(obj))
            }
            let __a2 : ResourcesCallback? = match __args[2] {
              None => None
              Some(obj) => Some(ResourcesCallback::from_jobject(obj))
            }
            __cb(__a0, __a1, __a2)
            None
          }
        }
      } else if __sig ==
        "onTileAddEvent(Landroidx/wear/tiles/TileAddEventData;)V" &&
        __args.length() >= 1 {
        match on_tile_add_event {
          None => None
          Some(__cb) => {
            let __a0 : TileAddEventData? = match __args[0] {
              None => None
              Some(obj) => Some(TileAddEventData::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onTileRemoveEvent(Landroidx/wear/tiles/TileRemoveEventData;)V" &&
        __args.length() >= 1 {
        match on_tile_remove_event {
          None => None
          Some(__cb) => {
            let __a0 : TileRemoveEventData? = match __args[0] {
              None => None
              Some(obj) => Some(TileRemoveEventData::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onTileEnterEvent(Landroidx/wear/tiles/TileEnterEventData;)V" &&
        __args.length() >= 1 {
        match on_tile_enter_event {
          None => None
          Some(__cb) => {
            let __a0 : TileEnterEventData? = match __args[0] {
              None => None
              Some(obj) => Some(TileEnterEventData::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig ==
        "onTileLeaveEvent(Landroidx/wear/tiles/TileLeaveEventData;)V" &&
        __args.length() >= 1 {
        match on_tile_leave_event {
          None => None
          Some(__cb) => {
            let __a0 : TileLeaveEventData? = match __args[0] {
              None => None
              Some(obj) => Some(TileLeaveEventData::from_jobject(obj))
            }
            __cb(__a0)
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
  TileProvider::from_jobject(__proxy)
}
