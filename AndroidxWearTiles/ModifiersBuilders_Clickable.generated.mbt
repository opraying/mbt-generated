///|
/// A modifier for an element which can have associated Actions for click events.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Clickable>
/// java: androidx.wear.tiles.ModifiersBuilders$Clickable
pub struct ModifiersBuilders_Clickable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Clickable with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Clickable with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Clickable(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Clickable with fn static_class_name() {
  Some(b"androidx/wear/tiles/ModifiersBuilders$Clickable")
}

///|
pub impl Eq for ModifiersBuilders_Clickable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Clickable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Clickable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Clickable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Clickable with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Clickable with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Clickable with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Clickable with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Clickable",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Clickable with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Clickable {
  fn as_modifiers_builders_clickable(Self) -> ModifiersBuilders_Clickable
}

///|
pub impl IsModifiersBuilders_Clickable for ModifiersBuilders_Clickable with fn as_modifiers_builders_clickable(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Clickable with IsModifiersBuilders_Clickable::{
  as_modifiers_builders_clickable,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Clickable with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Clickable with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_clickable__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Clickable", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Clickable#getFingerprint()>
pub fn ModifiersBuilders_Clickable::fingerprint(
  self : ModifiersBuilders_Clickable,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_clickable__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_clickable__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Clickable", b"getId", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the ID associated with this action.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Clickable#getId()>
pub fn ModifiersBuilders_Clickable::id(
  self : ModifiersBuilders_Clickable,
) -> String {
  let value = m_modifiers_builders_clickable__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_modifiers_builders_clickable__on_click : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Clickable", b"getOnClick", b"()Landroidx/wear/tiles/ActionBuilders$Action;",
  false,
)

///|
/// Gets the action to perform when the element this modifier is attached to is clicked.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Clickable#getOnClick()>
pub fn ModifiersBuilders_Clickable::on_click(
  self : ModifiersBuilders_Clickable,
) -> ActionBuilders_Action? {
  let value = m_modifiers_builders_clickable__on_click.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ActionBuilders_Action::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_clickable__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Clickable", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$Clickable;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Clickable#toProto()>
pub fn ModifiersBuilders_Clickable::to_proto(
  self : ModifiersBuilders_Clickable,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_Clickable {
  let value = m_modifiers_builders_clickable__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_Clickable::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_Clickable::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Clickable::cast(
  obj : T,
) -> ModifiersBuilders_Clickable? {
  @JniRuntime.cast(obj.as_jobject())
}
