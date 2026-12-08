///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/navigation/NavigationBarView.ItemGravity>
/// java: com.google.android.material.navigation.NavigationBarView$ItemGravity
pub struct NavigationBarView_ItemGravity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_ItemGravity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_ItemGravity with fn from_jobject(
  obj,
) {
  NavigationBarView_ItemGravity(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationBarView_ItemGravity with fn static_class_name() {
  Some(b"com/google/android/material/navigation/NavigationBarView$ItemGravity")
}

///|
pub impl Eq for NavigationBarView_ItemGravity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationBarView_ItemGravity with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationBarView_ItemGravity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationBarView_ItemGravity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationBarView_ItemGravity with Eq::{equal, not_equal}

///|
pub extend NavigationBarView_ItemGravity with Hash::{hash_combine, hash}

///|
pub extend NavigationBarView_ItemGravity with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationBarView_ItemGravity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationBarView_ItemGravity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationBarView_ItemGravity with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationBarView_ItemGravity {
  fn as_navigation_bar_view_item_gravity(Self) -> NavigationBarView_ItemGravity
}

///|
pub impl IsNavigationBarView_ItemGravity for NavigationBarView_ItemGravity with fn as_navigation_bar_view_item_gravity(
  self,
) {
  self
}

///|
pub extend NavigationBarView_ItemGravity with IsNavigationBarView_ItemGravity::{
  as_navigation_bar_view_item_gravity,
}

///|
pub impl @JavaLang.IsObject for NavigationBarView_ItemGravity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationBarView_ItemGravity with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NavigationBarView_ItemGravity with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NavigationBarView_ItemGravity with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationBarView_ItemGravity::cast(
  obj : T,
) -> NavigationBarView_ItemGravity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.navigation.NavigationBarView$ItemGravity.annotationType`.
pub fn NavigationBarView_ItemGravity::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NavigationBarView_ItemGravity raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/navigation/NavigationBarView$ItemGravity"],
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
  NavigationBarView_ItemGravity::from_jobject(__proxy)
}
