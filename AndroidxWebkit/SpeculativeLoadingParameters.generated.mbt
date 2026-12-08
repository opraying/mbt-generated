///|
/// Parameters for customizing the prefetch.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters>
/// java: androidx.webkit.SpeculativeLoadingParameters
pub struct SpeculativeLoadingParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingParameters with fn from_jobject(
  obj,
) {
  SpeculativeLoadingParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingParameters with fn static_class_name() {
  Some(b"androidx/webkit/SpeculativeLoadingParameters")
}

///|
pub impl Eq for SpeculativeLoadingParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpeculativeLoadingParameters with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpeculativeLoadingParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpeculativeLoadingParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpeculativeLoadingParameters with Eq::{equal, not_equal}

///|
pub extend SpeculativeLoadingParameters with Hash::{hash_combine, hash}

///|
pub extend SpeculativeLoadingParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for SpeculativeLoadingParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SpeculativeLoadingParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpeculativeLoadingParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpeculativeLoadingParameters {
  fn as_speculative_loading_parameters(Self) -> SpeculativeLoadingParameters
}

///|
pub impl IsSpeculativeLoadingParameters for SpeculativeLoadingParameters with fn as_speculative_loading_parameters(
  self,
) {
  self
}

///|
pub extend SpeculativeLoadingParameters with IsSpeculativeLoadingParameters::{
  as_speculative_loading_parameters,
}

///|
pub impl @JavaLang.IsObject for SpeculativeLoadingParameters with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpeculativeLoadingParameters with @JavaLang.IsObject::{as_object}

///|
let m_speculative_loading_parameters__additional_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters", b"getAdditionalHeaders", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters#getAdditionalHeaders()>
pub fn SpeculativeLoadingParameters::additional_headers(
  self : SpeculativeLoadingParameters,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString] {
  let value = m_speculative_loading_parameters__additional_headers.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_speculative_loading_parameters__expected_no_vary_search_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters", b"getExpectedNoVarySearchData",
  b"()Landroidx/webkit/NoVarySearchHeader;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters#getExpectedNoVarySearchData()>
pub fn SpeculativeLoadingParameters::expected_no_vary_search_data(
  self : SpeculativeLoadingParameters,
) -> NoVarySearchHeader? {
  let value = m_speculative_loading_parameters__expected_no_vary_search_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(NoVarySearchHeader::from_jobject(obj))
  }
}

///|
let m_speculative_loading_parameters__is_java_script_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters", b"isJavaScriptEnabled", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters#isJavaScriptEnabled()>
pub fn SpeculativeLoadingParameters::is_java_script_enabled(
  self : SpeculativeLoadingParameters,
) -> Bool {
  let value = m_speculative_loading_parameters__is_java_script_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_speculative_loading_parameters__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters", b"<init>", b"(Landroidx/webkit/PrefetchParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters#SpeculativeLoadingParameters(androidx.webkit.PrefetchParameters)>
pub fn[T : IsPrefetchParameters] SpeculativeLoadingParameters::new(
  prefetch_parameters : T,
) -> SpeculativeLoadingParameters {
  let made = m_speculative_loading_parameters__new.invoke_new_obj(
    prefetch_parameters.as_prefetch_parameters().as_jobject(),
  )
  match made {
    Some(obj) => SpeculativeLoadingParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_speculative_loading_parameters__new_prerender_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters", b"<init>", b"(Landroidx/webkit/PrerenderParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters#SpeculativeLoadingParameters(androidx.webkit.PrerenderParameters)>
pub fn[T : IsPrerenderParameters] SpeculativeLoadingParameters::new_prerender_parameters(
  prerender_parameters : T,
) -> SpeculativeLoadingParameters {
  let made = m_speculative_loading_parameters__new_prerender_parameters.invoke_new_obj(
    prerender_parameters.as_prerender_parameters().as_jobject(),
  )
  match made {
    Some(obj) => SpeculativeLoadingParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_speculative_loading_parameters__variations_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters", b"getVariationsId", b"()Ljava/lang/Integer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters#getVariationsId()>
pub fn SpeculativeLoadingParameters::variations_id(
  self : SpeculativeLoadingParameters,
) -> @JavaLang.Integer? {
  let value = m_speculative_loading_parameters__variations_id.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SpeculativeLoadingParameters::cast(
  obj : T,
) -> SpeculativeLoadingParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
