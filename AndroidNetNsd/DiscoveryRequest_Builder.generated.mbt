///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest.Builder>
/// java: android.net.nsd.DiscoveryRequest$Builder
pub struct DiscoveryRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DiscoveryRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DiscoveryRequest_Builder with fn from_jobject(
  obj,
) {
  DiscoveryRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DiscoveryRequest_Builder with fn static_class_name() {
  Some(b"android/net/nsd/DiscoveryRequest$Builder")
}

///|
pub impl Eq for DiscoveryRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DiscoveryRequest_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DiscoveryRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DiscoveryRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DiscoveryRequest_Builder with Eq::{equal, not_equal}

///|
pub extend DiscoveryRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend DiscoveryRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for DiscoveryRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DiscoveryRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DiscoveryRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsDiscoveryRequest_Builder {
  fn as_discovery_request_builder(Self) -> DiscoveryRequest_Builder
}

///|
pub impl IsDiscoveryRequest_Builder for DiscoveryRequest_Builder with fn as_discovery_request_builder(
  self,
) {
  self
}

///|
pub extend DiscoveryRequest_Builder with IsDiscoveryRequest_Builder::{
  as_discovery_request_builder,
}

///|
pub impl @JavaLang.IsObject for DiscoveryRequest_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DiscoveryRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_discovery_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest$Builder", b"build", b"()Landroid/net/nsd/DiscoveryRequest;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest.Builder#build()>
pub fn DiscoveryRequest_Builder::build(
  self : DiscoveryRequest_Builder,
) -> DiscoveryRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_discovery_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DiscoveryRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DiscoveryRequest::from_jobject(obj)
  }
}

///|
pub fn DiscoveryRequest_Builder::build_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_discovery_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest$Builder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest.Builder#Builder(java.lang.String)>
pub fn DiscoveryRequest_Builder::new(
  service_type : String,
) -> DiscoveryRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_discovery_request_builder__new.borrow_args(1)
  args.set_string(0, service_type)
  let made = m_discovery_request_builder__new.invoke_new(args)
  args.drop_locals()
  m_discovery_request_builder__new.release_args()
  match made {
    Some(obj) => DiscoveryRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DiscoveryRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DiscoveryRequest_Builder::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_discovery_request_builder__set_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest$Builder", b"setNetwork", b"(Landroid/net/Network;)Landroid/net/nsd/DiscoveryRequest$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest.Builder#setNetwork(android.net.Network)>
pub fn[T : @AndroidNet.IsNetwork] DiscoveryRequest_Builder::set_network(
  self : DiscoveryRequest_Builder,
  network : T?,
) -> DiscoveryRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  let value = m_discovery_request_builder__set_network.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DiscoveryRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DiscoveryRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn DiscoveryRequest_Builder::set_network_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_discovery_request_builder__set_subtype : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest$Builder", b"setSubtype", b"(Ljava/lang/String;)Landroid/net/nsd/DiscoveryRequest$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest.Builder#setSubtype(java.lang.String)>
pub fn DiscoveryRequest_Builder::set_subtype(
  self : DiscoveryRequest_Builder,
  subtype : String?,
) -> DiscoveryRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_discovery_request_builder__set_subtype.borrow_args(1)
  args.set_string_opt(0, subtype)
  let value = m_discovery_request_builder__set_subtype.invoke_obj(self.0, args)
  args.drop_locals()
  m_discovery_request_builder__set_subtype.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DiscoveryRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DiscoveryRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn DiscoveryRequest_Builder::set_subtype_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DiscoveryRequest_Builder::cast(
  obj : T,
) -> DiscoveryRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
