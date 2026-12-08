///|
/// Represents a service provider located by `ServiceLoader`.
/// signature: <S:Ljava/lang/Object;>Ljava/lang/Object;Ljava/util/function/Supplier<TS;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader.Provider>
/// java: java.util.ServiceLoader$Provider
pub struct ServiceLoader_Provider[S](@JniRuntime.JObject)

///|
pub impl[S] @JniRuntime.JavaObject for ServiceLoader_Provider[S] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[S] @JniRuntime.JavaObject for ServiceLoader_Provider[S] with fn from_jobject(
  obj,
) {
  ServiceLoader_Provider(obj)
}

///|
pub impl[S] @JniRuntime.JavaObject for ServiceLoader_Provider[S] with fn static_class_name() {
  Some(b"java/util/ServiceLoader$Provider")
}

///|
pub impl[S] Eq for ServiceLoader_Provider[S] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[S] Hash for ServiceLoader_Provider[S] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[S] Show for ServiceLoader_Provider[S] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceLoader_Provider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceLoader_Provider with Eq::{equal, not_equal}

///|
pub extend ServiceLoader_Provider with Hash::{hash_combine, hash}

///|
pub extend ServiceLoader_Provider with Show::{output, to_string}

///|
pub impl[S] @debug.Debug for ServiceLoader_Provider[S] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceLoader_Provider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceLoader_Provider with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceLoader_Provider {
  fn as_service_loader_provider(Self) -> ServiceLoader_Provider[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[S] IsServiceLoader_Provider for ServiceLoader_Provider[S] with fn as_service_loader_provider(
  self,
) {
  ServiceLoader_Provider::from_jobject(self.0)
}

///|
pub extend ServiceLoader_Provider with IsServiceLoader_Provider::{
  as_service_loader_provider,
}

///|
pub impl[S] @JavaLang.IsObject for ServiceLoader_Provider[S] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceLoader_Provider with @JavaLang.IsObject::{as_object}

///|
pub impl[S] @JavaUtilFunction.IsSupplier for ServiceLoader_Provider[S] with fn as_supplier(
  self,
) {
  @JavaUtilFunction.Supplier::from_jobject(self.0)
}

///|
pub extend ServiceLoader_Provider with @JavaUtilFunction.IsSupplier::{
  as_supplier,
}

///|
let m_service_loader_provider__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceLoader$Provider", b"get", b"()Ljava/lang/Object;", false,
)

///|
/// Returns an instance of the provider.
/// signature: ()TS;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader.Provider#get()>
pub fn[S : @JniRuntime.JavaObject] ServiceLoader_Provider::get(
  self : ServiceLoader_Provider[S],
) -> S? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_service_loader_provider__get.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(S::from_jobject(obj))
  }
}

///|
pub fn ServiceLoader_Provider::get_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_service_loader_provider__type_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceLoader$Provider", b"type", b"()Ljava/lang/Class;", false,
)

///|
/// Returns the provider type.
/// signature: ()Ljava/lang/Class<+TS;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/ServiceLoader.Provider#type()>
pub fn[S] ServiceLoader_Provider::type_(
  self : ServiceLoader_Provider[S],
) -> @JavaLang.Class[S]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_service_loader_provider__type_.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
pub fn ServiceLoader_Provider::type__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject, S] ServiceLoader_Provider::cast(
  obj : T,
) -> ServiceLoader_Provider[S]? {
  @JniRuntime.cast(obj.as_jobject())
}
