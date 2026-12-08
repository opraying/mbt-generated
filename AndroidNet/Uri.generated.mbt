///|
/// Immutable URI reference.
/// signature: Ljava/lang/Object;Landroid/os/Parcelable;Ljava/lang/Comparable<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/android/net/Uri>
/// java: android.net.Uri
pub struct Uri(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Uri with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Uri with fn from_jobject(obj) {
  Uri(obj)
}

///|
pub impl @JniRuntime.JavaObject for Uri with fn static_class_name() {
  Some(b"android/net/Uri")
}

///|
pub impl Eq for Uri with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Uri with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Uri with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Uri with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Uri with Eq::{equal, not_equal}

///|
pub extend Uri with Hash::{hash_combine, hash}

///|
pub extend Uri with Show::{output, to_string}

///|
pub impl @debug.Debug for Uri with fn to_repr(self) {
  @debug.Repr::opaque_("Uri", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Uri with @debug.Debug::{to_repr}

///|
pub(open) trait IsUri {
  fn as_uri(Self) -> Uri
}

///|
pub impl IsUri for Uri with fn as_uri(self) {
  self
}

///|
pub extend Uri with IsUri::{as_uri}

///|
pub impl @AndroidOs.IsParcelable for Uri with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend Uri with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsComparable for Uri with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend Uri with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for Uri with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Uri with @JavaLang.IsObject::{as_object}

///|
let f_uri__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/Uri", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/Uri;>;
/// Docs: <https://developer.android.com/reference/android/net/Uri#CREATOR>
pub fn Uri::get_creator() -> @AndroidOs.Parcelable_Creator[@JniRuntime.JObject] {
  match f_uri__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_uri__empty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/Uri", b"EMPTY", b"Landroid/net/Uri;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Uri#EMPTY>
pub fn Uri::get_empty() -> Uri? {
  match f_uri__empty.get_static_obj() {
    None => None
    Some(obj) => Some(Uri::from_jobject(obj))
  }
}

///|
let m_uri__authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getAuthority", b"()Ljava/lang/String;", false,
)

///|
/// Gets the decoded authority part of this URI.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getAuthority()>
pub fn Uri::authority(self : Uri) -> String? {
  let value = m_uri__authority.invoke_string_0(self.0)
  value
}

///|
let m_uri__build_upon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"buildUpon", b"()Landroid/net/Uri$Builder;", false,
)

///|
/// Constructs a new builder, copying the attributes from this Uri.
/// Docs: <https://developer.android.com/reference/android/net/Uri#buildUpon()>
pub fn Uri::build_upon(self : Uri) -> Uri_Builder? {
  let value = m_uri__build_upon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Uri_Builder::from_jobject(obj))
  }
}

///|
let m_uri__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"compareTo", b"(Landroid/net/Uri;)I", false,
)

///|
/// Compares the string representation of this Uri with that of another.
/// Docs: <https://developer.android.com/reference/android/net/Uri#compareTo(android.net.Uri)>
pub fn[T : IsUri] Uri::compare_to(self : Uri, other : T) -> Int32 {
  let value = m_uri__compare_to.invoke_i32_obj(
    self.0,
    other.as_uri().as_jobject(),
  )
  value
}

///|
let m_uri__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"decode", b"(Ljava/lang/String;)Ljava/lang/String;", true,
)

///|
/// Decodes '%'-escaped octets in the given string using the UTF-8 scheme.
/// Docs: <https://developer.android.com/reference/android/net/Uri#decode(java.lang.String)>
pub fn Uri::decode(s : String) -> String? {
  let args = m_uri__decode.borrow_args(1)
  args.set_string(0, s)
  let value = m_uri__decode.invoke_static_string(args)
  args.drop_locals()
  m_uri__decode.release_args()
  value
}

///|
let m_uri__encode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"encode", b"(Ljava/lang/String;)Ljava/lang/String;", true,
)

///|
/// Encodes characters in the given string as '%'-escaped octets using the UTF-8 scheme.
/// Docs: <https://developer.android.com/reference/android/net/Uri#encode(java.lang.String)>
pub fn Uri::encode(s : String) -> String? {
  let args = m_uri__encode.borrow_args(1)
  args.set_string(0, s)
  let value = m_uri__encode.invoke_static_string(args)
  args.drop_locals()
  m_uri__encode.release_args()
  value
}

///|
let m_uri__encode_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"encode", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Encodes characters in the given string as '%'-escaped octets using the UTF-8 scheme.
/// Docs: <https://developer.android.com/reference/android/net/Uri#encode(java.lang.String,%20java.lang.String)>
pub fn Uri::encode_string(s : String, allow : String) -> String? {
  let args = m_uri__encode_string.borrow_args(2)
  args.set_string(0, s)
  args.set_string(1, allow)
  let value = m_uri__encode_string.invoke_static_string(args)
  args.drop_locals()
  m_uri__encode_string.release_args()
  value
}

