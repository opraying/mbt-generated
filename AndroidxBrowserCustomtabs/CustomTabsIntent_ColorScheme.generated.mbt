///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.ColorScheme>
/// java: androidx.browser.customtabs.CustomTabsIntent$ColorScheme
pub struct CustomTabsIntent_ColorScheme(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ColorScheme with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ColorScheme with fn from_jobject(
  obj,
) {
  CustomTabsIntent_ColorScheme(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ColorScheme with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsIntent$ColorScheme")
}

///|
pub impl Eq for CustomTabsIntent_ColorScheme with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsIntent_ColorScheme with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsIntent_ColorScheme with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsIntent_ColorScheme with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsIntent_ColorScheme with Eq::{equal, not_equal}

///|
pub extend CustomTabsIntent_ColorScheme with Hash::{hash_combine, hash}

///|
pub extend CustomTabsIntent_ColorScheme with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsIntent_ColorScheme with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsIntent_ColorScheme",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsIntent_ColorScheme with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsIntent_ColorScheme {
  fn as_custom_tabs_intent_color_scheme(Self) -> CustomTabsIntent_ColorScheme
}

///|
pub impl IsCustomTabsIntent_ColorScheme for CustomTabsIntent_ColorScheme with fn as_custom_tabs_intent_color_scheme(
  self,
) {
  self
}

///|
pub extend CustomTabsIntent_ColorScheme with IsCustomTabsIntent_ColorScheme::{
  as_custom_tabs_intent_color_scheme,
}

///|
pub impl @JavaLang.IsObject for CustomTabsIntent_ColorScheme with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ColorScheme with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsIntent_ColorScheme with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ColorScheme with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsIntent_ColorScheme::cast(
  obj : T,
) -> CustomTabsIntent_ColorScheme? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsIntent$ColorScheme.annotationType`.
pub fn CustomTabsIntent_ColorScheme::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsIntent_ColorScheme raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsIntent$ColorScheme"],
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
  CustomTabsIntent_ColorScheme::from_jobject(__proxy)
}
