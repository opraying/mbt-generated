///|
/// A simple tuple that holds parameter-value pairs.
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.ParameterValuePair>
/// java: android.net.UrlQuerySanitizer$ParameterValuePair
pub struct UrlQuerySanitizer_ParameterValuePair(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer_ParameterValuePair with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer_ParameterValuePair with fn from_jobject(
  obj,
) {
  UrlQuerySanitizer_ParameterValuePair(obj)
}

///|
pub impl @JniRuntime.JavaObject for UrlQuerySanitizer_ParameterValuePair with fn static_class_name() {
  Some(b"android/net/UrlQuerySanitizer$ParameterValuePair")
}

///|
pub impl Eq for UrlQuerySanitizer_ParameterValuePair with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UrlQuerySanitizer_ParameterValuePair with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UrlQuerySanitizer_ParameterValuePair with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UrlQuerySanitizer_ParameterValuePair with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UrlQuerySanitizer_ParameterValuePair with Eq::{equal, not_equal}

///|
pub extend UrlQuerySanitizer_ParameterValuePair with Hash::{hash_combine, hash}

///|
pub extend UrlQuerySanitizer_ParameterValuePair with Show::{output, to_string}

///|
pub impl @debug.Debug for UrlQuerySanitizer_ParameterValuePair with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UrlQuerySanitizer_ParameterValuePair",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UrlQuerySanitizer_ParameterValuePair with @debug.Debug::{to_repr}

///|
pub(open) trait IsUrlQuerySanitizer_ParameterValuePair {
  fn as_url_query_sanitizer_parameter_value_pair(Self) -> UrlQuerySanitizer_ParameterValuePair
}

///|
pub impl IsUrlQuerySanitizer_ParameterValuePair for UrlQuerySanitizer_ParameterValuePair with fn as_url_query_sanitizer_parameter_value_pair(
  self,
) {
  self
}

///|
pub extend UrlQuerySanitizer_ParameterValuePair with IsUrlQuerySanitizer_ParameterValuePair::{
  as_url_query_sanitizer_parameter_value_pair,
}

///|
pub impl @JavaLang.IsObject for UrlQuerySanitizer_ParameterValuePair with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UrlQuerySanitizer_ParameterValuePair with @JavaLang.IsObject::{
  as_object,
}

///|
let f_url_query_sanitizer_parameter_value_pair__m_parameter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/UrlQuerySanitizer$ParameterValuePair", b"mParameter", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.ParameterValuePair#mParameter>
pub fn UrlQuerySanitizer_ParameterValuePair::get_m_parameter(
  self : UrlQuerySanitizer_ParameterValuePair,
) -> String? {
  match
    f_url_query_sanitizer_parameter_value_pair__m_parameter.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn UrlQuerySanitizer_ParameterValuePair::set_m_parameter(
  self : UrlQuerySanitizer_ParameterValuePair,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_url_query_sanitizer_parameter_value_pair__m_parameter.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let f_url_query_sanitizer_parameter_value_pair__m_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/UrlQuerySanitizer$ParameterValuePair", b"mValue", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.ParameterValuePair#mValue>
pub fn UrlQuerySanitizer_ParameterValuePair::get_m_value(
  self : UrlQuerySanitizer_ParameterValuePair,
) -> String? {
  match f_url_query_sanitizer_parameter_value_pair__m_value.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn UrlQuerySanitizer_ParameterValuePair::set_m_value(
  self : UrlQuerySanitizer_ParameterValuePair,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_url_query_sanitizer_parameter_value_pair__m_value.set_obj(
    self.0,
    Some(held),
  )
  @JniRuntime.keepalive(held)
}

///|
let m_url_query_sanitizer_parameter_value_pair__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/UrlQuerySanitizer$ParameterValuePair", b"<init>", b"(Landroid/net/UrlQuerySanitizer;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/UrlQuerySanitizer.ParameterValuePair#ParameterValuePair(android.net.UrlQuerySanitizer,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsUrlQuerySanitizer] UrlQuerySanitizer_ParameterValuePair::new(
  arg0 : T,
  parameter : String,
  value : String,
) -> UrlQuerySanitizer_ParameterValuePair {
  let args = m_url_query_sanitizer_parameter_value_pair__new.borrow_args(3)
  let held0 = arg0.as_url_query_sanitizer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, parameter)
  args.set_string(2, value)
  let made = m_url_query_sanitizer_parameter_value_pair__new.invoke_new(args)
  args.drop_locals()
  m_url_query_sanitizer_parameter_value_pair__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => UrlQuerySanitizer_ParameterValuePair::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UrlQuerySanitizer_ParameterValuePair::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UrlQuerySanitizer_ParameterValuePair::cast(
  obj : T,
) -> UrlQuerySanitizer_ParameterValuePair? {
  @JniRuntime.cast(obj.as_jobject())
}
