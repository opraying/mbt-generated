///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/ActionBar.NavigationMode>
/// java: androidx.appcompat.app.ActionBar$NavigationMode
pub struct ActionBar_NavigationMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionBar_NavigationMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionBar_NavigationMode with fn from_jobject(
  obj,
) {
  ActionBar_NavigationMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionBar_NavigationMode with fn static_class_name() {
  Some(b"androidx/appcompat/app/ActionBar$NavigationMode")
}

///|
pub impl Eq for ActionBar_NavigationMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionBar_NavigationMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionBar_NavigationMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionBar_NavigationMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionBar_NavigationMode with Eq::{equal, not_equal}

///|
pub extend ActionBar_NavigationMode with Hash::{hash_combine, hash}

///|
pub extend ActionBar_NavigationMode with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionBar_NavigationMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionBar_NavigationMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionBar_NavigationMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionBar_NavigationMode {
  fn as_action_bar_navigation_mode(Self) -> ActionBar_NavigationMode
}

///|
pub impl IsActionBar_NavigationMode for ActionBar_NavigationMode with fn as_action_bar_navigation_mode(
  self,
) {
  self
}

///|
pub extend ActionBar_NavigationMode with IsActionBar_NavigationMode::{
  as_action_bar_navigation_mode,
}

///|
pub impl @JavaLang.IsObject for ActionBar_NavigationMode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActionBar_NavigationMode with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ActionBar_NavigationMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ActionBar_NavigationMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ActionBar_NavigationMode::cast(
  obj : T,
) -> ActionBar_NavigationMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.app.ActionBar$NavigationMode.annotationType`.
pub fn ActionBar_NavigationMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ActionBar_NavigationMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/app/ActionBar$NavigationMode"],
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
  ActionBar_NavigationMode::from_jobject(__proxy)
}
