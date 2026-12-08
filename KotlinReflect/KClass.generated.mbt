///|
/// java: kotlin.reflect.KClass
/// shell: name only
pub struct KClass[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for KClass[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for KClass[T] with fn from_jobject(obj) {
  KClass(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for KClass[T] with fn static_class_name() {
  Some(b"kotlin/reflect/KClass")
}

///|
pub impl[T] Eq for KClass[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for KClass[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for KClass[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KClass with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KClass with Eq::{equal, not_equal}

///|
pub extend KClass with Hash::{hash_combine, hash}

///|
pub extend KClass with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for KClass[T] with fn to_repr(self) {
  @debug.Repr::opaque_("KClass", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KClass with @debug.Debug::{to_repr}

///|
pub(open) trait IsKClass {
  fn as_k_class(Self) -> KClass[@JniRuntime.JObject]
}

///|
pub impl[T] IsKClass for KClass[T] with fn as_k_class(self) {
  KClass::from_jobject(self.0)
}

///|
pub extend KClass with IsKClass::{as_k_class}

///|
pub impl[T] IsKAnnotatedElement for KClass[T] with fn as_k_annotated_element(
  self,
) {
  KAnnotatedElement::from_jobject(self.0)
}

///|
pub extend KClass with IsKAnnotatedElement::{as_k_annotated_element}

///|
pub impl[T] IsKClassifier for KClass[T] with fn as_k_classifier(self) {
  KClassifier::from_jobject(self.0)
}

///|
pub extend KClass with IsKClassifier::{as_k_classifier}

///|
pub impl[T] IsKDeclarationContainer for KClass[T] with fn as_k_declaration_container(
  self,
) {
  KDeclarationContainer::from_jobject(self.0)
}

///|
pub extend KClass with IsKDeclarationContainer::{as_k_declaration_container}
