///|
/// A Builder for `NavigationParameters`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationParameters.Builder>
/// java: androidx.webkit.NavigationParameters$Builder
pub struct NavigationParameters_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NavigationParameters_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NavigationParameters_Builder with fn from_jobject(
  obj,
) {
  NavigationParameters_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for NavigationParameters_Builder with fn static_class_name() {
  Some(b"androidx/webkit/NavigationParameters$Builder")
}

///|
pub impl Eq for NavigationParameters_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NavigationParameters_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NavigationParameters_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NavigationParameters_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NavigationParameters_Builder with Eq::{equal, not_equal}

///|
pub extend NavigationParameters_Builder with Hash::{hash_combine, hash}

///|
pub extend NavigationParameters_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for NavigationParameters_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NavigationParameters_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NavigationParameters_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNavigationParameters_Builder {
  fn as_navigation_parameters_builder(Self) -> NavigationParameters_Builder
}

///|
pub impl IsNavigationParameters_Builder for NavigationParameters_Builder with fn as_navigation_parameters_builder(
  self,
) {
  self
}

///|
pub extend NavigationParameters_Builder with IsNavigationParameters_Builder::{
  as_navigation_parameters_builder,
}

///|
pub impl @JavaLang.IsObject for NavigationParameters_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NavigationParameters_Builder with @JavaLang.IsObject::{as_object}

///|
let m_navigation_parameters_builder__add_additional_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationParameters$Builder", b"addAdditionalHeader", b"(Ljava/lang/String;Ljava/lang/String;)Landroidx/webkit/NavigationParameters$Builder;",
  false,
)

///|
/// Adds an additional HTTP header to the request.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationParameters.Builder#addAdditionalHeader(java.lang.String,%20java.lang.String)>
pub fn NavigationParameters_Builder::add_additional_header(
  self : NavigationParameters_Builder,
  key : String,
  value : String,
) -> NavigationParameters_Builder {
  let args = m_navigation_parameters_builder__add_additional_header.borrow_args(
    2,
  )
  args.set_string(0, key)
  args.set_string(1, value)
  let value = m_navigation_parameters_builder__add_additional_header.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_navigation_parameters_builder__add_additional_header.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigationParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigationParameters_Builder::from_jobject(obj)
  }
}

///|
let m_navigation_parameters_builder__add_additional_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationParameters$Builder", b"addAdditionalHeaders", b"(Ljava/util/Map;)Landroidx/webkit/NavigationParameters$Builder;",
  false,
)

///|
/// Adds multiple additional HTTP headers to the request, as if `NavigationParameters.Builder#addAdditionalHeader(String, String)` were called multiple times with each key-value pair of
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)Landroidx/webkit/NavigationParameters$Builder;
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationParameters.Builder#addAdditionalHeaders(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] NavigationParameters_Builder::add_additional_headers(
  self : NavigationParameters_Builder,
  additional_headers : T,
) -> NavigationParameters_Builder {
  let value = m_navigation_parameters_builder__add_additional_headers.invoke_obj_obj(
    self.0,
    additional_headers.as_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigationParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigationParameters_Builder::from_jobject(obj)
  }
}

///|
let m_navigation_parameters_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationParameters$Builder", b"build", b"()Landroidx/webkit/NavigationParameters;",
  false,
)

///|
/// Use to finish building the NavigationParameters.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationParameters.Builder#build()>
pub fn NavigationParameters_Builder::build(
  self : NavigationParameters_Builder,
) -> NavigationParameters {
  let value = m_navigation_parameters_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigationParameters::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigationParameters::from_jobject(obj)
  }
}

///|
let m_navigation_parameters_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationParameters$Builder", b"<init>", b"()V", false,
)

///|
/// Constructor for NavigationParameters builder which sets parameter defaults.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationParameters.Builder#Builder()>
pub fn NavigationParameters_Builder::new() -> NavigationParameters_Builder {
  let made = m_navigation_parameters_builder__new.invoke_new_0()
  match made {
    Some(obj) => NavigationParameters_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NavigationParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_navigation_parameters_builder__set_should_replace_current_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NavigationParameters$Builder", b"setShouldReplaceCurrentEntry",
  b"(Z)Landroidx/webkit/NavigationParameters$Builder;", false,
)

///|
/// If true, the navigation will replace the current entry in the WebView's history, meaning that the current entry will not be reachable through WebView#goBack.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NavigationParameters.Builder#setShouldReplaceCurrentEntry(boolean)>
pub fn NavigationParameters_Builder::set_should_replace_current_entry(
  self : NavigationParameters_Builder,
  should_replace_current_entry : Bool,
) -> NavigationParameters_Builder {
  let args = m_navigation_parameters_builder__set_should_replace_current_entry.borrow_args(
    1,
  )
  args.set_bool(0, should_replace_current_entry)
  let value = m_navigation_parameters_builder__set_should_replace_current_entry.invoke_obj(
    self.0,
    args,
  )
  m_navigation_parameters_builder__set_should_replace_current_entry.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NavigationParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NavigationParameters_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NavigationParameters_Builder::cast(
  obj : T,
) -> NavigationParameters_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
