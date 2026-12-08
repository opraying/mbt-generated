///|
/// Coarse-grained network state.
/// signature: Ljava/lang/Enum<Landroid/net/NetworkInfo$State;>;
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.State>
/// java: android.net.NetworkInfo$State
pub struct NetworkInfo_State(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetworkInfo_State with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetworkInfo_State with fn from_jobject(obj) {
  NetworkInfo_State(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetworkInfo_State with fn static_class_name() {
  Some(b"android/net/NetworkInfo$State")
}

///|
pub impl Eq for NetworkInfo_State with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetworkInfo_State with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetworkInfo_State with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetworkInfo_State with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetworkInfo_State with Eq::{equal, not_equal}

///|
pub extend NetworkInfo_State with Hash::{hash_combine, hash}

///|
pub extend NetworkInfo_State with Show::{output, to_string}

///|
pub impl @debug.Debug for NetworkInfo_State with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NetworkInfo_State",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NetworkInfo_State with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetworkInfo_State {
  fn as_network_info_state(Self) -> NetworkInfo_State
}

///|
pub impl IsNetworkInfo_State for NetworkInfo_State with fn as_network_info_state(
  self,
) {
  self
}

///|
pub extend NetworkInfo_State with IsNetworkInfo_State::{as_network_info_state}

///|
pub impl @JavaIo.IsSerializable for NetworkInfo_State with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NetworkInfo_State with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for NetworkInfo_State with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NetworkInfo_State with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for NetworkInfo_State with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NetworkInfo_State with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for NetworkInfo_State with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NetworkInfo_State with @JavaLang.IsObject::{as_object}

///|
let f_network_info_state__connected : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$State", b"CONNECTED", b"Landroid/net/NetworkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.State#CONNECTED>
pub fn NetworkInfo_State::get_connected() -> NetworkInfo_State {
  match f_network_info_state__connected.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_State::from_jobject(obj)
  }
}

///|
let f_network_info_state__connecting : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$State", b"CONNECTING", b"Landroid/net/NetworkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.State#CONNECTING>
pub fn NetworkInfo_State::get_connecting() -> NetworkInfo_State {
  match f_network_info_state__connecting.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_State::from_jobject(obj)
  }
}

///|
let f_network_info_state__disconnected : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$State", b"DISCONNECTED", b"Landroid/net/NetworkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.State#DISCONNECTED>
pub fn NetworkInfo_State::get_disconnected() -> NetworkInfo_State {
  match f_network_info_state__disconnected.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_State::from_jobject(obj)
  }
}

///|
let f_network_info_state__disconnecting : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$State", b"DISCONNECTING", b"Landroid/net/NetworkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.State#DISCONNECTING>
pub fn NetworkInfo_State::get_disconnecting() -> NetworkInfo_State {
  match f_network_info_state__disconnecting.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_State::from_jobject(obj)
  }
}

///|
let f_network_info_state__suspended : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$State", b"SUSPENDED", b"Landroid/net/NetworkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.State#SUSPENDED>
pub fn NetworkInfo_State::get_suspended() -> NetworkInfo_State {
  match f_network_info_state__suspended.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_State::from_jobject(obj)
  }
}

///|
let f_network_info_state__unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo$State", b"UNKNOWN", b"Landroid/net/NetworkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.State#UNKNOWN>
pub fn NetworkInfo_State::get_unknown() -> NetworkInfo_State {
  match f_network_info_state__unknown.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_State::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_State::from_jobject(obj)
  }
}

///|
let m_network_info_state__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo$State", b"valueOf", b"(Ljava/lang/String;)Landroid/net/NetworkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.State#valueOf(java.lang.String)>
pub fn NetworkInfo_State::value_of(name : String) -> NetworkInfo_State? {
  let args = m_network_info_state__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_network_info_state__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_network_info_state__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(NetworkInfo_State::from_jobject(obj))
  }
}

///|
let m_network_info_state__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo$State", b"values", b"()[Landroid/net/NetworkInfo$State;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo.State#values()>
pub fn NetworkInfo_State::values() -> @JniRuntime.JObjectArray[
  NetworkInfo_State,
]? {
  let value = m_network_info_state__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NetworkInfo_State::cast(
  obj : T,
) -> NetworkInfo_State? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NetworkInfo_State::name(self : NetworkInfo_State) -> String {
  let super_ : @JavaLang.Enum[NetworkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NetworkInfo_State::ordinal(self : NetworkInfo_State) -> Int32 {
  let super_ : @JavaLang.Enum[NetworkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NetworkInfo_State::to_string_(self : NetworkInfo_State) -> String {
  let super_ : @JavaLang.Enum[NetworkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NetworkInfo_State::equals(
  self : NetworkInfo_State,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NetworkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NetworkInfo_State::hash_code(self : NetworkInfo_State) -> Int32 {
  let super_ : @JavaLang.Enum[NetworkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NetworkInfo_State::clone(
  self : NetworkInfo_State,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NetworkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNetworkInfo_State] NetworkInfo_State::compare_to(
  self : NetworkInfo_State,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NetworkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_network_info_state())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NetworkInfo_State::declaring_class(
  self : NetworkInfo_State,
) -> @JavaLang.Class[NetworkInfo_State] {
  let super_ : @JavaLang.Enum[NetworkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NetworkInfo_State::finalize(self : NetworkInfo_State) -> Unit {
  let super_ : @JavaLang.Enum[NetworkInfo_State] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
