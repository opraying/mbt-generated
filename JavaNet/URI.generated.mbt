///|
/// signature: Ljava/lang/Object;Ljava/lang/Comparable<Ljava/net/URI;>;Ljava/io/Serializable;
/// Docs: <https://developer.android.com/reference/java/net/URI>
/// java: java.net.URI
pub struct URI(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URI with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URI with fn from_jobject(obj) {
  URI(obj)
}

///|
pub impl @JniRuntime.JavaObject for URI with fn static_class_name() {
  Some(b"java/net/URI")
}

///|
pub impl Eq for URI with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URI with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URI with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URI with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URI with Eq::{equal, not_equal}

///|
pub extend URI with Hash::{hash_combine, hash}

///|
pub extend URI with Show::{output, to_string}

///|
pub impl @debug.Debug for URI with fn to_repr(self) {
  @debug.Repr::opaque_("URI", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend URI with @debug.Debug::{to_repr}

///|
pub(open) trait IsURI {
  fn as_uri(Self) -> URI
}

///|
pub impl IsURI for URI with fn as_uri(self) {
  self
}

///|
pub extend URI with IsURI::{as_uri}

///|
pub impl @JavaIo.IsSerializable for URI with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend URI with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for URI with fn as_comparable(self) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend URI with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsObject for URI with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URI with @JavaLang.IsObject::{as_object}

///|
let m_uri__authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getAuthority", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getAuthority()>
pub fn URI::authority(self : URI) -> String? {
  let value = m_uri__authority.invoke_string_0(self.0)
  value
}

///|
let m_uri__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"compareTo", b"(Ljava/net/URI;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#compareTo(java.net.URI)>
pub fn[T : IsURI] URI::compare_to(self : URI, that : T) -> Int32 {
  let value = m_uri__compare_to.invoke_i32_obj(
    self.0,
    that.as_uri().as_jobject(),
  )
  value
}

///|
let m_uri__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"create", b"(Ljava/lang/String;)Ljava/net/URI;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#create(java.lang.String)>
pub fn URI::create(str : String) -> URI? {
  let args = m_uri__create.borrow_args(1)
  args.set_string(0, str)
  let value = m_uri__create.invoke_static_obj(args)
  args.drop_locals()
  m_uri__create.release_args()
  match value {
    None => None
    Some(obj) => Some(URI::from_jobject(obj))
  }
}

///|
let m_uri__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] URI::equals(self : URI, ob : T) -> Bool {
  let value = m_uri__equals.invoke_bool_obj(self.0, ob.as_object().as_jobject())
  value
}

///|
let m_uri__fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getFragment", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getFragment()>
pub fn URI::fragment(self : URI) -> String? {
  let value = m_uri__fragment.invoke_string_0(self.0)
  value
}

///|
let m_uri__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#hashCode()>
pub fn URI::hash_code(self : URI) -> Int32 {
  let value = m_uri__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_uri__host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getHost", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getHost()>
pub fn URI::host(self : URI) -> String? {
  let value = m_uri__host.invoke_string_0(self.0)
  value
}

///|
let m_uri__is_absolute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"isAbsolute", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#isAbsolute()>
pub fn URI::is_absolute(self : URI) -> Bool {
  let value = m_uri__is_absolute.invoke_bool_0(self.0)
  value
}

///|
let m_uri__is_opaque : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"isOpaque", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#isOpaque()>
pub fn URI::is_opaque(self : URI) -> Bool {
  let value = m_uri__is_opaque.invoke_bool_0(self.0)
  value
}

///|
let m_uri__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#URI(java.lang.String)>
pub fn URI::new(str : String) -> URI raise @JniRuntime.JniError {
  let args = m_uri__new.borrow_args(1)
  args.set_string(0, str)
  let made = m_uri__new.invoke_new(args)
  args.drop_locals()
  m_uri__new.release_args()
  match made {
    Some(obj) => URI::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_uri__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#URI(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn URI::new_string_string(
  scheme : String,
  ssp : String,
  fragment : String,
) -> URI raise @JniRuntime.JniError {
  let args = m_uri__new_string_string.borrow_args(3)
  args.set_string(0, scheme)
  args.set_string(1, ssp)
  args.set_string(2, fragment)
  let made = m_uri__new_string_string.invoke_new(args)
  args.drop_locals()
  m_uri__new_string_string.release_args()
  match made {
    Some(obj) => URI::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_uri__new_string_string_int_string_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#URI(java.lang.String,%20java.lang.String,%20java.lang.String,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn URI::new_string_string_int_string_string_string(
  scheme : String,
  user_info : String,
  host : String,
  port : Int32,
  path : String,
  query : String,
  fragment : String,
) -> URI raise @JniRuntime.JniError {
  let args = m_uri__new_string_string_int_string_string_string.borrow_args(7)
  args.set_string(0, scheme)
  args.set_string(1, user_info)
  args.set_string(2, host)
  args.set_i32(3, port)
  args.set_string(4, path)
  args.set_string(5, query)
  args.set_string(6, fragment)
  let made = m_uri__new_string_string_int_string_string_string.invoke_new(args)
  args.drop_locals()
  m_uri__new_string_string_int_string_string_string.release_args()
  match made {
    Some(obj) => URI::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_uri__new_string_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#URI(java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn URI::new_string_string_string(
  scheme : String,
  host : String,
  path : String,
  fragment : String,
) -> URI raise @JniRuntime.JniError {
  let args = m_uri__new_string_string_string.borrow_args(4)
  args.set_string(0, scheme)
  args.set_string(1, host)
  args.set_string(2, path)
  args.set_string(3, fragment)
  let made = m_uri__new_string_string_string.invoke_new(args)
  args.drop_locals()
  m_uri__new_string_string_string.release_args()
  match made {
    Some(obj) => URI::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_uri__new_string_string_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#URI(java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn URI::new_string_string_string_string(
  scheme : String,
  authority : String,
  path : String,
  query : String,
  fragment : String,
) -> URI raise @JniRuntime.JniError {
  let args = m_uri__new_string_string_string_string.borrow_args(5)
  args.set_string(0, scheme)
  args.set_string(1, authority)
  args.set_string(2, path)
  args.set_string(3, query)
  args.set_string(4, fragment)
  let made = m_uri__new_string_string_string_string.invoke_new(args)
  args.drop_locals()
  m_uri__new_string_string_string_string.release_args()
  match made {
    Some(obj) => URI::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_uri__normalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"normalize", b"()Ljava/net/URI;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#normalize()>
pub fn URI::normalize(self : URI) -> URI? {
  let value = m_uri__normalize.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(URI::from_jobject(obj))
  }
}

///|
let m_uri__parse_server_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"parseServerAuthority", b"()Ljava/net/URI;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#parseServerAuthority()>
pub fn URI::parse_server_authority(
  self : URI,
) -> URI? raise @JniRuntime.JniError {
  let value = m_uri__parse_server_authority.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(URI::from_jobject(obj))
  }
}

///|
let m_uri__path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getPath", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getPath()>
pub fn URI::path(self : URI) -> String? {
  let value = m_uri__path.invoke_string_0(self.0)
  value
}

///|
let m_uri__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getPort()>
pub fn URI::port(self : URI) -> Int32 {
  let value = m_uri__port.invoke_i32_0(self.0)
  value
}

///|
let m_uri__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getQuery", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getQuery()>
pub fn URI::query(self : URI) -> String? {
  let value = m_uri__query.invoke_string_0(self.0)
  value
}

///|
let m_uri__raw_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getRawAuthority", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getRawAuthority()>
pub fn URI::raw_authority(self : URI) -> String? {
  let value = m_uri__raw_authority.invoke_string_0(self.0)
  value
}

///|
let m_uri__raw_fragment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getRawFragment", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getRawFragment()>
pub fn URI::raw_fragment(self : URI) -> String? {
  let value = m_uri__raw_fragment.invoke_string_0(self.0)
  value
}

///|
let m_uri__raw_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getRawPath", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getRawPath()>
pub fn URI::raw_path(self : URI) -> String? {
  let value = m_uri__raw_path.invoke_string_0(self.0)
  value
}

///|
let m_uri__raw_query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getRawQuery", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getRawQuery()>
pub fn URI::raw_query(self : URI) -> String? {
  let value = m_uri__raw_query.invoke_string_0(self.0)
  value
}

///|
let m_uri__raw_scheme_specific_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getRawSchemeSpecificPart", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getRawSchemeSpecificPart()>
pub fn URI::raw_scheme_specific_part(self : URI) -> String? {
  let value = m_uri__raw_scheme_specific_part.invoke_string_0(self.0)
  value
}

///|
let m_uri__raw_user_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getRawUserInfo", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getRawUserInfo()>
pub fn URI::raw_user_info(self : URI) -> String? {
  let value = m_uri__raw_user_info.invoke_string_0(self.0)
  value
}

///|
let m_uri__relativize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"relativize", b"(Ljava/net/URI;)Ljava/net/URI;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#relativize(java.net.URI)>
pub fn[T : IsURI] URI::relativize(self : URI, uri : T) -> URI? {
  let value = m_uri__relativize.invoke_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(URI::from_jobject(obj))
  }
}

///|
let m_uri__resolve : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"resolve", b"(Ljava/lang/String;)Ljava/net/URI;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#resolve(java.lang.String)>
pub fn URI::resolve(self : URI, str : String) -> URI? {
  let args = m_uri__resolve.borrow_args(1)
  args.set_string(0, str)
  let value = m_uri__resolve.invoke_obj(self.0, args)
  args.drop_locals()
  m_uri__resolve.release_args()
  match value {
    None => None
    Some(obj) => Some(URI::from_jobject(obj))
  }
}

///|
let m_uri__resolve_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"resolve", b"(Ljava/net/URI;)Ljava/net/URI;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#resolve(java.net.URI)>
pub fn[T : IsURI] URI::resolve_uri(self : URI, uri : T) -> URI? {
  let value = m_uri__resolve_uri.invoke_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(URI::from_jobject(obj))
  }
}

///|
let m_uri__scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getScheme", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getScheme()>
pub fn URI::scheme(self : URI) -> String? {
  let value = m_uri__scheme.invoke_string_0(self.0)
  value
}

///|
let m_uri__scheme_specific_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getSchemeSpecificPart", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getSchemeSpecificPart()>
pub fn URI::scheme_specific_part(self : URI) -> String? {
  let value = m_uri__scheme_specific_part.invoke_string_0(self.0)
  value
}

///|
let m_uri__to_ascii_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"toASCIIString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#toASCIIString()>
pub fn URI::to_ascii_string(self : URI) -> String? {
  let value = m_uri__to_ascii_string.invoke_string_0(self.0)
  value
}

///|
let m_uri__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#toString()>
pub fn URI::to_string_(self : URI) -> String? {
  let value = m_uri__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_uri__to_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"toURL", b"()Ljava/net/URL;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#toURL()>
pub fn URI::to_url(self : URI) -> URL? raise @JniRuntime.JniError {
  let value = m_uri__to_url.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(URL::from_jobject(obj))
  }
}

///|
let m_uri__user_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URI", b"getUserInfo", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URI#getUserInfo()>
pub fn URI::user_info(self : URI) -> String? {
  let value = m_uri__user_info.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] URI::cast(obj : T) -> URI? {
  @JniRuntime.cast(obj.as_jobject())
}
