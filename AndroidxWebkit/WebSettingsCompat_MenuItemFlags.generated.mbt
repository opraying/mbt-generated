///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat.MenuItemFlags>
/// java: androidx.webkit.WebSettingsCompat$MenuItemFlags
pub struct WebSettingsCompat_MenuItemFlags(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_MenuItemFlags with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_MenuItemFlags with fn from_jobject(
  obj,
) {
  WebSettingsCompat_MenuItemFlags(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_MenuItemFlags with fn static_class_name() {
  Some(b"androidx/webkit/WebSettingsCompat$MenuItemFlags")
}

///|
pub impl Eq for WebSettingsCompat_MenuItemFlags with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettingsCompat_MenuItemFlags with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettingsCompat_MenuItemFlags with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettingsCompat_MenuItemFlags with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettingsCompat_MenuItemFlags with Eq::{equal, not_equal}

///|
pub extend WebSettingsCompat_MenuItemFlags with Hash::{hash_combine, hash}

///|
pub extend WebSettingsCompat_MenuItemFlags with Show::{output, to_string}

///|
pub impl @debug.Debug for WebSettingsCompat_MenuItemFlags with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebSettingsCompat_MenuItemFlags",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebSettingsCompat_MenuItemFlags with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebSettingsCompat_MenuItemFlags {
  fn as_web_settings_compat_menu_item_flags(Self) -> WebSettingsCompat_MenuItemFlags
}

///|
pub impl IsWebSettingsCompat_MenuItemFlags for WebSettingsCompat_MenuItemFlags with fn as_web_settings_compat_menu_item_flags(
  self,
) {
  self
}

///|
pub extend WebSettingsCompat_MenuItemFlags with IsWebSettingsCompat_MenuItemFlags::{
  as_web_settings_compat_menu_item_flags,
}

///|
pub impl @JavaLang.IsObject for WebSettingsCompat_MenuItemFlags with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettingsCompat_MenuItemFlags with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebSettingsCompat_MenuItemFlags with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebSettingsCompat_MenuItemFlags with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettingsCompat_MenuItemFlags::cast(
  obj : T,
) -> WebSettingsCompat_MenuItemFlags? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebSettingsCompat$MenuItemFlags.annotationType`.
pub fn WebSettingsCompat_MenuItemFlags::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebSettingsCompat_MenuItemFlags raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebSettingsCompat$MenuItemFlags"],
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
  WebSettingsCompat_MenuItemFlags::from_jobject(__proxy)
}
