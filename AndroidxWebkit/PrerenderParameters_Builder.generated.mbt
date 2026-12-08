///|
/// A builder class to use to construct the `PrerenderParameters`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters.Builder>
/// java: androidx.webkit.PrerenderParameters$Builder
pub struct PrerenderParameters_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrerenderParameters_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrerenderParameters_Builder with fn from_jobject(
  obj,
) {
  PrerenderParameters_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrerenderParameters_Builder with fn static_class_name() {
  Some(b"androidx/webkit/PrerenderParameters$Builder")
}

///|
pub impl Eq for PrerenderParameters_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrerenderParameters_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrerenderParameters_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrerenderParameters_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrerenderParameters_Builder with Eq::{equal, not_equal}

///|
pub extend PrerenderParameters_Builder with Hash::{hash_combine, hash}

///|
pub extend PrerenderParameters_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PrerenderParameters_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrerenderParameters_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrerenderParameters_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrerenderParameters_Builder {
  fn as_prerender_parameters_builder(Self) -> PrerenderParameters_Builder
}

///|
pub impl IsPrerenderParameters_Builder for PrerenderParameters_Builder with fn as_prerender_parameters_builder(
  self,
) {
  self
}

///|
pub extend PrerenderParameters_Builder with IsPrerenderParameters_Builder::{
  as_prerender_parameters_builder,
}

///|
pub impl @JavaLang.IsObject for PrerenderParameters_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrerenderParameters_Builder with @JavaLang.IsObject::{as_object}

///|
let m_prerender_parameters_builder__add_additional_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderParameters$Builder", b"addAdditionalHeader", b"(Ljava/lang/String;Ljava/lang/String;)Landroidx/webkit/PrerenderParameters$Builder;",
  false,
)

///|
/// Sets the header value for the given key.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters.Builder#addAdditionalHeader(java.lang.String,%20java.lang.String)>
pub fn PrerenderParameters_Builder::add_additional_header(
  self : PrerenderParameters_Builder,
  key : String,
  value : String,
) -> PrerenderParameters_Builder {
  let args = m_prerender_parameters_builder__add_additional_header.borrow_args(
    2,
  )
  args.set_string(0, key)
  args.set_string(1, value)
  let value = m_prerender_parameters_builder__add_additional_header.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_prerender_parameters_builder__add_additional_header.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PrerenderParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrerenderParameters_Builder::from_jobject(obj)
  }
}

///|
let m_prerender_parameters_builder__add_additional_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderParameters$Builder", b"addAdditionalHeaders", b"(Ljava/util/Map;)Landroidx/webkit/PrerenderParameters$Builder;",
  false,
)

///|
/// Sets multiple headers at once.
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;)Landroidx/webkit/PrerenderParameters$Builder;
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters.Builder#addAdditionalHeaders(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] PrerenderParameters_Builder::add_additional_headers(
  self : PrerenderParameters_Builder,
  additional_headers : T,
) -> PrerenderParameters_Builder {
  let value = m_prerender_parameters_builder__add_additional_headers.invoke_obj_obj(
    self.0,
    additional_headers.as_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrerenderParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrerenderParameters_Builder::from_jobject(obj)
  }
}

///|
let m_prerender_parameters_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderParameters$Builder", b"build", b"()Landroidx/webkit/PrerenderParameters;",
  false,
)

///|
/// Build the `PrerenderParameters`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters.Builder#build()>
pub fn PrerenderParameters_Builder::build(
  self : PrerenderParameters_Builder,
) -> PrerenderParameters {
  let value = m_prerender_parameters_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PrerenderParameters::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrerenderParameters::from_jobject(obj)
  }
}

///|
let m_prerender_parameters_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderParameters$Builder", b"<init>", b"()V", false,
)

///|
/// Construct a new Builder.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters.Builder#Builder()>
pub fn PrerenderParameters_Builder::new() -> PrerenderParameters_Builder {
  let made = m_prerender_parameters_builder__new.invoke_new_0()
  match made {
    Some(obj) => PrerenderParameters_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrerenderParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_prerender_parameters_builder__set_expected_no_vary_search_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderParameters$Builder", b"setExpectedNoVarySearchData",
  b"(Landroidx/webkit/NoVarySearchHeader;)Landroidx/webkit/PrerenderParameters$Builder;",
  false,
)

///|
/// Sets the No-Vary-Search data that's expected to be returned via the header in the prerender's response.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters.Builder#setExpectedNoVarySearchData(androidx.webkit.NoVarySearchHeader)>
pub fn[T : IsNoVarySearchHeader] PrerenderParameters_Builder::set_expected_no_vary_search_data(
  self : PrerenderParameters_Builder,
  expected_no_vary_search_header : T,
) -> PrerenderParameters_Builder {
  let value = m_prerender_parameters_builder__set_expected_no_vary_search_data.invoke_obj_obj(
    self.0,
    expected_no_vary_search_header.as_no_vary_search_header().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrerenderParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrerenderParameters_Builder::from_jobject(obj)
  }
}

///|
let m_prerender_parameters_builder__set_expected_no_vary_search_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderParameters$Builder", b"setExpectedNoVarySearchHeader",
  b"(Landroidx/webkit/NoVarySearchHeader;)Landroidx/webkit/PrerenderParameters$Builder;",
  false,
)

///|
/// Sets the No-Vary-Search data that's expected to be returned via the header in the prerender's response.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters.Builder#setExpectedNoVarySearchHeader(androidx.webkit.NoVarySearchHeader)>
pub fn[T : IsNoVarySearchHeader] PrerenderParameters_Builder::set_expected_no_vary_search_header(
  self : PrerenderParameters_Builder,
  expected_no_vary_search_header : T,
) -> PrerenderParameters_Builder {
  let value = m_prerender_parameters_builder__set_expected_no_vary_search_header.invoke_obj_obj(
    self.0,
    expected_no_vary_search_header.as_no_vary_search_header().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrerenderParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrerenderParameters_Builder::from_jobject(obj)
  }
}

///|
let m_prerender_parameters_builder__set_variations_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderParameters$Builder", b"setVariationsId", b"(Ljava/lang/Integer;)Landroidx/webkit/PrerenderParameters$Builder;",
  false,
)

///|
/// Sets an optional variations ID to associate with this prefetch request.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderParameters.Builder#setVariationsId(java.lang.Integer)>
pub fn[T : @JavaLang.IsInteger] PrerenderParameters_Builder::set_variations_id(
  self : PrerenderParameters_Builder,
  variations_id : T,
) -> PrerenderParameters_Builder {
  let value = m_prerender_parameters_builder__set_variations_id.invoke_obj_obj(
    self.0,
    variations_id.as_integer().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PrerenderParameters_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PrerenderParameters_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PrerenderParameters_Builder::cast(
  obj : T,
) -> PrerenderParameters_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
