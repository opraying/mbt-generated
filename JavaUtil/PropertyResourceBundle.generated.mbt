///|
/// `PropertyResourceBundle` is a concrete subclass of `ResourceBundle` that manages resources for a locale using a set of static strings from a property file.
/// Docs: <https://developer.android.com/reference/java/util/PropertyResourceBundle>
/// java: java.util.PropertyResourceBundle
pub struct PropertyResourceBundle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PropertyResourceBundle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PropertyResourceBundle with fn from_jobject(
  obj,
) {
  PropertyResourceBundle(obj)
}

///|
pub impl @JniRuntime.JavaObject for PropertyResourceBundle with fn static_class_name() {
  Some(b"java/util/PropertyResourceBundle")
}

///|
pub impl Eq for PropertyResourceBundle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PropertyResourceBundle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PropertyResourceBundle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PropertyResourceBundle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PropertyResourceBundle with Eq::{equal, not_equal}

///|
pub extend PropertyResourceBundle with Hash::{hash_combine, hash}

///|
pub extend PropertyResourceBundle with Show::{output, to_string}

///|
pub impl @debug.Debug for PropertyResourceBundle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PropertyResourceBundle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PropertyResourceBundle with @debug.Debug::{to_repr}

///|
pub(open) trait IsPropertyResourceBundle {
  fn as_property_resource_bundle(Self) -> PropertyResourceBundle
}

///|
pub impl IsPropertyResourceBundle for PropertyResourceBundle with fn as_property_resource_bundle(
  self,
) {
  self
}

///|
pub extend PropertyResourceBundle with IsPropertyResourceBundle::{
  as_property_resource_bundle,
}

///|
pub impl @JavaLang.IsObject for PropertyResourceBundle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PropertyResourceBundle with @JavaLang.IsObject::{as_object}

///|
pub impl IsResourceBundle for PropertyResourceBundle with fn as_resource_bundle(
  self,
) {
  ResourceBundle::from_jobject(self.0)
}

///|
pub extend PropertyResourceBundle with IsResourceBundle::{as_resource_bundle}

///|
let m_property_resource_bundle__handle_get_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PropertyResourceBundle", b"handleGetObject", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/PropertyResourceBundle#handleGetObject(java.lang.String)>
pub fn PropertyResourceBundle::handle_get_object(
  self : PropertyResourceBundle,
  key : String,
) -> @JavaLang.Object? {
  let args = m_property_resource_bundle__handle_get_object.borrow_args(1)
  args.set_string(0, key)
  let value = m_property_resource_bundle__handle_get_object.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_property_resource_bundle__handle_get_object.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_property_resource_bundle__handle_key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PropertyResourceBundle", b"handleKeySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` of the keys contained only in this `ResourceBundle`.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/PropertyResourceBundle#handleKeySet()>
pub fn PropertyResourceBundle::handle_key_set(
  self : PropertyResourceBundle,
) -> Set[@JavaLang.JString]? {
  let value = m_property_resource_bundle__handle_key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_property_resource_bundle__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PropertyResourceBundle", b"getKeys", b"()Ljava/util/Enumeration;",
  false,
)

///|
/// Returns an `Enumeration` of the keys contained in this `ResourceBundle` and its parent bundles.
/// signature: ()Ljava/util/Enumeration<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/PropertyResourceBundle#getKeys()>
pub fn PropertyResourceBundle::keys(
  self : PropertyResourceBundle,
) -> Enumeration[@JavaLang.JString]? {
  let value = m_property_resource_bundle__keys.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Enumeration::from_jobject(obj))
  }
}

///|
let m_property_resource_bundle__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PropertyResourceBundle", b"<init>", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Creates a property resource bundle from an `java.io.InputStream` InputStream}.
/// Docs: <https://developer.android.com/reference/java/util/PropertyResourceBundle#PropertyResourceBundle(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] PropertyResourceBundle::new(
  stream : T,
) -> PropertyResourceBundle raise @JniRuntime.JniError {
  let made = m_property_resource_bundle__new.invoke_new_obj(
    stream.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => PropertyResourceBundle::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_property_resource_bundle__new_reader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PropertyResourceBundle", b"<init>", b"(Ljava/io/Reader;)V", false,
)

///|
/// Creates a property resource bundle from a `java.io.Reader` Reader}.
/// Docs: <https://developer.android.com/reference/java/util/PropertyResourceBundle#PropertyResourceBundle(java.io.Reader)>
pub fn[T : @JavaIo.IsReader] PropertyResourceBundle::new_reader(
  reader : T,
) -> PropertyResourceBundle raise @JniRuntime.JniError {
  let made = m_property_resource_bundle__new_reader.invoke_new_obj(
    reader.as_reader().as_jobject(),
  )
  match made {
    Some(obj) => PropertyResourceBundle::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PropertyResourceBundle::cast(
  obj : T,
) -> PropertyResourceBundle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the base name of this bundle, if known, or `null` if unknown.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getBaseBundleName()>
pub fn PropertyResourceBundle::base_bundle_name(
  self : PropertyResourceBundle,
) -> String? {
  self.as_resource_bundle().base_bundle_name()
}

///|
/// Gets a string for the given key from this resource bundle or one of its parents.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getString(java.lang.String)>
pub fn PropertyResourceBundle::get_string(
  self : PropertyResourceBundle,
  key : String,
) -> String? {
  self.as_resource_bundle().get_string(key)
}

///|
/// Gets a string array for the given key from this resource bundle or one of its parents.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getStringArray(java.lang.String)>
pub fn PropertyResourceBundle::get_string_array(
  self : PropertyResourceBundle,
  key : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_resource_bundle().get_string_array(key)
}

///|
/// Gets an object for the given key from this resource bundle or one of its parents.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getObject(java.lang.String)>
pub fn PropertyResourceBundle::get_object(
  self : PropertyResourceBundle,
  key : String,
) -> @JavaLang.Object? {
  self.as_resource_bundle().get_object(key)
}

///|
/// Returns the locale of this resource bundle.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getLocale()>
pub fn PropertyResourceBundle::locale(self : PropertyResourceBundle) -> Locale? {
  self.as_resource_bundle().locale()
}

///|
/// Sets the parent bundle of this bundle.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#setParent(java.util.ResourceBundle)>
pub fn[T : IsResourceBundle] PropertyResourceBundle::set_parent(
  self : PropertyResourceBundle,
  parent : T,
) -> Unit {
  self.as_resource_bundle().set_parent(parent)
}

///|
/// Determines whether the given key is contained in this ResourceBundle or its parent bundles.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#containsKey(java.lang.String)>
pub fn PropertyResourceBundle::contains_key(
  self : PropertyResourceBundle,
  key : String,
) -> Bool {
  self.as_resource_bundle().contains_key(key)
}

///|
/// Returns a Set of all keys contained in this ResourceBundle and its parent bundles.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#keySet()>
pub fn PropertyResourceBundle::key_set(
  self : PropertyResourceBundle,
) -> Set[@JavaLang.JString]? {
  self.as_resource_bundle().key_set()
}
