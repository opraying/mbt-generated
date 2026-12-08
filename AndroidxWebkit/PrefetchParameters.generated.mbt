///|
/// Parameters for customizing the prefetch.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters>
/// java: androidx.webkit.PrefetchParameters
pub struct PrefetchParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrefetchParameters with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrefetchParameters with fn from_jobject(obj) {
  PrefetchParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrefetchParameters with fn static_class_name() {
  Some(b"androidx/webkit/PrefetchParameters")
}

///|
pub impl Eq for PrefetchParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrefetchParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrefetchParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrefetchParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrefetchParameters with Eq::{equal, not_equal}

///|
pub extend PrefetchParameters with Hash::{hash_combine, hash}

///|
pub extend PrefetchParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for PrefetchParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrefetchParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrefetchParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrefetchParameters {
  fn as_prefetch_parameters(Self) -> PrefetchParameters
}

///|
pub impl IsPrefetchParameters for PrefetchParameters with fn as_prefetch_parameters(
  self,
) {
  self
}

///|
pub extend PrefetchParameters with IsPrefetchParameters::{
  as_prefetch_parameters,
}

///|
pub impl @JavaLang.IsObject for PrefetchParameters with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrefetchParameters with @JavaLang.IsObject::{as_object}

///|
let m_prefetch_parameters__additional_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters", b"getAdditionalHeaders", b"()Ljava/util/Map;",
  false,
)

///|
/// Returns the map of additional HTTP headers to be sent with the prefetch request.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters#getAdditionalHeaders()>
pub fn PrefetchParameters::additional_headers(
  self : PrefetchParameters,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString] {
  let value = m_prefetch_parameters__additional_headers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_prefetch_parameters__expected_no_vary_search_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters", b"getExpectedNoVarySearchData", b"()Landroidx/webkit/NoVarySearchHeader;",
  false,
)

///|
/// Returns the expected No-Vary-Search header data used to match subsequent navigations to this prefetch.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters#getExpectedNoVarySearchData()>
pub fn PrefetchParameters::expected_no_vary_search_data(
  self : PrefetchParameters,
) -> NoVarySearchHeader? {
  let value = m_prefetch_parameters__expected_no_vary_search_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(NoVarySearchHeader::from_jobject(obj))
  }
}

///|
let m_prefetch_parameters__expected_no_vary_search_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters", b"getExpectedNoVarySearchHeader", b"()Landroidx/webkit/NoVarySearchHeader;",
  false,
)

///|
/// Returns the expected No-Vary-Search header data used to match subsequent navigations to this prefetch.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters#getExpectedNoVarySearchHeader()>
pub fn PrefetchParameters::expected_no_vary_search_header(
  self : PrefetchParameters,
) -> NoVarySearchHeader? {
  let value = m_prefetch_parameters__expected_no_vary_search_header.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(NoVarySearchHeader::from_jobject(obj))
  }
}

///|
let m_prefetch_parameters__is_java_script_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters", b"isJavaScriptEnabled", b"()Z", false,
)

///|
/// Returns whether JavaScript is enabled for the prefetch, which influences the sending of client hints.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters#isJavaScriptEnabled()>
pub fn PrefetchParameters::is_java_script_enabled(
  self : PrefetchParameters,
) -> Bool {
  let value = m_prefetch_parameters__is_java_script_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_prefetch_parameters__should_send_client_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters", b"getShouldSendClientHints", b"()Z", false,
)

///|
/// Returns whether the prefetch request will include client hints.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters#getShouldSendClientHints()>
pub fn PrefetchParameters::should_send_client_hints(
  self : PrefetchParameters,
) -> Bool {
  let value = m_prefetch_parameters__should_send_client_hints.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_prefetch_parameters__variations_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters", b"getVariationsId", b"()Ljava/lang/Integer;",
  false,
)

///|
/// Returns the variations ID associated with this prefetch request, if any.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters#getVariationsId()>
pub fn PrefetchParameters::variations_id(
  self : PrefetchParameters,
) -> @JavaLang.Integer? {
  let value = m_prefetch_parameters__variations_id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PrefetchParameters::cast(
  obj : T,
) -> PrefetchParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
