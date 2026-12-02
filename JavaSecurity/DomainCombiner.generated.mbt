/// Docs: <https://developer.android.com/reference/java/security/DomainCombiner>
/// java: java.security.DomainCombiner
pub struct DomainCombiner(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DomainCombiner with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DomainCombiner with from_jobject(obj) {
  DomainCombiner(obj)
}

pub impl @JniRuntime.JavaObject for DomainCombiner with static_class_name() {
  Some(b"java/security/DomainCombiner")
}

pub impl Eq for DomainCombiner with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DomainCombiner with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DomainCombiner with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DomainCombiner with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DomainCombiner with Eq::{equal, not_equal}

pub extend DomainCombiner with Hash::{hash_combine, hash}

pub extend DomainCombiner with Show::{output, to_string}

pub impl @debug.Debug for DomainCombiner with to_repr(self) {
  @debug.Repr::opaque_("DomainCombiner", @debug.Repr::literal(self.0.to_string()))
}

pub extend DomainCombiner with @debug.Debug::{to_repr}

pub(open) trait IsDomainCombiner {
  as_domain_combiner(Self) -> DomainCombiner
}

pub impl IsDomainCombiner for DomainCombiner with as_domain_combiner(self) {
  self
}

pub extend DomainCombiner with IsDomainCombiner::{as_domain_combiner}

pub fn DomainCombiner::as_object(self : DomainCombiner) -> @JniRuntime.JObject {
  self.0
}

let m_domain_combiner__combine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/DomainCombiner", b"combine", b"([Ljava/security/ProtectionDomain;[Ljava/security/ProtectionDomain;)[Ljava/security/ProtectionDomain;", false)
/// Docs: <https://developer.android.com/reference/java/security/DomainCombiner#combine(java.security.ProtectionDomain[],%20java.security.ProtectionDomain[])>
pub fn DomainCombiner::combine(self : DomainCombiner, arg0 : @JniRuntime.JObjectArray[ProtectionDomain], arg1 : @JniRuntime.JObjectArray[ProtectionDomain]) -> @JniRuntime.JObjectArray[ProtectionDomain]? {
  let args = m_domain_combiner__combine.borrow_args(2)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let value = m_domain_combiner__combine.invoke_obj(self.0, args)
  m_domain_combiner__combine.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] DomainCombiner::cast(obj : T) -> DomainCombiner? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.security.DomainCombiner.combine`.
pub fn DomainCombiner::implement(combine : (@JniRuntime.JObjectArray[ProtectionDomain]?, @JniRuntime.JObjectArray[ProtectionDomain]?) -> @JniRuntime.JObjectArray[ProtectionDomain]? raise?) -> DomainCombiner raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/security/DomainCombiner"], (__sig, __args) => {
    if __sig == "combine([Ljava/security/ProtectionDomain;[Ljava/security/ProtectionDomain;)[Ljava/security/ProtectionDomain;" && __args.length() >= 2 {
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

