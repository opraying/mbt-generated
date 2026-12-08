///|
/// `ListResourceBundle` is an abstract subclass of `ResourceBundle` that manages resources for a locale in a convenient and easy to use list.
/// Docs: <https://developer.android.com/reference/java/util/ListResourceBundle>
/// java: java.util.ListResourceBundle
pub struct ListResourceBundle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListResourceBundle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListResourceBundle with fn from_jobject(obj) {
  ListResourceBundle(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListResourceBundle with fn static_class_name() {
  Some(b"java/util/ListResourceBundle")
}

///|
pub impl Eq for ListResourceBundle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListResourceBundle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListResourceBundle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListResourceBundle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListResourceBundle with Eq::{equal, not_equal}

///|
pub extend ListResourceBundle with Hash::{hash_combine, hash}

///|
pub extend ListResourceBundle with Show::{output, to_string}

///|
pub impl @debug.Debug for ListResourceBundle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListResourceBundle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListResourceBundle with @debug.Debug::{to_repr}

///|
pub(open) trait IsListResourceBundle {
  fn as_list_resource_bundle(Self) -> ListResourceBundle
}

///|
pub impl IsListResourceBundle for ListResourceBundle with fn as_list_resource_bundle(
  self,
) {
  self
}

///|
pub extend ListResourceBundle with IsListResourceBundle::{
  as_list_resource_bundle,
}

///|
pub impl @JavaLang.IsObject for ListResourceBundle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListResourceBundle with @JavaLang.IsObject::{as_object}

///|
pub impl IsResourceBundle for ListResourceBundle with fn as_resource_bundle(
  self,
) {
  ResourceBundle::from_jobject(self.0)
}

///|
pub extend ListResourceBundle with IsResourceBundle::{as_resource_bundle}

///|
let m_list_resource_bundle__contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListResourceBundle", b"getContents", b"()[[Ljava/lang/Object;", false,
)

///|
/// Returns an array in which each item is a pair of objects in an `Object` array.
/// Docs: <https://developer.android.com/reference/java/util/ListResourceBundle#getContents()>
pub fn ListResourceBundle::contents(
  self : ListResourceBundle,
) -> @JniRuntime.JObjectArray[@JniRuntime.JObjectArray[@JavaLang.Object]]? {
  let value = m_list_resource_bundle__contents.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_list_resource_bundle__handle_get_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListResourceBundle", b"handleGetObject", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/ListResourceBundle#handleGetObject(java.lang.String)>
pub fn ListResourceBundle::handle_get_object(
  self : ListResourceBundle,
  key : String,
) -> @JavaLang.Object? {
  let args = m_list_resource_bundle__handle_get_object.borrow_args(1)
  args.set_string(0, key)
  let value = m_list_resource_bundle__handle_get_object.invoke_obj(self.0, args)
  args.drop_locals()
  m_list_resource_bundle__handle_get_object.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_list_resource_bundle__handle_key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListResourceBundle", b"handleKeySet", b"()Ljava/util/Set;", false,
)

///|
/// Returns a `Set` of the keys contained only in this `ResourceBundle`.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/ListResourceBundle#handleKeySet()>
pub fn ListResourceBundle::handle_key_set(
  self : ListResourceBundle,
) -> Set[@JavaLang.JString]? {
  let value = m_list_resource_bundle__handle_key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_list_resource_bundle__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListResourceBundle", b"getKeys", b"()Ljava/util/Enumeration;", false,
)

///|
/// Returns an `Enumeration` of the keys contained in this `ResourceBundle` and its parent bundles.
/// signature: ()Ljava/util/Enumeration<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/ListResourceBundle#getKeys()>
pub fn ListResourceBundle::keys(
  self : ListResourceBundle,
) -> Enumeration[@JavaLang.JString]? {
  let value = m_list_resource_bundle__keys.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Enumeration::from_jobject(obj))
  }
}

///|
let m_list_resource_bundle__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ListResourceBundle", b"<init>", b"()V", false,
)

///|
/// Sole constructor. (For invocation by subclass constructors, typically implicit.)
/// Docs: <https://developer.android.com/reference/java/util/ListResourceBundle#ListResourceBundle()>
pub fn ListResourceBundle::new() -> ListResourceBundle {
  let made = m_list_resource_bundle__new.invoke_new_0()
  match made {
    Some(obj) => ListResourceBundle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListResourceBundle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ListResourceBundle::cast(
  obj : T,
) -> ListResourceBundle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the base name of this bundle, if known, or `null` if unknown.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getBaseBundleName()>
pub fn ListResourceBundle::base_bundle_name(
  self : ListResourceBundle,
) -> String? {
  self.as_resource_bundle().base_bundle_name()
}

///|
/// Gets a string for the given key from this resource bundle or one of its parents.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getString(java.lang.String)>
pub fn ListResourceBundle::get_string(
  self : ListResourceBundle,
  key : String,
) -> String? {
  self.as_resource_bundle().get_string(key)
}

///|
/// Gets a string array for the given key from this resource bundle or one of its parents.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getStringArray(java.lang.String)>
pub fn ListResourceBundle::get_string_array(
  self : ListResourceBundle,
  key : String,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_resource_bundle().get_string_array(key)
}

///|
/// Gets an object for the given key from this resource bundle or one of its parents.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getObject(java.lang.String)>
pub fn ListResourceBundle::get_object(
  self : ListResourceBundle,
  key : String,
) -> @JavaLang.Object? {
  self.as_resource_bundle().get_object(key)
}

///|
/// Returns the locale of this resource bundle.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#getLocale()>
pub fn ListResourceBundle::locale(self : ListResourceBundle) -> Locale? {
  self.as_resource_bundle().locale()
}

///|
/// Sets the parent bundle of this bundle.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#setParent(java.util.ResourceBundle)>
pub fn[T : IsResourceBundle] ListResourceBundle::set_parent(
  self : ListResourceBundle,
  parent : T,
) -> Unit {
  self.as_resource_bundle().set_parent(parent)
}

///|
/// Determines whether the given key is contained in this ResourceBundle or its parent bundles.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#containsKey(java.lang.String)>
pub fn ListResourceBundle::contains_key(
  self : ListResourceBundle,
  key : String,
) -> Bool {
  self.as_resource_bundle().contains_key(key)
}

///|
/// Returns a Set of all keys contained in this ResourceBundle and its parent bundles.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle#keySet()>
pub fn ListResourceBundle::key_set(
  self : ListResourceBundle,
) -> Set[@JavaLang.JString]? {
  self.as_resource_bundle().key_set()
}
