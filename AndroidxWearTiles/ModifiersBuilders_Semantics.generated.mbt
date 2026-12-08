///|
/// A modifier for an element which has accessibility semantics associated with it.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Semantics>
/// java: androidx.wear.tiles.ModifiersBuilders$Semantics
pub struct ModifiersBuilders_Semantics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Semantics with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Semantics with fn from_jobject(
  obj,
) {
  ModifiersBuilders_Semantics(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_Semantics with fn static_class_name() {
  Some(b"androidx/wear/tiles/ModifiersBuilders$Semantics")
}

///|
pub impl Eq for ModifiersBuilders_Semantics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_Semantics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_Semantics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_Semantics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_Semantics with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_Semantics with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_Semantics with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_Semantics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_Semantics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_Semantics with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_Semantics {
  fn as_modifiers_builders_semantics(Self) -> ModifiersBuilders_Semantics
}

///|
pub impl IsModifiersBuilders_Semantics for ModifiersBuilders_Semantics with fn as_modifiers_builders_semantics(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_Semantics with IsModifiersBuilders_Semantics::{
  as_modifiers_builders_semantics,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_Semantics with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_Semantics with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_semantics__content_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Semantics", b"getContentDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the content description associated with this element.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Semantics#getContentDescription()>
pub fn ModifiersBuilders_Semantics::content_description(
  self : ModifiersBuilders_Semantics,
) -> String {
  let value = m_modifiers_builders_semantics__content_description.invoke_string_0(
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
let m_modifiers_builders_semantics__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/ModifiersBuilders$Semantics", b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;",
  false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/ModifiersBuilders.Semantics#getFingerprint()>
pub fn ModifiersBuilders_Semantics::fingerprint(
  self : ModifiersBuilders_Semantics,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_semantics__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_Semantics::cast(
  obj : T,
) -> ModifiersBuilders_Semantics? {
  @JniRuntime.cast(obj.as_jobject())
}