///|
let m_uri__encoded_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getEncodedAuthority", b"()Ljava/lang/String;", false,
)

///|
/// Gets the encoded authority part of this URI.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getEncodedAuthority()>
pub fn Uri::encoded_authority(self : Uri) -> String? {
  let value = m_uri__encoded_authority.invoke_string_0(self.0)
  value
}

///|
let m_uri__encoded_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getEncodedFragment", b"()Ljava/lang/String;", false,
)

///|
/// Gets the encoded fragment part of this URI, everything after the '#'.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getEncodedFragment()>
pub fn Uri::encoded_fragment(self : Uri) -> String? {
  let value = m_uri__encoded_fragment.invoke_string_0(self.0)
  value
}

///|
let m_uri__encoded_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getEncodedPath", b"()Ljava/lang/String;", false,
)

///|
/// Gets the encoded path.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getEncodedPath()>
pub fn Uri::encoded_path(self : Uri) -> String? {
  let value = m_uri__encoded_path.invoke_string_0(self.0)
  value
}

///|
let m_uri__encoded_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getEncodedQuery", b"()Ljava/lang/String;", false,
)

///|
/// Gets the encoded query component from this URI.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getEncodedQuery()>
pub fn Uri::encoded_query(self : Uri) -> String? {
  let value = m_uri__encoded_query.invoke_string_0(self.0)
  value
}

///|
let m_uri__encoded_scheme_specific_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getEncodedSchemeSpecificPart", b"()Ljava/lang/String;", false,
)

///|
/// Gets the scheme-specific part of this URI, i.e.&nbsp;everything between the scheme separator ':' and the fragment separator '#'.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getEncodedSchemeSpecificPart()>
pub fn Uri::encoded_scheme_specific_part(self : Uri) -> String? {
  let value = m_uri__encoded_scheme_specific_part.invoke_string_0(self.0)
  value
}

///|
let m_uri__encoded_user_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getEncodedUserInfo", b"()Ljava/lang/String;", false,
)

///|
/// Gets the encoded user information from the authority.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getEncodedUserInfo()>
pub fn Uri::encoded_user_info(self : Uri) -> String? {
  let value = m_uri__encoded_user_info.invoke_string_0(self.0)
  value
}

///|
let m_uri__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this Uri to another object for equality.
/// Docs: <https://developer.android.com/reference/android/net/Uri#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Uri::equals(self : Uri, o : T?) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_uri__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_uri__fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getFragment", b"()Ljava/lang/String;", false,
)

///|
/// Gets the decoded fragment part of this URI, everything after the '#'.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getFragment()>
pub fn Uri::fragment(self : Uri) -> String? {
  let value = m_uri__fragment.invoke_string_0(self.0)
  value
}

///|
let m_uri__from_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"fromFile", b"(Ljava/io/File;)Landroid/net/Uri;", true,
)

///|
/// Creates a Uri from a file.
/// Docs: <https://developer.android.com/reference/android/net/Uri#fromFile(java.io.File)>
pub fn[T : @JavaIo.IsFile] Uri::from_file(file : T) -> Uri? {
  let value = m_uri__from_file.invoke_static_obj_obj(
    file.as_file().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Uri::from_jobject(obj))
  }
}

///|
let m_uri__from_parts : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"fromParts", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Creates an opaque Uri from the given components.
/// Docs: <https://developer.android.com/reference/android/net/Uri#fromParts(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn Uri::from_parts(scheme : String, ssp : String, fragment : String) -> Uri {
  let args = m_uri__from_parts.borrow_args(3)
  args.set_string(0, scheme)
  args.set_string(1, ssp)
  args.set_string(2, fragment)
  let value = m_uri__from_parts.invoke_static_obj(args)
  args.drop_locals()
  m_uri__from_parts.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri::from_jobject(obj)
  }
}

///|
let m_uri__get_boolean_query_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getBooleanQueryParameter", b"(Ljava/lang/String;Z)Z", false,
)

///|
/// Searches the query string for the first value with the given key and interprets it as a boolean value.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getBooleanQueryParameter(java.lang.String,%20boolean)>
pub fn Uri::get_boolean_query_parameter(
  self : Uri,
  key : String,
  default_value : Bool,
) -> Bool {
  let args = m_uri__get_boolean_query_parameter.borrow_args(2)
  args.set_string(0, key)
  args.set_bool(1, default_value)
  let value = m_uri__get_boolean_query_parameter.invoke_bool(self.0, args)
  args.drop_locals()
  m_uri__get_boolean_query_parameter.release_args()
  value
}

