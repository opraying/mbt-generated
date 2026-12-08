///|
/// Docs: <https://developer.android.com/reference/java/net/ProxySelector>
/// java: java.net.ProxySelector
pub struct ProxySelector(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProxySelector with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProxySelector with fn from_jobject(obj) {
  ProxySelector(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProxySelector with fn static_class_name() {
  Some(b"java/net/ProxySelector")
}

///|
pub impl Eq for ProxySelector with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProxySelector with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProxySelector with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProxySelector with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProxySelector with Eq::{equal, not_equal}

///|
pub extend ProxySelector with Hash::{hash_combine, hash}

///|
pub extend ProxySelector with Show::{output, to_string}

///|
pub impl @debug.Debug for ProxySelector with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProxySelector",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProxySelector with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxySelector {
  fn as_proxy_selector(Self) -> ProxySelector
}

///|
pub impl IsProxySelector for ProxySelector with fn as_proxy_selector(self) {
  self
}

///|
pub extend ProxySelector with IsProxySelector::{as_proxy_selector}

///|
pub impl @JavaLang.IsObject for ProxySelector with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProxySelector with @JavaLang.IsObject::{as_object}

///|
let m_proxy_selector__connect_failed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ProxySelector", b"connectFailed", b"(Ljava/net/URI;Ljava/net/SocketAddress;Ljava/io/IOException;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ProxySelector#connectFailed(java.net.URI,%20java.net.SocketAddress,%20java.io.IOException)>
pub fn[T0 : IsURI, T1 : IsSocketAddress, T2 : @JavaIo.IsIOException] ProxySelector::connect_failed(
  self : ProxySelector,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> Unit {
  let args = m_proxy_selector__connect_failed.borrow_args(3)
  let held0 = arg0.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_socket_address().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_io_exception().as_jobject()
  args.set_obj(2, held2)
  m_proxy_selector__connect_failed.invoke_void(self.0, args)
  m_proxy_selector__connect_failed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_proxy_selector__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ProxySelector", b"getDefault", b"()Ljava/net/ProxySelector;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ProxySelector#getDefault()>
pub fn ProxySelector::get_default() -> ProxySelector? {
  let value = m_proxy_selector__get_default.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(ProxySelector::from_jobject(obj))
  }
}

///|
let m_proxy_selector__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ProxySelector", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ProxySelector#ProxySelector()>
pub fn ProxySelector::new() -> ProxySelector {
  let made = m_proxy_selector__new.invoke_new_0()
  match made {
    Some(obj) => ProxySelector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProxySelector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proxy_selector__select : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ProxySelector", b"select", b"(Ljava/net/URI;)Ljava/util/List;", false,
)

///|
/// signature: (Ljava/net/URI;)Ljava/util/List<Ljava/net/Proxy;>;
/// Docs: <https://developer.android.com/reference/java/net/ProxySelector#select(java.net.URI)>
pub fn[T : IsURI] ProxySelector::select(
  self : ProxySelector,
  arg0 : T,
) -> @JavaUtil.List[Proxy]? {
  let value = m_proxy_selector__select.invoke_obj_obj(
    self.0,
    arg0.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_proxy_selector__set_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ProxySelector", b"setDefault", b"(Ljava/net/ProxySelector;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ProxySelector#setDefault(java.net.ProxySelector)>
pub fn[T : IsProxySelector] ProxySelector::set_default(ps : T) -> Unit {
  m_proxy_selector__set_default.invoke_static_void_obj(
    ps.as_proxy_selector().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ProxySelector::cast(
  obj : T,
) -> ProxySelector? {
  @JniRuntime.cast(obj.as_jobject())
}
