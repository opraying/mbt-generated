///|
/// Container to ease passing around a tuple of two objects.
/// signature: <F:Ljava/lang/Object;S:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/android/util/Pair>
/// java: android.util.Pair
pub struct Pair[F, S](@JniRuntime.JObject)

///|
pub impl[F, S] @JniRuntime.JavaObject for Pair[F, S] with fn as_jobject(self) {
  self.0
}

///|
pub impl[F, S] @JniRuntime.JavaObject for Pair[F, S] with fn from_jobject(obj) {
  Pair(obj)
}

///|
pub impl[F, S] @JniRuntime.JavaObject for Pair[F, S] with fn static_class_name() {
  Some(b"android/util/Pair")
}

///|
pub impl[F, S] Eq for Pair[F, S] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[F, S] Hash for Pair[F, S] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[F, S] Show for Pair[F, S] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Pair with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Pair with Eq::{equal, not_equal}

///|
pub extend Pair with Hash::{hash_combine, hash}

///|
pub extend Pair with Show::{output, to_string}

///|
pub impl[F, S] @debug.Debug for Pair[F, S] with fn to_repr(self) {
  @debug.Repr::opaque_("Pair", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Pair with @debug.Debug::{to_repr}

///|
pub(open) trait IsPair {
  fn as_pair(Self) -> Pair[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[F, S] IsPair for Pair[F, S] with fn as_pair(self) {
  Pair::from_jobject(self.0)
}

///|
pub extend Pair with IsPair::{as_pair}

///|
pub impl[F, S] @JavaLang.IsObject for Pair[F, S] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Pair with @JavaLang.IsObject::{as_object}

///|
let f_pair__first : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Pair", b"first", b"Ljava/lang/Object;", false,
)

///|
/// signature: TF;
/// Docs: <https://developer.android.com/reference/android/util/Pair#first>
pub fn[F, S] Pair::get_first(self : Pair[F, S]) -> @JavaLang.Object? {
  match f_pair__first.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let f_pair__second : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/util/Pair", b"second", b"Ljava/lang/Object;", false,
)

///|
/// signature: TS;
/// Docs: <https://developer.android.com/reference/android/util/Pair#second>
pub fn[F, S] Pair::get_second(self : Pair[F, S]) -> @JavaLang.Object? {
  match f_pair__second.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_pair__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Pair", b"create", b"(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;",
  true,
)

///|
/// Convenience method for creating an appropriately typed pair.
/// signature: <A:Ljava/lang/Object;B:Ljava/lang/Object;>(TA;TB;)Landroid/util/Pair<TA;TB;>;
/// Docs: <https://developer.android.com/reference/android/util/Pair#create(java.lang.Object,%20java.lang.Object)>
pub fn[A : @JniRuntime.JavaObject, B : @JniRuntime.JavaObject] Pair::create(
  a : A,
  b : B,
) -> Pair[A, B]? {
  let args = m_pair__create.borrow_args(2)
  let held0 = a.as_jobject()
  args.set_obj(0, held0)
  let held1 = b.as_jobject()
  args.set_obj(1, held1)
  let value = m_pair__create.invoke_static_obj(args)
  m_pair__create.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Pair::from_jobject(obj))
  }
}

///|
let m_pair__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Pair", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Checks the two objects for equality by delegating to their respective `Object#equals(Object)` methods.
/// Docs: <https://developer.android.com/reference/android/util/Pair#equals(java.lang.Object)>
pub fn[F, S, T : @JavaLang.IsObject] Pair::equals(
  self : Pair[F, S],
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_pair__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_pair__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Pair", b"hashCode", b"()I", false,
)

///|
/// Compute a hash code using the hash codes of the underlying objects
/// Docs: <https://developer.android.com/reference/android/util/Pair#hashCode()>
pub fn[F, S] Pair::hash_code(self : Pair[F, S]) -> Int32 {
  let value = m_pair__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_pair__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Pair", b"<init>", b"(Ljava/lang/Object;Ljava/lang/Object;)V", false,
)

///|
/// Constructor for a Pair.
/// signature: (TF;TS;)V
/// Docs: <https://developer.android.com/reference/android/util/Pair#Pair(java.lang.Object,%20java.lang.Object)>
pub fn[F : @JniRuntime.JavaObject, S : @JniRuntime.JavaObject] Pair::new(
  first : F,
  second : S,
) -> Pair[F, S] {
  let args = m_pair__new.borrow_args(2)
  let held0 = first.as_jobject()
  args.set_obj(0, held0)
  let held1 = second.as_jobject()
  args.set_obj(1, held1)
  let made = m_pair__new.invoke_new(args)
  m_pair__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Pair::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Pair::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pair__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Pair", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Pair#toString()>
pub fn[F, S] Pair::to_string_(self : Pair[F, S]) -> String? {
  let value = m_pair__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, F, S] Pair::cast(obj : T) -> Pair[F, S]? {
  @JniRuntime.cast(obj.as_jobject())
}
