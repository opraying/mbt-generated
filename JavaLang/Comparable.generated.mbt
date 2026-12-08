///|
/// This interface imposes a total ordering on the objects of each class that implements it.
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/lang/Comparable>
/// java: java.lang.Comparable
pub struct Comparable[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Comparable[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Comparable[T] with fn from_jobject(obj) {
  Comparable(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Comparable[T] with fn static_class_name() {
  Some(b"java/lang/Comparable")
}

///|
pub impl[T] Eq for Comparable[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Comparable[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Comparable[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Comparable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Comparable with Eq::{equal, not_equal}

///|
pub extend Comparable with Hash::{hash_combine, hash}

///|
pub extend Comparable with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Comparable[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Comparable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Comparable with @debug.Debug::{to_repr}

///|
pub(open) trait IsComparable {
  fn as_comparable(Self) -> Comparable[@JniRuntime.JObject]
}

///|
pub impl[T] IsComparable for Comparable[T] with fn as_comparable(self) {
  Comparable::from_jobject(self.0)
}

///|
pub extend Comparable with IsComparable::{as_comparable}

///|
pub impl[T] IsObject for Comparable[T] with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Comparable with IsObject::{as_object}

///|
let m_comparable__compare_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Comparable", b"compareTo", b"(Ljava/lang/Object;)I", false,
)

///|
/// Compares this object with the specified object for order.
/// signature: (TT;)I
/// Docs: <https://developer.android.com/reference/java/lang/Comparable#compareTo(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] Comparable::compare_to(
  self : Comparable[T],
  o : T,
) -> Int32 {
  let value = m_comparable__compare_to.invoke_i32_obj(self.0, o.as_jobject())
  value
}

///|
pub fn[W : @JniRuntime.JavaObject, T] Comparable::cast(
  obj : W,
) -> Comparable[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.lang.Comparable.compareTo`.
pub fn[T : @JniRuntime.JavaObject] Comparable::implement(
  compare_to : (T?) -> Int32 raise?,
) -> Comparable[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/lang/Comparable"], (
    __sig,
    __args,
  ) => {
    if __sig == "compareTo(Ljava/lang/Object;)I" && __args.length() >= 1 {
      let __a0 : T? = match __args[0] {
        None => None
        Some(obj) => Some(T::from_jobject(obj))
      }
      Some(@JniRuntime.box_int(compare_to(__a0)))
    } else {
      None
    }
  })
  Comparable::from_jobject(__proxy)
}
