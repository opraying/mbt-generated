///|
/// Docs: <https://developer.android.com/reference/java/security/AuthProvider>
/// java: java.security.AuthProvider
pub struct AuthProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AuthProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AuthProvider with fn from_jobject(obj) {
  AuthProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for AuthProvider with fn static_class_name() {
  Some(b"java/security/AuthProvider")
}

///|
pub impl Eq for AuthProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AuthProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AuthProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AuthProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AuthProvider with Eq::{equal, not_equal}

///|
pub extend AuthProvider with Hash::{hash_combine, hash}

///|
pub extend AuthProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for AuthProvider with fn to_repr(self) {
  @debug.Repr::opaque_("AuthProvider", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend AuthProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsAuthProvider {
  fn as_auth_provider(Self) -> AuthProvider
}

///|
pub impl IsAuthProvider for AuthProvider with fn as_auth_provider(self) {
  self
}

///|
pub extend AuthProvider with IsAuthProvider::{as_auth_provider}

///|
pub fn AuthProvider::as_serializable(
  self : AuthProvider,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn AuthProvider::as_cloneable(self : AuthProvider) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn AuthProvider::as_object(self : AuthProvider) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsProvider for AuthProvider with fn as_provider(self) {
  Provider::from_jobject(self.0)
}

///|
pub extend AuthProvider with IsProvider::{as_provider}

///|
pub fn AuthProvider::as_dictionary(self : AuthProvider) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn AuthProvider::as_hashtable(self : AuthProvider) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn AuthProvider::as_map(self : AuthProvider) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn AuthProvider::as_properties(self : AuthProvider) -> @JniRuntime.JObject {
  self.0
}

///|
let m_auth_provider__login : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AuthProvider", b"login", b"(Ljavax/security/auth/Subject;Ljavax/security/auth/callback/CallbackHandler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AuthProvider#login(javax.security.auth.Subject,%20javax.security.auth.callback.CallbackHandler)>
pub fn[
  T0 : @JavaxSecurityAuth.IsSubject,
  T1 : @JavaxSecurityAuthCallback.IsCallbackHandler,
] AuthProvider::login(
  self : AuthProvider,
  arg0 : T0,
  arg1 : T1,
) -> Unit raise @JniRuntime.JniError {
  m_auth_provider__login.invoke_void_obj_obj(
    self.0,
    arg0.as_subject().as_jobject(),
    arg1.as_callback_handler().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_auth_provider__logout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AuthProvider", b"logout", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AuthProvider#logout()>
pub fn AuthProvider::logout(
  self : AuthProvider,
) -> Unit raise @JniRuntime.JniError {
  m_auth_provider__logout.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_auth_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AuthProvider", b"<init>", b"(Ljava/lang/String;DLjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AuthProvider#AuthProvider(java.lang.String,%20double,%20java.lang.String)>
pub fn AuthProvider::new(
  name : String,
  version : Double,
  info : String,
) -> AuthProvider {
  let args = m_auth_provider__new.borrow_args(3)
  args.set_string(0, name)
  args.set_f64(1, version)
  args.set_string(2, info)
  let made = m_auth_provider__new.invoke_new(args)
  args.drop_locals()
  m_auth_provider__new.release_args()
  match made {
    Some(obj) => AuthProvider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AuthProvider::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_auth_provider__set_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AuthProvider", b"setCallbackHandler", b"(Ljavax/security/auth/callback/CallbackHandler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AuthProvider#setCallbackHandler(javax.security.auth.callback.CallbackHandler)>
pub fn[T : @JavaxSecurityAuthCallback.IsCallbackHandler] AuthProvider::set_callback_handler(
  self : AuthProvider,
  arg0 : T,
) -> Unit {
  m_auth_provider__set_callback_handler.invoke_void_obj(
    self.0,
    arg0.as_callback_handler().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AuthProvider::cast(obj : T) -> AuthProvider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#getName()>
pub fn AuthProvider::name(self : AuthProvider) -> String? {
  self.as_provider().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#getVersion()>
pub fn AuthProvider::version(self : AuthProvider) -> Double {
  self.as_provider().version()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#getInfo()>
pub fn AuthProvider::info(self : AuthProvider) -> String? {
  self.as_provider().info()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#toString()>
pub fn AuthProvider::to_string_(self : AuthProvider) -> String? {
  self.as_provider().to_string_()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#clear()>
pub fn AuthProvider::clear(self : AuthProvider) -> Unit {
  self.as_provider().clear()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#load(java.io.InputStream)>
pub fn AuthProvider::load(
  self : AuthProvider,
  in_stream : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  self.as_provider().load(in_stream)
}

///|
/// signature: (Ljava/util/Map<**>;)V
/// Docs: <https://developer.android.com/reference/java/security/Provider#putAll(java.util.Map)>
pub fn AuthProvider::put_all(
  self : AuthProvider,
  t : @JniRuntime.JObject,
) -> Unit {
  self.as_provider().put_all(t)
}

///|
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/Object;Ljava/lang/Object;>;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#entrySet()>
pub fn AuthProvider::entry_set(self : AuthProvider) -> @JniRuntime.JObject? {
  self.as_provider().entry_set()
}

///|
/// signature: ()Ljava/util/Set<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#keySet()>
pub fn AuthProvider::key_set(self : AuthProvider) -> @JniRuntime.JObject? {
  self.as_provider().key_set()
}

///|
/// signature: ()Ljava/util/Collection<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#values()>
pub fn AuthProvider::values(self : AuthProvider) -> @JniRuntime.JObject? {
  self.as_provider().values()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#put(java.lang.Object,%20java.lang.Object)>
pub fn AuthProvider::put(
  self : AuthProvider,
  key : @JniRuntime.JObject,
  value : @JniRuntime.JObject,
) -> @JniRuntime.JObject? {
  self.as_provider().put(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn AuthProvider::put_if_absent(
  self : AuthProvider,
  key : @JniRuntime.JObject,
  value : @JniRuntime.JObject,
) -> @JniRuntime.JObject? {
  self.as_provider().put_if_absent(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#remove(java.lang.Object)>
pub fn AuthProvider::remove(
  self : AuthProvider,
  key : @JniRuntime.JObject,
) -> @JniRuntime.JObject? {
  self.as_provider().remove(key)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#remove(java.lang.Object,%20java.lang.Object)>
pub fn AuthProvider::remove_object(
  self : AuthProvider,
  key : @JniRuntime.JObject,
  value : @JniRuntime.JObject,
) -> Bool {
  self.as_provider().remove_object(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#replace(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn AuthProvider::replace_object(
  self : AuthProvider,
  key : @JniRuntime.JObject,
  old_value : @JniRuntime.JObject,
  new_value : @JniRuntime.JObject,
) -> Bool {
  self.as_provider().replace_object(key, old_value, new_value)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#replace(java.lang.Object,%20java.lang.Object)>
pub fn AuthProvider::replace(
  self : AuthProvider,
  key : @JniRuntime.JObject,
  value : @JniRuntime.JObject,
) -> @JniRuntime.JObject? {
  self.as_provider().replace(key, value)
}

///|
/// signature: (Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)V
/// Docs: <https://developer.android.com/reference/java/security/Provider#replaceAll(java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] AuthProvider::replace_all(
  self : AuthProvider,
  function : T,
) -> Unit {
  self.as_provider().replace_all(function)
}

///|
/// signature: (Ljava/lang/Object;Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/security/Provider#compute(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] AuthProvider::compute(
  self : AuthProvider,
  key : @JniRuntime.JObject,
  remapping_function : T,
) -> @JniRuntime.JObject? {
  self.as_provider().compute(key, remapping_function)
}

///|
/// signature: (Ljava/lang/Object;Ljava/util/function/Function<-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/security/Provider#computeIfAbsent(java.lang.Object,%20java.util.function.Function)>
pub fn[T : @JavaUtilFunction.IsFunction] AuthProvider::compute_if_absent(
  self : AuthProvider,
  key : @JniRuntime.JObject,
  mapping_function : T,
) -> @JniRuntime.JObject? {
  self.as_provider().compute_if_absent(key, mapping_function)
}

///|
/// signature: (Ljava/lang/Object;Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/security/Provider#computeIfPresent(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] AuthProvider::compute_if_present(
  self : AuthProvider,
  key : @JniRuntime.JObject,
  remapping_function : T,
) -> @JniRuntime.JObject? {
  self.as_provider().compute_if_present(key, remapping_function)
}

///|
/// signature: (Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/security/Provider#merge(java.lang.Object,%20java.lang.Object,%20java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] AuthProvider::merge(
  self : AuthProvider,
  key : @JniRuntime.JObject,
  value : @JniRuntime.JObject,
  remapping_function : T,
) -> @JniRuntime.JObject? {
  self.as_provider().merge(key, value, remapping_function)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#get(java.lang.Object)>
pub fn AuthProvider::get(
  self : AuthProvider,
  key : @JniRuntime.JObject,
) -> @JniRuntime.JObject? {
  self.as_provider().get(key)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn AuthProvider::get_or_default(
  self : AuthProvider,
  key : @JniRuntime.JObject,
  default_value : @JniRuntime.JObject,
) -> @JniRuntime.JObject? {
  self.as_provider().get_or_default(key, default_value)
}

///|
/// signature: (Ljava/util/function/BiConsumer<-Ljava/lang/Object;-Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/java/security/Provider#forEach(java.util.function.BiConsumer)>
pub fn[T : @JavaUtilFunction.IsBiConsumer] AuthProvider::for_each(
  self : AuthProvider,
  action : T,
) -> Unit {
  self.as_provider().for_each(action)
}

///|
/// signature: ()Ljava/util/Enumeration<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#keys()>
pub fn AuthProvider::keys(self : AuthProvider) -> @JniRuntime.JObject? {
  self.as_provider().keys()
}

///|
/// signature: ()Ljava/util/Enumeration<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#elements()>
pub fn AuthProvider::elements(self : AuthProvider) -> @JniRuntime.JObject? {
  self.as_provider().elements()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#getProperty(java.lang.String)>
pub fn AuthProvider::get_property(self : AuthProvider, key : String) -> String? {
  self.as_provider().get_property(key)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#getService(java.lang.String,%20java.lang.String)>
pub fn AuthProvider::get_service(
  self : AuthProvider,
  type_ : String,
  algorithm : String,
) -> Provider_Service? {
  self.as_provider().get_service(type_, algorithm)
}

///|
/// signature: ()Ljava/util/Set<Ljava/security/Provider$Service;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#getServices()>
pub fn AuthProvider::services(self : AuthProvider) -> @JniRuntime.JObject? {
  self.as_provider().services()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#putService(java.security.Provider.Service)>
pub fn[T : IsProvider_Service] AuthProvider::put_service(
  self : AuthProvider,
  s : T,
) -> Unit {
  self.as_provider().put_service(s)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Provider#removeService(java.security.Provider.Service)>
pub fn[T : IsProvider_Service] AuthProvider::remove_service(
  self : AuthProvider,
  s : T,
) -> Unit {
  self.as_provider().remove_service(s)
}

///|
/// Iterate this `java.util.Map` as key/value pairs (`for k, v in map`),
/// through `entrySet()`.
pub fn AuthProvider::iter2(
  self : AuthProvider,
) -> Iter2[@JniRuntime.JObject?, @JniRuntime.JObject?] {
  @JniRuntime.java_map_iter2(self.0)
}
