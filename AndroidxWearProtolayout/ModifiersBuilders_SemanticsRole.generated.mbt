///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SemanticsRole>
/// java: androidx.wear.protolayout.ModifiersBuilders$SemanticsRole
pub struct ModifiersBuilders_SemanticsRole(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SemanticsRole with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SemanticsRole with fn from_jobject(
  obj,
) {
  ModifiersBuilders_SemanticsRole(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SemanticsRole with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$SemanticsRole")
}

///|
pub impl Eq for ModifiersBuilders_SemanticsRole with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_SemanticsRole with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_SemanticsRole with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_SemanticsRole with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_SemanticsRole with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_SemanticsRole with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_SemanticsRole with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_SemanticsRole with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_SemanticsRole",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_SemanticsRole with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_SemanticsRole {
  fn as_modifiers_builders_semantics_role(Self) -> ModifiersBuilders_SemanticsRole
}

///|
pub impl IsModifiersBuilders_SemanticsRole for ModifiersBuilders_SemanticsRole with fn as_modifiers_builders_semantics_role(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_SemanticsRole with IsModifiersBuilders_SemanticsRole::{
  as_modifiers_builders_semantics_role,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_SemanticsRole with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SemanticsRole with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ModifiersBuilders_SemanticsRole with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SemanticsRole with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_SemanticsRole::cast(
  obj : T,
) -> ModifiersBuilders_SemanticsRole? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.ModifiersBuilders$SemanticsRole.annotationType`.
pub fn ModifiersBuilders_SemanticsRole::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ModifiersBuilders_SemanticsRole raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/ModifiersBuilders$SemanticsRole"],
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
  ModifiersBuilders_SemanticsRole::from_jobject(__proxy)
}