///|
let m_uri__get_query_parameter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getQueryParameter", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Searches the query string for the first value with the given key.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getQueryParameter(java.lang.String)>
pub fn Uri::get_query_parameter(self : Uri, key : String) -> String? {
  let args = m_uri__get_query_parameter.borrow_args(1)
  args.set_string(0, key)
  let value = m_uri__get_query_parameter.invoke_string(self.0, args)
  args.drop_locals()
  m_uri__get_query_parameter.release_args()
  value
}

///|
let m_uri__get_query_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getQueryParameters", b"(Ljava/lang/String;)Ljava/util/List;",
  false,
)

///|
/// Searches the query string for parameter values with the given key.
/// signature: (Ljava/lang/String;)Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/net/Uri#getQueryParameters(java.lang.String)>
pub fn Uri::get_query_parameters(
  self : Uri,
  key : String,
) -> @JavaUtil.List[@JavaLang.JString]? {
  let args = m_uri__get_query_parameters.borrow_args(1)
  args.set_string(0, key)
  let value = m_uri__get_query_parameters.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri__get_query_parameters.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_uri__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"hashCode", b"()I", false,
)

///|
/// Hashes the encoded string represention of this Uri consistently with `#equals(Object)`.
/// Docs: <https://developer.android.com/reference/android/net/Uri#hashCode()>
pub fn Uri::hash_code(self : Uri) -> Int32 {
  let value = m_uri__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_uri__host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getHost", b"()Ljava/lang/String;", false,
)

///|
/// Gets the encoded host from the authority for this URI.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getHost()>
pub fn Uri::host(self : Uri) -> String? {
  let value = m_uri__host.invoke_string_0(self.0)
  value
}

///|
let m_uri__is_absolute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"isAbsolute", b"()Z", false,
)

///|
/// Returns true if this URI is absolute, i.e.&nbsp;if it contains an explicit scheme.
/// Docs: <https://developer.android.com/reference/android/net/Uri#isAbsolute()>
pub fn Uri::is_absolute(self : Uri) -> Bool {
  let value = m_uri__is_absolute.invoke_bool_0(self.0)
  value
}

///|
let m_uri__is_hierarchical : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"isHierarchical", b"()Z", false,
)

///|
/// Returns true if this URI is hierarchical like "http://google.com".
/// Docs: <https://developer.android.com/reference/android/net/Uri#isHierarchical()>
pub fn Uri::is_hierarchical(self : Uri) -> Bool {
  let value = m_uri__is_hierarchical.invoke_bool_0(self.0)
  value
}

///|
let m_uri__is_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"isOpaque", b"()Z", false,
)

///|
/// Returns true if this URI is opaque like "mailto:nobody@google.com".
/// Docs: <https://developer.android.com/reference/android/net/Uri#isOpaque()>
pub fn Uri::is_opaque(self : Uri) -> Bool {
  let value = m_uri__is_opaque.invoke_bool_0(self.0)
  value
}

///|
let m_uri__is_relative : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"isRelative", b"()Z", false,
)

///|
/// Returns true if this URI is relative, i.e.&nbsp;if it doesn't contain an explicit scheme.
/// Docs: <https://developer.android.com/reference/android/net/Uri#isRelative()>
pub fn Uri::is_relative(self : Uri) -> Bool {
  let value = m_uri__is_relative.invoke_bool_0(self.0)
  value
}

///|
let m_uri__last_path_segment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getLastPathSegment", b"()Ljava/lang/String;", false,
)

///|
/// Gets the decoded last segment in the path.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getLastPathSegment()>
pub fn Uri::last_path_segment(self : Uri) -> String? {
  let value = m_uri__last_path_segment.invoke_string_0(self.0)
  value
}

///|
let m_uri__normalize_scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"normalizeScheme", b"()Landroid/net/Uri;", false,
)

///|
/// Return an equivalent URI with a lowercase scheme component.
/// Docs: <https://developer.android.com/reference/android/net/Uri#normalizeScheme()>
pub fn Uri::normalize_scheme(self : Uri) -> Uri? {
  let value = m_uri__normalize_scheme.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Uri::from_jobject(obj))
  }
}

///|
let m_uri__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"parse", b"(Ljava/lang/String;)Landroid/net/Uri;", true,
)

///|
/// Creates a Uri which parses the given encoded URI string.
/// Docs: <https://developer.android.com/reference/android/net/Uri#parse(java.lang.String)>
pub fn Uri::parse(uri_string : String) -> Uri {
  let args = m_uri__parse.borrow_args(1)
  args.set_string(0, uri_string)
  let value = m_uri__parse.invoke_static_obj(args)
  args.drop_locals()
  m_uri__parse.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Uri::from_jobject(obj)
  }
}

