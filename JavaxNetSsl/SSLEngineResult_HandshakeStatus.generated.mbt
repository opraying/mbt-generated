///|
/// signature: Ljava/lang/Enum<Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;>;
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.HandshakeStatus>
/// java: javax.net.ssl.SSLEngineResult$HandshakeStatus
pub struct SSLEngineResult_HandshakeStatus(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLEngineResult_HandshakeStatus with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLEngineResult_HandshakeStatus with fn from_jobject(
  obj,
) {
  SSLEngineResult_HandshakeStatus(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLEngineResult_HandshakeStatus with fn static_class_name() {
  Some(b"javax/net/ssl/SSLEngineResult$HandshakeStatus")
}

///|
pub impl Eq for SSLEngineResult_HandshakeStatus with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLEngineResult_HandshakeStatus with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLEngineResult_HandshakeStatus with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLEngineResult_HandshakeStatus with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLEngineResult_HandshakeStatus with Eq::{equal, not_equal}

///|
pub extend SSLEngineResult_HandshakeStatus with Hash::{hash_combine, hash}

///|
pub extend SSLEngineResult_HandshakeStatus with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLEngineResult_HandshakeStatus with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLEngineResult_HandshakeStatus",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLEngineResult_HandshakeStatus with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLEngineResult_HandshakeStatus {
  fn as_ssl_engine_result_handshake_status(Self) -> SSLEngineResult_HandshakeStatus
}

///|
pub impl IsSSLEngineResult_HandshakeStatus for SSLEngineResult_HandshakeStatus with fn as_ssl_engine_result_handshake_status(
  self,
) {
  self
}

///|
pub extend SSLEngineResult_HandshakeStatus with IsSSLEngineResult_HandshakeStatus::{
  as_ssl_engine_result_handshake_status,
}

///|
pub impl @JavaIo.IsSerializable for SSLEngineResult_HandshakeStatus with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SSLEngineResult_HandshakeStatus with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for SSLEngineResult_HandshakeStatus with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend SSLEngineResult_HandshakeStatus with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for SSLEngineResult_HandshakeStatus with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend SSLEngineResult_HandshakeStatus with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for SSLEngineResult_HandshakeStatus with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLEngineResult_HandshakeStatus with @JavaLang.IsObject::{as_object}

///|
let f_ssl_engine_result_handshake_status__finished : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/net/ssl/SSLEngineResult$HandshakeStatus", b"FINISHED", b"Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.HandshakeStatus#FINISHED>
pub fn SSLEngineResult_HandshakeStatus::get_finished() -> SSLEngineResult_HandshakeStatus {
  match f_ssl_engine_result_handshake_status__finished.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SSLEngineResult_HandshakeStatus::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SSLEngineResult_HandshakeStatus::from_jobject(obj)
  }
}

///|
let f_ssl_engine_result_handshake_status__need_task : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/net/ssl/SSLEngineResult$HandshakeStatus", b"NEED_TASK", b"Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.HandshakeStatus#NEED_TASK>
pub fn SSLEngineResult_HandshakeStatus::get_need_task() -> SSLEngineResult_HandshakeStatus {
  match f_ssl_engine_result_handshake_status__need_task.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SSLEngineResult_HandshakeStatus::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SSLEngineResult_HandshakeStatus::from_jobject(obj)
  }
}

///|
let f_ssl_engine_result_handshake_status__need_unwrap : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/net/ssl/SSLEngineResult$HandshakeStatus", b"NEED_UNWRAP", b"Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.HandshakeStatus#NEED_UNWRAP>
pub fn SSLEngineResult_HandshakeStatus::get_need_unwrap() -> SSLEngineResult_HandshakeStatus {
  match f_ssl_engine_result_handshake_status__need_unwrap.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SSLEngineResult_HandshakeStatus::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SSLEngineResult_HandshakeStatus::from_jobject(obj)
  }
}

