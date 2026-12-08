///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie>
/// java: java.net.HttpCookie
pub struct HttpCookie(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HttpCookie with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HttpCookie with fn from_jobject(obj) {
  HttpCookie(obj)
}

///|
pub impl @JniRuntime.JavaObject for HttpCookie with fn static_class_name() {
  Some(b"java/net/HttpCookie")
}

///|
pub impl Eq for HttpCookie with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HttpCookie with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HttpCookie with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HttpCookie with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HttpCookie with Eq::{equal, not_equal}

///|
pub extend HttpCookie with Hash::{hash_combine, hash}

///|
pub extend HttpCookie with Show::{output, to_string}

///|
pub impl @debug.Debug for HttpCookie with fn to_repr(self) {
  @debug.Repr::opaque_("HttpCookie", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend HttpCookie with @debug.Debug::{to_repr}

///|
pub(open) trait IsHttpCookie {
  fn as_http_cookie(Self) -> HttpCookie
}

///|
pub impl IsHttpCookie for HttpCookie with fn as_http_cookie(self) {
  self
}

///|
pub extend HttpCookie with IsHttpCookie::{as_http_cookie}

///|
pub impl @JavaLang.IsCloneable for HttpCookie with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend HttpCookie with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for HttpCookie with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HttpCookie with @JavaLang.IsObject::{as_object}

///|
let m_http_cookie__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#clone()>
pub fn HttpCookie::clone(self : HttpCookie) -> @JavaLang.Object? {
  let value = m_http_cookie__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_http_cookie__comment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"getComment", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#getComment()>
pub fn HttpCookie::comment(self : HttpCookie) -> String? {
  let value = m_http_cookie__comment.invoke_string_0(self.0)
  value
}

///|
let m_http_cookie__comment_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"getCommentURL", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#getCommentURL()>
pub fn HttpCookie::comment_url(self : HttpCookie) -> String? {
  let value = m_http_cookie__comment_url.invoke_string_0(self.0)
  value
}

///|
let m_http_cookie__discard : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"getDiscard", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#getDiscard()>
pub fn HttpCookie::discard(self : HttpCookie) -> Bool {
  let value = m_http_cookie__discard.invoke_bool_0(self.0)
  value
}

///|
let m_http_cookie__domain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"getDomain", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#getDomain()>
pub fn HttpCookie::domain(self : HttpCookie) -> String? {
  let value = m_http_cookie__domain.invoke_string_0(self.0)
  value
}

///|
let m_http_cookie__domain_matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"domainMatches", b"(Ljava/lang/String;Ljava/lang/String;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#domainMatches(java.lang.String,%20java.lang.String)>
pub fn HttpCookie::domain_matches(domain : String, host : String) -> Bool {
  let args = m_http_cookie__domain_matches.borrow_args(2)
  args.set_string(0, domain)
  args.set_string(1, host)
  let value = m_http_cookie__domain_matches.invoke_static_bool(args)
  args.drop_locals()
  m_http_cookie__domain_matches.release_args()
  value
}

///|
let m_http_cookie__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] HttpCookie::equals(
  self : HttpCookie,
  obj : T,
) -> Bool {
  let value = m_http_cookie__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_http_cookie__has_expired : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"hasExpired", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#hasExpired()>
pub fn HttpCookie::has_expired(self : HttpCookie) -> Bool {
  let value = m_http_cookie__has_expired.invoke_bool_0(self.0)
  value
}

///|
let m_http_cookie__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#hashCode()>
pub fn HttpCookie::hash_code(self : HttpCookie) -> Int32 {
  let value = m_http_cookie__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_http_cookie__is_http_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"isHttpOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#isHttpOnly()>
pub fn HttpCookie::is_http_only(self : HttpCookie) -> Bool {
  let value = m_http_cookie__is_http_only.invoke_bool_0(self.0)
  value
}

///|
let m_http_cookie__max_age : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"getMaxAge", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#getMaxAge()>
pub fn HttpCookie::max_age(self : HttpCookie) -> Int64 {
  let value = m_http_cookie__max_age.invoke_i64_0(self.0)
  value
}

///|
let m_http_cookie__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#getName()>
pub fn HttpCookie::name(self : HttpCookie) -> String? {
  let value = m_http_cookie__name.invoke_string_0(self.0)
  value
}

///|
let m_http_cookie__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#HttpCookie(java.lang.String,%20java.lang.String)>
pub fn HttpCookie::new(name : String, value : String) -> HttpCookie {
  let args = m_http_cookie__new.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, value)
  let made = m_http_cookie__new.invoke_new(args)
  args.drop_locals()
  m_http_cookie__new.release_args()
  match made {
    Some(obj) => HttpCookie::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HttpCookie::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_http_cookie__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"parse", b"(Ljava/lang/String;)Ljava/util/List;", true,
)

///|
/// signature: (Ljava/lang/String;)Ljava/util/List<Ljava/net/HttpCookie;>;
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#parse(java.lang.String)>
pub fn HttpCookie::parse(header : String) -> @JavaUtil.List[HttpCookie]? {
  let args = m_http_cookie__parse.borrow_args(1)
  args.set_string(0, header)
  let value = m_http_cookie__parse.invoke_static_obj(args)
  args.drop_locals()
  m_http_cookie__parse.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_http_cookie__path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"getPath", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#getPath()>
pub fn HttpCookie::path(self : HttpCookie) -> String? {
  let value = m_http_cookie__path.invoke_string_0(self.0)
  value
}

///|
let m_http_cookie__portlist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"getPortlist", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#getPortlist()>
pub fn HttpCookie::portlist(self : HttpCookie) -> String? {
  let value = m_http_cookie__portlist.invoke_string_0(self.0)
  value
}

///|
let m_http_cookie__secure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"getSecure", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#getSecure()>
pub fn HttpCookie::secure(self : HttpCookie) -> Bool {
  let value = m_http_cookie__secure.invoke_bool_0(self.0)
  value
}

///|
let m_http_cookie__set_comment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"setComment", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#setComment(java.lang.String)>
pub fn HttpCookie::set_comment(self : HttpCookie, purpose : String) -> Unit {
  let args = m_http_cookie__set_comment.borrow_args(1)
  args.set_string(0, purpose)
  m_http_cookie__set_comment.invoke_void(self.0, args)
  args.drop_locals()
  m_http_cookie__set_comment.release_args()
}

///|
let m_http_cookie__set_comment_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"setCommentURL", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#setCommentURL(java.lang.String)>
pub fn HttpCookie::set_comment_url(self : HttpCookie, purpose : String) -> Unit {
  let args = m_http_cookie__set_comment_url.borrow_args(1)
  args.set_string(0, purpose)
  m_http_cookie__set_comment_url.invoke_void(self.0, args)
  args.drop_locals()
  m_http_cookie__set_comment_url.release_args()
}

///|
let m_http_cookie__set_discard : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"setDiscard", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#setDiscard(boolean)>
pub fn HttpCookie::set_discard(self : HttpCookie, discard : Bool) -> Unit {
  m_http_cookie__set_discard.invoke_void_bool(self.0, discard)
}

///|
let m_http_cookie__set_domain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"setDomain", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#setDomain(java.lang.String)>
pub fn HttpCookie::set_domain(self : HttpCookie, pattern : String) -> Unit {
  let args = m_http_cookie__set_domain.borrow_args(1)
  args.set_string(0, pattern)
  m_http_cookie__set_domain.invoke_void(self.0, args)
  args.drop_locals()
  m_http_cookie__set_domain.release_args()
}

///|
let m_http_cookie__set_http_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"setHttpOnly", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#setHttpOnly(boolean)>
pub fn HttpCookie::set_http_only(self : HttpCookie, http_only : Bool) -> Unit {
  m_http_cookie__set_http_only.invoke_void_bool(self.0, http_only)
}

///|
let m_http_cookie__set_max_age : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"setMaxAge", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#setMaxAge(long)>
pub fn HttpCookie::set_max_age(self : HttpCookie, expiry : Int64) -> Unit {
  m_http_cookie__set_max_age.invoke_void_i64(self.0, expiry)
}

///|
let m_http_cookie__set_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"setPath", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#setPath(java.lang.String)>
pub fn HttpCookie::set_path(self : HttpCookie, uri : String) -> Unit {
  let args = m_http_cookie__set_path.borrow_args(1)
  args.set_string(0, uri)
  m_http_cookie__set_path.invoke_void(self.0, args)
  args.drop_locals()
  m_http_cookie__set_path.release_args()
}

///|
let m_http_cookie__set_portlist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"setPortlist", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#setPortlist(java.lang.String)>
pub fn HttpCookie::set_portlist(self : HttpCookie, ports : String) -> Unit {
  let args = m_http_cookie__set_portlist.borrow_args(1)
  args.set_string(0, ports)
  m_http_cookie__set_portlist.invoke_void(self.0, args)
  args.drop_locals()
  m_http_cookie__set_portlist.release_args()
}

///|
let m_http_cookie__set_secure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"setSecure", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#setSecure(boolean)>
pub fn HttpCookie::set_secure(self : HttpCookie, flag : Bool) -> Unit {
  m_http_cookie__set_secure.invoke_void_bool(self.0, flag)
}

///|
let m_http_cookie__set_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"setValue", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#setValue(java.lang.String)>
pub fn HttpCookie::set_value(self : HttpCookie, new_value : String) -> Unit {
  let args = m_http_cookie__set_value.borrow_args(1)
  args.set_string(0, new_value)
  m_http_cookie__set_value.invoke_void(self.0, args)
  args.drop_locals()
  m_http_cookie__set_value.release_args()
}

///|
let m_http_cookie__set_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"setVersion", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#setVersion(int)>
pub fn HttpCookie::set_version(self : HttpCookie, v : Int32) -> Unit {
  m_http_cookie__set_version.invoke_void_i32(self.0, v)
}

///|
let m_http_cookie__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#toString()>
pub fn HttpCookie::to_string_(self : HttpCookie) -> String? {
  let value = m_http_cookie__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_http_cookie__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"getValue", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#getValue()>
pub fn HttpCookie::value(self : HttpCookie) -> String? {
  let value = m_http_cookie__value.invoke_string_0(self.0)
  value
}

///|
let m_http_cookie__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpCookie", b"getVersion", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpCookie#getVersion()>
pub fn HttpCookie::version(self : HttpCookie) -> Int32 {
  let value = m_http_cookie__version.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] HttpCookie::cast(obj : T) -> HttpCookie? {
  @JniRuntime.cast(obj.as_jobject())
}
