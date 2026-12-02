/// Docs: <https://developer.android.com/reference/java/security/Provider>
/// java: java.security.Provider
pub struct Provider(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Provider with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Provider with from_jobject(obj) {
  Provider(obj)
}

pub impl @JniRuntime.JavaObject for Provider with static_class_name() {
  Some(b"java/security/Provider")
}

pub impl Eq for Provider with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Provider with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Provider with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Provider with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Provider with Eq::{equal, not_equal}

pub extend Provider with Hash::{hash_combine, hash}

pub extend Provider with Show::{output, to_string}

pub impl @debug.Debug for Provider with to_repr(self) {
  @debug.Repr::opaque_("Provider", @debug.Repr::literal(self.0.to_string()))
}

pub extend Provider with @debug.Debug::{to_repr}

pub(open) trait IsProvider {
  as_provider(Self) -> Provider
}

pub impl IsProvider for Provider with as_provider(self) {
  self
}

pub extend Provider with IsProvider::{as_provider}

pub fn Provider::as_serializable(self : Provider) -> @JniRuntime.JObject {
  self.0
}

pub fn Provider::as_cloneable(self : Provider) -> @JniRuntime.JObject {
  self.0
}

pub fn Provider::as_object(self : Provider) -> @JniRuntime.JObject {
  self.0
}

pub fn Provider::as_dictionary(self : Provider) -> @JniRuntime.JObject {
  self.0
}

pub fn Provider::as_hashtable(self : Provider) -> @JniRuntime.JObject {
  self.0
}

pub fn Provider::as_map(self : Provider) -> @JniRuntime.JObject {
  self.0
}

pub fn Provider::as_properties(self : Provider) -> @JniRuntime.JObject {
  self.0
}

let m_provider__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"clear", b"()V", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#clear()>
pub fn Provider::clear(self : Provider) -> Unit {
  m_provider__clear.invoke_void_0(self.0)
}

let m_provider__compute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"compute", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// signature: (Ljava/lang/Object;Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/security/Provider#compute(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] Provider::compute(self : Provider, key : @JniRuntime.JObject, remapping_function : T) -> @JniRuntime.JObject? {
  let args = m_provider__compute.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_provider__compute.invoke_obj(self.0, args)
  m_provider__compute.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__compute_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"computeIfAbsent", b"(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;", false)
/// signature: (Ljava/lang/Object;Ljava/util/function/Function<-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/security/Provider#computeIfAbsent(java.lang.Object,%20java.util.function.Function)>
pub fn[T : @JavaUtilFunction.IsFunction] Provider::compute_if_absent(self : Provider, key : @JniRuntime.JObject, mapping_function : T) -> @JniRuntime.JObject? {
  let args = m_provider__compute_if_absent.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = mapping_function.as_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_provider__compute_if_absent.invoke_obj(self.0, args)
  m_provider__compute_if_absent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__compute_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"computeIfPresent", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// signature: (Ljava/lang/Object;Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/security/Provider#computeIfPresent(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] Provider::compute_if_present(self : Provider, key : @JniRuntime.JObject, remapping_function : T) -> @JniRuntime.JObject? {
  let args = m_provider__compute_if_present.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(1, held1)
  let value = m_provider__compute_if_present.invoke_obj(self.0, args)
  m_provider__compute_if_present.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"elements", b"()Ljava/util/Enumeration;", false)
/// signature: ()Ljava/util/Enumeration<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#elements()>
pub fn Provider::elements(self : Provider) -> @JniRuntime.JObject? {
  let value = m_provider__elements.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"entrySet", b"()Ljava/util/Set;", false)
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/Object;Ljava/lang/Object;>;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#entrySet()>
pub fn Provider::entry_set(self : Provider) -> @JniRuntime.JObject? {
  let value = m_provider__entry_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"forEach", b"(Ljava/util/function/BiConsumer;)V", false)
/// signature: (Ljava/util/function/BiConsumer<-Ljava/lang/Object;-Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/java/security/Provider#forEach(java.util.function.BiConsumer)>
pub fn[T : @JavaUtilFunction.IsBiConsumer] Provider::for_each(self : Provider, action : T) -> Unit {
  m_provider__for_each.invoke_void_obj(self.0, action.as_bi_consumer().as_jobject())
}

