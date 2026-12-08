///|
/// An iterator for lists that allows the programmer to traverse the list in either direction, modify the list during iteration, and obtain the iterator's current position in the list.
/// signature: <E:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/Iterator<TE;>;
/// Docs: <https://developer.android.com/reference/java/util/ListIterator>
/// java: java.util.ListIterator
pub struct ListIterator[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for ListIterator[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for ListIterator[E] with fn from_jobject(obj) {
  ListIterator(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for ListIterator[E] with fn static_class_name() {
  Some(b"java/util/ListIterator")
}

///|
pub impl[E] Eq for ListIterator[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for ListIterator[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for ListIterator[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListIterator with Eq::{equal, not_equal}

///|
pub extend ListIterator with Hash::{hash_combine, hash}

///|
pub extend ListIterator with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for ListIterator[E] with fn to_repr(self) {
  @debug.Repr::opaque_("ListIterator", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ListIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsListIterator {
  fn as_list_iterator(Self) -> ListIterator[@JniRuntime.JObject]
}

///|
pub impl[E] IsListIterator for ListIterator[E] with fn as_list_iterator(self) {
  ListIterator::from_jobject(self.0)
}

///|
pub extend ListIterator with IsListIterator::{as_list_iterator}

///|
pub impl[E] @JavaLang.IsObject for ListIterator[E] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListIterator with @JavaLang.IsObject::{as_object}

///|
pub impl[E] IsIterator for ListIterator[E] with fn as_iterator(self) {
  Iterator::from_jobject(self.0)
}

///|
pub extend ListIterator with IsIterator::{as_iterator}

///|
let m_list_iterator__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListIterator", b"add", b"(Ljava/lang/Object;)V", false,
)

///|
/// Inserts the specified element into the list (optional operation).
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/ListIterator#add(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ListIterator::add(
  self : ListIterator[E],
  e : E,
) -> Unit {
  m_list_iterator__add.invoke_void_obj(self.0, e.as_jobject())
}

///|
let m_list_iterator__has_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListIterator", b"hasNext", b"()Z", false,
)

///|
/// Returns `true` if this list iterator has more elements when traversing the list in the forward direction.
/// Docs: <https://developer.android.com/reference/java/util/ListIterator#hasNext()>
pub fn[E] ListIterator::has_next(self : ListIterator[E]) -> Bool {
  let value = m_list_iterator__has_next.invoke_bool_0(self.0)
  value
}

///|
let m_list_iterator__has_previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListIterator", b"hasPrevious", b"()Z", false,
)

///|
/// Returns `true` if this list iterator has more elements when traversing the list in the reverse direction.
/// Docs: <https://developer.android.com/reference/java/util/ListIterator#hasPrevious()>
pub fn[E] ListIterator::has_previous(self : ListIterator[E]) -> Bool {
  let value = m_list_iterator__has_previous.invoke_bool_0(self.0)
  value
}

///|
let m_list_iterator__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListIterator", b"next", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the next element in the list and advances the cursor position.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ListIterator#next()>
pub fn[E : @JniRuntime.JavaObject] ListIterator::next(
  self : ListIterator[E],
) -> E? {
  let value = m_list_iterator__next.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_list_iterator__next_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListIterator", b"nextIndex", b"()I", false,
)

///|
/// Returns the index of the element that would be returned by a subsequent call to `#next`.
/// Docs: <https://developer.android.com/reference/java/util/ListIterator#nextIndex()>
pub fn[E] ListIterator::next_index(self : ListIterator[E]) -> Int32 {
  let value = m_list_iterator__next_index.invoke_i32_0(self.0)
  value
}

///|
let m_list_iterator__previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListIterator", b"previous", b"()Ljava/lang/Object;", false,
)

///|
/// Returns the previous element in the list and moves the cursor position backwards.
/// signature: ()TE;
/// Docs: <https://developer.android.com/reference/java/util/ListIterator#previous()>
pub fn[E : @JniRuntime.JavaObject] ListIterator::previous(
  self : ListIterator[E],
) -> E? {
  let value = m_list_iterator__previous.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(E::from_jobject(obj))
  }
}

///|
let m_list_iterator__previous_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListIterator", b"previousIndex", b"()I", false,
)

///|
/// Returns the index of the element that would be returned by a subsequent call to `#previous`.
/// Docs: <https://developer.android.com/reference/java/util/ListIterator#previousIndex()>
pub fn[E] ListIterator::previous_index(self : ListIterator[E]) -> Int32 {
  let value = m_list_iterator__previous_index.invoke_i32_0(self.0)
  value
}

///|
let m_list_iterator__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListIterator", b"remove", b"()V", false,
)

///|
/// Removes from the list the last element that was returned by #next} or `#previous` (optional operation).
/// Docs: <https://developer.android.com/reference/java/util/ListIterator#remove()>
pub fn[E] ListIterator::remove(self : ListIterator[E]) -> Unit {
  m_list_iterator__remove.invoke_void_0(self.0)
}

///|
let m_list_iterator__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListIterator", b"set", b"(Ljava/lang/Object;)V", false,
)

