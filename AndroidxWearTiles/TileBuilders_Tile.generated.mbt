///|
/// A holder for a tile.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile>
/// java: androidx.wear.tiles.TileBuilders$Tile
pub struct TileBuilders_Tile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileBuilders_Tile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileBuilders_Tile with fn from_jobject(obj) {
  TileBuilders_Tile(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileBuilders_Tile with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileBuilders$Tile")
}

///|
pub impl Eq for TileBuilders_Tile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileBuilders_Tile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileBuilders_Tile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileBuilders_Tile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileBuilders_Tile with Eq::{equal, not_equal}

///|
pub extend TileBuilders_Tile with Hash::{hash_combine, hash}

///|
pub extend TileBuilders_Tile with Show::{output, to_string}

///|
pub impl @debug.Debug for TileBuilders_Tile with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileBuilders_Tile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileBuilders_Tile with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileBuilders_Tile {
  fn as_tile_builders_tile(Self) -> TileBuilders_Tile
}

///|
pub impl IsTileBuilders_Tile for TileBuilders_Tile with fn as_tile_builders_tile(
  self,
) {
  self
}

///|
pub extend TileBuilders_Tile with IsTileBuilders_Tile::{as_tile_builders_tile}

///|
pub impl @JavaLang.IsObject for TileBuilders_Tile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileBuilders_Tile with @JavaLang.IsObject::{as_object}

///|
let m_tile_builders_tile__freshness_interval_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile", b"getFreshnessIntervalMillis", b"()J",
  false,
)

///|
/// Gets how many milliseconds of elapsed time (**not** wall clock time) this tile can be considered to be "fresh".
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile#getFreshnessIntervalMillis()>
pub fn TileBuilders_Tile::freshness_interval_millis(
  self : TileBuilders_Tile,
) -> Int64 {
  let value = m_tile_builders_tile__freshness_interval_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_tile_builders_tile__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile", b"fromProto", b"(Landroidx/wear/tiles/proto/TileProto$Tile;)Landroidx/wear/tiles/TileBuilders$Tile;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile#fromProto(androidx.wear.tiles.proto.TileProto.Tile)>
pub fn[T : @AndroidxWearTilesProto.IsTileProto_Tile] TileBuilders_Tile::from_proto(
  proto : T,
) -> TileBuilders_Tile {
  let value = m_tile_builders_tile__from_proto.invoke_static_obj_obj(
    proto.as_tile_proto_tile().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TileBuilders_Tile::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TileBuilders_Tile::from_jobject(obj)
  }
}

///|
let m_tile_builders_tile__resources_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile", b"getResourcesVersion", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the resource version required for these tiles.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile#getResourcesVersion()>
pub fn TileBuilders_Tile::resources_version(self : TileBuilders_Tile) -> String {
  let value = m_tile_builders_tile__resources_version.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_tile_builders_tile__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile", b"getState", b"()Landroidx/wear/protolayout/StateBuilders$State;",
  false,
)

///|
/// Gets `androidx.wear.protolayout.StateBuilders.State` for this tile.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile#getState()>
pub fn TileBuilders_Tile::state(
  self : TileBuilders_Tile,
) -> @AndroidxWearProtolayout.StateBuilders_State? {
  let value = m_tile_builders_tile__state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayout.StateBuilders_State::from_jobject(obj))
  }
}

///|
let m_tile_builders_tile__tile_timeline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile", b"getTileTimeline", b"()Landroidx/wear/protolayout/TimelineBuilders$Timeline;",
  false,
)

///|
/// Gets the `androidx.wear.protolayout.TimelineBuilders.Timeline` containing the layouts for the tiles to show in the carousel, along with their validity periods.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile#getTileTimeline()>
pub fn TileBuilders_Tile::tile_timeline(
  self : TileBuilders_Tile,
) -> @AndroidxWearProtolayout.TimelineBuilders_Timeline? {
  let value = m_tile_builders_tile__tile_timeline.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearProtolayout.TimelineBuilders_Timeline::from_jobject(obj),
      )
  }
}

///|
let m_tile_builders_tile__timeline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile", b"getTimeline", b"()Landroidx/wear/tiles/TimelineBuilders$Timeline;",
  false,
)

///|
/// Gets the `androidx.wear.tiles.TimelineBuilders.Timeline` containing the layouts for the tiles to show in the carousel, along with their validity periods.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile#getTimeline()>
pub fn TileBuilders_Tile::timeline(
  self : TileBuilders_Tile,
) -> TimelineBuilders_Timeline? {
  let value = m_tile_builders_tile__timeline.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TimelineBuilders_Timeline::from_jobject(obj))
  }
}

///|
let m_tile_builders_tile__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile", b"toProto", b"()Landroidx/wear/tiles/proto/TileProto$Tile;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile#toProto()>
pub fn TileBuilders_Tile::to_proto(
  self : TileBuilders_Tile,
) -> @AndroidxWearTilesProto.TileProto_Tile {
  let value = m_tile_builders_tile__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearTilesProto.TileProto_Tile::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidxWearTilesProto.TileProto_Tile::from_jobject(obj)
  }
}

///|
let m_tile_builders_tile__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile#toString()>
pub fn TileBuilders_Tile::to_string_(self : TileBuilders_Tile) -> String {
  let value = m_tile_builders_tile__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileBuilders_Tile::cast(
  obj : T,
) -> TileBuilders_Tile? {
  @JniRuntime.cast(obj.as_jobject())
}
