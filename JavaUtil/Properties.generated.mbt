///|
/// The `Properties` class represents a persistent set of properties.
/// signature: Ljava/util/Hashtable<Ljava/lang/Object;Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/util/Properties>
/// java: java.util.Properties
pub struct Properties(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Properties with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Properties with fn from_jobject(obj) {
  Properties(obj)
}

///|
pub impl @JniRuntime.JavaObject for Properties with fn static_class_name() {
  Some(b"java/util/Properties")
}

///|
pub impl Eq for Properties with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Properties with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Properties with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Properties with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Properties with Eq::{equal, not_equal}

///|
pub extend Properties with Hash::{hash_combine, hash}

///|
pub extend Properties with Show::{output, to_string}

///|
pub impl @debug.Debug for Properties with fn to_repr(self) {
  @debug.Repr::opaque_("Properties", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Properties with @debug.Debug::{to_repr}

///|
pub(open) trait IsProperties {
  fn as_properties(Self) -> Properties
}

///|
pub impl IsProperties for Properties with fn as_properties(self) {
  self
}

///|
pub extend Properties with IsProperties::{as_properties}

///|
pub impl @JavaIo.IsSerializable for Properties with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Properties with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for Properties with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend Properties with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for Properties with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Properties with @JavaLang.IsObject::{as_object}

///|
pub impl IsDictionary for Properties with fn as_dictionary(self) {
  Dictionary::from_jobject(self.0)
}

///|
pub extend Properties with IsDictionary::{as_dictionary}

///|
pub impl IsHashtable for Properties with fn as_hashtable(self) {
  Hashtable::from_jobject(self.0)
}

///|
pub extend Properties with IsHashtable::{as_hashtable}

///|
pub impl IsMap for Properties with fn as_map(self) {
  Map::from_jobject(self.0)
}

///|
pub extend Properties with IsMap::{as_map}

///|
let f_properties__defaults : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/Properties", b"defaults", b"Ljava/util/Properties;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#defaults>
pub fn Properties::get_defaults(self : Properties) -> Properties? {
  match f_properties__defaults.get_obj(self.0) {
    None => None
    Some(obj) => Some(Properties::from_jobject(obj))
  }
}

///|
pub fn Properties::set_defaults(self : Properties, value : Properties) -> Unit {
  f_properties__defaults.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_properties__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"clear", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#clear()>
pub fn Properties::clear(self : Properties) -> Unit {
  m_properties__clear.invoke_void_0(self.0)
}

///|
let m_properties__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#clone()>
pub fn Properties::clone(self : Properties) -> @JavaLang.Object? {
  let value = m_properties__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__compute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"compute", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (Ljava/lang/Object;Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Properties#compute(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaUtilFunction.IsBiFunction] Properties::compute(
  self : Properties,
  key : T0,
  remapping_function : T1,
) -> @JavaLang.Object? {
  let value = m_properties__compute.invoke_obj_obj_obj(
    self.0,
    key.as_object().as_jobject(),
    remapping_function.as_bi_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__compute_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"computeIfAbsent", b"(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (Ljava/lang/Object;Ljava/util/function/Function<-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Properties#computeIfAbsent(java.lang.Object,%20java.util.function.Function)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaUtilFunction.IsFunction] Properties::compute_if_absent(
  self : Properties,
  key : T0,
  mapping_function : T1,
) -> @JavaLang.Object? {
  let value = m_properties__compute_if_absent.invoke_obj_obj_obj(
    self.0,
    key.as_object().as_jobject(),
    mapping_function.as_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__compute_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"computeIfPresent", b"(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (Ljava/lang/Object;Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Properties#computeIfPresent(java.lang.Object,%20java.util.function.BiFunction)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaUtilFunction.IsBiFunction] Properties::compute_if_present(
  self : Properties,
  key : T0,
  remapping_function : T1,
) -> @JavaLang.Object? {
  let value = m_properties__compute_if_present.invoke_obj_obj_obj(
    self.0,
    key.as_object().as_jobject(),
    remapping_function.as_bi_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"contains", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#contains(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Properties::contains(
  self : Properties,
  value : T,
) -> Bool {
  let value = m_properties__contains.invoke_bool_obj(
    self.0,
    value.as_object().as_jobject(),
  )
  value
}

///|
let m_properties__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"containsKey", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#containsKey(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Properties::contains_key(
  self : Properties,
  key : T,
) -> Bool {
  let value = m_properties__contains_key.invoke_bool_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  value
}

///|
let m_properties__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"containsValue", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#containsValue(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Properties::contains_value(
  self : Properties,
  value : T,
) -> Bool {
  let value = m_properties__contains_value.invoke_bool_obj(
    self.0,
    value.as_object().as_jobject(),
  )
  value
}

///|
let m_properties__elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"elements", b"()Ljava/util/Enumeration;", false,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/util/Properties#elements()>
pub fn Properties::elements(
  self : Properties,
) -> Enumeration[@JavaLang.Object]? {
  let value = m_properties__elements.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Enumeration::from_jobject(obj))
  }
}

///|
let m_properties__entry_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"entrySet", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/Object;Ljava/lang/Object;>;>;
/// Docs: <https://developer.android.com/reference/java/util/Properties#entrySet()>
pub fn Properties::entry_set(
  self : Properties,
) -> Set[Map_Entry[@JavaLang.Object, @JavaLang.Object]]? {
  let value = m_properties__entry_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_properties__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Properties::equals(
  self : Properties,
  o : T,
) -> Bool {
  let value = m_properties__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_properties__for_each : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"forEach", b"(Ljava/util/function/BiConsumer;)V", false,
)

///|
/// signature: (Ljava/util/function/BiConsumer<-Ljava/lang/Object;-Ljava/lang/Object;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Properties#forEach(java.util.function.BiConsumer)>
pub fn[T : @JavaUtilFunction.IsBiConsumer] Properties::for_each(
  self : Properties,
  action : T,
) -> Unit {
  m_properties__for_each.invoke_void_obj(
    self.0,
    action.as_bi_consumer().as_jobject(),
  )
}

///|
let m_properties__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"get", b"(Ljava/lang/Object;)Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#get(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Properties::get(
  self : Properties,
  key : T,
) -> @JavaLang.Object? {
  let value = m_properties__get.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__get_or_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"getOrDefault", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] Properties::get_or_default(
  self : Properties,
  key : T0,
  default_value : T1,
) -> @JavaLang.Object? {
  let value = m_properties__get_or_default.invoke_obj_obj_obj(
    self.0,
    key.as_object().as_jobject(),
    default_value.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__get_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"getProperty", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Searches for the property with the specified key in this property list.
/// Docs: <https://developer.android.com/reference/java/util/Properties#getProperty(java.lang.String)>
pub fn Properties::get_property(self : Properties, key : String) -> String? {
  let args = m_properties__get_property.borrow_args(1)
  args.set_string(0, key)
  let value = m_properties__get_property.invoke_string(self.0, args)
  args.drop_locals()
  m_properties__get_property.release_args()
  value
}

///|
let m_properties__get_property_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"getProperty", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Searches for the property with the specified key in this property list.
/// Docs: <https://developer.android.com/reference/java/util/Properties#getProperty(java.lang.String,%20java.lang.String)>
pub fn Properties::get_property_string(
  self : Properties,
  key : String,
  default_value : String,
) -> String? {
  let args = m_properties__get_property_string.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, default_value)
  let value = m_properties__get_property_string.invoke_string(self.0, args)
  args.drop_locals()
  m_properties__get_property_string.release_args()
  value
}

///|
let m_properties__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#hashCode()>
pub fn Properties::hash_code(self : Properties) -> Int32 {
  let value = m_properties__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_properties__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"isEmpty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#isEmpty()>
pub fn Properties::is_empty(self : Properties) -> Bool {
  let value = m_properties__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_properties__key_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"keySet", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/util/Properties#keySet()>
pub fn Properties::key_set(self : Properties) -> Set[@JavaLang.Object]? {
  let value = m_properties__key_set.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_properties__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"keys", b"()Ljava/util/Enumeration;", false,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/util/Properties#keys()>
pub fn Properties::keys(self : Properties) -> Enumeration[@JavaLang.Object]? {
  let value = m_properties__keys.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Enumeration::from_jobject(obj))
  }
}

///|
let m_properties__list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"list", b"(Ljava/io/PrintStream;)V", false,
)

///|
/// Prints this property list out to the specified output stream.
/// Docs: <https://developer.android.com/reference/java/util/Properties#list(java.io.PrintStream)>
pub fn[T : @JavaIo.IsPrintStream] Properties::list(
  self : Properties,
  out : T,
) -> Unit {
  m_properties__list.invoke_void_obj(self.0, out.as_print_stream().as_jobject())
}

///|
let m_properties__list_print_writer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"list", b"(Ljava/io/PrintWriter;)V", false,
)

///|
/// Prints this property list out to the specified output stream.
/// Docs: <https://developer.android.com/reference/java/util/Properties#list(java.io.PrintWriter)>
pub fn[T : @JavaIo.IsPrintWriter] Properties::list_print_writer(
  self : Properties,
  out : T,
) -> Unit {
  m_properties__list_print_writer.invoke_void_obj(
    self.0,
    out.as_print_writer().as_jobject(),
  )
}

///|
let m_properties__load : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"load", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Reads a property list (key and element pairs) from the input byte stream.
/// Docs: <https://developer.android.com/reference/java/util/Properties#load(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] Properties::load(
  self : Properties,
  in_stream : T,
) -> Unit raise @JniRuntime.JniError {
  m_properties__load.invoke_void_obj(
    self.0,
    in_stream.as_input_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_properties__load_from_xml : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"loadFromXML", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Loads all of the properties represented by the XML document on the specified input stream into this properties table.
/// Docs: <https://developer.android.com/reference/java/util/Properties#loadFromXML(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] Properties::load_from_xml(
  self : Properties,
  in_ : T,
) -> Unit raise @JniRuntime.JniError {
  m_properties__load_from_xml.invoke_void_obj(
    self.0,
    in_.as_input_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_properties__load_reader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"load", b"(Ljava/io/Reader;)V", false,
)

///|
/// Reads a property list (key and element pairs) from the input character stream in a simple line-oriented format.
/// Docs: <https://developer.android.com/reference/java/util/Properties#load(java.io.Reader)>
pub fn[T : @JavaIo.IsReader] Properties::load_reader(
  self : Properties,
  reader : T,
) -> Unit raise @JniRuntime.JniError {
  m_properties__load_reader.invoke_void_obj(
    self.0,
    reader.as_reader().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_properties__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"merge", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;",
  false,
)

///|
/// signature: (Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/java/util/Properties#merge(java.lang.Object,%20java.lang.Object,%20java.util.function.BiFunction)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsObject,
  T2 : @JavaUtilFunction.IsBiFunction,
] Properties::merge(
  self : Properties,
  key : T0,
  value : T1,
  remapping_function : T2,
) -> @JavaLang.Object? {
  let args = m_properties__merge.borrow_args(3)
  let held0 = key.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = remapping_function.as_bi_function().as_jobject()
  args.set_obj(2, held2)
  let value = m_properties__merge.invoke_obj(self.0, args)
  m_properties__merge.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"<init>", b"()V", false,
)

///|
/// Creates an empty property list with no default values.
/// Docs: <https://developer.android.com/reference/java/util/Properties#Properties()>
pub fn Properties::new() -> Properties {
  let made = m_properties__new.invoke_new_0()
  match made {
    Some(obj) => Properties::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Properties::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_properties__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"<init>", b"(I)V", false,
)

///|
/// Creates an empty property list with no default values, and with an initial size accommodating the specified number of elements without the need to dynamically resize.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Properties#Properties(int)>
pub fn Properties::new_int(
  initial_capacity : Int32,
) -> Properties raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_properties__new_int.invoke_new_i32(initial_capacity)
  match made {
    Some(obj) => Properties::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Properties::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Properties::new_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_properties__new_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"<init>", b"(Ljava/util/Properties;)V", false,
)

///|
/// Creates an empty property list with the specified defaults.
/// Docs: <https://developer.android.com/reference/java/util/Properties#Properties(java.util.Properties)>
pub fn[T : IsProperties] Properties::new_properties(defaults : T) -> Properties {
  let made = m_properties__new_properties.invoke_new_obj(
    defaults.as_properties().as_jobject(),
  )
  match made {
    Some(obj) => Properties::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Properties::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_properties__property_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"propertyNames", b"()Ljava/util/Enumeration;", false,
)

///|
/// Returns an enumeration of all the keys in this property list, including distinct keys in the default property list if a key of the same name has not already been found from the main properties
/// signature: ()Ljava/util/Enumeration<*>;
/// Docs: <https://developer.android.com/reference/java/util/Properties#propertyNames()>
pub fn Properties::property_names(
  self : Properties,
) -> Enumeration[@JniRuntime.JObject]? {
  let value = m_properties__property_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Enumeration::from_jobject(obj))
  }
}

///|
let m_properties__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"put", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#put(java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] Properties::put(
  self : Properties,
  key : T0,
  value : T1,
) -> @JavaLang.Object? {
  let value = m_properties__put.invoke_obj_obj_obj(
    self.0,
    key.as_object().as_jobject(),
    value.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"putAll", b"(Ljava/util/Map;)V", false,
)

///|
/// signature: (Ljava/util/Map<**>;)V
/// Docs: <https://developer.android.com/reference/java/util/Properties#putAll(java.util.Map)>
pub fn[T : IsMap] Properties::put_all(self : Properties, t : T) -> Unit {
  m_properties__put_all.invoke_void_obj(self.0, t.as_map().as_jobject())
}

///|
let m_properties__put_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"putIfAbsent", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#putIfAbsent(java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] Properties::put_if_absent(
  self : Properties,
  key : T0,
  value : T1,
) -> @JavaLang.Object? {
  let value = m_properties__put_if_absent.invoke_obj_obj_obj(
    self.0,
    key.as_object().as_jobject(),
    value.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__rehash : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"rehash", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#rehash()>
pub fn Properties::rehash(self : Properties) -> Unit {
  m_properties__rehash.invoke_void_0(self.0)
}

///|
let m_properties__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"remove", b"(Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#remove(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Properties::remove(
  self : Properties,
  key : T,
) -> @JavaLang.Object? {
  let value = m_properties__remove.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__remove_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"remove", b"(Ljava/lang/Object;Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#remove(java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] Properties::remove_object(
  self : Properties,
  key : T0,
  value : T1,
) -> Bool {
  let args = m_properties__remove_object.borrow_args(2)
  let held0 = key.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_properties__remove_object.invoke_bool(self.0, args)
  m_properties__remove_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_properties__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#replace(java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] Properties::replace(
  self : Properties,
  key : T0,
  value : T1,
) -> @JavaLang.Object? {
  let value = m_properties__replace.invoke_obj_obj_obj(
    self.0,
    key.as_object().as_jobject(),
    value.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"replaceAll", b"(Ljava/util/function/BiFunction;)V",
  false,
)

///|
/// signature: (Ljava/util/function/BiFunction<-Ljava/lang/Object;-Ljava/lang/Object;*>;)V
/// Docs: <https://developer.android.com/reference/java/util/Properties#replaceAll(java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] Properties::replace_all(
  self : Properties,
  function : T,
) -> Unit {
  m_properties__replace_all.invoke_void_obj(
    self.0,
    function.as_bi_function().as_jobject(),
  )
}

///|
let m_properties__replace_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"replace", b"(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#replace(java.lang.Object,%20java.lang.Object,%20java.lang.Object)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsObject,
  T2 : @JavaLang.IsObject,
] Properties::replace_object(
  self : Properties,
  key : T0,
  old_value : T1,
  new_value : T2,
) -> Bool {
  let args = m_properties__replace_object.borrow_args(3)
  let held0 = key.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = old_value.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = new_value.as_object().as_jobject()
  args.set_obj(2, held2)
  let value = m_properties__replace_object.invoke_bool(self.0, args)
  m_properties__replace_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_properties__save : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"save", b"(Ljava/io/OutputStream;Ljava/lang/String;)V",
  false,
)

///|
/// Calls the `store(OutputStream out, String comments)` method and suppresses IOExceptions that were thrown.
/// Docs: <https://developer.android.com/reference/java/util/Properties#save(java.io.OutputStream,%20java.lang.String)>
pub fn[T : @JavaIo.IsOutputStream] Properties::save(
  self : Properties,
  out : T,
  comments : String,
) -> Unit {
  let args = m_properties__save.borrow_args(2)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, comments)
  m_properties__save.invoke_void(self.0, args)
  args.drop_locals()
  m_properties__save.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_properties__set_property : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"setProperty", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Calls the `Hashtable` method `put`.
/// Docs: <https://developer.android.com/reference/java/util/Properties#setProperty(java.lang.String,%20java.lang.String)>
pub fn Properties::set_property(
  self : Properties,
  key : String,
  value : String,
) -> @JavaLang.Object? {
  let args = m_properties__set_property.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  let value = m_properties__set_property.invoke_obj(self.0, args)
  args.drop_locals()
  m_properties__set_property.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_properties__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#size()>
pub fn Properties::size(self : Properties) -> Int32 {
  let value = m_properties__size.invoke_i32_0(self.0)
  value
}

///|
let m_properties__store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"store", b"(Ljava/io/OutputStream;Ljava/lang/String;)V",
  false,
)

///|
/// Writes this property list (key and element pairs) in this `Properties` table to the output stream in a format suitable for loading into a `Properties` table using the `#load(InputStream) load(InputStream)`
/// Docs: <https://developer.android.com/reference/java/util/Properties#store(java.io.OutputStream,%20java.lang.String)>
pub fn[T : @JavaIo.IsOutputStream] Properties::store(
  self : Properties,
  out : T,
  comments : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_properties__store.borrow_args(2)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, comments)
  m_properties__store.invoke_void(self.0, args)
  args.drop_locals()
  m_properties__store.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_properties__store_to_xml : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"storeToXML", b"(Ljava/io/OutputStream;Ljava/lang/String;)V",
  false,
)

///|
/// Emits an XML document representing all of the properties contained in this table.
/// Docs: <https://developer.android.com/reference/java/util/Properties#storeToXML(java.io.OutputStream,%20java.lang.String)>
pub fn[T : @JavaIo.IsOutputStream] Properties::store_to_xml(
  self : Properties,
  os : T,
  comment : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_properties__store_to_xml.borrow_args(2)
  let held0 = os.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, comment)
  m_properties__store_to_xml.invoke_void(self.0, args)
  args.drop_locals()
  m_properties__store_to_xml.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_properties__store_to_xml_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"storeToXML", b"(Ljava/io/OutputStream;Ljava/lang/String;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Emits an XML document representing all of the properties contained in this table, using the specified encoding.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/Properties#storeToXML(java.io.OutputStream,%20java.lang.String,%20java.nio.charset.Charset)>
pub fn[T0 : @JavaIo.IsOutputStream, T2 : @JavaNioCharset.IsCharset] Properties::store_to_xml_charset(
  self : Properties,
  os : T0,
  comment : String,
  charset : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_properties__store_to_xml_charset.borrow_args(3)
  let held0 = os.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, comment)
  let held2 = charset.as_charset().as_jobject()
  args.set_obj(2, held2)
  m_properties__store_to_xml_charset.invoke_void(self.0, args)
  args.drop_locals()
  m_properties__store_to_xml_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn Properties::store_to_xml_charset_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_properties__store_to_xml_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"storeToXML", b"(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Emits an XML document representing all of the properties contained in this table, using the specified encoding.
/// Docs: <https://developer.android.com/reference/java/util/Properties#storeToXML(java.io.OutputStream,%20java.lang.String,%20java.lang.String)>
pub fn[T : @JavaIo.IsOutputStream] Properties::store_to_xml_string(
  self : Properties,
  os : T,
  comment : String,
  encoding : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_properties__store_to_xml_string.borrow_args(3)
  let held0 = os.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, comment)
  args.set_string(2, encoding)
  m_properties__store_to_xml_string.invoke_void(self.0, args)
  args.drop_locals()
  m_properties__store_to_xml_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_properties__store_writer_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"store", b"(Ljava/io/Writer;Ljava/lang/String;)V", false,
)

///|
/// Writes this property list (key and element pairs) in this `Properties` table to the output character stream in a format suitable for using the `#load(java.io.Reader) load(Reader)` method.
/// Docs: <https://developer.android.com/reference/java/util/Properties#store(java.io.Writer,%20java.lang.String)>
pub fn[T : @JavaIo.IsWriter] Properties::store_writer_string(
  self : Properties,
  writer : T,
  comments : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_properties__store_writer_string.borrow_args(2)
  let held0 = writer.as_writer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, comments)
  m_properties__store_writer_string.invoke_void(self.0, args)
  args.drop_locals()
  m_properties__store_writer_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_properties__string_property_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"stringPropertyNames", b"()Ljava/util/Set;", false,
)

///|
/// Returns an unmodifiable set of keys from this property list where the key and its corresponding value are strings, including distinct keys in the default property list if a key of the
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/Properties#stringPropertyNames()>
pub fn Properties::string_property_names(
  self : Properties,
) -> Set[@JavaLang.JString]? {
  let value = m_properties__string_property_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Set::from_jobject(obj))
  }
}

///|
let m_properties__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/Properties#toString()>
pub fn Properties::to_string_(self : Properties) -> String? {
  let value = m_properties__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_properties__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/Properties", b"values", b"()Ljava/util/Collection;", false,
)

///|
/// signature: ()Ljava/util/Collection<Ljava/lang/Object;>;
/// Docs: <https://developer.android.com/reference/java/util/Properties#values()>
pub fn Properties::values(self : Properties) -> Collection[@JavaLang.Object]? {
  let value = m_properties__values.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Collection::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Properties::cast(obj : T) -> Properties? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Iterate this `java.util.Map` as key/value pairs (`for k, v in map`),
/// through `entrySet()`.
pub fn Properties::iter2(
  self : Properties,
) -> Iter2[@JavaLang.Object?, @JavaLang.Object?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) {
      (
        p.0.map(@JavaLang.Object::from_jobject),
        p.1.map(@JavaLang.Object::from_jobject),
      )
    }),
  )
}
