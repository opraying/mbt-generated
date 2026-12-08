///|
/// signature: Ljava/lang/Object;Ljava/util/Iterator<Landroid/database/CursorJoiner$Result;>;Ljava/lang/Iterable<Landroid/database/CursorJoiner$Result;>;
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner>
/// java: android.database.CursorJoiner
pub struct CursorJoiner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorJoiner with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorJoiner with fn from_jobject(obj) {
  CursorJoiner(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorJoiner with fn static_class_name() {
  Some(b"android/database/CursorJoiner")
}

///|
pub impl Eq for CursorJoiner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorJoiner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorJoiner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorJoiner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorJoiner with Eq::{equal, not_equal}

///|
pub extend CursorJoiner with Hash::{hash_combine, hash}

///|
pub extend CursorJoiner with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorJoiner with fn to_repr(self) {
  @debug.Repr::opaque_("CursorJoiner", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CursorJoiner with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorJoiner {
  fn as_cursor_joiner(Self) -> CursorJoiner
}

///|
pub impl IsCursorJoiner for CursorJoiner with fn as_cursor_joiner(self) {
  self
}

///|
pub extend CursorJoiner with IsCursorJoiner::{as_cursor_joiner}

///|
pub impl @JavaLang.IsIterable for CursorJoiner with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend CursorJoiner with @JavaLang.IsIterable::{as_iterable}

///|
pub impl @JavaLang.IsObject for CursorJoiner with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CursorJoiner with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtil.IsIterator for CursorJoiner with fn as_iterator(self) {
  @JavaUtil.Iterator::from_jobject(self.0)
}

///|
pub extend CursorJoiner with @JavaUtil.IsIterator::{as_iterator}

///|
let m_cursor_joiner__has_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorJoiner", b"hasNext", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner#hasNext()>
pub fn CursorJoiner::has_next(self : CursorJoiner) -> Bool {
  let value = m_cursor_joiner__has_next.invoke_bool_0(self.0)
  value
}

///|
let m_cursor_joiner__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorJoiner", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// signature: ()Ljava/util/Iterator<Landroid/database/CursorJoiner$Result;>;
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner#iterator()>
pub fn CursorJoiner::iterator(
  self : CursorJoiner,
) -> @JavaUtil.Iterator[CursorJoiner_Result]? {
  let value = m_cursor_joiner__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Iterator::from_jobject(obj))
  }
}

///|
let m_cursor_joiner__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorJoiner", b"<init>", b"(Landroid/database/Cursor;[Ljava/lang/String;Landroid/database/Cursor;[Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner#CursorJoiner(android.database.Cursor,%20java.lang.String[],%20android.database.Cursor,%20java.lang.String[])>
pub fn[T0 : IsCursor, T2 : IsCursor] CursorJoiner::new(
  cursor_left : T0,
  column_names_left : @JniRuntime.JObjectArray[@JavaLang.JString],
  cursor_right : T2,
  column_names_right : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> CursorJoiner {
  let args = m_cursor_joiner__new.borrow_args(4)
  let held0 = cursor_left.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = column_names_left.as_jobject()
  args.set_obj(1, held1)
  let held2 = cursor_right.as_cursor().as_jobject()
  args.set_obj(2, held2)
  let held3 = column_names_right.as_jobject()
  args.set_obj(3, held3)
  let made = m_cursor_joiner__new.invoke_new(args)
  m_cursor_joiner__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => CursorJoiner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorJoiner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_joiner__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorJoiner", b"next", b"()Landroid/database/CursorJoiner$Result;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner#next()>
pub fn CursorJoiner::next(self : CursorJoiner) -> CursorJoiner_Result? {
  let value = m_cursor_joiner__next.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CursorJoiner_Result::from_jobject(obj))
  }
}

///|
let m_cursor_joiner__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorJoiner", b"remove", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorJoiner#remove()>
pub fn CursorJoiner::remove(self : CursorJoiner) -> Unit {
  m_cursor_joiner__remove.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] CursorJoiner::cast(obj : T) -> CursorJoiner? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each remaining element until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TE;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Iterator#forEachRemaining(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] CursorJoiner::for_each_remaining(
  self : CursorJoiner,
  action : T,
) -> Unit {
  let super_ : @JavaUtil.Iterator[CursorJoiner_Result] = @JavaUtil.Iterator::from_jobject(
    self.0,
  )
  super_.for_each_remaining(action)
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] CursorJoiner::for_each(
  self : CursorJoiner,
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[CursorJoiner_Result] = @JavaLang.Iterable::from_jobject(
    self.0,
  )
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `CursorJoiner_Result?` (`None` for Java `null`).
pub fn CursorJoiner::iter(self : CursorJoiner) -> Iter[CursorJoiner_Result?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(CursorJoiner_Result::from_jobject(x))
    }
  })
}