let m_provider__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#get(java.lang.Object)>
pub fn Provider::get(self : Provider, key : @JniRuntime.JObject) -> @JniRuntime.JObject? {
  let value = m_provider__get.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__get_or_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"getOrDefault", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn Provider::get_or_default(self : Provider, key : @JniRuntime.JObject, default_value : @JniRuntime.JObject) -> @JniRuntime.JObject? {
  let args = m_provider__get_or_default.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = default_value.as_jobject()
  args.set_obj(1, held1)
  let value = m_provider__get_or_default.invoke_obj(self.0, args)
  m_provider__get_or_default.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__get_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"getProperty", b"(Ljava/lang/String;)Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#getProperty(java.lang.String)>
pub fn Provider::get_property(self : Provider, key : String) -> String? {
  let args = m_provider__get_property.borrow_args(1)
  args.set_string(0, key)
  let value = m_provider__get_property.invoke_string(self.0, args)
  args.drop_locals()
  m_provider__get_property.release_args()
  value
}

let m_provider__get_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"getService", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/security/Provider$Service;", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#getService(java.lang.String,%20java.lang.String)>
pub fn Provider::get_service(self : Provider, type_ : String, algorithm : String) -> Provider_Service? {
  let args = m_provider__get_service.borrow_args(2)
  args.set_string(0, type_)
  args.set_string(1, algorithm)
  let value = m_provider__get_service.invoke_obj(self.0, args)
  args.drop_locals()
  m_provider__get_service.release_args()
  match value {
    None => None
    Some(obj) => Some(Provider_Service::from_jobject(obj))
  }
}

let m_provider__info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"getInfo", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#getInfo()>
pub fn Provider::info(self : Provider) -> String? {
  let value = m_provider__info.invoke_string_0(self.0)
  value
}

let m_provider__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"keySet", b"()Ljava/util/Set;", false)
/// signature: ()Ljava/util/Set<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#keySet()>
pub fn Provider::key_set(self : Provider) -> @JniRuntime.JObject? {
  let value = m_provider__key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"keys", b"()Ljava/util/Enumeration;", false)
/// signature: ()Ljava/util/Enumeration<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#keys()>
pub fn Provider::keys(self : Provider) -> @JniRuntime.JObject? {
  let value = m_provider__keys.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"load", b"(Ljava/io/InputStream;)V", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#load(java.io.InputStream)>
pub fn Provider::load(self : Provider, in_stream : @JniRuntime.JObject) -> Unit raise @JniRuntime.JniError {
  m_provider__load.invoke_void_obj(self.0, in_stream.as_jobject())
  @JniRuntime.check_jni()
}

let m_provider__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"merge", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;", false)
/// signature: (Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/security/Provider#merge(java.lang.Object,%20java.lang.Object,%20java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] Provider::merge(self : Provider, key : @JniRuntime.JObject, value : @JniRuntime.JObject, remapping_function : T) -> @JniRuntime.JObject? {
  let args = m_provider__merge.borrow_args(3)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let held2 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(2, held2)
  let value = m_provider__merge.invoke_obj(self.0, args)
  m_provider__merge.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"getName", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#getName()>
pub fn Provider::name(self : Provider) -> String? {
  let value = m_provider__name.invoke_string_0(self.0)
  value
}

let m_provider__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"<init>", b"(Ljava/lang/String;DLjava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#Provider(java.lang.String,%20double,%20java.lang.String)>
pub fn Provider::new(name : String, version : Double, info : String) -> Provider {
  let args = m_provider__new.borrow_args(3)
  args.set_string(0, name)
  args.set_f64(1, version)
  args.set_string(2, info)
  let made = m_provider__new.invoke_new(args)
  args.drop_locals()
  m_provider__new.release_args()
  match made {
    Some(obj) => Provider::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Provider::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_provider__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#put(java.lang.Object,%20java.lang.Object)>
pub fn Provider::put(self : Provider, key : @JniRuntime.JObject, value : @JniRuntime.JObject) -> @JniRuntime.JObject? {
  let args = m_provider__put.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_provider__put.invoke_obj(self.0, args)
  m_provider__put.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"putAll", b"(Ljava/util/Map;)V", false)
/// signature: (Ljava/util/Map<**>;)V
/// Docs: <https://developer.android.com/reference/java/security/Provider#putAll(java.util.Map)>
pub fn Provider::put_all(self : Provider, t : @JniRuntime.JObject) -> Unit {
  m_provider__put_all.invoke_void_obj(self.0, t.as_jobject())
}

let m_provider__put_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"putIfAbsent", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn Provider::put_if_absent(self : Provider, key : @JniRuntime.JObject, value : @JniRuntime.JObject) -> @JniRuntime.JObject? {
  let args = m_provider__put_if_absent.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_provider__put_if_absent.invoke_obj(self.0, args)
  m_provider__put_if_absent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__put_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"putService", b"(Ljava/security/Provider$Service;)V", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#putService(java.security.Provider.Service)>
pub fn[T : IsProvider_Service] Provider::put_service(self : Provider, s : T) -> Unit {
  m_provider__put_service.invoke_void_obj(self.0, s.as_provider_service().as_jobject())
}

let m_provider__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#remove(java.lang.Object)>
pub fn Provider::remove(self : Provider, key : @JniRuntime.JObject) -> @JniRuntime.JObject? {
  let value = m_provider__remove.invoke_obj_obj(self.0, key.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__remove_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"remove", b"(Ljava/lang/Object;Ljava/lang/Object;)Z", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#remove(java.lang.Object,%20java.lang.Object)>
pub fn Provider::remove_object(self : Provider, key : @JniRuntime.JObject, value : @JniRuntime.JObject) -> Bool {
  let args = m_provider__remove_object.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_provider__remove_object.invoke_bool(self.0, args)
  m_provider__remove_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

let m_provider__remove_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"removeService", b"(Ljava/security/Provider$Service;)V", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#removeService(java.security.Provider.Service)>
pub fn[T : IsProvider_Service] Provider::remove_service(self : Provider, s : T) -> Unit {
  m_provider__remove_service.invoke_void_obj(self.0, s.as_provider_service().as_jobject())
}

let m_provider__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#replace(java.lang.Object,%20java.lang.Object)>
pub fn Provider::replace(self : Provider, key : @JniRuntime.JObject, value : @JniRuntime.JObject) -> @JniRuntime.JObject? {
  let args = m_provider__replace.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_provider__replace.invoke_obj(self.0, args)
  m_provider__replace.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"replaceAll", b"(Ljava/util/function/BiFunction;)V", false)
/// signature: (Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)V
/// Docs: <https://developer.android.com/reference/java/security/Provider#replaceAll(java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] Provider::replace_all(self : Provider, function : T) -> Unit {
  m_provider__replace_all.invoke_void_obj(self.0, function.as_bi_function().as_jobject())
}

let m_provider__replace_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#replace(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn Provider::replace_object(self : Provider, key : @JniRuntime.JObject, old_value : @JniRuntime.JObject, new_value : @JniRuntime.JObject) -> Bool {
  let args = m_provider__replace_object.borrow_args(3)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  let held1 = old_value.as_jobject()
  args.set_obj(1, held1)
  let held2 = new_value.as_jobject()
  args.set_obj(2, held2)
  let value = m_provider__replace_object.invoke_bool(self.0, args)
  m_provider__replace_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

let m_provider__services : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"getServices", b"()Ljava/util/Set;", false)
/// signature: ()Ljava/util/Set<Ljava/security/Provider$Service;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#getServices()>
pub fn Provider::services(self : Provider) -> @JniRuntime.JObject? {
  let value = m_provider__services.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"toString", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#toString()>
pub fn Provider::to_string_(self : Provider) -> String? {
  let value = m_provider__to_string_.invoke_string_0(self.0)
  value
}

let m_provider__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"values", b"()Ljava/util/Collection;", false)
/// signature: ()Ljava/util/Collection<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/security/Provider#values()>
pub fn Provider::values(self : Provider) -> @JniRuntime.JObject? {
  let value = m_provider__values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

let m_provider__version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/security/Provider", b"getVersion", b"()D", false)
/// Docs: <https://developer.android.com/reference/java/security/Provider#getVersion()>
pub fn Provider::version(self : Provider) -> Double {
  let value = m_provider__version.invoke_f64_0(self.0)
  value
}

pub fn[T : @JniRuntime.JavaObject] Provider::cast(obj : T) -> Provider? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Iterate this `java.util.Map` as key/value pairs (`for k, v in map`),
/// through `entrySet()`.
pub fn Provider::iter2(self : Provider) -> Iter2[@JniRuntime.JObject?, @JniRuntime.JObject?] {
  @JniRuntime.java_map_iter2(self.0)
}

