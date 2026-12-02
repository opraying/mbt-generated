/// java: kotlin.reflect.KDeclarationContainer
/// shell: name only
pub struct KDeclarationContainer(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for KDeclarationContainer with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for KDeclarationContainer with from_jobject(obj) {
  KDeclarationContainer(obj)
}

pub impl @JniRuntime.JavaObject for KDeclarationContainer with static_class_name() {
  Some(b"kotlin/reflect/KDeclarationContainer")
}

pub impl Eq for KDeclarationContainer with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for KDeclarationContainer with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for KDeclarationContainer with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend KDeclarationContainer with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend KDeclarationContainer with Eq::{equal, not_equal}

pub extend KDeclarationContainer with Hash::{hash_combine, hash}

pub extend KDeclarationContainer with Show::{output, to_string}

pub impl @debug.Debug for KDeclarationContainer with to_repr(self) {
  @debug.Repr::opaque_("KDeclarationContainer", @debug.Repr::literal(self.0.to_string()))
}

pub extend KDeclarationContainer with @debug.Debug::{to_repr}

pub(open) trait IsKDeclarationContainer {
  as_k_declaration_container(Self) -> KDeclarationContainer
}

pub impl IsKDeclarationContainer for KDeclarationContainer with as_k_declaration_container(self) {
  self
}

pub extend KDeclarationContainer with IsKDeclarationContainer::{as_k_declaration_container}

