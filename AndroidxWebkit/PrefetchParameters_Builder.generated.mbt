///|
/// A builder class for constructing `PrefetchParameters` instances.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters.Builder>
/// java: androidx.webkit.PrefetchParameters$Builder
pub struct PrefetchParameters_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrefetchParameters_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrefetchParameters_Builder with fn from_jobject(
  obj,
) {
  PrefetchParameters_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrefetchParameters_Builder with fn static_class_name() {
  Some(b"androidx/webkit/PrefetchParameters$Builder")
}

///|
pub impl Eq for PrefetchParameters_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrefetchParameters_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrefetchParameters_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrefetchParameters_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrefetchParameters_Builder with Eq::{equal, not_equal}

///|
pub extend PrefetchParameters_Builder with Hash::{hash_combine, hash}

///|
pub extend PrefetchParameters_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PrefetchParameters_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrefetchParameters_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrefetchParameters_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrefetchParameters_Builder {
  fn as_prefetch_parameters_builder(Self) -> PrefetchParameters_Builder
}

///|
pub impl IsPrefetchParameters_Builder for PrefetchParameters_Builder with fn as_prefetch_parameters_builder(
  self,
) {
  self
}

///|
pub extend PrefetchParameters_Builder with IsPrefetchParameters_Builder::{
  as_prefetch_parameters_builder,
}

///|
pub impl @JavaLang.IsObject for PrefetchParameters_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrefetchParameters_Builder with @JavaLang.IsObject::{as_object}

///|
let m_prefetch_parameters_builder__add_additional_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters$Builder", b"addAdditionalHeader", b"(Ljava/lang/String;Ljava/lang/String;)Landroidx/webkit/PrefetchParameters$Builder;",
  false,
)

///|
/// Sets the header value for the given key.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters.Builder#addAdditionalHeader(java.lang.String,%20java.lang.String)>
pub fn PrefetchParameters_Builder::add_additional_header(
  self : PrefetchParameters_Builder,
  key : String,
  value : String,
) -> PrefetchParameters_Builder {
  let args = m_prefetch_parameters_builder__add_additional_header.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  let value = m_prefetch_parameters_builder__add_additional_header.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_prefetch_parameters_builder__add_additional_header.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchParameters_Builder::from_jobject(obj)
  }
}

///|
let m_prefetch_parameters_builder__add_additional_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters$Builder", b"addAdditionalHeaders", b"(Ljava/util/Map;)Landroidx/webkit/PrefetchParameters$Builder;",
  false,
)

///|
/// Sets multiple headers at once.
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)Landroidx/webkit/PrefetchParameters$Builder;
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters.Builder#addAdditionalHeaders(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] PrefetchParameters_Builder::add_additional_headers(
  self : PrefetchParameters_Builder,
  additional_headers : T,
) -> PrefetchParameters_Builder {
  let value = m_prefetch_parameters_builder__add_additional_headers.invoke_obj_obj(
    self.0,
    additional_headers.as_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchParameters_Builder::from_jobject(obj)
  }
}

///|
let m_prefetch_parameters_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters$Builder", b"build", b"()Landroidx/webkit/PrefetchParameters;",
  false,
)

///|
/// Build the `PrefetchParameters`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters.Builder#build()>
pub fn PrefetchParameters_Builder::build(
  self : PrefetchParameters_Builder,
) -> PrefetchParameters {
  let value = m_prefetch_parameters_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchParameters::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchParameters::from_jobject(obj)
  }
}

///|
let m_prefetch_parameters_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters$Builder", b"<init>", b"()V", false,
)

