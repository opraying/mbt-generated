///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent.ActivitySideSheetRoundedCornersPosition>
/// java: androidx.browser.customtabs.CustomTabsIntent$ActivitySideSheetRoundedCornersPosition
pub struct CustomTabsIntent_ActivitySideSheetRoundedCornersPosition(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with fn from_jobject(
  obj,
) {
  CustomTabsIntent_ActivitySideSheetRoundedCornersPosition(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with fn static_class_name() {
  Some(
    b"androidx/browser/customtabs/CustomTabsIntent$ActivitySideSheetRoundedCornersPosition",
  )
}

///|
pub impl Eq for CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with Eq::{
  equal,
  not_equal,
}

///|
pub extend CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with Hash::{
  hash_combine,
  hash,
}

///|
pub extend CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CustomTabsIntent_ActivitySideSheetRoundedCornersPosition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsCustomTabsIntent_ActivitySideSheetRoundedCornersPosition {
  fn as_custom_tabs_intent_activity_side_sheet_rounded_corners_position(Self) -> CustomTabsIntent_ActivitySideSheetRoundedCornersPosition
}

///|
pub impl IsCustomTabsIntent_ActivitySideSheetRoundedCornersPosition for CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with fn as_custom_tabs_intent_activity_side_sheet_rounded_corners_position(
  self,
) {
  self
}

///|
pub extend CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with IsCustomTabsIntent_ActivitySideSheetRoundedCornersPosition::{
  as_custom_tabs_intent_activity_side_sheet_rounded_corners_position,
}

///|
pub impl @JavaLang.IsObject for CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent_ActivitySideSheetRoundedCornersPosition with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsIntent_ActivitySideSheetRoundedCornersPosition::cast(
  obj : T,
) -> CustomTabsIntent_ActivitySideSheetRoundedCornersPosition? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.browser.customtabs.CustomTabsIntent$ActivitySideSheetRoundedCornersPosition.annotationType`.
pub fn CustomTabsIntent_ActivitySideSheetRoundedCornersPosition::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> CustomTabsIntent_ActivitySideSheetRoundedCornersPosition raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/browser/customtabs/CustomTabsIntent$ActivitySideSheetRoundedCornersPosition",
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
  CustomTabsIntent_ActivitySideSheetRoundedCornersPosition::from_jobject(
    __proxy,
  )
}