///|
/// Replaces the last element returned by `#next` or `#previous` with the specified element (optional operation).
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/java/util/ListIterator#set(java.lang.Object)>
pub fn[E : @JniRuntime.JavaObject] ListIterator::set(
  self : ListIterator[E],
  e : E,
) -> Unit {
  m_list_iterator__set.invoke_void_obj(self.0, e.as_jobject())
}

///|
pub fn[T : @JniRuntime.JavaObject, E] ListIterator::cast(
  obj : T,
) -> ListIterator[E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each remaining element until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Iterator#forEachRemaining(java.util.function.Consumer)>
pub fn[E, T : @JavaUtilFunction.IsConsumer] ListIterator::for_each_remaining(
  self : ListIterator[E],
  action : T,
) -> Unit {
  let super_ : Iterator[E] = Iterator::from_jobject(self.0)
  super_.for_each_remaining(action)
}

///|
/// Iterate this `java.util.Iterator` with MoonBit `Iter`.
/// Consumes this iterator: one JNI call per `hasNext`/`next`. Elements are
/// `E?` (`None` for Java `null`).
pub fn[E : @JniRuntime.JavaObject] ListIterator::iter(
  self : ListIterator[E],
) -> Iter[E?] {
  @JniRuntime.java_iterator_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(E::from_jobject(x))
    }
  })
}

///|
/// Proxy implementing `java.util.ListIterator`.
pub fn[E : @JniRuntime.JavaObject] ListIterator::implement(
  has_next? : () -> Bool raise?,
  next? : () -> E? raise?,
  has_previous? : () -> Bool raise?,
  previous? : () -> E? raise?,
  next_index? : () -> Int32 raise?,
  previous_index? : () -> Int32 raise?,
  remove? : () -> Unit raise?,
  set? : (E?) -> Unit raise?,
  add? : (E?) -> Unit raise?,
) -> ListIterator[E] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/util/ListIterator"], (
    __sig,
    __args,
  ) => {
    if __sig == "hasNext()Z" {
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
    } else if __sig == "hasPrevious()Z" {
      match has_previous {
        None => Some(@JniRuntime.box_bool(false))
        Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
      }
    } else if __sig == "previous()Ljava/lang/Object;" {
      match previous {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else if __sig == "nextIndex()I" {
      match next_index {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => Some(@JniRuntime.box_int(__cb()))
      }
    } else if __sig == "previousIndex()I" {
      match previous_index {
        None => Some(@JniRuntime.box_int(0))
        Some(__cb) => Some(@JniRuntime.box_int(__cb()))
      }
    } else if __sig == "remove()V" {
      match remove {
        None => None
        Some(__cb) => {
          __cb()
          None
        }
      }
    } else if __sig == "set(Ljava/lang/Object;)V" && __args.length() >= 1 {
      match set {
        None => None
        Some(__cb) => {
          let __a0 : E? = match __args[0] {
            None => None
            Some(obj) => Some(E::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else if __sig == "add(Ljava/lang/Object;)V" && __args.length() >= 1 {
      match add {
        None => None
        Some(__cb) => {
          let __a0 : E? = match __args[0] {
            None => None
            Some(obj) => Some(E::from_jobject(obj))
          }
          __cb(__a0)
          None
        }
      }
    } else {
      None
    }
  })
  ListIterator::from_jobject(__proxy)
}
