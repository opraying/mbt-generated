///|
/// Event reported when a user interacts with a tile (e.g.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent>
/// java: androidx.wear.tiles.EventBuilders$TileInteractionEvent
pub struct EventBuilders_TileInteractionEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileInteractionEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileInteractionEvent with fn from_jobject(
  obj,
) {
  EventBuilders_TileInteractionEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileInteractionEvent with fn static_class_name() {
  Some(b"androidx/wear/tiles/EventBuilders$TileInteractionEvent")
}

///|
pub impl Eq for EventBuilders_TileInteractionEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventBuilders_TileInteractionEvent with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventBuilders_TileInteractionEvent with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventBuilders_TileInteractionEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventBuilders_TileInteractionEvent with Eq::{equal, not_equal}

///|
pub extend EventBuilders_TileInteractionEvent with Hash::{hash_combine, hash}

///|
pub extend EventBuilders_TileInteractionEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for EventBuilders_TileInteractionEvent with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EventBuilders_TileInteractionEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventBuilders_TileInteractionEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventBuilders_TileInteractionEvent {
  fn as_event_builders_tile_interaction_event(Self) -> EventBuilders_TileInteractionEvent
}

///|
pub impl IsEventBuilders_TileInteractionEvent for EventBuilders_TileInteractionEvent with fn as_event_builders_tile_interaction_event(
  self,
) {
  self
}

///|
pub extend EventBuilders_TileInteractionEvent with IsEventBuilders_TileInteractionEvent::{
  as_event_builders_tile_interaction_event,
}

///|
pub impl @JavaLang.IsObject for EventBuilders_TileInteractionEvent with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventBuilders_TileInteractionEvent with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent#ENTER>
pub const EventBuilders_TileInteractionEvent_ENTER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent#LEAVE>
pub const EventBuilders_TileInteractionEvent_LEAVE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent#UNKNOWN>
pub const EventBuilders_TileInteractionEvent_UNKNOWN : Int32 = 0

///|
let m_event_builders_tile_interaction_event__event_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileInteractionEvent", b"getEventType", b"()I",
  false,
)

///|
/// Gets the type of the `TileInteractionEvent`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent#getEventType()>
pub fn EventBuilders_TileInteractionEvent::event_type(
  self : EventBuilders_TileInteractionEvent,
) -> Int32 {
  let value = m_event_builders_tile_interaction_event__event_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_event_builders_tile_interaction_event__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileInteractionEvent", b"fromProto", b"(Landroidx/wear/tiles/proto/EventProto$TileInteractionEvent;)Landroidx/wear/tiles/EventBuilders$TileInteractionEvent;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent#fromProto(androidx.wear.tiles.proto.EventProto.TileInteractionEvent)>
pub fn[T : @AndroidxWearTilesProto.IsEventProto_TileInteractionEvent] EventBuilders_TileInteractionEvent::from_proto(
  proto : T,
) -> EventBuilders_TileInteractionEvent {
  let value = m_event_builders_tile_interaction_event__from_proto.invoke_static_obj_obj(
    proto.as_event_proto_tile_interaction_event().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      EventBuilders_TileInteractionEvent::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => EventBuilders_TileInteractionEvent::from_jobject(obj)
  }
}

///|
let m_event_builders_tile_interaction_event__tile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileInteractionEvent", b"getTileId", b"()I",
  false,
)

///|
/// Gets instance ID of the tile, allocated when the tile instance is added to the carousel.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent#getTileId()>
pub fn EventBuilders_TileInteractionEvent::tile_id(
  self : EventBuilders_TileInteractionEvent,
) -> Int32 {
  let value = m_event_builders_tile_interaction_event__tile_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_event_builders_tile_interaction_event__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileInteractionEvent", b"getTimestamp", b"()Ljava/time/Instant;",
  false,
)

///|
/// Gets the timestamp of when the interaction was reported.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent#getTimestamp()>
pub fn EventBuilders_TileInteractionEvent::timestamp(
  self : EventBuilders_TileInteractionEvent,
) -> @JavaTime.Instant {
  let value = m_event_builders_tile_interaction_event__timestamp.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_event_builders_tile_interaction_event__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileInteractionEvent", b"toProto", b"()Landroidx/wear/tiles/proto/EventProto$TileInteractionEvent;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent#toProto()>
pub fn EventBuilders_TileInteractionEvent::to_proto(
  self : EventBuilders_TileInteractionEvent,
) -> @AndroidxWearTilesProto.EventProto_TileInteractionEvent {
  let value = m_event_builders_tile_interaction_event__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearTilesProto.EventProto_TileInteractionEvent::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearTilesProto.EventProto_TileInteractionEvent::from_jobject(obj)
  }
}

///|
let m_event_builders_tile_interaction_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileInteractionEvent", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent#toString()>
pub fn EventBuilders_TileInteractionEvent::to_string_(
  self : EventBuilders_TileInteractionEvent,
) -> String {
  let value = m_event_builders_tile_interaction_event__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] EventBuilders_TileInteractionEvent::cast(
  obj : T,
) -> EventBuilders_TileInteractionEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
