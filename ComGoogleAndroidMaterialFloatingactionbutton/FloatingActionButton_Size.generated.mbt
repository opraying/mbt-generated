///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/floatingactionbutton/FloatingActionButton.Size>
/// java: com.google.android.material.floatingactionbutton.FloatingActionButton$Size
pub struct FloatingActionButton_Size(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton_Size with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton_Size with fn from_jobject(
  obj,
) {
  FloatingActionButton_Size(obj)
}

///|
pub impl @JniRuntime.JavaObject for FloatingActionButton_Size with fn static_class_name() {
  Some(
    b"com/google/android/material/floatingactionbutton/FloatingActionButton$Size",
  )
}

///|
pub impl Eq for FloatingActionButton_Size with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FloatingActionButton_Size with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FloatingActionButton_Size with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FloatingActionButton_Size with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FloatingActionButton_Size with Eq::{equal, not_equal}

///|
pub extend FloatingActionButton_Size with Hash::{hash_combine, hash}

///|
pub extend FloatingActionButton_Size with Show::{output, to_string}

///|
pub impl @debug.Debug for FloatingActionButton_Size with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FloatingActionButton_Size",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FloatingActionButton_Size with @debug.Debug::{to_repr}

///|
pub(open) trait IsFloatingActionButton_Size {
  fn as_floating_action_button_size(Self) -> FloatingActionButton_Size
}

///|
pub impl IsFloatingActionButton_Size for FloatingActionButton_Size with fn as_floating_action_button_size(
  self,
) {
  self
}

///|
pub extend FloatingActionButton_Size with IsFloatingActionButton_Size::{
  as_floating_action_button_size,
}

///|
pub impl @JavaLang.IsObject for FloatingActionButton_Size with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FloatingActionButton_Size with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for FloatingActionButton_Size with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend FloatingActionButton_Size with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] FloatingActionButton_Size::cast(
  obj : T,
) -> FloatingActionButton_Size? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.floatingactionbutton.FloatingActionButton$Size.annotationType`.
pub fn FloatingActionButton_Size::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> FloatingActionButton_Size raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/floatingactionbutton/FloatingActionButton$Size",
    ],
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
  FloatingActionButton_Size::from_jobject(__proxy)
}
