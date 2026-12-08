///|
/// Event fired when a tile is swiped to by the user (i.e.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileEnterEvent>
/// java: androidx.wear.tiles.EventBuilders$TileEnterEvent
pub struct EventBuilders_TileEnterEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileEnterEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileEnterEvent with fn from_jobject(
  obj,
) {
  EventBuilders_TileEnterEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileEnterEvent with fn static_class_name() {
  Some(b"androidx/wear/tiles/EventBuilders$TileEnterEvent")
}

///|
pub impl Eq for EventBuilders_TileEnterEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventBuilders_TileEnterEvent with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventBuilders_TileEnterEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventBuilders_TileEnterEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventBuilders_TileEnterEvent with Eq::{equal, not_equal}

///|
pub extend EventBuilders_TileEnterEvent with Hash::{hash_combine, hash}

///|
pub extend EventBuilders_TileEnterEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for EventBuilders_TileEnterEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EventBuilders_TileEnterEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventBuilders_TileEnterEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventBuilders_TileEnterEvent {
  fn as_event_builders_tile_enter_event(Self) -> EventBuilders_TileEnterEvent
}

///|
pub impl IsEventBuilders_TileEnterEvent for EventBuilders_TileEnterEvent with fn as_event_builders_tile_enter_event(
  self,
) {
  self
}

///|
pub extend EventBuilders_TileEnterEvent with IsEventBuilders_TileEnterEvent::{
  as_event_builders_tile_enter_event,
}

///|
pub impl @JavaLang.IsObject for EventBuilders_TileEnterEvent with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventBuilders_TileEnterEvent with @JavaLang.IsObject::{as_object}

///|
let m_event_builders_tile_enter_event__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileEnterEvent", b"fromProto", b"(Landroidx/wear/tiles/proto/EventProto$TileEnterEvent;)Landroidx/wear/tiles/EventBuilders$TileEnterEvent;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileEnterEvent#fromProto(androidx.wear.tiles.proto.EventProto.TileEnterEvent)>
pub fn[T : @AndroidxWearTilesProto.IsEventProto_TileEnterEvent] EventBuilders_TileEnterEvent::from_proto(
  proto : T,
) -> EventBuilders_TileEnterEvent {
  let value = m_event_builders_tile_enter_event__from_proto.invoke_static_obj_obj(
    proto.as_event_proto_tile_enter_event().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      EventBuilders_TileEnterEvent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => EventBuilders_TileEnterEvent::from_jobject(obj)
  }
}

///|
let m_event_builders_tile_enter_event__tile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileEnterEvent", b"getTileId", b"()I", false,
)

///|
/// Gets the instance ID of the tile, allocated when the tile instance is added to the carousel.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileEnterEvent#getTileId()>
pub fn EventBuilders_TileEnterEvent::tile_id(
  self : EventBuilders_TileEnterEvent,
) -> Int32 {
  let value = m_event_builders_tile_enter_event__tile_id.invoke_i32_0(self.0)
  value
}

///|
let m_event_builders_tile_enter_event__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileEnterEvent", b"toProto", b"()Landroidx/wear/tiles/proto/EventProto$TileEnterEvent;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileEnterEvent#toProto()>
pub fn EventBuilders_TileEnterEvent::to_proto(
  self : EventBuilders_TileEnterEvent,
) -> @AndroidxWearTilesProto.EventProto_TileEnterEvent {
  let value = m_event_builders_tile_enter_event__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearTilesProto.EventProto_TileEnterEvent::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearTilesProto.EventProto_TileEnterEvent::from_jobject(obj)
  }
}

///|
let m_event_builders_tile_enter_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileEnterEvent", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileEnterEvent#toString()>
pub fn EventBuilders_TileEnterEvent::to_string_(
  self : EventBuilders_TileEnterEvent,
) -> String {
  let value = m_event_builders_tile_enter_event__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] EventBuilders_TileEnterEvent::cast(
  obj : T,
) -> EventBuilders_TileEnterEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
