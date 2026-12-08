///|
/// Interface used for a Tile Service to notify a Tile Renderer that it should fetch a new Timeline from it.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequester>
/// java: androidx.wear.tiles.TileUpdateRequester
pub struct TileUpdateRequester(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequester with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequester with fn from_jobject(
  obj,
) {
  TileUpdateRequester(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileUpdateRequester with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileUpdateRequester")
}

///|
pub impl Eq for TileUpdateRequester with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileUpdateRequester with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileUpdateRequester with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileUpdateRequester with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileUpdateRequester with Eq::{equal, not_equal}

///|
pub extend TileUpdateRequester with Hash::{hash_combine, hash}

///|
pub extend TileUpdateRequester with Show::{output, to_string}

///|
pub impl @debug.Debug for TileUpdateRequester with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileUpdateRequester",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileUpdateRequester with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileUpdateRequester {
  fn as_tile_update_requester(Self) -> TileUpdateRequester
}

///|
pub impl IsTileUpdateRequester for TileUpdateRequester with fn as_tile_update_requester(
  self,
) {
  self
}

///|
pub extend TileUpdateRequester with IsTileUpdateRequester::{
  as_tile_update_requester,
}

///|
pub impl @JavaLang.IsObject for TileUpdateRequester with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileUpdateRequester with @JavaLang.IsObject::{as_object}

///|
let m_tile_update_requester__request_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileUpdateRequester", b"requestUpdate", b"(Ljava/lang/Class;)V",
  false,
)

///|
/// Notify the Tile Renderer that it should fetch a new Timeline from this Tile Service.
/// signature: (Ljava/lang/Class<+Landroidx/wear/tiles/TileService;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileUpdateRequester#requestUpdate(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] TileUpdateRequester::request_update(
  self : TileUpdateRequester,
  tile_service : T,
) -> Unit {
  m_tile_update_requester__request_update.invoke_void_obj(
    self.0,
    tile_service.as_class().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] TileUpdateRequester::cast(
  obj : T,
) -> TileUpdateRequester? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.tiles.TileUpdateRequester.requestUpdate`.
pub fn TileUpdateRequester::implement(
  request_update : (@JavaLang.Class[@JniRuntime.JObject]) -> Unit raise?,
) -> TileUpdateRequester raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/tiles/TileUpdateRequester"],
    (__sig, __args) => {
      if __sig == "requestUpdate(Ljava/lang/Class;)V" && __args.length() >= 1 {
        let __a0 : @JavaLang.Class[@JniRuntime.JObject] = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @JavaLang.Class::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaLang.Class::from_jobject(obj)
        }
        request_update(__a0)
        None
      } else {
        None
      }
    },
  )
  TileUpdateRequester::from_jobject(__proxy)
}
