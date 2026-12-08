///|
/// Parameters used for the `WebViewCompat#navigate` API.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationParameters>
/// java: androidx.webkit.NavigationParameters
pub struct NavigationParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationParameters with fn from_jobject(
  obj,
) {
  NavigationParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationParameters with fn static_class_name() {
  Some(b"androidx/webkit/NavigationParameters")
}

///|
pub impl Eq for NavigationParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationParameters with Eq::{equal, not_equal}

///|
pub extend NavigationParameters with Hash::{hash_combine, hash}

///|
pub extend NavigationParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationParameters {
  fn as_navigation_parameters(Self) -> NavigationParameters
}

///|
pub impl IsNavigationParameters for NavigationParameters with fn as_navigation_parameters(
  self,
) {
  self
}

///|
pub extend NavigationParameters with IsNavigationParameters::{
  as_navigation_parameters,
}

///|
pub impl @JavaLang.IsObject for NavigationParameters with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationParameters with @JavaLang.IsObject::{as_object}

///|
let m_navigation_parameters__additional_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationParameters", b"getAdditionalHeaders", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationParameters#getAdditionalHeaders()>
pub fn NavigationParameters::additional_headers(
  self : NavigationParameters,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString] {
  let value = m_navigation_parameters__additional_headers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_navigation_parameters__should_replace_current_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationParameters", b"shouldReplaceCurrentEntry", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationParameters#shouldReplaceCurrentEntry()>
pub fn NavigationParameters::should_replace_current_entry(
  self : NavigationParameters,
) -> Bool {
  let value = m_navigation_parameters__should_replace_current_entry.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationParameters::cast(
  obj : T,
) -> NavigationParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
