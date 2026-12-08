///|
/// signature: Ljava/lang/Enum<Ljavax/net/ssl/SSLEngineResult$Status;>;
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.Status>
/// java: javax.net.ssl.SSLEngineResult$Status
pub struct SSLEngineResult_Status(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLEngineResult_Status with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLEngineResult_Status with fn from_jobject(
  obj,
) {
  SSLEngineResult_Status(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLEngineResult_Status with fn static_class_name() {
  Some(b"javax/net/ssl/SSLEngineResult$Status")
}

///|
pub impl Eq for SSLEngineResult_Status with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLEngineResult_Status with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLEngineResult_Status with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLEngineResult_Status with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLEngineResult_Status with Eq::{equal, not_equal}

///|
pub extend SSLEngineResult_Status with Hash::{hash_combine, hash}

///|
pub extend SSLEngineResult_Status with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLEngineResult_Status with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLEngineResult_Status",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLEngineResult_Status with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLEngineResult_Status {
  fn as_ssl_engine_result_status(Self) -> SSLEngineResult_Status
}

///|
pub impl IsSSLEngineResult_Status for SSLEngineResult_Status with fn as_ssl_engine_result_status(
  self,
) {
  self
}

///|
pub extend SSLEngineResult_Status with IsSSLEngineResult_Status::{
  as_ssl_engine_result_status,
}

///|
pub impl @JavaIo.IsSerializable for SSLEngineResult_Status with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SSLEngineResult_Status with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for SSLEngineResult_Status with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend SSLEngineResult_Status with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for SSLEngineResult_Status with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend SSLEngineResult_Status with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for SSLEngineResult_Status with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLEngineResult_Status with @JavaLang.IsObject::{as_object}

///|
let f_ssl_engine_result_status__buffer_overflow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/net/ssl/SSLEngineResult$Status", b"BUFFER_OVERFLOW", b"Ljavax/net/ssl/SSLEngineResult$Status;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.Status#BUFFER_OVERFLOW>
pub fn SSLEngineResult_Status::get_buffer_overflow() -> SSLEngineResult_Status {
  match f_ssl_engine_result_status__buffer_overflow.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SSLEngineResult_Status::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SSLEngineResult_Status::from_jobject(obj)
  }
}

///|
let f_ssl_engine_result_status__buffer_underflow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/net/ssl/SSLEngineResult$Status", b"BUFFER_UNDERFLOW", b"Ljavax/net/ssl/SSLEngineResult$Status;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.Status#BUFFER_UNDERFLOW>
pub fn SSLEngineResult_Status::get_buffer_underflow() -> SSLEngineResult_Status {
  match f_ssl_engine_result_status__buffer_underflow.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SSLEngineResult_Status::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SSLEngineResult_Status::from_jobject(obj)
  }
}

///|
let f_ssl_engine_result_status__closed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/net/ssl/SSLEngineResult$Status", b"CLOSED", b"Ljavax/net/ssl/SSLEngineResult$Status;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.Status#CLOSED>
pub fn SSLEngineResult_Status::get_closed() -> SSLEngineResult_Status {
  match f_ssl_engine_result_status__closed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SSLEngineResult_Status::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SSLEngineResult_Status::from_jobject(obj)
  }
}

///|
let f_ssl_engine_result_status__ok : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/net/ssl/SSLEngineResult$Status", b"OK", b"Ljavax/net/ssl/SSLEngineResult$Status;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.Status#OK>
pub fn SSLEngineResult_Status::get_ok() -> SSLEngineResult_Status {
  match f_ssl_engine_result_status__ok.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SSLEngineResult_Status::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SSLEngineResult_Status::from_jobject(obj)
  }
}

///|
let m_ssl_engine_result_status__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngineResult$Status", b"valueOf", b"(Ljava/lang/String;)Ljavax/net/ssl/SSLEngineResult$Status;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.Status#valueOf(java.lang.String)>
pub fn SSLEngineResult_Status::value_of(
  name : String,
) -> SSLEngineResult_Status? {
  let args = m_ssl_engine_result_status__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_ssl_engine_result_status__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_ssl_engine_result_status__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(SSLEngineResult_Status::from_jobject(obj))
  }
}

///|
let m_ssl_engine_result_status__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngineResult$Status", b"values", b"()[Ljavax/net/ssl/SSLEngineResult$Status;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngineResult.Status#values()>
pub fn SSLEngineResult_Status::values() -> @JniRuntime.JObjectArray[
  SSLEngineResult_Status,
]? {
  let value = m_ssl_engine_result_status__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLEngineResult_Status::cast(
  obj : T,
) -> SSLEngineResult_Status? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn SSLEngineResult_Status::name(self : SSLEngineResult_Status) -> String {
  let super_ : @JavaLang.Enum[SSLEngineResult_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn SSLEngineResult_Status::ordinal(self : SSLEngineResult_Status) -> Int32 {
  let super_ : @JavaLang.Enum[SSLEngineResult_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn SSLEngineResult_Status::to_string_(
  self : SSLEngineResult_Status,
) -> String {
  let super_ : @JavaLang.Enum[SSLEngineResult_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SSLEngineResult_Status::equals(
  self : SSLEngineResult_Status,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[SSLEngineResult_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn SSLEngineResult_Status::hash_code(
  self : SSLEngineResult_Status,
) -> Int32 {
  let super_ : @JavaLang.Enum[SSLEngineResult_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn SSLEngineResult_Status::clone(
  self : SSLEngineResult_Status,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[SSLEngineResult_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsSSLEngineResult_Status] SSLEngineResult_Status::compare_to(
  self : SSLEngineResult_Status,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[SSLEngineResult_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_ssl_engine_result_status())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn SSLEngineResult_Status::declaring_class(
  self : SSLEngineResult_Status,
) -> @JavaLang.Class[SSLEngineResult_Status] {
  let super_ : @JavaLang.Enum[SSLEngineResult_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn SSLEngineResult_Status::finalize(self : SSLEngineResult_Status) -> Unit {
  let super_ : @JavaLang.Enum[SSLEngineResult_Status] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
