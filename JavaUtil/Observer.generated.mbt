///|
/// A class can implement the `Observer` interface when it wants to be informed of changes in observable objects.
/// Docs: <https://developer.android.com/reference/java/util/Observer>
/// java: java.util.Observer
pub struct Observer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Observer with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Observer with fn from_jobject(obj) {
  Observer(obj)
}

///|
pub impl @JniRuntime.JavaObject for Observer with fn static_class_name() {
  Some(b"java/util/Observer")
}

///|
pub impl Eq for Observer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Observer with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Observer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Observer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Observer with Eq::{equal, not_equal}

///|
pub extend Observer with Hash::{hash_combine, hash}

///|
pub extend Observer with Show::{output, to_string}

///|
pub impl @debug.Debug for Observer with fn to_repr(self) {
  @debug.Repr::opaque_("Observer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Observer with @debug.Debug::{to_repr}

///|
pub(open) trait IsObserver {
  fn as_observer(Self) -> Observer
}

///|
pub impl IsObserver for Observer with fn as_observer(self) {
  self
}

///|
pub extend Observer with IsObserver::{as_observer}

///|
pub impl @JavaLang.IsObject for Observer with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Observer with @JavaLang.IsObject::{as_object}

///|
let m_observer__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Observer", b"update", b"(Ljava/util/Observable;Ljava/lang/Object;)V",
  false,
)

///|
/// This method is called whenever the observed object is changed.
/// Docs: <https://developer.android.com/reference/java/util/Observer#update(java.util.Observable,%20java.lang.Object)>
pub fn[T0 : IsObservable, T1 : @JavaLang.IsObject] Observer::update(
  self : Observer,
  o : T0,
  arg : T1,
) -> Unit {
  m_observer__update.invoke_void_obj_obj(
    self.0,
    o.as_observable().as_jobject(),
    arg.as_object().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] Observer::cast(obj : T) -> Observer? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.util.Observer.update`.
pub fn Observer::implement(
  update : (Observable?, @JavaLang.Object?) -> Unit raise?,
) -> Observer raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/util/Observer"], (
    __sig,
    __args,
  ) => {
    if __sig == "update(Ljava/util/Observable;Ljava/lang/Object;)V" &&
      __args.length() >= 2 {
      let __a0 : Observable? = match __args[0] {
        None => None
        Some(obj) => Some(Observable::from_jobject(obj))
      }
      let __a1 : @JavaLang.Object? = match __args[1] {
        None => None
        Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
      }
      update(__a0, __a1)
      None
    } else {
      None
    }
  })
  Observer::from_jobject(__proxy)
}
