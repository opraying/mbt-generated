///|
/// Builder used to create `NetworkRequest` objects.
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder>
/// java: android.net.NetworkRequest$Builder
pub struct NetworkRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetworkRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetworkRequest_Builder with fn from_jobject(
  obj,
) {
  NetworkRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetworkRequest_Builder with fn static_class_name() {
  Some(b"android/net/NetworkRequest$Builder")
}

///|
pub impl Eq for NetworkRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetworkRequest_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetworkRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetworkRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetworkRequest_Builder with Eq::{equal, not_equal}

///|
pub extend NetworkRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend NetworkRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for NetworkRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NetworkRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NetworkRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetworkRequest_Builder {
  fn as_network_request_builder(Self) -> NetworkRequest_Builder
}

///|
pub impl IsNetworkRequest_Builder for NetworkRequest_Builder with fn as_network_request_builder(
  self,
) {
  self
}

///|
pub extend NetworkRequest_Builder with IsNetworkRequest_Builder::{
  as_network_request_builder,
}

///|
pub impl @JavaLang.IsObject for NetworkRequest_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NetworkRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_network_request_builder__add_capability : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"addCapability", b"(I)Landroid/net/NetworkRequest$Builder;",
  false,
)

///|
/// Add the given capability requirement to this builder.
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#addCapability(int)>
pub fn NetworkRequest_Builder::add_capability(
  self : NetworkRequest_Builder,
  capability : Int32,
) -> NetworkRequest_Builder {
  let value = m_network_request_builder__add_capability.invoke_obj_i32(
    self.0,
    capability,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkRequest_Builder::from_jobject(obj)
  }
}

///|
let m_network_request_builder__add_transport_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"addTransportType", b"(I)Landroid/net/NetworkRequest$Builder;",
  false,
)

///|
/// Adds the given transport requirement to this builder.
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#addTransportType(int)>
pub fn NetworkRequest_Builder::add_transport_type(
  self : NetworkRequest_Builder,
  transport_type : Int32,
) -> NetworkRequest_Builder {
  let value = m_network_request_builder__add_transport_type.invoke_obj_i32(
    self.0,
    transport_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkRequest_Builder::from_jobject(obj)
  }
}

///|
let m_network_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"build", b"()Landroid/net/NetworkRequest;",
  false,
)

///|
/// Build `NetworkRequest` give the current set of capabilities.
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#build()>
pub fn NetworkRequest_Builder::build(
  self : NetworkRequest_Builder,
) -> NetworkRequest? {
  let value = m_network_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NetworkRequest::from_jobject(obj))
  }
}

///|
let m_network_request_builder__clear_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"clearCapabilities", b"()Landroid/net/NetworkRequest$Builder;",
  false,
)

///|
/// Completely clears all the `NetworkCapabilities` from this builder instance, removing even the capabilities that are set by default when the object is constructed.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#clearCapabilities()>
pub fn NetworkRequest_Builder::clear_capabilities(
  self : NetworkRequest_Builder,
) -> NetworkRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_network_request_builder__clear_capabilities.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn NetworkRequest_Builder::clear_capabilities_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_network_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"<init>", b"()V", false,
)

///|
/// Default constructor for Builder.
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#Builder()>
pub fn NetworkRequest_Builder::new() -> NetworkRequest_Builder {
  let made = m_network_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => NetworkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NetworkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_network_request_builder__new_network_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"<init>", b"(Landroid/net/NetworkRequest;)V",
  false,
)

///|
/// Creates a new Builder of NetworkRequest from an existing instance.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#Builder(android.net.NetworkRequest)>
pub fn[T : IsNetworkRequest] NetworkRequest_Builder::new_network_request(
  request : T,
) -> NetworkRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_network_request_builder__new_network_request.invoke_new_obj(
    request.as_network_request().as_jobject(),
  )
  match made {
    Some(obj) => NetworkRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NetworkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn NetworkRequest_Builder::new_network_request_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_network_request_builder__remove_capability : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"removeCapability", b"(I)Landroid/net/NetworkRequest$Builder;",
  false,
)

