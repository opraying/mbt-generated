///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.DisplayOptions>
/// java: androidx.appcompat.app.ActionBar$DisplayOptions
pub struct ActionBar_DisplayOptions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBar_DisplayOptions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBar_DisplayOptions with fn from_jobject(
  obj,
) {
  ActionBar_DisplayOptions(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBar_DisplayOptions with fn static_class_name() {
  Some(b"androidx/appcompat/app/ActionBar$DisplayOptions")
}

///|
pub impl Eq for ActionBar_DisplayOptions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBar_DisplayOptions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBar_DisplayOptions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBar_DisplayOptions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBar_DisplayOptions with Eq::{equal, not_equal}

///|
pub extend ActionBar_DisplayOptions with Hash::{hash_combine, hash}

///|
pub extend ActionBar_DisplayOptions with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBar_DisplayOptions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBar_DisplayOptions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBar_DisplayOptions with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBar_DisplayOptions {
  fn as_action_bar_display_options(Self) -> ActionBar_DisplayOptions
}

///|
pub impl IsActionBar_DisplayOptions for ActionBar_DisplayOptions with fn as_action_bar_display_options(
  self,
) {
  self
}

///|
pub extend ActionBar_DisplayOptions with IsActionBar_DisplayOptions::{
  as_action_bar_display_options,
}

///|
pub impl @JavaLang.IsObject for ActionBar_DisplayOptions with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBar_DisplayOptions with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ActionBar_DisplayOptions with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ActionBar_DisplayOptions with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBar_DisplayOptions::cast(
  obj : T,
) -> ActionBar_DisplayOptions? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.app.ActionBar$DisplayOptions.annotationType`.
pub fn ActionBar_DisplayOptions::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ActionBar_DisplayOptions raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/app/ActionBar$DisplayOptions"],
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
  ActionBar_DisplayOptions::from_jobject(__proxy)
}
