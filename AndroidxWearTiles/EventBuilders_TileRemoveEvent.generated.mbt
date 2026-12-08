///|
/// Event fired when a tile has been removed from the carousel.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileRemoveEvent>
/// java: androidx.wear.tiles.EventBuilders$TileRemoveEvent
pub struct EventBuilders_TileRemoveEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileRemoveEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileRemoveEvent with fn from_jobject(
  obj,
) {
  EventBuilders_TileRemoveEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileRemoveEvent with fn static_class_name() {
  Some(b"androidx/wear/tiles/EventBuilders$TileRemoveEvent")
}

///|
pub impl Eq for EventBuilders_TileRemoveEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventBuilders_TileRemoveEvent with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventBuilders_TileRemoveEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventBuilders_TileRemoveEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventBuilders_TileRemoveEvent with Eq::{equal, not_equal}

///|
pub extend EventBuilders_TileRemoveEvent with Hash::{hash_combine, hash}

///|
pub extend EventBuilders_TileRemoveEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for EventBuilders_TileRemoveEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventBuilders_TileRemoveEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventBuilders_TileRemoveEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventBuilders_TileRemoveEvent {
  fn as_event_builders_tile_remove_event(Self) -> EventBuilders_TileRemoveEvent
}

///|
pub impl IsEventBuilders_TileRemoveEvent for EventBuilders_TileRemoveEvent with fn as_event_builders_tile_remove_event(
  self,
) {
  self
}

///|
pub extend EventBuilders_TileRemoveEvent with IsEventBuilders_TileRemoveEvent::{
  as_event_builders_tile_remove_event,
}

///|
pub impl @JavaLang.IsObject for EventBuilders_TileRemoveEvent with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventBuilders_TileRemoveEvent with @JavaLang.IsObject::{as_object}

///|
let m_event_builders_tile_remove_event__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileRemoveEvent", b"fromProto", b"(Landroidx/wear/tiles/proto/EventProto$TileRemoveEvent;)Landroidx/wear/tiles/EventBuilders$TileRemoveEvent;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileRemoveEvent#fromProto(androidx.wear.tiles.proto.EventProto.TileRemoveEvent)>
pub fn[T : @AndroidxWearTilesProto.IsEventProto_TileRemoveEvent] EventBuilders_TileRemoveEvent::from_proto(
  proto : T,
) -> EventBuilders_TileRemoveEvent {
  let value = m_event_builders_tile_remove_event__from_proto.invoke_static_obj_obj(
    proto.as_event_proto_tile_remove_event().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      EventBuilders_TileRemoveEvent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EventBuilders_TileRemoveEvent::from_jobject(obj)
  }
}

///|
let m_event_builders_tile_remove_event__tile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileRemoveEvent", b"getTileId", b"()I", false,
)

///|
/// Gets the instance ID of the tile, allocated when the tile instance is added to the carousel.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileRemoveEvent#getTileId()>
pub fn EventBuilders_TileRemoveEvent::tile_id(
  self : EventBuilders_TileRemoveEvent,
) -> Int32 {
  let value = m_event_builders_tile_remove_event__tile_id.invoke_i32_0(self.0)
  value
}

///|
let m_event_builders_tile_remove_event__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileRemoveEvent", b"toProto", b"()Landroidx/wear/tiles/proto/EventProto$TileRemoveEvent;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileRemoveEvent#toProto()>
pub fn EventBuilders_TileRemoveEvent::to_proto(
  self : EventBuilders_TileRemoveEvent,
) -> @AndroidxWearTilesProto.EventProto_TileRemoveEvent {
  let value = m_event_builders_tile_remove_event__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearTilesProto.EventProto_TileRemoveEvent::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearTilesProto.EventProto_TileRemoveEvent::from_jobject(obj)
  }
}

///|
let m_event_builders_tile_remove_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileRemoveEvent", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileRemoveEvent#toString()>
pub fn EventBuilders_TileRemoveEvent::to_string_(
  self : EventBuilders_TileRemoveEvent,
) -> String {
  let value = m_event_builders_tile_remove_event__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] EventBuilders_TileRemoveEvent::cast(
  obj : T,
) -> EventBuilders_TileRemoveEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
