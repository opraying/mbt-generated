///|
/// Builder for `Tile`
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile.Builder>
/// java: androidx.wear.tiles.TileBuilders$Tile$Builder
pub struct TileBuilders_Tile_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TileBuilders_Tile_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TileBuilders_Tile_Builder with fn from_jobject(
  obj,
) {
  TileBuilders_Tile_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for TileBuilders_Tile_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/TileBuilders$Tile$Builder")
}

///|
pub impl Eq for TileBuilders_Tile_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TileBuilders_Tile_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TileBuilders_Tile_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TileBuilders_Tile_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TileBuilders_Tile_Builder with Eq::{equal, not_equal}

///|
pub extend TileBuilders_Tile_Builder with Hash::{hash_combine, hash}

///|
pub extend TileBuilders_Tile_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for TileBuilders_Tile_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TileBuilders_Tile_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TileBuilders_Tile_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsTileBuilders_Tile_Builder {
  fn as_tile_builders_tile_builder(Self) -> TileBuilders_Tile_Builder
}

///|
pub impl IsTileBuilders_Tile_Builder for TileBuilders_Tile_Builder with fn as_tile_builders_tile_builder(
  self,
) {
  self
}

///|
pub extend TileBuilders_Tile_Builder with IsTileBuilders_Tile_Builder::{
  as_tile_builders_tile_builder,
}

///|
pub impl @JavaLang.IsObject for TileBuilders_Tile_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TileBuilders_Tile_Builder with @JavaLang.IsObject::{as_object}

///|
let m_tile_builders_tile_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile$Builder", b"build", b"()Landroidx/wear/tiles/TileBuilders$Tile;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile.Builder#build()>
pub fn TileBuilders_Tile_Builder::build(
  self : TileBuilders_Tile_Builder,
) -> TileBuilders_Tile {
  let value = m_tile_builders_tile_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      TileBuilders_Tile::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TileBuilders_Tile::from_jobject(obj)
  }
}

///|
let m_tile_builders_tile_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile$Builder", b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile.Builder#Builder()>
pub fn TileBuilders_Tile_Builder::new() -> TileBuilders_Tile_Builder {
  let made = m_tile_builders_tile_builder__new.invoke_new_0()
  match made {
    Some(obj) => TileBuilders_Tile_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TileBuilders_Tile_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tile_builders_tile_builder__set_freshness_interval_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile$Builder", b"setFreshnessIntervalMillis",
  b"(J)Landroidx/wear/tiles/TileBuilders$Tile$Builder;", false,
)

///|
/// Sets how many milliseconds of elapsed time (**not** wall clock time) this tile can be considered to be "fresh".
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile.Builder#setFreshnessIntervalMillis(long)>
pub fn TileBuilders_Tile_Builder::set_freshness_interval_millis(
  self : TileBuilders_Tile_Builder,
  freshness_interval_millis : Int64,
) -> TileBuilders_Tile_Builder {
  let value = m_tile_builders_tile_builder__set_freshness_interval_millis.invoke_obj_i64(
    self.0,
    freshness_interval_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TileBuilders_Tile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TileBuilders_Tile_Builder::from_jobject(obj)
  }
}

///|
let m_tile_builders_tile_builder__set_resources_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile$Builder", b"setResourcesVersion", b"(Ljava/lang/String;)Landroidx/wear/tiles/TileBuilders$Tile$Builder;",
  false,
)

///|
/// Sets the resource version required for these tiles.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile.Builder#setResourcesVersion(java.lang.String)>
pub fn TileBuilders_Tile_Builder::set_resources_version(
  self : TileBuilders_Tile_Builder,
  resources_version : String,
) -> TileBuilders_Tile_Builder {
  let args = m_tile_builders_tile_builder__set_resources_version.borrow_args(1)
  args.set_string(0, resources_version)
  let value = m_tile_builders_tile_builder__set_resources_version.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_tile_builders_tile_builder__set_resources_version.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      TileBuilders_Tile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TileBuilders_Tile_Builder::from_jobject(obj)
  }
}

///|
let m_tile_builders_tile_builder__set_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile$Builder", b"setState", b"(Landroidx/wear/protolayout/StateBuilders$State;)Landroidx/wear/tiles/TileBuilders$Tile$Builder;",
  false,
)

///|
/// Sets `androidx.wear.protolayout.StateBuilders.State` for this tile.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile.Builder#setState(androidx.wear.protolayout.StateBuilders.State)>
pub fn[T : @AndroidxWearProtolayout.IsStateBuilders_State] TileBuilders_Tile_Builder::set_state(
  self : TileBuilders_Tile_Builder,
  state : T,
) -> TileBuilders_Tile_Builder {
  let value = m_tile_builders_tile_builder__set_state.invoke_obj_obj(
    self.0,
    state.as_state_builders_state().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TileBuilders_Tile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TileBuilders_Tile_Builder::from_jobject(obj)
  }
}

///|
let m_tile_builders_tile_builder__set_tile_timeline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile$Builder", b"setTileTimeline", b"(Landroidx/wear/protolayout/TimelineBuilders$Timeline;)Landroidx/wear/tiles/TileBuilders$Tile$Builder;",
  false,
)

///|
/// Sets the `androidx.wear.protolayout.TimelineBuilders.Timeline` containing the layouts for the tiles to show in the carousel, along with their validity periods.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile.Builder#setTileTimeline(androidx.wear.protolayout.TimelineBuilders.Timeline)>
pub fn[T : @AndroidxWearProtolayout.IsTimelineBuilders_Timeline] TileBuilders_Tile_Builder::set_tile_timeline(
  self : TileBuilders_Tile_Builder,
  tile_timeline : T,
) -> TileBuilders_Tile_Builder {
  let value = m_tile_builders_tile_builder__set_tile_timeline.invoke_obj_obj(
    self.0,
    tile_timeline.as_timeline_builders_timeline().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TileBuilders_Tile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TileBuilders_Tile_Builder::from_jobject(obj)
  }
}

///|
let m_tile_builders_tile_builder__set_timeline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/TileBuilders$Tile$Builder", b"setTimeline", b"(Landroidx/wear/tiles/TimelineBuilders$Timeline;)Landroidx/wear/tiles/TileBuilders$Tile$Builder;",
  false,
)

///|
/// Sets the `androidx.wear.tiles.TimelineBuilders.Timeline` containing the layouts for the tiles to show in the carousel, along with their validity periods.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/TileBuilders.Tile.Builder#setTimeline(androidx.wear.tiles.TimelineBuilders.Timeline)>
pub fn[T : IsTimelineBuilders_Timeline] TileBuilders_Tile_Builder::set_timeline(
  self : TileBuilders_Tile_Builder,
  timeline : T,
) -> TileBuilders_Tile_Builder {
  let value = m_tile_builders_tile_builder__set_timeline.invoke_obj_obj(
    self.0,
    timeline.as_timeline_builders_timeline().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      TileBuilders_Tile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TileBuilders_Tile_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TileBuilders_Tile_Builder::cast(
  obj : T,
) -> TileBuilders_Tile_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
