///|
/// Resource bundles contain locale-specific objects.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle>
/// java: java.util.ResourceBundle
pub struct ResourceBundle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBundle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBundle with fn from_jobject(obj) {
  ResourceBundle(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBundle with fn static_class_name() {
  Some(b"java/util/ResourceBundle")
}

///|
pub impl Eq for ResourceBundle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBundle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBundle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBundle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBundle with Eq::{equal, not_equal}

///|
pub extend ResourceBundle with Hash::{hash_combine, hash}

///|
pub extend ResourceBundle with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceBundle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceBundle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBundle with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceBundle {
  fn as_resource_bundle(Self) -> ResourceBundle
}

///|
pub impl IsResourceBundle for ResourceBundle with fn as_resource_bundle(self) {
  self
}

///|
pub extend ResourceBundle with IsResourceBundle::{as_resource_bundle}

///|
pub impl @JavaLang.IsObject for ResourceBundle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBundle with @JavaLang.IsObject::{as_object}

///|
let f_resource_bundle__parent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/ResourceBundle", b"parent", b"Ljava/util/ResourceBundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#parent>
pub fn ResourceBundle::get_parent(self : ResourceBundle) -> ResourceBundle? {
  match f_resource_bundle__parent.get_obj(self.0) {
    None => None
    Some(obj) => Some(ResourceBundle::from_jobject(obj))
  }
}

///|
pub fn ResourceBundle::set_parent_field(
  self : ResourceBundle,
  value : ResourceBundle,
) -> Unit {
  f_resource_bundle__parent.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_resource_bundle__base_bundle_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getBaseBundleName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the base name of this bundle, if known, or `null` if unknown.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getBaseBundleName()>
pub fn ResourceBundle::base_bundle_name(self : ResourceBundle) -> String? {
  let value = m_resource_bundle__base_bundle_name.invoke_string_0(self.0)
  value
}

///|
let m_resource_bundle__clear_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"clearCache", b"()V", true,
)

///|
/// Removes all resource bundles from the cache that have been loaded using the caller's class loader.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#clearCache()>
pub fn ResourceBundle::clear_cache() -> Unit {
  m_resource_bundle__clear_cache.invoke_static_void_0()
}

///|
let m_resource_bundle__clear_cache_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"clearCache", b"(Ljava/lang/ClassLoader;)V", true,
)

///|
/// Removes all resource bundles from the cache that have been loaded by the given class loader.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#clearCache(java.lang.ClassLoader)>
pub fn[T : @JavaLang.IsClassLoader] ResourceBundle::clear_cache_class_loader(
  loader : T,
) -> Unit {
  m_resource_bundle__clear_cache_class_loader.invoke_static_void_obj(
    loader.as_class_loader().as_jobject(),
  )
}

///|
let m_resource_bundle__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"containsKey", b"(Ljava/lang/String;)Z", false,
)

///|
/// Determines whether the given key is contained in this ResourceBundle or its parent bundles.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#containsKey(java.lang.String)>
pub fn ResourceBundle::contains_key(
  self : ResourceBundle,
  key : String,
) -> Bool {
  let args = m_resource_bundle__contains_key.borrow_args(1)
  args.set_string(0, key)
  let value = m_resource_bundle__contains_key.invoke_bool(self.0, args)
  args.drop_locals()
  m_resource_bundle__contains_key.release_args()
  value
}

///|
let m_resource_bundle__get_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getBundle", b"(Ljava/lang/String;)Ljava/util/ResourceBundle;",
  true,
)

///|
/// Gets a resource bundle using the specified base name, the default locale, and the caller's class loader.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getBundle(java.lang.String)>
pub fn ResourceBundle::get_bundle(base_name : String) -> ResourceBundle? {
  let args = m_resource_bundle__get_bundle.borrow_args(1)
  args.set_string(0, base_name)
  let value = m_resource_bundle__get_bundle.invoke_static_obj(args)
  args.drop_locals()
  m_resource_bundle__get_bundle.release_args()
  match value {
    None => None
    Some(obj) => Some(ResourceBundle::from_jobject(obj))
  }
}

///|
let m_resource_bundle__get_bundle_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getBundle", b"(Ljava/lang/String;Ljava/util/ResourceBundle$Control;)Ljava/util/ResourceBundle;",
  true,
)

