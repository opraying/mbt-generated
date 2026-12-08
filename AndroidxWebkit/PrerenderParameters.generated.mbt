///|
/// Parameters for customizing the prerender.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters>
/// java: androidx.webkit.PrerenderParameters
pub struct PrerenderParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrerenderParameters with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrerenderParameters with fn from_jobject(
  obj,
) {
  PrerenderParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrerenderParameters with fn static_class_name() {
  Some(b"androidx/webkit/PrerenderParameters")
}

///|
pub impl Eq for PrerenderParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrerenderParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrerenderParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrerenderParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrerenderParameters with Eq::{equal, not_equal}

///|
pub extend PrerenderParameters with Hash::{hash_combine, hash}

///|
pub extend PrerenderParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for PrerenderParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrerenderParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrerenderParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrerenderParameters {
  fn as_prerender_parameters(Self) -> PrerenderParameters
}

///|
pub impl IsPrerenderParameters for PrerenderParameters with fn as_prerender_parameters(
  self,
) {
  self
}

///|
pub extend PrerenderParameters with IsPrerenderParameters::{
  as_prerender_parameters,
}

///|
pub impl @JavaLang.IsObject for PrerenderParameters with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrerenderParameters with @JavaLang.IsObject::{as_object}

///|
let m_prerender_parameters__additional_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderParameters", b"getAdditionalHeaders", b"()Ljava/util/Map;",
  false,
)

///|
/// Returns the map of additional HTTP headers to be sent with the prerender request.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters#getAdditionalHeaders()>
pub fn PrerenderParameters::additional_headers(
  self : PrerenderParameters,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString] {
  let value = m_prerender_parameters__additional_headers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_prerender_parameters__expected_no_vary_search_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderParameters", b"getExpectedNoVarySearchData", b"()Landroidx/webkit/NoVarySearchHeader;",
  false,
)

///|
/// Returns the expected No-Vary-Search header data used to match subsequent navigations to this prerender.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters#getExpectedNoVarySearchData()>
pub fn PrerenderParameters::expected_no_vary_search_data(
  self : PrerenderParameters,
) -> NoVarySearchHeader? {
  let value = m_prerender_parameters__expected_no_vary_search_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(NoVarySearchHeader::from_jobject(obj))
  }
}

///|
let m_prerender_parameters__expected_no_vary_search_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderParameters", b"getExpectedNoVarySearchHeader", b"()Landroidx/webkit/NoVarySearchHeader;",
  false,
)

///|
/// Returns the expected No-Vary-Search header data used to match subsequent navigations to this prerender.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters#getExpectedNoVarySearchHeader()>
pub fn PrerenderParameters::expected_no_vary_search_header(
  self : PrerenderParameters,
) -> NoVarySearchHeader? {
  let value = m_prerender_parameters__expected_no_vary_search_header.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(NoVarySearchHeader::from_jobject(obj))
  }
}

///|
let m_prerender_parameters__variations_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderParameters", b"getVariationsId", b"()Ljava/lang/Integer;",
  false,
)

///|
/// Returns the variations ID associated with this prerender request, if any.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters#getVariationsId()>
pub fn PrerenderParameters::variations_id(
  self : PrerenderParameters,
) -> @JavaLang.Integer? {
  let value = m_prerender_parameters__variations_id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PrerenderParameters::cast(
  obj : T,
) -> PrerenderParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