///|
/// Construct a new Builder.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters.Builder#Builder()>
pub fn PrefetchParameters_Builder::new() -> PrefetchParameters_Builder {
  let made = m_prefetch_parameters_builder__new.invoke_new_0()
  match made {
    Some(obj) => PrefetchParameters_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrefetchParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_prefetch_parameters_builder__set_expected_no_vary_search_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters$Builder", b"setExpectedNoVarySearchData",
  b"(Landroidx/webkit/NoVarySearchHeader;)Landroidx/webkit/PrefetchParameters$Builder;",
  false,
)

///|
/// Sets the No-Vary-Search data that's expected to be returned via the header in the prefetch's response.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters.Builder#setExpectedNoVarySearchData(androidx.webkit.NoVarySearchHeader)>
pub fn[T : IsNoVarySearchHeader] PrefetchParameters_Builder::set_expected_no_vary_search_data(
  self : PrefetchParameters_Builder,
  expected_no_vary_search_header : T,
) -> PrefetchParameters_Builder {
  let value = m_prefetch_parameters_builder__set_expected_no_vary_search_data.invoke_obj_obj(
    self.0,
    expected_no_vary_search_header.as_no_vary_search_header().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchParameters_Builder::from_jobject(obj)
  }
}

///|
let m_prefetch_parameters_builder__set_expected_no_vary_search_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters$Builder", b"setExpectedNoVarySearchHeader",
  b"(Landroidx/webkit/NoVarySearchHeader;)Landroidx/webkit/PrefetchParameters$Builder;",
  false,
)

///|
/// Sets the No-Vary-Search data that's expected to be returned via the header in the prefetch's response.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters.Builder#setExpectedNoVarySearchHeader(androidx.webkit.NoVarySearchHeader)>
pub fn[T : IsNoVarySearchHeader] PrefetchParameters_Builder::set_expected_no_vary_search_header(
  self : PrefetchParameters_Builder,
  expected_no_vary_search_header : T,
) -> PrefetchParameters_Builder {
  let value = m_prefetch_parameters_builder__set_expected_no_vary_search_header.invoke_obj_obj(
    self.0,
    expected_no_vary_search_header.as_no_vary_search_header().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchParameters_Builder::from_jobject(obj)
  }
}

///|
let m_prefetch_parameters_builder__set_java_script_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters$Builder", b"setJavaScriptEnabled", b"(Z)Landroidx/webkit/PrefetchParameters$Builder;",
  false,
)

///|
/// Set whether the page that is loaded will have JavaScript enabled.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters.Builder#setJavaScriptEnabled(boolean)>
pub fn PrefetchParameters_Builder::set_java_script_enabled(
  self : PrefetchParameters_Builder,
  java_script_enabled : Bool,
) -> PrefetchParameters_Builder {
  let args = m_prefetch_parameters_builder__set_java_script_enabled.borrow_args(
    1,
  )
  args.set_bool(0, java_script_enabled)
  let value = m_prefetch_parameters_builder__set_java_script_enabled.invoke_obj(
    self.0,
    args,
  )
  m_prefetch_parameters_builder__set_java_script_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchParameters_Builder::from_jobject(obj)
  }
}

///|
let m_prefetch_parameters_builder__set_should_send_client_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters$Builder", b"setShouldSendClientHints", b"(Z)Landroidx/webkit/PrefetchParameters$Builder;",
  false,
)

///|
/// Sets whether the prefetch request will include client hints headers.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters.Builder#setShouldSendClientHints(boolean)>
pub fn PrefetchParameters_Builder::set_should_send_client_hints(
  self : PrefetchParameters_Builder,
  should_send_client_hints : Bool,
) -> PrefetchParameters_Builder {
  let args = m_prefetch_parameters_builder__set_should_send_client_hints.borrow_args(
    1,
  )
  args.set_bool(0, should_send_client_hints)
  let value = m_prefetch_parameters_builder__set_should_send_client_hints.invoke_obj(
    self.0,
    args,
  )
  m_prefetch_parameters_builder__set_should_send_client_hints.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchParameters_Builder::from_jobject(obj)
  }
}

///|
let m_prefetch_parameters_builder__set_variations_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchParameters$Builder", b"setVariationsId", b"(Ljava/lang/Integer;)Landroidx/webkit/PrefetchParameters$Builder;",
  false,
)

///|
/// Sets an optional variations ID to associate with this prefetch request.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchParameters.Builder#setVariationsId(java.lang.Integer)>
pub fn[T : @JavaLang.IsInteger] PrefetchParameters_Builder::set_variations_id(
  self : PrefetchParameters_Builder,
  variations_id : T,
) -> PrefetchParameters_Builder {
  let value = m_prefetch_parameters_builder__set_variations_id.invoke_obj_obj(
    self.0,
    variations_id.as_integer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrefetchParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrefetchParameters_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PrefetchParameters_Builder::cast(
  obj : T,
) -> PrefetchParameters_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