///|
let m_uri__path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getPath", b"()Ljava/lang/String;", false,
)

///|
/// Gets the decoded path.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getPath()>
pub fn Uri::path(self : Uri) -> String? {
  let value = m_uri__path.invoke_string_0(self.0)
  value
}

///|
let m_uri__path_segments : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getPathSegments", b"()Ljava/util/List;", false,
)

///|
/// Gets the decoded path segments.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/net/Uri#getPathSegments()>
pub fn Uri::path_segments(self : Uri) -> @JavaUtil.List[@JavaLang.JString]? {
  let value = m_uri__path_segments.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_uri__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getPort", b"()I", false,
)

///|
/// Gets the port from the authority for this URI.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getPort()>
pub fn Uri::port(self : Uri) -> Int32 {
  let value = m_uri__port.invoke_i32_0(self.0)
  value
}

///|
let m_uri__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getQuery", b"()Ljava/lang/String;", false,
)

///|
/// Gets the decoded query component from this URI.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getQuery()>
pub fn Uri::query(self : Uri) -> String? {
  let value = m_uri__query.invoke_string_0(self.0)
  value
}

///|
let m_uri__query_parameter_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getQueryParameterNames", b"()Ljava/util/Set;", false,
)

///|
/// Returns a set of the unique names of all query parameters.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/net/Uri#getQueryParameterNames()>
pub fn Uri::query_parameter_names(
  self : Uri,
) -> @JavaUtil.Set[@JavaLang.JString]? {
  let value = m_uri__query_parameter_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
let m_uri__scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getScheme", b"()Ljava/lang/String;", false,
)

///|
/// Gets the scheme of this URI.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getScheme()>
pub fn Uri::scheme(self : Uri) -> String? {
  let value = m_uri__scheme.invoke_string_0(self.0)
  value
}

///|
let m_uri__scheme_specific_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getSchemeSpecificPart", b"()Ljava/lang/String;", false,
)

///|
/// Gets the scheme-specific part of this URI, i.e.&nbsp;everything between the scheme separator ':' and the fragment separator '#'.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getSchemeSpecificPart()>
pub fn Uri::scheme_specific_part(self : Uri) -> String? {
  let value = m_uri__scheme_specific_part.invoke_string_0(self.0)
  value
}

///|
let m_uri__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns the encoded string representation of this URI.
/// Docs: <https://developer.android.com/reference/android/net/Uri#toString()>
pub fn Uri::to_string_(self : Uri) -> String? {
  let value = m_uri__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_uri__user_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"getUserInfo", b"()Ljava/lang/String;", false,
)

///|
/// Gets the decoded user information from the authority.
/// Docs: <https://developer.android.com/reference/android/net/Uri#getUserInfo()>
pub fn Uri::user_info(self : Uri) -> String? {
  let value = m_uri__user_info.invoke_string_0(self.0)
  value
}

///|
let m_uri__with_appended_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"withAppendedPath", b"(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;",
  true,
)

///|
/// Creates a new Uri by appending an already-encoded path segment to a base Uri.
/// Docs: <https://developer.android.com/reference/android/net/Uri#withAppendedPath(android.net.Uri,%20java.lang.String)>
pub fn[T : IsUri] Uri::with_appended_path(
  base_uri : T,
  path_segment : String,
) -> Uri? {
  let args = m_uri__with_appended_path.borrow_args(2)
  let held0 = base_uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, path_segment)
  let value = m_uri__with_appended_path.invoke_static_obj(args)
  args.drop_locals()
  m_uri__with_appended_path.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Uri::from_jobject(obj))
  }
}

///|
let m_uri__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Uri", b"writeToParcel", b"(Landroid/os/Parcel;Landroid/net/Uri;)V",
  true,
)

///|
/// Writes a Uri to a Parcel.
/// Docs: <https://developer.android.com/reference/android/net/Uri#writeToParcel(android.os.Parcel,%20android.net.Uri)>
pub fn[T0 : @AndroidOs.IsParcel, T1 : IsUri] Uri::write_to_parcel(
  out : T0,
  uri : T1,
) -> Unit {
  let args = m_uri__write_to_parcel.borrow_args(2)
  let held0 = out.as_parcel().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  m_uri__write_to_parcel.invoke_static_void(args)
  m_uri__write_to_parcel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] Uri::cast(obj : T) -> Uri? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Describe the kinds of special objects contained in this Parcelable instance's marshaled representation.
/// Docs: <https://developer.android.com/reference/android/os/Parcelable#describeContents()>
pub fn Uri::describe_contents(self : Uri) -> Int32 {
  self.as_parcelable().describe_contents()
}