///|
/// Removes (if found) the given capability from this builder instance.
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#removeCapability(int)>
pub fn NetworkRequest_Builder::remove_capability(
  self : NetworkRequest_Builder,
  capability : Int32,
) -> NetworkRequest_Builder {
  let value = m_network_request_builder__remove_capability.invoke_obj_i32(
    self.0,
    capability,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkRequest_Builder::from_jobject(obj)
  }
}

///|
let m_network_request_builder__remove_transport_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"removeTransportType", b"(I)Landroid/net/NetworkRequest$Builder;",
  false,
)

///|
/// Removes (if found) the given transport from this builder instance.
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#removeTransportType(int)>
pub fn NetworkRequest_Builder::remove_transport_type(
  self : NetworkRequest_Builder,
  transport_type : Int32,
) -> NetworkRequest_Builder {
  let value = m_network_request_builder__remove_transport_type.invoke_obj_i32(
    self.0,
    transport_type,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkRequest_Builder::from_jobject(obj)
  }
}

///|
let m_network_request_builder__set_include_other_uid_networks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"setIncludeOtherUidNetworks", b"(Z)Landroid/net/NetworkRequest$Builder;",
  false,
)

///|
/// Specifies whether the built request should also match networks that do not apply to the calling UID.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#setIncludeOtherUidNetworks(boolean)>
pub fn NetworkRequest_Builder::set_include_other_uid_networks(
  self : NetworkRequest_Builder,
  include_ : Bool,
) -> NetworkRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_network_request_builder__set_include_other_uid_networks.borrow_args(
    1,
  )
  args.set_bool(0, include_)
  let value = m_network_request_builder__set_include_other_uid_networks.invoke_obj(
    self.0,
    args,
  )
  m_network_request_builder__set_include_other_uid_networks.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn NetworkRequest_Builder::set_include_other_uid_networks_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_network_request_builder__set_network_specifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"setNetworkSpecifier", b"(Ljava/lang/String;)Landroid/net/NetworkRequest$Builder;",
  false,
)

///|
/// Sets the optional bearer specific network specifier.
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#setNetworkSpecifier(java.lang.String)>
pub fn NetworkRequest_Builder::set_network_specifier(
  self : NetworkRequest_Builder,
  network_specifier : String,
) -> NetworkRequest_Builder {
  let args = m_network_request_builder__set_network_specifier.borrow_args(1)
  args.set_string(0, network_specifier)
  let value = m_network_request_builder__set_network_specifier.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_network_request_builder__set_network_specifier.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkRequest_Builder::from_jobject(obj)
  }
}

///|
let m_network_request_builder__set_network_specifier_network_specifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"setNetworkSpecifier", b"(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkRequest$Builder;",
  false,
)

///|
/// Sets the optional bearer specific network specifier.
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#setNetworkSpecifier(android.net.NetworkSpecifier)>
pub fn[T : IsNetworkSpecifier] NetworkRequest_Builder::set_network_specifier_network_specifier(
  self : NetworkRequest_Builder,
  network_specifier : T,
) -> NetworkRequest_Builder {
  let value = m_network_request_builder__set_network_specifier_network_specifier.invoke_obj_obj(
    self.0,
    network_specifier.as_network_specifier().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkRequest_Builder::from_jobject(obj)
  }
}

///|
let m_network_request_builder__set_subscription_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest$Builder", b"setSubscriptionIds", b"(Ljava/util/Set;)Landroid/net/NetworkRequest$Builder;",
  false,
)

///|
/// Sets the optional subscription ID set.
/// signature: (Ljava/util/Set<Ljava/lang/Integer;>;)Landroid/net/NetworkRequest$Builder;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest.Builder#setSubscriptionIds(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] NetworkRequest_Builder::set_subscription_ids(
  self : NetworkRequest_Builder,
  sub_ids : T,
) -> NetworkRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_network_request_builder__set_subscription_ids.invoke_obj_obj(
    self.0,
    sub_ids.as_set().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn NetworkRequest_Builder::set_subscription_ids_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] NetworkRequest_Builder::cast(
  obj : T,
) -> NetworkRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