///|
/// Returns a resource bundle using the specified base name, the default locale and the specified control.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getBundle(java.lang.String,%20java.util.ResourceBundle.Control)>
pub fn[T : IsResourceBundle_Control] ResourceBundle::get_bundle_control(
  base_name : String,
  control : T,
) -> ResourceBundle? {
  let args = m_resource_bundle__get_bundle_control.borrow_args(2)
  args.set_string(0, base_name)
  let held1 = control.as_resource_bundle_control().as_jobject()
  args.set_obj(1, held1)
  let value = m_resource_bundle__get_bundle_control.invoke_static_obj(args)
  args.drop_locals()
  m_resource_bundle__get_bundle_control.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ResourceBundle::from_jobject(obj))
  }
}

///|
let m_resource_bundle__get_bundle_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getBundle", b"(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/ResourceBundle;",
  true,
)

///|
/// Gets a resource bundle using the specified base name and locale, and the caller's class loader.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getBundle(java.lang.String,%20java.util.Locale)>
pub fn[T : IsLocale] ResourceBundle::get_bundle_locale(
  base_name : String,
  locale : T,
) -> ResourceBundle? {
  let args = m_resource_bundle__get_bundle_locale.borrow_args(2)
  args.set_string(0, base_name)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_resource_bundle__get_bundle_locale.invoke_static_obj(args)
  args.drop_locals()
  m_resource_bundle__get_bundle_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(ResourceBundle::from_jobject(obj))
  }
}

///|
let m_resource_bundle__get_bundle_locale_class_loader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getBundle", b"(Ljava/lang/String;Ljava/util/Locale;Ljava/lang/ClassLoader;)Ljava/util/ResourceBundle;",
  true,
)

///|
/// Gets a resource bundle using the specified base name, locale, and class loader.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getBundle(java.lang.String,%20java.util.Locale,%20java.lang.ClassLoader)>
pub fn[T1 : IsLocale, T2 : @JavaLang.IsClassLoader] ResourceBundle::get_bundle_locale_class_loader(
  base_name : String,
  locale : T1,
  loader : T2,
) -> ResourceBundle? {
  let args = m_resource_bundle__get_bundle_locale_class_loader.borrow_args(3)
  args.set_string(0, base_name)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let held2 = loader.as_class_loader().as_jobject()
  args.set_obj(2, held2)
  let value = m_resource_bundle__get_bundle_locale_class_loader.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_resource_bundle__get_bundle_locale_class_loader.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ResourceBundle::from_jobject(obj))
  }
}

///|
let m_resource_bundle__get_bundle_locale_class_loader_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getBundle", b"(Ljava/lang/String;Ljava/util/Locale;Ljava/lang/ClassLoader;Ljava/util/ResourceBundle$Control;)Ljava/util/ResourceBundle;",
  true,
)

///|
/// Returns a resource bundle using the specified base name, target locale, class loader and control.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getBundle(java.lang.String,%20java.util.Locale,%20java.lang.ClassLoader,%20java.util.ResourceBundle.Control)>
pub fn[
  T1 : IsLocale,
  T2 : @JavaLang.IsClassLoader,
  T3 : IsResourceBundle_Control,
] ResourceBundle::get_bundle_locale_class_loader_control(
  base_name : String,
  target_locale : T1,
  loader : T2,
  control : T3,
) -> ResourceBundle? {
  let args = m_resource_bundle__get_bundle_locale_class_loader_control.borrow_args(
    4,
  )
  args.set_string(0, base_name)
  let held1 = target_locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let held2 = loader.as_class_loader().as_jobject()
  args.set_obj(2, held2)
  let held3 = control.as_resource_bundle_control().as_jobject()
  args.set_obj(3, held3)
  let value = m_resource_bundle__get_bundle_locale_class_loader_control.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_resource_bundle__get_bundle_locale_class_loader_control.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(ResourceBundle::from_jobject(obj))
  }
}

///|
let m_resource_bundle__get_bundle_locale_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getBundle", b"(Ljava/lang/String;Ljava/util/Locale;Ljava/util/ResourceBundle$Control;)Ljava/util/ResourceBundle;",
  true,
)

///|
/// Returns a resource bundle using the specified base name, target locale and control, and the caller's class loader.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getBundle(java.lang.String,%20java.util.Locale,%20java.util.ResourceBundle.Control)>
pub fn[T1 : IsLocale, T2 : IsResourceBundle_Control] ResourceBundle::get_bundle_locale_control(
  base_name : String,
  target_locale : T1,
  control : T2,
) -> ResourceBundle? {
  let args = m_resource_bundle__get_bundle_locale_control.borrow_args(3)
  args.set_string(0, base_name)
  let held1 = target_locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let held2 = control.as_resource_bundle_control().as_jobject()
  args.set_obj(2, held2)
  let value = m_resource_bundle__get_bundle_locale_control.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_resource_bundle__get_bundle_locale_control.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(ResourceBundle::from_jobject(obj))
  }
}

