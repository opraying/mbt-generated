///|
/// Builder for `TileInteractionEvent`
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent.Builder>
/// java: androidx.wear.tiles.EventBuilders$TileInteractionEvent$Builder
pub struct EventBuilders_TileInteractionEvent_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileInteractionEvent_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileInteractionEvent_Builder with fn from_jobject(
  obj,
) {
  EventBuilders_TileInteractionEvent_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileInteractionEvent_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/EventBuilders$TileInteractionEvent$Builder")
}

///|
pub impl Eq for EventBuilders_TileInteractionEvent_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for EventBuilders_TileInteractionEvent_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventBuilders_TileInteractionEvent_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventBuilders_TileInteractionEvent_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventBuilders_TileInteractionEvent_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend EventBuilders_TileInteractionEvent_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend EventBuilders_TileInteractionEvent_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for EventBuilders_TileInteractionEvent_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EventBuilders_TileInteractionEvent_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventBuilders_TileInteractionEvent_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsEventBuilders_TileInteractionEvent_Builder {
  fn as_event_builders_tile_interaction_event_builder(Self) -> EventBuilders_TileInteractionEvent_Builder
}

///|
pub impl IsEventBuilders_TileInteractionEvent_Builder for EventBuilders_TileInteractionEvent_Builder with fn as_event_builders_tile_interaction_event_builder(
  self,
) {
  self
}

///|
pub extend EventBuilders_TileInteractionEvent_Builder with IsEventBuilders_TileInteractionEvent_Builder::{
  as_event_builders_tile_interaction_event_builder,
}

///|
pub impl @JavaLang.IsObject for EventBuilders_TileInteractionEvent_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventBuilders_TileInteractionEvent_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_event_builders_tile_interaction_event_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileInteractionEvent$Builder", b"build", b"()Landroidx/wear/tiles/EventBuilders$TileInteractionEvent;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent.Builder#build()>
pub fn EventBuilders_TileInteractionEvent_Builder::build(
  self : EventBuilders_TileInteractionEvent_Builder,
) -> EventBuilders_TileInteractionEvent {
  let value = m_event_builders_tile_interaction_event_builder__build.invoke_obj_0(
    self.0,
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
let m_event_builders_tile_interaction_event_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileInteractionEvent$Builder", b"<init>", b"(II)V",
  false,
)

///|
/// A builder for `TileInteractionEvent`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent.Builder#Builder(int,%20int)>
pub fn EventBuilders_TileInteractionEvent_Builder::new(
  tile_id : Int32,
  event_type : Int32,
) -> EventBuilders_TileInteractionEvent_Builder {
  let args = m_event_builders_tile_interaction_event_builder__new.borrow_args(2)
  args.set_i32(0, tile_id)
  args.set_i32(1, event_type)
  let made = m_event_builders_tile_interaction_event_builder__new.invoke_new(
    args,
  )
  m_event_builders_tile_interaction_event_builder__new.release_args()
  match made {
    Some(obj) => EventBuilders_TileInteractionEvent_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EventBuilders_TileInteractionEvent_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_event_builders_tile_interaction_event_builder__set_timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileInteractionEvent$Builder", b"setTimestamp",
  b"(Ljava/time/Instant;)Landroidx/wear/tiles/EventBuilders$TileInteractionEvent$Builder;",
  false,
)

///|
/// Sets the timestamp of when the interaction was reported.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent.Builder#setTimestamp(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] EventBuilders_TileInteractionEvent_Builder::set_timestamp(
  self : EventBuilders_TileInteractionEvent_Builder,
  instant : T,
) -> EventBuilders_TileInteractionEvent_Builder {
  let value = m_event_builders_tile_interaction_event_builder__set_timestamp.invoke_obj_obj(
    self.0,
    instant.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      EventBuilders_TileInteractionEvent_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => EventBuilders_TileInteractionEvent_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EventBuilders_TileInteractionEvent_Builder::cast(
  obj : T,
) -> EventBuilders_TileInteractionEvent_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
