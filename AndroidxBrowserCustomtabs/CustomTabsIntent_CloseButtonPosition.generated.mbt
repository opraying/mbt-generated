///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.CloseButtonPosition>
/// java: androidx.browser.customtabs.CustomTabsIntent$CloseButtonPosition
pub struct CustomTabsIntent_CloseButtonPosition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_CloseButtonPosition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_CloseButtonPosition with fn from_jobject(
  obj,
) {
  CustomTabsIntent_CloseButtonPosition(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_CloseButtonPosition with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsIntent$CloseButtonPosition")
}

///|
pub impl Eq for CustomTabsIntent_CloseButtonPosition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsIntent_CloseButtonPosition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsIntent_CloseButtonPosition with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsIntent_CloseButtonPosition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsIntent_CloseButtonPosition with Eq::{equal, not_equal}

///|
pub extend CustomTabsIntent_CloseButtonPosition with Hash::{hash_combine, hash}

///|
pub extend CustomTabsIntent_CloseButtonPosition with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsIntent_CloseButtonPosition with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomTabsIntent_CloseButtonPosition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsIntent_CloseButtonPosition with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsIntent_CloseButtonPosition {
  fn as_custom_tabs_intent_close_button_position(Self) -> CustomTabsIntent_CloseButtonPosition
}

///|
pub impl IsCustomTabsIntent_CloseButtonPosition for CustomTabsIntent_CloseButtonPosition with fn as_custom_tabs_intent_close_button_position(
  self,
) {
  self
}

///|
pub extend CustomTabsIntent_CloseButtonPosition with IsCustomTabsIntent_CloseButtonPosition::{
  as_custom_tabs_intent_close_button_position,
}

///|
pub impl @JavaLang.IsObject for CustomTabsIntent_CloseButtonPosition with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_CloseButtonPosition with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsIntent_CloseButtonPosition with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_CloseButtonPosition with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsIntent_CloseButtonPosition::cast(
  obj : T,
) -> CustomTabsIntent_CloseButtonPosition? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsIntent$CloseButtonPosition.annotationType`.
pub fn CustomTabsIntent_CloseButtonPosition::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsIntent_CloseButtonPosition raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsIntent$CloseButtonPosition"],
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
  CustomTabsIntent_CloseButtonPosition::from_jobject(__proxy)
}
