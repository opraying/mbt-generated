///|
/// `Modifiers` that can be used with ArcLayoutElements.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.ArcModifiers>
/// java: androidx.wear.tiles.ModifiersBuilders$ArcModifiers
pub struct ModifiersBuilders_ArcModifiers(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ArcModifiers with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ArcModifiers with fn from_jobject(
  obj,
) {
  ModifiersBuilders_ArcModifiers(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ArcModifiers with fn static_class_name() {
  Some(b"androidx/wear/tiles/ModifiersBuilders$ArcModifiers")
}

///|
pub impl Eq for ModifiersBuilders_ArcModifiers with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_ArcModifiers with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_ArcModifiers with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_ArcModifiers with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_ArcModifiers with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_ArcModifiers with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_ArcModifiers with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_ArcModifiers with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_ArcModifiers",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_ArcModifiers with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_ArcModifiers {
  fn as_modifiers_builders_arc_modifiers(Self) -> ModifiersBuilders_ArcModifiers
}

///|
pub impl IsModifiersBuilders_ArcModifiers for ModifiersBuilders_ArcModifiers with fn as_modifiers_builders_arc_modifiers(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_ArcModifiers with IsModifiersBuilders_ArcModifiers::{
  as_modifiers_builders_arc_modifiers,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_ArcModifiers with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_ArcModifiers with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_arc_modifiers__clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$ArcModifiers", b"getClickable", b"()Landroidx/wear/tiles/ModifiersBuilders$Clickable;",
  false,
)

///|
/// Gets allows its wrapped element to have actions associated with it, which will be executed when the element is tapped.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.ArcModifiers#getClickable()>
pub fn ModifiersBuilders_ArcModifiers::clickable(
  self : ModifiersBuilders_ArcModifiers,
) -> ModifiersBuilders_Clickable? {
  let value = m_modifiers_builders_arc_modifiers__clickable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Clickable::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_arc_modifiers__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$ArcModifiers", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.ArcModifiers#getFingerprint()>
pub fn ModifiersBuilders_ArcModifiers::fingerprint(
  self : ModifiersBuilders_ArcModifiers,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_arc_modifiers__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_arc_modifiers__semantics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$ArcModifiers", b"getSemantics", b"()Landroidx/wear/tiles/ModifiersBuilders$Semantics;",
  false,
)

///|
/// Gets adds metadata for the modified element, for example, screen reader content descriptions.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.ArcModifiers#getSemantics()>
pub fn ModifiersBuilders_ArcModifiers::semantics(
  self : ModifiersBuilders_ArcModifiers,
) -> ModifiersBuilders_Semantics? {
  let value = m_modifiers_builders_arc_modifiers__semantics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Semantics::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_arc_modifiers__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$ArcModifiers", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$ArcModifiers;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.ArcModifiers#toProto()>
pub fn ModifiersBuilders_ArcModifiers::to_proto(
  self : ModifiersBuilders_ArcModifiers,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_ArcModifiers {
  let value = m_modifiers_builders_arc_modifiers__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_ArcModifiers::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_ArcModifiers::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_ArcModifiers::cast(
  obj : T,
) -> ModifiersBuilders_ArcModifiers? {
  @JniRuntime.cast(obj.as_jobject())
}
