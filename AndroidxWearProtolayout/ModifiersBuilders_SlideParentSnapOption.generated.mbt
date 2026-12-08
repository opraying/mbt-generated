///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideParentSnapOption>
/// java: androidx.wear.protolayout.ModifiersBuilders$SlideParentSnapOption
pub struct ModifiersBuilders_SlideParentSnapOption(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideParentSnapOption with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideParentSnapOption with fn from_jobject(
  obj,
) {
  ModifiersBuilders_SlideParentSnapOption(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideParentSnapOption with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$SlideParentSnapOption")
}

///|
pub impl Eq for ModifiersBuilders_SlideParentSnapOption with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_SlideParentSnapOption with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_SlideParentSnapOption with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_SlideParentSnapOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_SlideParentSnapOption with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_SlideParentSnapOption with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_SlideParentSnapOption with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersBuilders_SlideParentSnapOption with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_SlideParentSnapOption",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_SlideParentSnapOption with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_SlideParentSnapOption {
  fn as_modifiers_builders_slide_parent_snap_option(Self) -> ModifiersBuilders_SlideParentSnapOption
}

///|
pub impl IsModifiersBuilders_SlideParentSnapOption for ModifiersBuilders_SlideParentSnapOption with fn as_modifiers_builders_slide_parent_snap_option(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_SlideParentSnapOption with IsModifiersBuilders_SlideParentSnapOption::{
  as_modifiers_builders_slide_parent_snap_option,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_SlideParentSnapOption with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideParentSnapOption with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ModifiersBuilders_SlideParentSnapOption with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideParentSnapOption with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_SlideParentSnapOption::cast(
  obj : T,
) -> ModifiersBuilders_SlideParentSnapOption? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.ModifiersBuilders$SlideParentSnapOption.annotationType`.
pub fn ModifiersBuilders_SlideParentSnapOption::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ModifiersBuilders_SlideParentSnapOption raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/ModifiersBuilders$SlideParentSnapOption"],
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
  ModifiersBuilders_SlideParentSnapOption::from_jobject(__proxy)
}
