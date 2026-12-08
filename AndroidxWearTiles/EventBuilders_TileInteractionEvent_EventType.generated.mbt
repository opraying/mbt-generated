///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/EventBuilders.TileInteractionEvent.EventType>
/// java: androidx.wear.tiles.EventBuilders$TileInteractionEvent$EventType
pub struct EventBuilders_TileInteractionEvent_EventType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileInteractionEvent_EventType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileInteractionEvent_EventType with fn from_jobject(
  obj,
) {
  EventBuilders_TileInteractionEvent_EventType(obj)
}

///|
pub impl @JniRuntime.JavaObject for EventBuilders_TileInteractionEvent_EventType with fn static_class_name() {
  Some(b"androidx/wear/tiles/EventBuilders$TileInteractionEvent$EventType")
}

///|
pub impl Eq for EventBuilders_TileInteractionEvent_EventType with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for EventBuilders_TileInteractionEvent_EventType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EventBuilders_TileInteractionEvent_EventType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EventBuilders_TileInteractionEvent_EventType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EventBuilders_TileInteractionEvent_EventType with Eq::{
  equal,
  not_equal,
}

///|
pub extend EventBuilders_TileInteractionEvent_EventType with Hash::{
  hash_combine,
  hash,
}

///|
pub extend EventBuilders_TileInteractionEvent_EventType with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for EventBuilders_TileInteractionEvent_EventType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "EventBuilders_TileInteractionEvent_EventType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EventBuilders_TileInteractionEvent_EventType with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsEventBuilders_TileInteractionEvent_EventType {
  fn as_event_builders_tile_interaction_event_event_type(Self) -> EventBuilders_TileInteractionEvent_EventType
}

///|
pub impl IsEventBuilders_TileInteractionEvent_EventType for EventBuilders_TileInteractionEvent_EventType with fn as_event_builders_tile_interaction_event_event_type(
  self,
) {
  self
}

///|
pub extend EventBuilders_TileInteractionEvent_EventType with IsEventBuilders_TileInteractionEvent_EventType::{
  as_event_builders_tile_interaction_event_event_type,
}

///|
pub impl @JavaLang.IsObject for EventBuilders_TileInteractionEvent_EventType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EventBuilders_TileInteractionEvent_EventType with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for EventBuilders_TileInteractionEvent_EventType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend EventBuilders_TileInteractionEvent_EventType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] EventBuilders_TileInteractionEvent_EventType::cast(
  obj : T,
) -> EventBuilders_TileInteractionEvent_EventType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.tiles.EventBuilders$TileInteractionEvent$EventType.annotationType`.
pub fn EventBuilders_TileInteractionEvent_EventType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> EventBuilders_TileInteractionEvent_EventType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/tiles/EventBuilders$TileInteractionEvent$EventType"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  EventBuilders_TileInteractionEvent_EventType::from_jobject(__proxy)
}
