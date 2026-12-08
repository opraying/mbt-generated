///|
/// A builder class to use to construct the `SpeculativeLoadingParameters`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters.Builder>
/// java: androidx.webkit.SpeculativeLoadingParameters$Builder
pub struct SpeculativeLoadingParameters_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingParameters_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingParameters_Builder with fn from_jobject(
  obj,
) {
  SpeculativeLoadingParameters_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpeculativeLoadingParameters_Builder with fn static_class_name() {
  Some(b"androidx/webkit/SpeculativeLoadingParameters$Builder")
}

///|
pub impl Eq for SpeculativeLoadingParameters_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpeculativeLoadingParameters_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpeculativeLoadingParameters_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpeculativeLoadingParameters_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpeculativeLoadingParameters_Builder with Eq::{equal, not_equal}

///|
pub extend SpeculativeLoadingParameters_Builder with Hash::{hash_combine, hash}

///|
pub extend SpeculativeLoadingParameters_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for SpeculativeLoadingParameters_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SpeculativeLoadingParameters_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpeculativeLoadingParameters_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpeculativeLoadingParameters_Builder {
  fn as_speculative_loading_parameters_builder(Self) -> SpeculativeLoadingParameters_Builder
}

///|
pub impl IsSpeculativeLoadingParameters_Builder for SpeculativeLoadingParameters_Builder with fn as_speculative_loading_parameters_builder(
  self,
) {
  self
}

///|
pub extend SpeculativeLoadingParameters_Builder with IsSpeculativeLoadingParameters_Builder::{
  as_speculative_loading_parameters_builder,
}

///|
pub impl @JavaLang.IsObject for SpeculativeLoadingParameters_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpeculativeLoadingParameters_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_speculative_loading_parameters_builder__add_additional_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters$Builder", b"addAdditionalHeader",
  b"(Ljava/lang/String;Ljava/lang/String;)Landroidx/webkit/SpeculativeLoadingParameters$Builder;",
  false,
)

///|
/// Sets the header value for the given key.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters.Builder#addAdditionalHeader(java.lang.String,%20java.lang.String)>
pub fn SpeculativeLoadingParameters_Builder::add_additional_header(
  self : SpeculativeLoadingParameters_Builder,
  key : String,
  value : String,
) -> SpeculativeLoadingParameters_Builder {
  let args = m_speculative_loading_parameters_builder__add_additional_header.borrow_args(
    2,
  )
  args.set_string(0, key)
  args.set_string(1, value)
  let value = m_speculative_loading_parameters_builder__add_additional_header.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_speculative_loading_parameters_builder__add_additional_header.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpeculativeLoadingParameters_Builder::from_jobject(obj)
  }
}

///|
let m_speculative_loading_parameters_builder__add_additional_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters$Builder", b"addAdditionalHeaders",
  b"(Ljava/util/Map;)Landroidx/webkit/SpeculativeLoadingParameters$Builder;", false,
)

///|
/// Sets multiple headers at once.
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)Landroidx/webkit/SpeculativeLoadingParameters$Builder;
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters.Builder#addAdditionalHeaders(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] SpeculativeLoadingParameters_Builder::add_additional_headers(
  self : SpeculativeLoadingParameters_Builder,
  additional_headers : T,
) -> SpeculativeLoadingParameters_Builder {
  let value = m_speculative_loading_parameters_builder__add_additional_headers.invoke_obj_obj(
    self.0,
    additional_headers.as_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpeculativeLoadingParameters_Builder::from_jobject(obj)
  }
}

///|
let m_speculative_loading_parameters_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters$Builder", b"build", b"()Landroidx/webkit/SpeculativeLoadingParameters;",
  false,
)

///|
/// Use to finish building the PrefetchParams
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters.Builder#build()>
pub fn SpeculativeLoadingParameters_Builder::build(
  self : SpeculativeLoadingParameters_Builder,
) -> SpeculativeLoadingParameters {
  let value = m_speculative_loading_parameters_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingParameters::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SpeculativeLoadingParameters::from_jobject(obj)
  }
}

///|
let m_speculative_loading_parameters_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters.Builder#Builder()>
pub fn SpeculativeLoadingParameters_Builder::new() -> SpeculativeLoadingParameters_Builder {
  let made = m_speculative_loading_parameters_builder__new.invoke_new_0()
  match made {
    Some(obj) => SpeculativeLoadingParameters_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_speculative_loading_parameters_builder__set_expected_no_vary_search_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters$Builder", b"setExpectedNoVarySearchData",
  b"(Landroidx/webkit/NoVarySearchHeader;)Landroidx/webkit/SpeculativeLoadingParameters$Builder;",
  false,
)

///|
/// Sets the "No-Vary-Search data that's expected to be returned via.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters.Builder#setExpectedNoVarySearchData(androidx.webkit.NoVarySearchHeader)>
pub fn[T : IsNoVarySearchHeader] SpeculativeLoadingParameters_Builder::set_expected_no_vary_search_data(
  self : SpeculativeLoadingParameters_Builder,
  expected_no_vary_search_header : T,
) -> SpeculativeLoadingParameters_Builder {
  let value = m_speculative_loading_parameters_builder__set_expected_no_vary_search_data.invoke_obj_obj(
    self.0,
    expected_no_vary_search_header.as_no_vary_search_header().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpeculativeLoadingParameters_Builder::from_jobject(obj)
  }
}

///|
let m_speculative_loading_parameters_builder__set_java_script_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters$Builder", b"setJavaScriptEnabled",
  b"(Z)Landroidx/webkit/SpeculativeLoadingParameters$Builder;", false,
)

///|
/// `true` if the WebView's that will be loading the prefetched response will have javascript enabled.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters.Builder#setJavaScriptEnabled(boolean)>
pub fn SpeculativeLoadingParameters_Builder::set_java_script_enabled(
  self : SpeculativeLoadingParameters_Builder,
  java_script_enabled : Bool,
) -> SpeculativeLoadingParameters_Builder {
  let args = m_speculative_loading_parameters_builder__set_java_script_enabled.borrow_args(
    1,
  )
  args.set_bool(0, java_script_enabled)
  let value = m_speculative_loading_parameters_builder__set_java_script_enabled.invoke_obj(
    self.0,
    args,
  )
  m_speculative_loading_parameters_builder__set_java_script_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpeculativeLoadingParameters_Builder::from_jobject(obj)
  }
}

///|
let m_speculative_loading_parameters_builder__set_variations_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/SpeculativeLoadingParameters$Builder", b"setVariationsId", b"(Ljava/lang/Integer;)Landroidx/webkit/SpeculativeLoadingParameters$Builder;",
  false,
)

///|
/// Sets an optional variations ID to associate with this prefetch request.
/// Docs: <https://developer.android.com/reference/androidx/webkit/SpeculativeLoadingParameters.Builder#setVariationsId(java.lang.Integer)>
pub fn[T : @JavaLang.IsInteger] SpeculativeLoadingParameters_Builder::set_variations_id(
  self : SpeculativeLoadingParameters_Builder,
  variations_id : T,
) -> SpeculativeLoadingParameters_Builder {
  let value = m_speculative_loading_parameters_builder__set_variations_id.invoke_obj_obj(
    self.0,
    variations_id.as_integer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SpeculativeLoadingParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => SpeculativeLoadingParameters_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SpeculativeLoadingParameters_Builder::cast(
  obj : T,
) -> SpeculativeLoadingParameters_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
