///|
/// Docs: <https://developer.android.com/reference/java/security/DomainCombiner>
/// java: java.security.DomainCombiner
pub struct DomainCombiner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DomainCombiner with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DomainCombiner with fn from_jobject(obj) {
  DomainCombiner(obj)
}

///|
pub impl @JniRuntime.JavaObject for DomainCombiner with fn static_class_name() {
  Some(b"java/security/DomainCombiner")
}

///|
pub impl Eq for DomainCombiner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DomainCombiner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DomainCombiner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DomainCombiner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DomainCombiner with Eq::{equal, not_equal}

///|
pub extend DomainCombiner with Hash::{hash_combine, hash}

///|
pub extend DomainCombiner with Show::{output, to_string}

///|
pub impl @debug.Debug for DomainCombiner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DomainCombiner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DomainCombiner with @debug.Debug::{to_repr}

///|
pub(open) trait IsDomainCombiner {
  fn as_domain_combiner(Self) -> DomainCombiner
}

///|
pub impl IsDomainCombiner for DomainCombiner with fn as_domain_combiner(self) {
  self
}

///|
pub extend DomainCombiner with IsDomainCombiner::{as_domain_combiner}

///|
pub fn DomainCombiner::as_object(self : DomainCombiner) -> @JniRuntime.JObject {
  self.0
}

///|
let m_domain_combiner__combine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/DomainCombiner", b"combine", b"([Ljava/security/ProtectionDomain;[Ljava/security/ProtectionDomain;)[Ljava/security/ProtectionDomain;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/DomainCombiner#combine(java.security.ProtectionDomain[],%20java.security.ProtectionDomain[])>
pub fn DomainCombiner::combine(
  self : DomainCombiner,
  arg0 : @JniRuntime.JObjectArray[ProtectionDomain],
  arg1 : @JniRuntime.JObjectArray[ProtectionDomain],
) -> @JniRuntime.JObjectArray[ProtectionDomain]? {
  let value = m_domain_combiner__combine.invoke_obj_obj_obj(
    self.0,
    arg0.as_jobject(),
    arg1.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DomainCombiner::cast(
  obj : T,
) -> DomainCombiner? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.security.DomainCombiner.combine`.
pub fn DomainCombiner::implement(
  combine : (
    @JniRuntime.JObjectArray[ProtectionDomain]?,
    @JniRuntime.JObjectArray[ProtectionDomain]?,
  ) -> @JniRuntime.JObjectArray[ProtectionDomain]? raise?,
) -> DomainCombiner raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/security/DomainCombiner"], (
    __sig,
    __args,
  ) => {
    if __sig ==
      "combine([Ljava/security/ProtectionDomain;[Ljava/security/ProtectionDomain;)[Ljava/security/ProtectionDomain;" &&
      __args.length() >= 2 {
      let __a0 : @JniRuntime.JObjectArray[ProtectionDomain]? = match __args[0] {
        None => None
        Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
      }
      let __a1 : @JniRuntime.JObjectArray[ProtectionDomain]? = match __args[1] {
        None => None
        Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
      }
      match combine(__a0, __a1) {
        None => None
        Some(__v) => Some(__v.as_jobject())
      }
    } else {
      None
    }
  })
  DomainCombiner::from_jobject(__proxy)
}
