///|
/// A filter for matching Intent URI Data as part of a `UriRelativeFilterGroup`.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter>
/// java: android.content.UriRelativeFilter
pub struct UriRelativeFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UriRelativeFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UriRelativeFilter with fn from_jobject(obj) {
  UriRelativeFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for UriRelativeFilter with fn static_class_name() {
  Some(b"android/content/UriRelativeFilter")
}

///|
pub impl Eq for UriRelativeFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UriRelativeFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UriRelativeFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UriRelativeFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UriRelativeFilter with Eq::{equal, not_equal}

///|
pub extend UriRelativeFilter with Hash::{hash_combine, hash}

///|
pub extend UriRelativeFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for UriRelativeFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UriRelativeFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UriRelativeFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsUriRelativeFilter {
  fn as_uri_relative_filter(Self) -> UriRelativeFilter
}

///|
pub impl IsUriRelativeFilter for UriRelativeFilter with fn as_uri_relative_filter(
  self,
) {
  self
}

///|
pub extend UriRelativeFilter with IsUriRelativeFilter::{as_uri_relative_filter}

///|
pub impl @JavaLang.IsObject for UriRelativeFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UriRelativeFilter with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter#FRAGMENT>
pub const UriRelativeFilter_FRAGMENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter#PATH>
pub const UriRelativeFilter_PATH : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter#QUERY>
pub const UriRelativeFilter_QUERY : Int32 = 1

///|
let m_uri_relative_filter__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilter", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UriRelativeFilter::equals(
  self : UriRelativeFilter,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_uri_relative_filter__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn UriRelativeFilter::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilter", b"getFilter", b"()Ljava/lang/String;", false,
)

///|
/// The string used to filter the URI.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter#getFilter()>
pub fn UriRelativeFilter::filter(
  self : UriRelativeFilter,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_uri_relative_filter__filter.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn UriRelativeFilter::filter_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilter", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter#hashCode()>
pub fn UriRelativeFilter::hash_code(
  self : UriRelativeFilter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_uri_relative_filter__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn UriRelativeFilter::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter__match_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilter", b"matchData", b"(Landroid/net/Uri;)Z", false,
)

///|
/// Match this URI filter against an Intent's data.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter#matchData(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] UriRelativeFilter::match_data(
  self : UriRelativeFilter,
  data : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_uri_relative_filter__match_data.invoke_bool_obj(
    self.0,
    data.as_uri().as_jobject(),
  )
  value
}

///|
pub fn UriRelativeFilter::match_data_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilter", b"<init>", b"(IILjava/lang/String;)V", false,
)

///|
/// Creates a new UriRelativeFilter.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter#UriRelativeFilter(int,%20int,%20java.lang.String)>
pub fn UriRelativeFilter::new(
  uri_part : Int32,
  pattern_type : Int32,
  filter : String,
) -> UriRelativeFilter raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_uri_relative_filter__new.borrow_args(3)
  args.set_i32(0, uri_part)
  args.set_i32(1, pattern_type)
  args.set_string(2, filter)
  let made = m_uri_relative_filter__new.invoke_new(args)
  args.drop_locals()
  m_uri_relative_filter__new.release_args()
  match made {
    Some(obj) => UriRelativeFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UriRelativeFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn UriRelativeFilter::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter__pattern_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilter", b"getPatternType", b"()I", false,
)

///|
/// The pattern type of the filter.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter#getPatternType()>
pub fn UriRelativeFilter::pattern_type(
  self : UriRelativeFilter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_uri_relative_filter__pattern_type.invoke_i32_0(self.0)
  value
}

///|
pub fn UriRelativeFilter::pattern_type_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilter", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter#toString()>
pub fn UriRelativeFilter::to_string_(
  self : UriRelativeFilter,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_uri_relative_filter__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn UriRelativeFilter::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_uri_relative_filter__uri_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/UriRelativeFilter", b"getUriPart", b"()I", false,
)

///|
/// The URI part this filter operates on.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/UriRelativeFilter#getUriPart()>
pub fn UriRelativeFilter::uri_part(
  self : UriRelativeFilter,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_uri_relative_filter__uri_part.invoke_i32_0(self.0)
  value
}

///|
pub fn UriRelativeFilter::uri_part_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] UriRelativeFilter::cast(
  obj : T,
) -> UriRelativeFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
