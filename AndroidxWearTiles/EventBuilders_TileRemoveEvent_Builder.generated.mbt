///|
/// Builder for `TileRemoveEvent`
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileRemoveEvent.Builder>
/// java: androidx.wear.tiles.EventBuilders$TileRemoveEvent$Builder
pub struct EventBuilders_TileRemoveEvent_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileRemoveEvent_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileRemoveEvent_Builder with fn from_jobject(
  obj,
) {
  EventBuilders_TileRemoveEvent_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileRemoveEvent_Builder with fn static_class_name() {
  Some(b"androidx/wear/tiles/EventBuilders$TileRemoveEvent$Builder")
}

///|
pub impl Eq for EventBuilders_TileRemoveEvent_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EventBuilders_TileRemoveEvent_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventBuilders_TileRemoveEvent_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventBuilders_TileRemoveEvent_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventBuilders_TileRemoveEvent_Builder with Eq::{equal, not_equal}

///|
pub extend EventBuilders_TileRemoveEvent_Builder with Hash::{hash_combine, hash}

///|
pub extend EventBuilders_TileRemoveEvent_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for EventBuilders_TileRemoveEvent_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EventBuilders_TileRemoveEvent_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventBuilders_TileRemoveEvent_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsEventBuilders_TileRemoveEvent_Builder {
  fn as_event_builders_tile_remove_event_builder(Self) -> EventBuilders_TileRemoveEvent_Builder
}

///|
pub impl IsEventBuilders_TileRemoveEvent_Builder for EventBuilders_TileRemoveEvent_Builder with fn as_event_builders_tile_remove_event_builder(
  self,
) {
  self
}

///|
pub extend EventBuilders_TileRemoveEvent_Builder with IsEventBuilders_TileRemoveEvent_Builder::{
  as_event_builders_tile_remove_event_builder,
}

///|
pub impl @JavaLang.IsObject for EventBuilders_TileRemoveEvent_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventBuilders_TileRemoveEvent_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_event_builders_tile_remove_event_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileRemoveEvent$Builder", b"build", b"()Landroidx/wear/tiles/EventBuilders$TileRemoveEvent;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileRemoveEvent.Builder#build()>
pub fn EventBuilders_TileRemoveEvent_Builder::build(
  self : EventBuilders_TileRemoveEvent_Builder,
) -> EventBuilders_TileRemoveEvent {
  let value = m_event_builders_tile_remove_event_builder__build.invoke_obj_0(
    self.0,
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
let m_event_builders_tile_remove_event_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileRemoveEvent$Builder", b"<init>", b"()V",
  false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileRemoveEvent.Builder#Builder()>
pub fn EventBuilders_TileRemoveEvent_Builder::new() -> EventBuilders_TileRemoveEvent_Builder {
  let made = m_event_builders_tile_remove_event_builder__new.invoke_new_0()
  match made {
    Some(obj) => EventBuilders_TileRemoveEvent_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EventBuilders_TileRemoveEvent_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_event_builders_tile_remove_event_builder__set_tile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/EventBuilders$TileRemoveEvent$Builder", b"setTileId", b"(I)Landroidx/wear/tiles/EventBuilders$TileRemoveEvent$Builder;",
  false,
)

///|
/// Sets instance ID of the removed tile, allocated when the tile instance was added to the carousel.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileRemoveEvent.Builder#setTileId(int)>
pub fn EventBuilders_TileRemoveEvent_Builder::set_tile_id(
  self : EventBuilders_TileRemoveEvent_Builder,
  tile_id : Int32,
) -> EventBuilders_TileRemoveEvent_Builder {
  let value = m_event_builders_tile_remove_event_builder__set_tile_id.invoke_obj_i32(
    self.0,
    tile_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      EventBuilders_TileRemoveEvent_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => EventBuilders_TileRemoveEvent_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EventBuilders_TileRemoveEvent_Builder::cast(
  obj : T,
) -> EventBuilders_TileRemoveEvent_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
