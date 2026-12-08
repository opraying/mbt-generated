///|
/// Event fired when a tile is swiped away from by the user (i.e.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileLeaveEvent>
/// java: androidx.wear.tiles.EventBuilders$TileLeaveEvent
pub struct EventBuilders_TileLeaveEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileLeaveEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileLeaveEvent with fn from_jobject(
  obj,
) {
  EventBuilders_TileLeaveEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileLeaveEvent with fn static_class_name() {
  Some(b"androidx/wear/tiles/EventBuilders$TileLeaveEvent")
}

///|
pub impl Eq for EventBuilders_TileLeaveEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventBuilders_TileLeaveEvent with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventBuilders_TileLeaveEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventBuilders_TileLeaveEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventBuilders_TileLeaveEvent with Eq::{equal, not_equal}

///|
pub extend EventBuilders_TileLeaveEvent with Hash::{hash_combine, hash}

///|
pub extend EventBuilders_TileLeaveEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for EventBuilders_TileLeaveEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventBuilders_TileLeaveEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventBuilders_TileLeaveEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventBuilders_TileLeaveEvent {
  fn as_event_builders_tile_leave_event(Self) -> EventBuilders_TileLeaveEvent
}

///|
pub impl IsEventBuilders_TileLeaveEvent for EventBuilders_TileLeaveEvent with fn as_event_builders_tile_leave_event(
  self,
) {
  self
}

///|
pub extend EventBuilders_TileLeaveEvent with IsEventBuilders_TileLeaveEvent::{
  as_event_builders_tile_leave_event,
}

///|
pub impl @JavaLang.IsObject for EventBuilders_TileLeaveEvent with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventBuilders_TileLeaveEvent with @JavaLang.IsObject::{as_object}

///|
let m_event_builders_tile_leave_event__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileLeaveEvent", b"fromProto", b"(Landroidx/wear/tiles/proto/EventProto$TileLeaveEvent;)Landroidx/wear/tiles/EventBuilders$TileLeaveEvent;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileLeaveEvent#fromProto(androidx.wear.tiles.proto.EventProto.TileLeaveEvent)>
pub fn[T : @AndroidxWearTilesProto.IsEventProto_TileLeaveEvent] EventBuilders_TileLeaveEvent::from_proto(
  proto : T,
) -> EventBuilders_TileLeaveEvent {
  let value = m_event_builders_tile_leave_event__from_proto.invoke_static_obj_obj(
    proto.as_event_proto_tile_leave_event().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      EventBuilders_TileLeaveEvent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EventBuilders_TileLeaveEvent::from_jobject(obj)
  }
}

///|
let m_event_builders_tile_leave_event__tile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileLeaveEvent", b"getTileId", b"()I", false,
)

///|
/// Gets the instance ID of the tile, allocated when the tile instance is added to the carousel.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileLeaveEvent#getTileId()>
pub fn EventBuilders_TileLeaveEvent::tile_id(
  self : EventBuilders_TileLeaveEvent,
) -> Int32 {
  let value = m_event_builders_tile_leave_event__tile_id.invoke_i32_0(self.0)
  value
}

///|
let m_event_builders_tile_leave_event__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileLeaveEvent", b"toProto", b"()Landroidx/wear/tiles/proto/EventProto$TileLeaveEvent;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileLeaveEvent#toProto()>
pub fn EventBuilders_TileLeaveEvent::to_proto(
  self : EventBuilders_TileLeaveEvent,
) -> @AndroidxWearTilesProto.EventProto_TileLeaveEvent {
  let value = m_event_builders_tile_leave_event__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearTilesProto.EventProto_TileLeaveEvent::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearTilesProto.EventProto_TileLeaveEvent::from_jobject(obj)
  }
}

///|
let m_event_builders_tile_leave_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileLeaveEvent", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileLeaveEvent#toString()>
pub fn EventBuilders_TileLeaveEvent::to_string_(
  self : EventBuilders_TileLeaveEvent,
) -> String {
  let value = m_event_builders_tile_leave_event__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] EventBuilders_TileLeaveEvent::cast(
  obj : T,
) -> EventBuilders_TileLeaveEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
