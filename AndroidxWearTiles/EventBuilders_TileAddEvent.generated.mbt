///|
/// Event fired when a tile has been added to the carousel.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileAddEvent>
/// java: androidx.wear.tiles.EventBuilders$TileAddEvent
pub struct EventBuilders_TileAddEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileAddEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileAddEvent with fn from_jobject(
  obj,
) {
  EventBuilders_TileAddEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileAddEvent with fn static_class_name() {
  Some(b"androidx/wear/tiles/EventBuilders$TileAddEvent")
}

///|
pub impl Eq for EventBuilders_TileAddEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventBuilders_TileAddEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventBuilders_TileAddEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventBuilders_TileAddEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventBuilders_TileAddEvent with Eq::{equal, not_equal}

///|
pub extend EventBuilders_TileAddEvent with Hash::{hash_combine, hash}

///|
pub extend EventBuilders_TileAddEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for EventBuilders_TileAddEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventBuilders_TileAddEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventBuilders_TileAddEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventBuilders_TileAddEvent {
  fn as_event_builders_tile_add_event(Self) -> EventBuilders_TileAddEvent
}

///|
pub impl IsEventBuilders_TileAddEvent for EventBuilders_TileAddEvent with fn as_event_builders_tile_add_event(
  self,
) {
  self
}

///|
pub extend EventBuilders_TileAddEvent with IsEventBuilders_TileAddEvent::{
  as_event_builders_tile_add_event,
}

///|
pub impl @JavaLang.IsObject for EventBuilders_TileAddEvent with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventBuilders_TileAddEvent with @JavaLang.IsObject::{as_object}

///|
let m_event_builders_tile_add_event__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileAddEvent", b"fromProto", b"(Landroidx/wear/tiles/proto/EventProto$TileAddEvent;)Landroidx/wear/tiles/EventBuilders$TileAddEvent;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileAddEvent#fromProto(androidx.wear.tiles.proto.EventProto.TileAddEvent)>
pub fn[T : @AndroidxWearTilesProto.IsEventProto_TileAddEvent] EventBuilders_TileAddEvent::from_proto(
  proto : T,
) -> EventBuilders_TileAddEvent {
  let value = m_event_builders_tile_add_event__from_proto.invoke_static_obj_obj(
    proto.as_event_proto_tile_add_event().as_jobject(),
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
let m_event_builders_tile_add_event__tile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileAddEvent", b"getTileId", b"()I", false,
)

///|
/// Gets the instance ID of the tile, allocated when the tile instance is added to the carousel.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileAddEvent#getTileId()>
pub fn EventBuilders_TileAddEvent::tile_id(
  self : EventBuilders_TileAddEvent,
) -> Int32 {
  let value = m_event_builders_tile_add_event__tile_id.invoke_i32_0(self.0)
  value
}

///|
let m_event_builders_tile_add_event__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileAddEvent", b"toProto", b"()Landroidx/wear/tiles/proto/EventProto$TileAddEvent;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileAddEvent#toProto()>
pub fn EventBuilders_TileAddEvent::to_proto(
  self : EventBuilders_TileAddEvent,
) -> @AndroidxWearTilesProto.EventProto_TileAddEvent {
  let value = m_event_builders_tile_add_event__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearTilesProto.EventProto_TileAddEvent::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearTilesProto.EventProto_TileAddEvent::from_jobject(obj)
  }
}

///|
let m_event_builders_tile_add_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileAddEvent", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileAddEvent#toString()>
pub fn EventBuilders_TileAddEvent::to_string_(
  self : EventBuilders_TileAddEvent,
) -> String {
  let value = m_event_builders_tile_add_event__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EventBuilders_TileAddEvent::cast(
  obj : T,
) -> EventBuilders_TileAddEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
