///|
/// Describes a proxy configuration.
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo>
/// java: android.net.ProxyInfo
pub struct ProxyInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProxyInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProxyInfo with fn from_jobject(obj) {
  ProxyInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProxyInfo with fn static_class_name() {
  Some(b"android/net/ProxyInfo")
}

///|
pub impl Eq for ProxyInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProxyInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProxyInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProxyInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProxyInfo with Eq::{equal, not_equal}

///|
pub extend ProxyInfo with Hash::{hash_combine, hash}

///|
pub extend ProxyInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for ProxyInfo with fn to_repr(self) {
  @debug.Repr::opaque_("ProxyInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ProxyInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxyInfo {
  fn as_proxy_info(Self) -> ProxyInfo
}

///|
pub impl IsProxyInfo for ProxyInfo with fn as_proxy_info(self) {
  self
}

///|
pub extend ProxyInfo with IsProxyInfo::{as_proxy_info}

///|
pub impl @AndroidOs.IsParcelable for ProxyInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ProxyInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ProxyInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProxyInfo with @JavaLang.IsObject::{as_object}

///|
let f_proxy_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/ProxyInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/ProxyInfo;>;
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#CREATOR>
pub fn ProxyInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_proxy_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_proxy_info__build_direct_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"buildDirectProxy", b"(Ljava/lang/String;I)Landroid/net/ProxyInfo;",
  true,
)

///|
/// Constructs a `ProxyInfo` object that points at a Direct proxy on the specified host and port.
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#buildDirectProxy(java.lang.String,%20int)>
pub fn ProxyInfo::build_direct_proxy(host : String, port : Int32) -> ProxyInfo? {
  let args = m_proxy_info__build_direct_proxy.borrow_args(2)
  args.set_string(0, host)
  args.set_i32(1, port)
  let value = m_proxy_info__build_direct_proxy.invoke_static_obj(args)
  args.drop_locals()
  m_proxy_info__build_direct_proxy.release_args()
  match value {
    None => None
    Some(obj) => Some(ProxyInfo::from_jobject(obj))
  }
}

///|
let m_proxy_info__build_direct_proxy_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"buildDirectProxy", b"(Ljava/lang/String;ILjava/util/List;)Landroid/net/ProxyInfo;",
  true,
)

///|
/// Constructs a `ProxyInfo` object that points at a Direct proxy on the specified host and port.
/// signature: (Ljava/lang/String;ILjava/util/List<Ljava/lang/String;>;)Landroid/net/ProxyInfo;
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#buildDirectProxy(java.lang.String,%20int,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] ProxyInfo::build_direct_proxy_list(
  host : String,
  port : Int32,
  excl_list : T,
) -> ProxyInfo? {
  let args = m_proxy_info__build_direct_proxy_list.borrow_args(3)
  args.set_string(0, host)
  args.set_i32(1, port)
  let held2 = excl_list.as_list().as_jobject()
  args.set_obj(2, held2)
  let value = m_proxy_info__build_direct_proxy_list.invoke_static_obj(args)
  args.drop_locals()
  m_proxy_info__build_direct_proxy_list.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ProxyInfo::from_jobject(obj))
  }
}

///|
let m_proxy_info__build_pac_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"buildPacProxy", b"(Landroid/net/Uri;)Landroid/net/ProxyInfo;",
  true,
)

///|
/// Construct a `ProxyInfo` that will download and run the PAC script at the specified URL.
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#buildPacProxy(android.net.Uri)>
pub fn[T : IsUri] ProxyInfo::build_pac_proxy(pac_uri : T) -> ProxyInfo? {
  let value = m_proxy_info__build_pac_proxy.invoke_static_obj_obj(
    pac_uri.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ProxyInfo::from_jobject(obj))
  }
}

///|
let m_proxy_info__build_pac_proxy_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"buildPacProxy", b"(Landroid/net/Uri;I)Landroid/net/ProxyInfo;",
  true,
)

