///|
/// The fine-grained state of a network connection.
/// signature: Ljava/lang/Enum<Landroid/net/NetworkInfo$DetailedState;>;
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState>
/// java: android.net.NetworkInfo$DetailedState
pub struct NetworkInfo_DetailedState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetworkInfo_DetailedState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetworkInfo_DetailedState with fn from_jobject(
  obj,
) {
  NetworkInfo_DetailedState(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetworkInfo_DetailedState with fn static_class_name() {
  Some(b"android/net/NetworkInfo$DetailedState")
}

///|
pub impl Eq for NetworkInfo_DetailedState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetworkInfo_DetailedState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetworkInfo_DetailedState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetworkInfo_DetailedState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetworkInfo_DetailedState with Eq::{equal, not_equal}

///|
pub extend NetworkInfo_DetailedState with Hash::{hash_combine, hash}

///|
pub extend NetworkInfo_DetailedState with Show::{output, to_string}

///|
pub impl @debug.Debug for NetworkInfo_DetailedState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NetworkInfo_DetailedState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NetworkInfo_DetailedState with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetworkInfo_DetailedState {
  fn as_network_info_detailed_state(Self) -> NetworkInfo_DetailedState
}

///|
pub impl IsNetworkInfo_DetailedState for NetworkInfo_DetailedState with fn as_network_info_detailed_state(
  self,
) {
  self
}

///|
pub extend NetworkInfo_DetailedState with IsNetworkInfo_DetailedState::{
  as_network_info_detailed_state,
}

///|
pub impl @JavaIo.IsSerializable for NetworkInfo_DetailedState with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NetworkInfo_DetailedState with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for NetworkInfo_DetailedState with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NetworkInfo_DetailedState with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for NetworkInfo_DetailedState with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NetworkInfo_DetailedState with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for NetworkInfo_DetailedState with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NetworkInfo_DetailedState with @JavaLang.IsObject::{as_object}

///|
let f_network_info_detailed_state__authenticating : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"AUTHENTICATING", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#AUTHENTICATING>
pub fn NetworkInfo_DetailedState::get_authenticating() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__authenticating.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__blocked : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"BLOCKED", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#BLOCKED>
pub fn NetworkInfo_DetailedState::get_blocked() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__blocked.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__captive_portal_check : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"CAPTIVE_PORTAL_CHECK", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#CAPTIVE_PORTAL_CHECK>
pub fn NetworkInfo_DetailedState::get_captive_portal_check() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__captive_portal_check.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__connected : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"CONNECTED", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#CONNECTED>
pub fn NetworkInfo_DetailedState::get_connected() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__connected.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__connecting : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"CONNECTING", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#CONNECTING>
pub fn NetworkInfo_DetailedState::get_connecting() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__connecting.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__disconnected : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"DISCONNECTED", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#DISCONNECTED>
pub fn NetworkInfo_DetailedState::get_disconnected() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__disconnected.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__disconnecting : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"DISCONNECTING", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#DISCONNECTING>
pub fn NetworkInfo_DetailedState::get_disconnecting() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__disconnecting.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__failed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"FAILED", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#FAILED>
pub fn NetworkInfo_DetailedState::get_failed() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__failed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__idle : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"IDLE", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#IDLE>
pub fn NetworkInfo_DetailedState::get_idle() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__idle.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__obtaining_ipaddr : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"OBTAINING_IPADDR", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#OBTAINING_IPADDR>
pub fn NetworkInfo_DetailedState::get_obtaining_ipaddr() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__obtaining_ipaddr.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__scanning : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"SCANNING", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#SCANNING>
pub fn NetworkInfo_DetailedState::get_scanning() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__scanning.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__suspended : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"SUSPENDED", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#SUSPENDED>
pub fn NetworkInfo_DetailedState::get_suspended() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__suspended.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let f_network_info_detailed_state__verifying_poor_link : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$DetailedState", b"VERIFYING_POOR_LINK", b"Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#VERIFYING_POOR_LINK>
pub fn NetworkInfo_DetailedState::get_verifying_poor_link() -> NetworkInfo_DetailedState {
  match f_network_info_detailed_state__verifying_poor_link.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let m_network_info_detailed_state__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo$DetailedState", b"valueOf", b"(Ljava/lang/String;)Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#valueOf(java.lang.String)>
pub fn NetworkInfo_DetailedState::value_of(
  name : String,
) -> NetworkInfo_DetailedState? {
  let args = m_network_info_detailed_state__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_network_info_detailed_state__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_network_info_detailed_state__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(NetworkInfo_DetailedState::from_jobject(obj))
  }
}

///|
let m_network_info_detailed_state__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo$DetailedState", b"values", b"()[Landroid/net/NetworkInfo$DetailedState;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.DetailedState#values()>
pub fn NetworkInfo_DetailedState::values() -> @JniRuntime.JObjectArray[
  NetworkInfo_DetailedState,
]? {
  let value = m_network_info_detailed_state__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NetworkInfo_DetailedState::cast(
  obj : T,
) -> NetworkInfo_DetailedState? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NetworkInfo_DetailedState::name(
  self : NetworkInfo_DetailedState,
) -> String {
  let super_ : @JavaLang.Enum[NetworkInfo_DetailedState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NetworkInfo_DetailedState::ordinal(
  self : NetworkInfo_DetailedState,
) -> Int32 {
  let super_ : @JavaLang.Enum[NetworkInfo_DetailedState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NetworkInfo_DetailedState::to_string_(
  self : NetworkInfo_DetailedState,
) -> String {
  let super_ : @JavaLang.Enum[NetworkInfo_DetailedState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NetworkInfo_DetailedState::equals(
  self : NetworkInfo_DetailedState,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NetworkInfo_DetailedState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NetworkInfo_DetailedState::hash_code(
  self : NetworkInfo_DetailedState,
) -> Int32 {
  let super_ : @JavaLang.Enum[NetworkInfo_DetailedState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NetworkInfo_DetailedState::clone(
  self : NetworkInfo_DetailedState,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NetworkInfo_DetailedState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNetworkInfo_DetailedState] NetworkInfo_DetailedState::compare_to(
  self : NetworkInfo_DetailedState,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NetworkInfo_DetailedState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_network_info_detailed_state())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NetworkInfo_DetailedState::declaring_class(
  self : NetworkInfo_DetailedState,
) -> @JavaLang.Class[NetworkInfo_DetailedState] {
  let super_ : @JavaLang.Enum[NetworkInfo_DetailedState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NetworkInfo_DetailedState::finalize(
  self : NetworkInfo_DetailedState,
) -> Unit {
  let super_ : @JavaLang.Enum[NetworkInfo_DetailedState] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
