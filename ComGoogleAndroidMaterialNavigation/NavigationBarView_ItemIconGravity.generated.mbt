///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarView.ItemIconGravity>
/// java: com.google.android.material.navigation.NavigationBarView$ItemIconGravity
pub struct NavigationBarView_ItemIconGravity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_ItemIconGravity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_ItemIconGravity with fn from_jobject(
  obj,
) {
  NavigationBarView_ItemIconGravity(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_ItemIconGravity with fn static_class_name() {
  Some(
    b"com/google/android/material/navigation/NavigationBarView$ItemIconGravity",
  )
}

///|
pub impl Eq for NavigationBarView_ItemIconGravity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationBarView_ItemIconGravity with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationBarView_ItemIconGravity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationBarView_ItemIconGravity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationBarView_ItemIconGravity with Eq::{equal, not_equal}

///|
pub extend NavigationBarView_ItemIconGravity with Hash::{hash_combine, hash}

///|
pub extend NavigationBarView_ItemIconGravity with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationBarView_ItemIconGravity with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NavigationBarView_ItemIconGravity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationBarView_ItemIconGravity with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationBarView_ItemIconGravity {
  fn as_navigation_bar_view_item_icon_gravity(Self) -> NavigationBarView_ItemIconGravity
}

///|
pub impl IsNavigationBarView_ItemIconGravity for NavigationBarView_ItemIconGravity with fn as_navigation_bar_view_item_icon_gravity(
  self,
) {
  self
}

///|
pub extend NavigationBarView_ItemIconGravity with IsNavigationBarView_ItemIconGravity::{
  as_navigation_bar_view_item_icon_gravity,
}

///|
pub impl @JavaLang.IsObject for NavigationBarView_ItemIconGravity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationBarView_ItemIconGravity with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NavigationBarView_ItemIconGravity with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NavigationBarView_ItemIconGravity with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationBarView_ItemIconGravity::cast(
  obj : T,
) -> NavigationBarView_ItemIconGravity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.navigation.NavigationBarView$ItemIconGravity.annotationType`.
pub fn NavigationBarView_ItemIconGravity::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NavigationBarView_ItemIconGravity raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"com/google/android/material/navigation/NavigationBarView$ItemIconGravity",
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
  NavigationBarView_ItemIconGravity::from_jobject(__proxy)
}
