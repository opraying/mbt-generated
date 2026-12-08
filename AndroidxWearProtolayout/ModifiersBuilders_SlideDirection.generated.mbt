///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideDirection>
/// java: androidx.wear.protolayout.ModifiersBuilders$SlideDirection
pub struct ModifiersBuilders_SlideDirection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideDirection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideDirection with fn from_jobject(
  obj,
) {
  ModifiersBuilders_SlideDirection(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideDirection with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$SlideDirection")
}

///|
pub impl Eq for ModifiersBuilders_SlideDirection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_SlideDirection with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_SlideDirection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_SlideDirection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_SlideDirection with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_SlideDirection with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_SlideDirection with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_SlideDirection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_SlideDirection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_SlideDirection with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_SlideDirection {
  fn as_modifiers_builders_slide_direction(Self) -> ModifiersBuilders_SlideDirection
}

///|
pub impl IsModifiersBuilders_SlideDirection for ModifiersBuilders_SlideDirection with fn as_modifiers_builders_slide_direction(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_SlideDirection with IsModifiersBuilders_SlideDirection::{
  as_modifiers_builders_slide_direction,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_SlideDirection with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideDirection with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ModifiersBuilders_SlideDirection with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideDirection with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_SlideDirection::cast(
  obj : T,
) -> ModifiersBuilders_SlideDirection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.ModifiersBuilders$SlideDirection.annotationType`.
pub fn ModifiersBuilders_SlideDirection::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ModifiersBuilders_SlideDirection raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/ModifiersBuilders$SlideDirection"],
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
  ModifiersBuilders_SlideDirection::from_jobject(__proxy)
}
