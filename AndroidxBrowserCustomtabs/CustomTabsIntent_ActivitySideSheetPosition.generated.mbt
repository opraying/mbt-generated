///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.ActivitySideSheetPosition>
/// java: androidx.browser.customtabs.CustomTabsIntent$ActivitySideSheetPosition
pub struct CustomTabsIntent_ActivitySideSheetPosition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ActivitySideSheetPosition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ActivitySideSheetPosition with fn from_jobject(
  obj,
) {
  CustomTabsIntent_ActivitySideSheetPosition(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ActivitySideSheetPosition with fn static_class_name() {
  Some(
    b"androidx/browser/customtabs/CustomTabsIntent$ActivitySideSheetPosition",
  )
}

///|
pub impl Eq for CustomTabsIntent_ActivitySideSheetPosition with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsIntent_ActivitySideSheetPosition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsIntent_ActivitySideSheetPosition with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsIntent_ActivitySideSheetPosition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsIntent_ActivitySideSheetPosition with Eq::{
  equal,
  not_equal,
}

///|
pub extend CustomTabsIntent_ActivitySideSheetPosition with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CustomTabsIntent_ActivitySideSheetPosition with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CustomTabsIntent_ActivitySideSheetPosition with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomTabsIntent_ActivitySideSheetPosition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsIntent_ActivitySideSheetPosition with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCustomTabsIntent_ActivitySideSheetPosition {
  fn as_custom_tabs_intent_activity_side_sheet_position(Self) -> CustomTabsIntent_ActivitySideSheetPosition
}

///|
pub impl IsCustomTabsIntent_ActivitySideSheetPosition for CustomTabsIntent_ActivitySideSheetPosition with fn as_custom_tabs_intent_activity_side_sheet_position(
  self,
) {
  self
}

///|
pub extend CustomTabsIntent_ActivitySideSheetPosition with IsCustomTabsIntent_ActivitySideSheetPosition::{
  as_custom_tabs_intent_activity_side_sheet_position,
}

///|
pub impl @JavaLang.IsObject for CustomTabsIntent_ActivitySideSheetPosition with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ActivitySideSheetPosition with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsIntent_ActivitySideSheetPosition with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ActivitySideSheetPosition with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsIntent_ActivitySideSheetPosition::cast(
  obj : T,
) -> CustomTabsIntent_ActivitySideSheetPosition? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsIntent$ActivitySideSheetPosition.annotationType`.
pub fn CustomTabsIntent_ActivitySideSheetPosition::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsIntent_ActivitySideSheetPosition raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/browser/customtabs/CustomTabsIntent$ActivitySideSheetPosition"],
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
  CustomTabsIntent_ActivitySideSheetPosition::from_jobject(__proxy)
}
