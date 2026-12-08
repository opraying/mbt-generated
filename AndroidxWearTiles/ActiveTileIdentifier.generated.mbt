///|
/// Tile information containing the tile instance ID and component name for identifying a tile instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActiveTileIdentifier>
/// java: androidx.wear.tiles.ActiveTileIdentifier
pub struct ActiveTileIdentifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActiveTileIdentifier with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActiveTileIdentifier with fn from_jobject(
  obj,
) {
  ActiveTileIdentifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActiveTileIdentifier with fn static_class_name() {
  Some(b"androidx/wear/tiles/ActiveTileIdentifier")
}

///|
pub impl Eq for ActiveTileIdentifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActiveTileIdentifier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActiveTileIdentifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActiveTileIdentifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActiveTileIdentifier with Eq::{equal, not_equal}

///|
pub extend ActiveTileIdentifier with Hash::{hash_combine, hash}

///|
pub extend ActiveTileIdentifier with Show::{output, to_string}

///|
pub impl @debug.Debug for ActiveTileIdentifier with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActiveTileIdentifier",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActiveTileIdentifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsActiveTileIdentifier {
  fn as_active_tile_identifier(Self) -> ActiveTileIdentifier
}

///|
pub impl IsActiveTileIdentifier for ActiveTileIdentifier with fn as_active_tile_identifier(
  self,
) {
  self
}

///|
pub extend ActiveTileIdentifier with IsActiveTileIdentifier::{
  as_active_tile_identifier,
}

///|
pub impl @JavaLang.IsObject for ActiveTileIdentifier with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActiveTileIdentifier with @JavaLang.IsObject::{as_object}

///|
let m_active_tile_identifier__component_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActiveTileIdentifier", b"getComponentName", b"()Landroid/content/ComponentName;",
  false,
)

///|
/// Component name of the tile provider.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActiveTileIdentifier#getComponentName()>
pub fn ActiveTileIdentifier::component_name(
  self : ActiveTileIdentifier,
) -> @AndroidContent.ComponentName {
  let value = m_active_tile_identifier__component_name.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.ComponentName::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.ComponentName::from_jobject(obj)
  }
}

///|
let m_active_tile_identifier__instance_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActiveTileIdentifier", b"getInstanceId", b"()I", false,
)

///|
/// Tile ID for identifying an active tile instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActiveTileIdentifier#getInstanceId()>
pub fn ActiveTileIdentifier::instance_id(self : ActiveTileIdentifier) -> Int32 {
  let value = m_active_tile_identifier__instance_id.invoke_i32_0(self.0)
  value
}

///|
let m_active_tile_identifier__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ActiveTileIdentifier", b"<init>", b"(Landroid/content/ComponentName;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ActiveTileIdentifier#ActiveTileIdentifier(android.content.ComponentName,%20int)>
pub fn[T : @AndroidContent.IsComponentName] ActiveTileIdentifier::new(
  component_name : T,
  instance_id : Int32,
) -> ActiveTileIdentifier {
  let args = m_active_tile_identifier__new.borrow_args(2)
  let held0 = component_name.as_component_name().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, instance_id)
  let made = m_active_tile_identifier__new.invoke_new(args)
  m_active_tile_identifier__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ActiveTileIdentifier::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActiveTileIdentifier::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActiveTileIdentifier::cast(
  obj : T,
) -> ActiveTileIdentifier? {
  @JniRuntime.cast(obj.as_jobject())
}