///|
let f_ssl_engine_result_handshake_status__need_wrap : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/net/ssl/SSLEngineResult$HandshakeStatus", b"NEED_WRAP", b"Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.HandshakeStatus#NEED_WRAP>
pub fn SSLEngineResult_HandshakeStatus::get_need_wrap() -> SSLEngineResult_HandshakeStatus {
  match f_ssl_engine_result_handshake_status__need_wrap.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SSLEngineResult_HandshakeStatus::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SSLEngineResult_HandshakeStatus::from_jobject(obj)
  }
}

///|
let f_ssl_engine_result_handshake_status__not_handshaking : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/net/ssl/SSLEngineResult$HandshakeStatus", b"NOT_HANDSHAKING", b"Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.HandshakeStatus#NOT_HANDSHAKING>
pub fn SSLEngineResult_HandshakeStatus::get_not_handshaking() -> SSLEngineResult_HandshakeStatus {
  match f_ssl_engine_result_handshake_status__not_handshaking.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SSLEngineResult_HandshakeStatus::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SSLEngineResult_HandshakeStatus::from_jobject(obj)
  }
}

///|
let m_ssl_engine_result_handshake_status__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngineResult$HandshakeStatus", b"valueOf", b"(Ljava/lang/String;)Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.HandshakeStatus#valueOf(java.lang.String)>
pub fn SSLEngineResult_HandshakeStatus::value_of(
  name : String,
) -> SSLEngineResult_HandshakeStatus? {
  let args = m_ssl_engine_result_handshake_status__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_ssl_engine_result_handshake_status__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_ssl_engine_result_handshake_status__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(SSLEngineResult_HandshakeStatus::from_jobject(obj))
  }
}

///|
let m_ssl_engine_result_handshake_status__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngineResult$HandshakeStatus", b"values", b"()[Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.HandshakeStatus#values()>
pub fn SSLEngineResult_HandshakeStatus::values() -> @JniRuntime.JObjectArray[
  SSLEngineResult_HandshakeStatus,
]? {
  let value = m_ssl_engine_result_handshake_status__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLEngineResult_HandshakeStatus::cast(
  obj : T,
) -> SSLEngineResult_HandshakeStatus? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn SSLEngineResult_HandshakeStatus::name(
  self : SSLEngineResult_HandshakeStatus,
) -> String {
  let super_ : @JavaLang.Enum[SSLEngineResult_HandshakeStatus] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn SSLEngineResult_HandshakeStatus::ordinal(
  self : SSLEngineResult_HandshakeStatus,
) -> Int32 {
  let super_ : @JavaLang.Enum[SSLEngineResult_HandshakeStatus] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn SSLEngineResult_HandshakeStatus::to_string_(
  self : SSLEngineResult_HandshakeStatus,
) -> String {
  let super_ : @JavaLang.Enum[SSLEngineResult_HandshakeStatus] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SSLEngineResult_HandshakeStatus::equals(
  self : SSLEngineResult_HandshakeStatus,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[SSLEngineResult_HandshakeStatus] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn SSLEngineResult_HandshakeStatus::hash_code(
  self : SSLEngineResult_HandshakeStatus,
) -> Int32 {
  let super_ : @JavaLang.Enum[SSLEngineResult_HandshakeStatus] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn SSLEngineResult_HandshakeStatus::clone(
  self : SSLEngineResult_HandshakeStatus,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[SSLEngineResult_HandshakeStatus] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsSSLEngineResult_HandshakeStatus] SSLEngineResult_HandshakeStatus::compare_to(
  self : SSLEngineResult_HandshakeStatus,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[SSLEngineResult_HandshakeStatus] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_ssl_engine_result_handshake_status())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn SSLEngineResult_HandshakeStatus::declaring_class(
  self : SSLEngineResult_HandshakeStatus,
) -> @JavaLang.Class[SSLEngineResult_HandshakeStatus] {
  let super_ : @JavaLang.Enum[SSLEngineResult_HandshakeStatus] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn SSLEngineResult_HandshakeStatus::finalize(
  self : SSLEngineResult_HandshakeStatus,
) -> Unit {
  let super_ : @JavaLang.Enum[SSLEngineResult_HandshakeStatus] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
