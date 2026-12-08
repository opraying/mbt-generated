///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.ActivitySideSheetDecorationType>
/// java: androidx.browser.customtabs.CustomTabsIntent$ActivitySideSheetDecorationType
pub struct CustomTabsIntent_ActivitySideSheetDecorationType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ActivitySideSheetDecorationType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ActivitySideSheetDecorationType with fn from_jobject(
  obj,
) {
  CustomTabsIntent_ActivitySideSheetDecorationType(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ActivitySideSheetDecorationType with fn static_class_name() {
  Some(
    b"androidx/browser/customtabs/CustomTabsIntent$ActivitySideSheetDecorationType",
  )
}

///|
pub impl Eq for CustomTabsIntent_ActivitySideSheetDecorationType with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsIntent_ActivitySideSheetDecorationType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsIntent_ActivitySideSheetDecorationType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsIntent_ActivitySideSheetDecorationType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsIntent_ActivitySideSheetDecorationType with Eq::{
  equal,
  not_equal,
}

///|
pub extend CustomTabsIntent_ActivitySideSheetDecorationType with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CustomTabsIntent_ActivitySideSheetDecorationType with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CustomTabsIntent_ActivitySideSheetDecorationType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomTabsIntent_ActivitySideSheetDecorationType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsIntent_ActivitySideSheetDecorationType with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCustomTabsIntent_ActivitySideSheetDecorationType {
  fn as_custom_tabs_intent_activity_side_sheet_decoration_type(Self) -> CustomTabsIntent_ActivitySideSheetDecorationType
}

///|
pub impl IsCustomTabsIntent_ActivitySideSheetDecorationType for CustomTabsIntent_ActivitySideSheetDecorationType with fn as_custom_tabs_intent_activity_side_sheet_decoration_type(
  self,
) {
  self
}

///|
pub extend CustomTabsIntent_ActivitySideSheetDecorationType with IsCustomTabsIntent_ActivitySideSheetDecorationType::{
  as_custom_tabs_intent_activity_side_sheet_decoration_type,
}

///|
pub impl @JavaLang.IsObject for CustomTabsIntent_ActivitySideSheetDecorationType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ActivitySideSheetDecorationType with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsIntent_ActivitySideSheetDecorationType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ActivitySideSheetDecorationType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsIntent_ActivitySideSheetDecorationType::cast(
  obj : T,
) -> CustomTabsIntent_ActivitySideSheetDecorationType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsIntent$ActivitySideSheetDecorationType.annotationType`.
pub fn CustomTabsIntent_ActivitySideSheetDecorationType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsIntent_ActivitySideSheetDecorationType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/browser/customtabs/CustomTabsIntent$ActivitySideSheetDecorationType",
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
  CustomTabsIntent_ActivitySideSheetDecorationType::from_jobject(__proxy)
}
