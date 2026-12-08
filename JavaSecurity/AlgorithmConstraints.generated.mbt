///|
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmConstraints>
/// java: java.security.AlgorithmConstraints
pub struct AlgorithmConstraints(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlgorithmConstraints with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlgorithmConstraints with fn from_jobject(
  obj,
) {
  AlgorithmConstraints(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlgorithmConstraints with fn static_class_name() {
  Some(b"java/security/AlgorithmConstraints")
}

///|
pub impl Eq for AlgorithmConstraints with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlgorithmConstraints with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlgorithmConstraints with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlgorithmConstraints with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlgorithmConstraints with Eq::{equal, not_equal}

///|
pub extend AlgorithmConstraints with Hash::{hash_combine, hash}

///|
pub extend AlgorithmConstraints with Show::{output, to_string}

///|
pub impl @debug.Debug for AlgorithmConstraints with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlgorithmConstraints",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlgorithmConstraints with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlgorithmConstraints {
  fn as_algorithm_constraints(Self) -> AlgorithmConstraints
}

///|
pub impl IsAlgorithmConstraints for AlgorithmConstraints with fn as_algorithm_constraints(
  self,
) {
  self
}

///|
pub extend AlgorithmConstraints with IsAlgorithmConstraints::{
  as_algorithm_constraints,
}

///|
pub fn AlgorithmConstraints::as_object(
  self : AlgorithmConstraints,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_algorithm_constraints__permits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmConstraints", b"permits", b"(Ljava/util/Set;Ljava/security/Key;)Z",
  false,
)

///|
/// signature: (Ljava/util/Set<Ljava/security/CryptoPrimitive;>;Ljava/security/Key;)Z
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmConstraints#permits(java.util.Set,%20java.security.Key)>
pub fn[T : IsKey] AlgorithmConstraints::permits(
  self : AlgorithmConstraints,
  arg0 : @JniRuntime.JObject,
  arg1 : T,
) -> Bool {
  let args = m_algorithm_constraints__permits.borrow_args(2)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_key().as_jobject()
  args.set_obj(1, held1)
  let value = m_algorithm_constraints__permits.invoke_bool(self.0, args)
  m_algorithm_constraints__permits.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_algorithm_constraints__permits_string_algorithm_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmConstraints", b"permits", b"(Ljava/util/Set;Ljava/lang/String;Ljava/security/AlgorithmParameters;)Z",
  false,
)

///|
/// signature: (Ljava/util/Set<Ljava/security/CryptoPrimitive;>;Ljava/lang/String;Ljava/security/AlgorithmParameters;)Z
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmConstraints#permits(java.util.Set,%20java.lang.String,%20java.security.AlgorithmParameters)>
pub fn[T : IsAlgorithmParameters] AlgorithmConstraints::permits_string_algorithm_parameters(
  self : AlgorithmConstraints,
  arg0 : @JniRuntime.JObject,
  arg1 : String,
  arg2 : T,
) -> Bool {
  let args = m_algorithm_constraints__permits_string_algorithm_parameters.borrow_args(
    3,
  )
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  let held2 = arg2.as_algorithm_parameters().as_jobject()
  args.set_obj(2, held2)
  let value = m_algorithm_constraints__permits_string_algorithm_parameters.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_algorithm_constraints__permits_string_algorithm_parameters.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_algorithm_constraints__permits_string_key_algorithm_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AlgorithmConstraints", b"permits", b"(Ljava/util/Set;Ljava/lang/String;Ljava/security/Key;Ljava/security/AlgorithmParameters;)Z",
  false,
)

///|
/// signature: (Ljava/util/Set<Ljava/security/CryptoPrimitive;>;Ljava/lang/String;Ljava/security/Key;Ljava/security/AlgorithmParameters;)Z
/// Docs: <https://developer.android.com/reference/java/security/AlgorithmConstraints#permits(java.util.Set,%20java.lang.String,%20java.security.Key,%20java.security.AlgorithmParameters)>
pub fn[T2 : IsKey, T3 : IsAlgorithmParameters] AlgorithmConstraints::permits_string_key_algorithm_parameters(
  self : AlgorithmConstraints,
  arg0 : @JniRuntime.JObject,
  arg1 : String,
  arg2 : T2,
  arg3 : T3,
) -> Bool {
  let args = m_algorithm_constraints__permits_string_key_algorithm_parameters.borrow_args(
    4,
  )
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  let held2 = arg2.as_key().as_jobject()
  args.set_obj(2, held2)
  let held3 = arg3.as_algorithm_parameters().as_jobject()
  args.set_obj(3, held3)
  let value = m_algorithm_constraints__permits_string_key_algorithm_parameters.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_algorithm_constraints__permits_string_key_algorithm_parameters.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AlgorithmConstraints::cast(
  obj : T,
) -> AlgorithmConstraints? {
  @JniRuntime.cast(obj.as_jobject())
}