///|
let m_resource_bundle__get_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getObject", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Gets an object for the given key from this resource bundle or one of its parents.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getObject(java.lang.String)>
pub fn ResourceBundle::get_object(
  self : ResourceBundle,
  key : String,
) -> @JavaLang.Object? {
  let args = m_resource_bundle__get_object.borrow_args(1)
  args.set_string(0, key)
  let value = m_resource_bundle__get_object.invoke_obj(self.0, args)
  args.drop_locals()
  m_resource_bundle__get_object.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_resource_bundle__get_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getString", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Gets a string for the given key from this resource bundle or one of its parents.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getString(java.lang.String)>
pub fn ResourceBundle::get_string(
  self : ResourceBundle,
  key : String,
) -> String? {
  let args = m_resource_bundle__get_string.borrow_args(1)
  args.set_string(0, key)
  let value = m_resource_bundle__get_string.invoke_string(self.0, args)
  args.drop_locals()
  m_resource_bundle__get_string.release_args()
  value
}

///|
let m_resource_bundle__get_string_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getStringArray", b"(Ljava/lang/String;)[Ljava/lang/String;",
  false,
)

///|
/// Gets a string array for the given key from this resource bundle or one of its parents.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getStringArray(java.lang.String)>
pub fn ResourceBundle::get_string_array(
  self : ResourceBundle,
  key : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let args = m_resource_bundle__get_string_array.borrow_args(1)
  args.set_string(0, key)
  let value = m_resource_bundle__get_string_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_resource_bundle__get_string_array.release_args()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_resource_bundle__handle_get_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"handleGetObject", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Gets an object for the given key from this resource bundle.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#handleGetObject(java.lang.String)>
pub fn ResourceBundle::handle_get_object(
  self : ResourceBundle,
  key : String,
) -> @JavaLang.Object? {
  let args = m_resource_bundle__handle_get_object.borrow_args(1)
  args.set_string(0, key)
  let value = m_resource_bundle__handle_get_object.invoke_obj(self.0, args)
  args.drop_locals()
  m_resource_bundle__handle_get_object.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_resource_bundle__handle_key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"handleKeySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a Set of the keys contained only in this ResourceBundle.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#handleKeySet()>
pub fn ResourceBundle::handle_key_set(
  self : ResourceBundle,
) -> Set[@JavaLang.JString]? {
  let value = m_resource_bundle__handle_key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_resource_bundle__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a Set of all keys contained in this ResourceBundle and its parent bundles.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#keySet()>
pub fn ResourceBundle::key_set(
  self : ResourceBundle,
) -> Set[@JavaLang.JString]? {
  let value = m_resource_bundle__key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_resource_bundle__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getKeys", b"()Ljava/util/Enumeration;", false,
)

///|
/// Returns an enumeration of the keys.
/// signature: ()Ljava/util/Enumeration<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getKeys()>
pub fn ResourceBundle::keys(
  self : ResourceBundle,
) -> Enumeration[@JavaLang.JString]? {
  let value = m_resource_bundle__keys.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Enumeration::from_jobject(obj))
  }
}

///|
let m_resource_bundle__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"getLocale", b"()Ljava/util/Locale;", false,
)

///|
/// Returns the locale of this resource bundle.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getLocale()>
pub fn ResourceBundle::locale(self : ResourceBundle) -> Locale? {
  let value = m_resource_bundle__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Locale::from_jobject(obj))
  }
}

///|
let m_resource_bundle__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"<init>", b"()V", false,
)

///|
/// Sole constructor. (For invocation by subclass constructors, typically implicit.)
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#ResourceBundle()>
pub fn ResourceBundle::new() -> ResourceBundle {
  let made = m_resource_bundle__new.invoke_new_0()
  match made {
    Some(obj) => ResourceBundle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceBundle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resource_bundle__set_parent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle", b"setParent", b"(Ljava/util/ResourceBundle;)V", false,
)

///|
/// Sets the parent bundle of this bundle.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#setParent(java.util.ResourceBundle)>
pub fn[T : IsResourceBundle] ResourceBundle::set_parent(
  self : ResourceBundle,
  parent : T,
) -> Unit {
  m_resource_bundle__set_parent.invoke_void_obj(
    self.0,
    parent.as_resource_bundle().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBundle::cast(
  obj : T,
) -> ResourceBundle? {
  @JniRuntime.cast(obj.as_jobject())
}
