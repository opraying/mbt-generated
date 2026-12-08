///|
/// The No-Vary-Search header specifies a set of rules that define how a URL's query parameters will affect cache matching.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NoVarySearchHeader>
/// java: androidx.webkit.NoVarySearchHeader
pub struct NoVarySearchHeader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoVarySearchHeader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoVarySearchHeader with fn from_jobject(obj) {
  NoVarySearchHeader(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoVarySearchHeader with fn static_class_name() {
  Some(b"androidx/webkit/NoVarySearchHeader")
}

///|
pub impl Eq for NoVarySearchHeader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoVarySearchHeader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoVarySearchHeader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoVarySearchHeader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoVarySearchHeader with Eq::{equal, not_equal}

///|
pub extend NoVarySearchHeader with Hash::{hash_combine, hash}

///|
pub extend NoVarySearchHeader with Show::{output, to_string}

///|
pub impl @debug.Debug for NoVarySearchHeader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoVarySearchHeader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoVarySearchHeader with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoVarySearchHeader {
  fn as_no_vary_search_header(Self) -> NoVarySearchHeader
}

///|
pub impl IsNoVarySearchHeader for NoVarySearchHeader with fn as_no_vary_search_header(
  self,
) {
  self
}

///|
pub extend NoVarySearchHeader with IsNoVarySearchHeader::{
  as_no_vary_search_header,
}

///|
pub impl @JavaLang.IsObject for NoVarySearchHeader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoVarySearchHeader with @JavaLang.IsObject::{as_object}

///|
let f_no_vary_search_header__considered_query_parameters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/webkit/NoVarySearchHeader", b"consideredQueryParameters", b"Ljava/util/List;",
  false,
)

///|
/// signature: Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/NoVarySearchHeader#consideredQueryParameters>
pub fn NoVarySearchHeader::get_considered_query_parameters(
  self : NoVarySearchHeader,
) -> @JavaUtil.List[@JniRuntime.JObject]? {
  match f_no_vary_search_header__considered_query_parameters.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let f_no_vary_search_header__ignore_differences_in_parameters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/webkit/NoVarySearchHeader", b"ignoreDifferencesInParameters", b"Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/NoVarySearchHeader#ignoreDifferencesInParameters>
pub fn NoVarySearchHeader::get_ignore_differences_in_parameters(
  self : NoVarySearchHeader,
) -> Bool {
  f_no_vary_search_header__ignore_differences_in_parameters.get_bool(self.0)
}

///|
let f_no_vary_search_header__ignored_query_parameters : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/webkit/NoVarySearchHeader", b"ignoredQueryParameters", b"Ljava/util/List;",
  false,
)

///|
/// signature: Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/NoVarySearchHeader#ignoredQueryParameters>
pub fn NoVarySearchHeader::get_ignored_query_parameters(
  self : NoVarySearchHeader,
) -> @JavaUtil.List[@JniRuntime.JObject]? {
  match f_no_vary_search_header__ignored_query_parameters.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let f_no_vary_search_header__vary_on_key_order : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/webkit/NoVarySearchHeader", b"varyOnKeyOrder", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/NoVarySearchHeader#varyOnKeyOrder>
pub fn NoVarySearchHeader::get_vary_on_key_order(
  self : NoVarySearchHeader,
) -> Bool {
  f_no_vary_search_header__vary_on_key_order.get_bool(self.0)
}

///|
let m_no_vary_search_header__always_vary_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NoVarySearchHeader", b"alwaysVaryHeader", b"()Landroidx/webkit/NoVarySearchHeader;",
  true,
)

///|
/// Returns No-Vary-Search header that considers all differences in query parameters (i.e.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NoVarySearchHeader#alwaysVaryHeader()>
pub fn NoVarySearchHeader::always_vary_header() -> NoVarySearchHeader {
  let value = m_no_vary_search_header__always_vary_header.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      NoVarySearchHeader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NoVarySearchHeader::from_jobject(obj)
  }
}

///|
let m_no_vary_search_header__never_vary_except : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NoVarySearchHeader", b"neverVaryExcept", b"(ZLjava/util/List;)Landroidx/webkit/NoVarySearchHeader;",
  true,
)

///|
/// Returns No-Vary-Search header that doesn't consider differences in in query parameters present between otherwise identical URLs in cache matching with the exception of the ones provided in
/// signature: (ZLjava/util/List<Ljava/lang/String;>;)Landroidx/webkit/NoVarySearchHeader;
/// Docs: <https://developer.android.com/reference/androidx/webkit/NoVarySearchHeader#neverVaryExcept(boolean,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] NoVarySearchHeader::never_vary_except(
  vary_on_ordering : Bool,
  considered_query_parameters : T,
) -> NoVarySearchHeader {
  let args = m_no_vary_search_header__never_vary_except.borrow_args(2)
  args.set_bool(0, vary_on_ordering)
  let held1 = considered_query_parameters.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_no_vary_search_header__never_vary_except.invoke_static_obj(args)
  m_no_vary_search_header__never_vary_except.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      NoVarySearchHeader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NoVarySearchHeader::from_jobject(obj)
  }
}

///|
let m_no_vary_search_header__never_vary_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NoVarySearchHeader", b"neverVaryHeader", b"()Landroidx/webkit/NoVarySearchHeader;",
  true,
)

///|
/// Returns No-Vary-Search header that doesn't consider any differences in query parameters (i.e.
/// Docs: <https://developer.android.com/reference/androidx/webkit/NoVarySearchHeader#neverVaryHeader()>
pub fn NoVarySearchHeader::never_vary_header() -> NoVarySearchHeader {
  let value = m_no_vary_search_header__never_vary_header.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      NoVarySearchHeader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NoVarySearchHeader::from_jobject(obj)
  }
}

///|
let m_no_vary_search_header__vary_except : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/NoVarySearchHeader", b"varyExcept", b"(ZLjava/util/List;)Landroidx/webkit/NoVarySearchHeader;",
  true,
)

///|
/// Returns No-Vary-Search header that considers differences in in query parameters present between otherwise identical URLs in cache matching with the exception of the ones provided in
/// signature: (ZLjava/util/List<Ljava/lang/String;>;)Landroidx/webkit/NoVarySearchHeader;
/// Docs: <https://developer.android.com/reference/androidx/webkit/NoVarySearchHeader#varyExcept(boolean,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] NoVarySearchHeader::vary_except(
  vary_on_ordering : Bool,
  ignored_query_parameters : T,
) -> NoVarySearchHeader {
  let args = m_no_vary_search_header__vary_except.borrow_args(2)
  args.set_bool(0, vary_on_ordering)
  let held1 = ignored_query_parameters.as_list().as_jobject()
  args.set_obj(1, held1)
  let value = m_no_vary_search_header__vary_except.invoke_static_obj(args)
  m_no_vary_search_header__vary_except.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      NoVarySearchHeader::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NoVarySearchHeader::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoVarySearchHeader::cast(
  obj : T,
) -> NoVarySearchHeader? {
  @JniRuntime.cast(obj.as_jobject())
}
