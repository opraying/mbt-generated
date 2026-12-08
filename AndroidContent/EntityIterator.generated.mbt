///|
/// A specialization of `Iterator` that allows iterating over a collection of `Entity` objects.
/// signature: Ljava/lang/Object;Ljava/util/Iterator<Landroid/content/Entity;>;
/// Docs: <https://developer.android.com/reference/android/content/EntityIterator>
/// java: android.content.EntityIterator
pub struct EntityIterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EntityIterator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EntityIterator with fn from_jobject(obj) {
  EntityIterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for EntityIterator with fn static_class_name() {
  Some(b"android/content/EntityIterator")
}

///|
pub impl Eq for EntityIterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EntityIterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EntityIterator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EntityIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EntityIterator with Eq::{equal, not_equal}

///|
pub extend EntityIterator with Hash::{hash_combine, hash}

///|
pub extend EntityIterator with Show::{output, to_string}

///|
pub impl @debug.Debug for EntityIterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EntityIterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EntityIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsEntityIterator {
  fn as_entity_iterator(Self) -> EntityIterator
}

///|
pub impl IsEntityIterator for EntityIterator with fn as_entity_iterator(self) {
  self
}

///|
pub extend EntityIterator with IsEntityIterator::{as_entity_iterator}

///|
pub impl @JavaLang.IsObject for EntityIterator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EntityIterator with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtil.IsIterator for EntityIterator with fn as_iterator(self) {
  @JavaUtil.Iterator::from_jobject(self.0)
}

///|
pub extend EntityIterator with @JavaUtil.IsIterator::{as_iterator}

///|
let m_entity_iterator__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/EntityIterator", b"close", b"()V", false,
)

///|
/// Indicates that this iterator is no longer needed and that any associated resources may be released (such as a SQLite cursor).
/// Docs: <https://developer.android.com/reference/android/content/EntityIterator#close()>
pub fn EntityIterator::close(self : EntityIterator) -> Unit {
  m_entity_iterator__close.invoke_void_0(self.0)
}

///|
let m_entity_iterator__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/EntityIterator", b"reset", b"()V", false,
)

///|
/// Reset the iterator back to the beginning.
/// Docs: <https://developer.android.com/reference/android/content/EntityIterator#reset()>
pub fn EntityIterator::reset(self : EntityIterator) -> Unit {
  m_entity_iterator__reset.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] EntityIterator::cast(
  obj : T,
) -> EntityIterator? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if the iteration has more elements.
/// Docs: <https://developer.android.com/reference/java/util/Iterator#hasNext()>
pub fn EntityIterator::has_next(self : EntityIterator) -> Bool {
  let super_ : @JavaUtil.Iterator[Entity] = @JavaUtil.Iterator::from_jobject(
    self.0,
  )
  super_.has_next()
}

///|
/// Returns the next element in the iteration.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/Iterator#next()>
pub fn EntityIterator::next(self : EntityIterator) -> Entity? {
  let super_ : @JavaUtil.Iterator[Entity] = @JavaUtil.Iterator::from_jobject(
    self.0,
  )
  super_.next()
}

///|
/// Removes from the underlying collection the last element returned by this iterator (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/Iterator#remove()>
pub fn EntityIterator::remove(self : EntityIterator) -> Unit {
  let super_ : @JavaUtil.Iterator[Entity] = @JavaUtil.Iterator::from_jobject(
    self.0,
  )
  super_.remove()
}

///|
/// Performs the given action for each remaining element until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Iterator#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] EntityIterator::for_each_remaining(
  self : EntityIterator,
  action : T,
) -> Unit {
  let super_ : @JavaUtil.Iterator[Entity] = @JavaUtil.Iterator::from_jobject(
    self.0,
  )
  super_.for_each_remaining(action)
}

///|
/// Iterate this `java.util.Iterator` with MoonBit `Iter`.
/// Consumes this iterator: one JNI call per `hasNext`/`next`. Elements are
/// `Entity?` (`None` for Java `null`).
pub fn EntityIterator::iter(self : EntityIterator) -> Iter[Entity?] {
  @JniRuntime.java_iterator_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(Entity::from_jobject(x))
    }
  })
}

///|
/// Proxy implementing `android.content.EntityIterator`.
pub fn EntityIterator::implement(
  reset? : () -> Unit raise?,
  close? : () -> Unit raise?,
  has_next? : () -> Bool raise?,
  next? : () -> Entity? raise?,
) -> EntityIterator raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/content/EntityIterator"], (
    __sig,
    _args,
  ) => {
    if __sig == "reset()V" {
      match reset {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "close()V" {
      match close {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "hasNext()Z" {
      match has_next {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else if __sig == "next()Ljava/lang/Object;" {
      match next {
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
  EntityIterator::from_jobject(__proxy)
}
