///|
/// Builder for `TileAddEvent`
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileAddEvent.Builder>
/// java: androidx.wear.tiles.EventBuilders$TileAddEvent$Builder
pub struct EventBuilders_TileAddEvent_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileAddEvent_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileAddEvent_Builder with fn from_jobject(
  obj,
) {
  EventBuilders_TileAddEvent_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileAddEvent_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/EventBuilders$TileAddEvent$Builder")
}

///|
pub impl Eq for EventBuilders_TileAddEvent_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventBuilders_TileAddEvent_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventBuilders_TileAddEvent_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventBuilders_TileAddEvent_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventBuilders_TileAddEvent_Builder with Eq::{equal, not_equal}

///|
pub extend EventBuilders_TileAddEvent_Builder with Hash::{hash_combine, hash}

///|
pub extend EventBuilders_TileAddEvent_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for EventBuilders_TileAddEvent_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EventBuilders_TileAddEvent_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventBuilders_TileAddEvent_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventBuilders_TileAddEvent_Builder {
  fn as_event_builders_tile_add_event_builder(Self) -> EventBuilders_TileAddEvent_Builder
}

///|
pub impl IsEventBuilders_TileAddEvent_Builder for EventBuilders_TileAddEvent_Builder with fn as_event_builders_tile_add_event_builder(
  self,
) {
  self
}

///|
pub extend EventBuilders_TileAddEvent_Builder with IsEventBuilders_TileAddEvent_Builder::{
  as_event_builders_tile_add_event_builder,
}

///|
pub impl @JavaLang.IsObject for EventBuilders_TileAddEvent_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventBuilders_TileAddEvent_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_event_builders_tile_add_event_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileAddEvent$Builder", b"build", b"()Landroidx/wear/tiles/EventBuilders$TileAddEvent;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileAddEvent.Builder#build()>
pub fn EventBuilders_TileAddEvent_Builder::build(
  self : EventBuilders_TileAddEvent_Builder,
) -> EventBuilders_TileAddEvent {
  let value = m_event_builders_tile_add_event_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      EventBuilders_TileAddEvent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EventBuilders_TileAddEvent::from_jobject(obj)
  }
}

///|
let m_event_builders_tile_add_event_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileAddEvent$Builder", b"<init>", b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileAddEvent.Builder#Builder()>
pub fn EventBuilders_TileAddEvent_Builder::new() -> EventBuilders_TileAddEvent_Builder {
  let made = m_event_builders_tile_add_event_builder__new.invoke_new_0()
  match made {
    Some(obj) => EventBuilders_TileAddEvent_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EventBuilders_TileAddEvent_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_event_builders_tile_add_event_builder__set_tile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileAddEvent$Builder", b"setTileId", b"(I)Landroidx/wear/tiles/EventBuilders$TileAddEvent$Builder;",
  false,
)

///|
/// Sets instance ID of the added tile, allocated when the tile instance was added to the carousel.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileAddEvent.Builder#setTileId(int)>
pub fn EventBuilders_TileAddEvent_Builder::set_tile_id(
  self : EventBuilders_TileAddEvent_Builder,
  tile_id : Int32,
) -> EventBuilders_TileAddEvent_Builder {
  let value = m_event_builders_tile_add_event_builder__set_tile_id.invoke_obj_i32(
    self.0,
    tile_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      EventBuilders_TileAddEvent_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => EventBuilders_TileAddEvent_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EventBuilders_TileAddEvent_Builder::cast(
  obj : T,
) -> EventBuilders_TileAddEvent_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
