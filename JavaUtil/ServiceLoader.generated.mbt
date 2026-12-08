///|
/// A facility to load implementations of a service.
/// signature: <S:Ljava/lang/Object;>Ljava/lang/Object;Ljava/lang/Iterable<TS;>;
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader>
/// java: java.util.ServiceLoader
pub struct ServiceLoader[S](@JniRuntime.JObject)

///|
pub impl[S] @JniRuntime.JavaObject for ServiceLoader[S] with fn as_jobject(self) {
  self.0
}

///|
pub impl[S] @JniRuntime.JavaObject for ServiceLoader[S] with fn from_jobject(
  obj,
) {
  ServiceLoader(obj)
}

///|
pub impl[S] @JniRuntime.JavaObject for ServiceLoader[S] with fn static_class_name() {
  Some(b"java/util/ServiceLoader")
}

///|
pub impl[S] Eq for ServiceLoader[S] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[S] Hash for ServiceLoader[S] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[S] Show for ServiceLoader[S] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceLoader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceLoader with Eq::{equal, not_equal}

///|
pub extend ServiceLoader with Hash::{hash_combine, hash}

///|
pub extend ServiceLoader with Show::{output, to_string}

///|
pub impl[S] @debug.Debug for ServiceLoader[S] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceLoader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceLoader with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceLoader {
  fn as_service_loader(Self) -> ServiceLoader[@JniRuntime.JObject]
}

///|
pub impl[S] IsServiceLoader for ServiceLoader[S] with fn as_service_loader(self) {
  ServiceLoader::from_jobject(self.0)
}

///|
pub extend ServiceLoader with IsServiceLoader::{as_service_loader}

///|
pub impl[S] @JavaLang.IsIterable for ServiceLoader[S] with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend ServiceLoader with @JavaLang.IsIterable::{as_iterable}

///|
pub impl[S] @JavaLang.IsObject for ServiceLoader[S] with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceLoader with @JavaLang.IsObject::{as_object}

///|
let m_service_loader__find_first : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceLoader", b"findFirst", b"()Ljava/util/Optional;", false,
)

///|
/// Load the first available service provider of this loader's service.
/// signature: ()Ljava/util/Optional<TS;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader#findFirst()>
pub fn[S] ServiceLoader::find_first(
  self : ServiceLoader[S],
) -> Optional[S]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_service_loader__find_first.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Optional::from_jobject(obj))
  }
}

///|
pub fn ServiceLoader::find_first_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_service_loader__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceLoader", b"iterator", b"()Ljava/util/Iterator;", false,
)

///|
/// Returns an iterator to lazily load and instantiate the available providers of this loader's service.
/// signature: ()Ljava/util/Iterator<TS;>;
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader#iterator()>
pub fn[S] ServiceLoader::iterator(self : ServiceLoader[S]) -> Iterator[S]? {
  let value = m_service_loader__iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Iterator::from_jobject(obj))
  }
}

///|
let m_service_loader__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceLoader", b"load", b"(Ljava/lang/Class;)Ljava/util/ServiceLoader;",
  true,
)

///|
/// Creates a new service loader for the given service type, using the current thread's `java.lang.Thread#getContextClassLoader` context class loader}.
/// signature: <S:Ljava/lang/Object;>(Ljava/lang/Class<TS;>;)Ljava/util/ServiceLoader<TS;>;
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader#load(java.lang.Class)>
pub fn[S] ServiceLoader::load(
  service : @JavaLang.Class[S],
) -> ServiceLoader[S]? {
  let value = m_service_loader__load.invoke_static_obj_obj(service.as_jobject())
  match value {
    None => None
    Some(obj) => Some(ServiceLoader::from_jobject(obj))
  }
}

///|
let m_service_loader__load_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceLoader", b"load", b"(Ljava/lang/Class;Ljava/lang/ClassLoader;)Ljava/util/ServiceLoader;",
  true,
)

///|
/// Creates a new service loader for the given service.
/// signature: <S:Ljava/lang/Object;>(Ljava/lang/Class<TS;>;Ljava/lang/ClassLoader;)Ljava/util/ServiceLoader<TS;>;
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader#load(java.lang.Class,%20java.lang.ClassLoader)>
pub fn[S, T : @JavaLang.IsClassLoader] ServiceLoader::load_class_loader(
  service : @JavaLang.Class[S],
  loader : T,
) -> ServiceLoader[S]? {
  let args = m_service_loader__load_class_loader.borrow_args(2)
  let held0 = service.as_jobject()
  args.set_obj(0, held0)
  let held1 = loader.as_class_loader().as_jobject()
  args.set_obj(1, held1)
  let value = m_service_loader__load_class_loader.invoke_static_obj(args)
  m_service_loader__load_class_loader.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ServiceLoader::from_jobject(obj))
  }
}

///|
let m_service_loader__load_installed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceLoader", b"loadInstalled", b"(Ljava/lang/Class;)Ljava/util/ServiceLoader;",
  true,
)

///|
/// Creates a new service loader for the given service type, using the extension class loader.
/// signature: <S:Ljava/lang/Object;>(Ljava/lang/Class<TS;>;)Ljava/util/ServiceLoader<TS;>;
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader#loadInstalled(java.lang.Class)>
pub fn[S] ServiceLoader::load_installed(
  service : @JavaLang.Class[S],
) -> ServiceLoader[S]? {
  let value = m_service_loader__load_installed.invoke_static_obj_obj(
    service.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ServiceLoader::from_jobject(obj))
  }
}

///|
let m_service_loader__reload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceLoader", b"reload", b"()V", false,
)

///|
/// Clear this loader's provider cache so that all providers will be reloaded.
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader#reload()>
pub fn[S] ServiceLoader::reload(self : ServiceLoader[S]) -> Unit {
  m_service_loader__reload.invoke_void_0(self.0)
}

///|
let m_service_loader__stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceLoader", b"stream", b"()Ljava/util/stream/Stream;", false,
)

///|
/// Returns a stream to lazily load available providers of this loader's service.
/// signature: ()Ljava/util/stream/Stream<Ljava/util/ServiceLoader$Provider<TS;>;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader#stream()>
pub fn[S] ServiceLoader::stream(
  self : ServiceLoader[S],
) -> @JavaUtilStream.Stream[ServiceLoader_Provider[S]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_service_loader__stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
pub fn ServiceLoader::stream_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_service_loader__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceLoader", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string describing this service.
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader#toString()>
pub fn[S] ServiceLoader::to_string_(self : ServiceLoader[S]) -> String? {
  let value = m_service_loader__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject, S] ServiceLoader::cast(
  obj : T,
) -> ServiceLoader[S]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[S, T : @JavaUtilFunction.IsConsumer] ServiceLoader::for_each(
  self : ServiceLoader[S],
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[S] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `S?` (`None` for Java `null`).
pub fn[S : @JniRuntime.JavaObject] ServiceLoader::iter(
  self : ServiceLoader[S],
) -> Iter[S?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(S::from_jobject(x))
    }
  })
}