///|
/// Construct a `ProxyInfo` object that will download and run the PAC script at the specified URL and port.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#buildPacProxy(android.net.Uri,%20int)>
pub fn[T : IsUri] ProxyInfo::build_pac_proxy_int(
  pac_url : T,
  port : Int32,
) -> ProxyInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_proxy_info__build_pac_proxy_int.borrow_args(2)
  let held0 = pac_url.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, port)
  let value = m_proxy_info__build_pac_proxy_int.invoke_static_obj(args)
  m_proxy_info__build_pac_proxy_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProxyInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProxyInfo::from_jobject(obj)
  }
}

///|
pub fn ProxyInfo::build_pac_proxy_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_proxy_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"describeContents", b"()I", false,
)

///|
/// Implement the Parcelable interface
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#describeContents()>
pub fn ProxyInfo::describe_contents(self : ProxyInfo) -> Int32 {
  let value = m_proxy_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_proxy_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ProxyInfo::equals(
  self : ProxyInfo,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_proxy_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_proxy_info__exclusion_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"getExclusionList", b"()[Ljava/lang/String;", false,
)

///|
/// When configured to use a Direct Proxy this returns the list of hosts for which the proxy is ignored.
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#getExclusionList()>
pub fn ProxyInfo::exclusion_list(
  self : ProxyInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_proxy_info__exclusion_list.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_proxy_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#hashCode()>
pub fn ProxyInfo::hash_code(self : ProxyInfo) -> Int32 {
  let value = m_proxy_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_proxy_info__host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"getHost", b"()Ljava/lang/String;", false,
)

///|
/// When configured to use a Direct Proxy this returns the host of the proxy.
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#getHost()>
pub fn ProxyInfo::host(self : ProxyInfo) -> String? {
  let value = m_proxy_info__host.invoke_string_0(self.0)
  value
}

///|
let m_proxy_info__is_valid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"isValid", b"()Z", false,
)

///|
/// Return true if the pattern of proxy is valid, otherwise return false.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#isValid()>
pub fn ProxyInfo::is_valid(self : ProxyInfo) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_proxy_info__is_valid.invoke_bool_0(self.0)
  value
}

///|
pub fn ProxyInfo::is_valid_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_proxy_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"<init>", b"(Landroid/net/ProxyInfo;)V", false,
)

///|
/// A copy constructor to hold proxy properties.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#ProxyInfo(android.net.ProxyInfo)>
pub fn[T : IsProxyInfo] ProxyInfo::new(
  source : T?,
) -> ProxyInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match source {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_proxy_info().as_jobject()
  }
  let made = m_proxy_info__new.invoke_new_obj(held0)
  match made {
    Some(obj) => ProxyInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProxyInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ProxyInfo::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_proxy_info__pac_file_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"getPacFileUrl", b"()Landroid/net/Uri;", false,
)

///|
/// Returns the URL of the current PAC script or null if there is no PAC script.
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#getPacFileUrl()>
pub fn ProxyInfo::pac_file_url(self : ProxyInfo) -> Uri? {
  let value = m_proxy_info__pac_file_url.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Uri::from_jobject(obj))
  }
}

///|
let m_proxy_info__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"getPort", b"()I", false,
)

///|
/// When configured to use a Direct Proxy this returns the port of the proxy
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#getPort()>
pub fn ProxyInfo::port(self : ProxyInfo) -> Int32 {
  let value = m_proxy_info__port.invoke_i32_0(self.0)
  value
}

///|
let m_proxy_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#toString()>
pub fn ProxyInfo::to_string_(self : ProxyInfo) -> String? {
  let value = m_proxy_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_proxy_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ProxyInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Implement the Parcelable interface.
/// Docs: <https://developer.android.com/reference/android/net/ProxyInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ProxyInfo::write_to_parcel(
  self : ProxyInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_proxy_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ProxyInfo::cast(obj : T) -> ProxyInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
