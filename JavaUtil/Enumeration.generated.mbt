///|
/// An object that implements the Enumeration interface generates a series of elements, one at a time.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Enumeration>
/// java: java.util.Enumeration
pub struct Enumeration[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for Enumeration[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for Enumeration[E] with fn from_jobject(obj) {
  Enumeration(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for Enumeration[E] with fn static_class_name() {
  Some(b"java/util/Enumeration")
}

///|
pub impl[E] Eq for Enumeration[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for Enumeration[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for Enumeration[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Enumeration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Enumeration with Eq::{equal, not_equal}

///|
pub extend Enumeration with Hash::{hash_combine, hash}

///|
pub extend Enumeration with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for Enumeration[E] with fn to_repr(self) {
  @debug.Repr::opaque_("Enumeration", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Enumeration with @debug.Debug::{to_repr}

///|
pub(open) trait IsEnumeration {
  fn as_enumeration(Self) -> Enumeration[@JniRuntime.JObject]
}

///|
pub impl[E] IsEnumeration for Enumeration[E] with fn as_enumeration(self) {
  Enumeration::from_jobject(self.0)
}

///|
pub extend Enumeration with IsEnumeration::{as_enumeration}

///|
pub impl[E] @JavaLang.IsObject for Enumeration[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Enumeration with @JavaLang.IsObject::{as_object}

///|
let m_enumeration__as_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Enumeration", b"asIterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an `Iterator` that traverses the remaining elements covered by this enumeration.
/// signature: ()Ljava/util/Iterator<TE;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Enumeration#asIterator()>
pub fn[E] Enumeration::as_iterator(
  self : Enumeration[E],
) -> Iterator[E]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_enumeration__as_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Iterator::from_jobject(obj))
  }
}

///|
pub fn Enumeration::as_iterator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_enumeration__has_more_elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Enumeration", b"hasMoreElements", b"()Z", false,
)

///|
/// Tests if this enumeration contains more elements.
/// Docs: <https://developer.android.com/reference/java/util/Enumeration#hasMoreElements()>
pub fn[E] Enumeration::has_more_elements(self : Enumeration[E]) -> Bool {
  let value = m_enumeration__has_more_elements.invoke_bool_0(self.0)
  value
}

///|
let m_enumeration__next_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Enumeration", b"nextElement", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the next element of this enumeration if this enumeration object has at least one more element to provide.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Enumeration#nextElement()>
pub fn[E : @JniRuntime.JavaObject] Enumeration::next_element(
  self : Enumeration[E],
) -> E? {
  let value = m_enumeration__next_element.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject, E] Enumeration::cast(
  obj : T,
) -> Enumeration[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Iterate this `java.util.Enumeration` with MoonBit `Iter`.
/// Consumes this enumeration: one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] Enumeration::iter(
  self : Enumeration[E],
) -> Iter[E?] {
  @JniRuntime.java_enumeration_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}

///|
/// Proxy implementing `java.util.Enumeration`.
pub fn[E : @JniRuntime.JavaObject] Enumeration::implement(
  has_more_elements? : () -> Bool raise?,
  next_element? : () -> E? raise?,
) -> Enumeration[E] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/util/Enumeration"], (
    __sig,
    _args,
  ) => {
    if __sig == "hasMoreElements()Z" {
      match has_more_elements {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else if __sig == "nextElement()Ljava/lang/Object;" {
      match next_element {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else {
      None
    }
  })
  Enumeration::from_jobject(__proxy)
}
