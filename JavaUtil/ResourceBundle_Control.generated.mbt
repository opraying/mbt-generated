///|
/// ResourceBundle.Control defines a set of callback methods that are invoked by the `ResourceBundle#getBundle(String,` Locale, ClassLoader, Control) ResourceBundle.getBundle} factory methods
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control>
/// java: java.util.ResourceBundle$Control
pub struct ResourceBundle_Control(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ResourceBundle_Control with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ResourceBundle_Control with fn from_jobject(
  obj,
) {
  ResourceBundle_Control(obj)
}

///|
pub impl @JniRuntime.JavaObject for ResourceBundle_Control with fn static_class_name() {
  Some(b"java/util/ResourceBundle$Control")
}

///|
pub impl Eq for ResourceBundle_Control with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ResourceBundle_Control with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ResourceBundle_Control with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResourceBundle_Control with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResourceBundle_Control with Eq::{equal, not_equal}

///|
pub extend ResourceBundle_Control with Hash::{hash_combine, hash}

///|
pub extend ResourceBundle_Control with Show::{output, to_string}

///|
pub impl @debug.Debug for ResourceBundle_Control with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResourceBundle_Control",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResourceBundle_Control with @debug.Debug::{to_repr}

///|
pub(open) trait IsResourceBundle_Control {
  fn as_resource_bundle_control(Self) -> ResourceBundle_Control
}

///|
pub impl IsResourceBundle_Control for ResourceBundle_Control with fn as_resource_bundle_control(
  self,
) {
  self
}

///|
pub extend ResourceBundle_Control with IsResourceBundle_Control::{
  as_resource_bundle_control,
}

///|
pub impl @JavaLang.IsObject for ResourceBundle_Control with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ResourceBundle_Control with @JavaLang.IsObject::{as_object}

///|
let f_resource_bundle_control__format_class : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/ResourceBundle$Control", b"FORMAT_CLASS", b"Ljava/util/List;", true,
)

///|
/// signature: Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#FORMAT_CLASS>
pub fn ResourceBundle_Control::get_format_class() -> List[@JniRuntime.JObject]? {
  match f_resource_bundle_control__format_class.get_static_obj() {
    None => None
    Some(obj) => Some(List::from_jobject(obj))
  }
}

///|
let f_resource_bundle_control__format_default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/ResourceBundle$Control", b"FORMAT_DEFAULT", b"Ljava/util/List;", true,
)

///|
/// signature: Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#FORMAT_DEFAULT>
pub fn ResourceBundle_Control::get_format_default() -> List[@JniRuntime.JObject]? {
  match f_resource_bundle_control__format_default.get_static_obj() {
    None => None
    Some(obj) => Some(List::from_jobject(obj))
  }
}

///|
let f_resource_bundle_control__format_properties : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/util/ResourceBundle$Control", b"FORMAT_PROPERTIES", b"Ljava/util/List;",
  true,
)

///|
/// signature: Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#FORMAT_PROPERTIES>
pub fn ResourceBundle_Control::get_format_properties() -> List[
  @JniRuntime.JObject,
]? {
  match f_resource_bundle_control__format_properties.get_static_obj() {
    None => None
    Some(obj) => Some(List::from_jobject(obj))
  }
}

///|
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#TTL_DONT_CACHE>
pub const ResourceBundle_Control_TTL_DONT_CACHE : Int64 = -1L

///|
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#TTL_NO_EXPIRATION_CONTROL>
pub const ResourceBundle_Control_TTL_NO_EXPIRATION_CONTROL : Int64 = -2L

///|
let m_resource_bundle_control__get_candidate_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle$Control", b"getCandidateLocales", b"(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/List;",
  false,
)

///|
/// Returns a List of Locales as candidate locales for baseName and locale.
/// signature: (Ljava/lang/String;Ljava/util/Locale;)Ljava/util/List<Ljava/util/Locale;>;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#getCandidateLocales(java.lang.String,%20java.util.Locale)>
pub fn[T : IsLocale] ResourceBundle_Control::get_candidate_locales(
  self : ResourceBundle_Control,
  base_name : String,
  locale : T,
) -> List[Locale]? {
  let args = m_resource_bundle_control__get_candidate_locales.borrow_args(2)
  args.set_string(0, base_name)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_resource_bundle_control__get_candidate_locales.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_resource_bundle_control__get_candidate_locales.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(List::from_jobject(obj))
  }
}

///|
let m_resource_bundle_control__get_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle$Control", b"getControl", b"(Ljava/util/List;)Ljava/util/ResourceBundle$Control;",
  true,
)

///|
/// Returns a ResourceBundle.Control in which the #getFormats(String) getFormats} method returns the specified formats.
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Ljava/util/ResourceBundle$Control;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#getControl(java.util.List)>
pub fn[T : IsList] ResourceBundle_Control::get_control(
  formats : T,
) -> ResourceBundle_Control? {
  let value = m_resource_bundle_control__get_control.invoke_static_obj_obj(
    formats.as_list().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ResourceBundle_Control::from_jobject(obj))
  }
}

///|
let m_resource_bundle_control__get_fallback_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle$Control", b"getFallbackLocale", b"(Ljava/lang/String;Ljava/util/Locale;)Ljava/util/Locale;",
  false,
)

///|
/// Returns a Locale to be used as a fallback locale for further resource bundle searches by the ResourceBundle.getBundle factory method.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#getFallbackLocale(java.lang.String,%20java.util.Locale)>
pub fn[T : IsLocale] ResourceBundle_Control::get_fallback_locale(
  self : ResourceBundle_Control,
  base_name : String,
  locale : T,
) -> Locale? {
  let args = m_resource_bundle_control__get_fallback_locale.borrow_args(2)
  args.set_string(0, base_name)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_resource_bundle_control__get_fallback_locale.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_resource_bundle_control__get_fallback_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Locale::from_jobject(obj))
  }
}

///|
let m_resource_bundle_control__get_formats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle$Control", b"getFormats", b"(Ljava/lang/String;)Ljava/util/List;",
  false,
)

///|
/// Returns a List of Strings containing formats to be used to load resource bundles for the given baseName.
/// signature: (Ljava/lang/String;)Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#getFormats(java.lang.String)>
pub fn ResourceBundle_Control::get_formats(
  self : ResourceBundle_Control,
  base_name : String,
) -> List[@JavaLang.JString]? {
  let args = m_resource_bundle_control__get_formats.borrow_args(1)
  args.set_string(0, base_name)
  let value = m_resource_bundle_control__get_formats.invoke_obj(self.0, args)
  args.drop_locals()
  m_resource_bundle_control__get_formats.release_args()
  match value {
    None => None
    Some(obj) => Some(List::from_jobject(obj))
  }
}

///|
let m_resource_bundle_control__get_no_fallback_control : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle$Control", b"getNoFallbackControl", b"(Ljava/util/List;)Ljava/util/ResourceBundle$Control;",
  true,
)

///|
/// Returns a ResourceBundle.Control in which the #getFormats(String) getFormats} method returns the specified formats and the Control#getFallbackLocale(String, Locale) getFallbackLocale} method
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Ljava/util/ResourceBundle$Control;
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#getNoFallbackControl(java.util.List)>
pub fn[T : IsList] ResourceBundle_Control::get_no_fallback_control(
  formats : T,
) -> ResourceBundle_Control? {
  let value = m_resource_bundle_control__get_no_fallback_control.invoke_static_obj_obj(
    formats.as_list().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ResourceBundle_Control::from_jobject(obj))
  }
}

///|
let m_resource_bundle_control__get_time_to_live : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle$Control", b"getTimeToLive", b"(Ljava/lang/String;Ljava/util/Locale;)J",
  false,
)

///|
/// Returns the time-to-live (TTL) value for resource bundles that are loaded under this ResourceBundle.Control.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#getTimeToLive(java.lang.String,%20java.util.Locale)>
pub fn[T : IsLocale] ResourceBundle_Control::get_time_to_live(
  self : ResourceBundle_Control,
  base_name : String,
  locale : T,
) -> Int64 {
  let args = m_resource_bundle_control__get_time_to_live.borrow_args(2)
  args.set_string(0, base_name)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_resource_bundle_control__get_time_to_live.invoke_i64(
    self.0,
    args,
  )
  args.drop_locals()
  m_resource_bundle_control__get_time_to_live.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_resource_bundle_control__needs_reload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle$Control", b"needsReload", b"(Ljava/lang/String;Ljava/util/Locale;Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/util/ResourceBundle;J)Z",
  false,
)

///|
/// Determines if the expired bundle in the cache needs to be reloaded based on the loading time given by loadTime or some other criteria.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#needsReload(java.lang.String,%20java.util.Locale,%20java.lang.String,%20java.lang.ClassLoader,%20java.util.ResourceBundle,%20long)>
pub fn[T1 : IsLocale, T3 : @JavaLang.IsClassLoader, T4 : IsResourceBundle] ResourceBundle_Control::needs_reload(
  self : ResourceBundle_Control,
  base_name : String,
  locale : T1,
  format : String,
  loader : T3,
  bundle : T4,
  load_time : Int64,
) -> Bool {
  let args = m_resource_bundle_control__needs_reload.borrow_args(6)
  args.set_string(0, base_name)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, format)
  let held3 = loader.as_class_loader().as_jobject()
  args.set_obj(3, held3)
  let held4 = bundle.as_resource_bundle().as_jobject()
  args.set_obj(4, held4)
  args.set_i64(5, load_time)
  let value = m_resource_bundle_control__needs_reload.invoke_bool(self.0, args)
  args.drop_locals()
  m_resource_bundle_control__needs_reload.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_resource_bundle_control__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle$Control", b"<init>", b"()V", false,
)

///|
/// Sole constructor. (For invocation by subclass constructors, typically implicit.)
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#Control()>
pub fn ResourceBundle_Control::new() -> ResourceBundle_Control {
  let made = m_resource_bundle_control__new.invoke_new_0()
  match made {
    Some(obj) => ResourceBundle_Control::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ResourceBundle_Control::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resource_bundle_control__new_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle$Control", b"newBundle", b"(Ljava/lang/String;Ljava/util/Locale;Ljava/lang/String;Ljava/lang/ClassLoader;Z)Ljava/util/ResourceBundle;",
  false,
)

///|
/// Instantiates a resource bundle for the given bundle name of the given format and locale, using the given class loader if necessary.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#newBundle(java.lang.String,%20java.util.Locale,%20java.lang.String,%20java.lang.ClassLoader,%20boolean)>
pub fn[T1 : IsLocale, T3 : @JavaLang.IsClassLoader] ResourceBundle_Control::new_bundle(
  self : ResourceBundle_Control,
  base_name : String,
  locale : T1,
  format : String,
  loader : T3,
  reload : Bool,
) -> ResourceBundle? raise @JniRuntime.JniError {
  let args = m_resource_bundle_control__new_bundle.borrow_args(5)
  args.set_string(0, base_name)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, format)
  let held3 = loader.as_class_loader().as_jobject()
  args.set_obj(3, held3)
  args.set_bool(4, reload)
  let value = m_resource_bundle_control__new_bundle.invoke_obj(self.0, args)
  args.drop_locals()
  m_resource_bundle_control__new_bundle.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ResourceBundle::from_jobject(obj))
  }
}

///|
let m_resource_bundle_control__to_bundle_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle$Control", b"toBundleName", b"(Ljava/lang/String;Ljava/util/Locale;)Ljava/lang/String;",
  false,
)

///|
/// Converts the given baseName and locale to the bundle name.
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#toBundleName(java.lang.String,%20java.util.Locale)>
pub fn[T : IsLocale] ResourceBundle_Control::to_bundle_name(
  self : ResourceBundle_Control,
  base_name : String,
  locale : T,
) -> String? {
  let args = m_resource_bundle_control__to_bundle_name.borrow_args(2)
  args.set_string(0, base_name)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_resource_bundle_control__to_bundle_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_resource_bundle_control__to_bundle_name.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_resource_bundle_control__to_resource_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ResourceBundle$Control", b"toResourceName", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Converts the given `bundleName` to the form required by the `ClassLoader#getResource ClassLoader.getResource` method by replacing all occurrences of `'.'` in `bundleName` with `'/'`
/// Docs: <https://developer.android.com/reference/java/util/ResourceBundle.Control#toResourceName(java.lang.String,%20java.lang.String)>
pub fn ResourceBundle_Control::to_resource_name(
  self : ResourceBundle_Control,
  bundle_name : String,
  suffix : String,
) -> String? {
  let args = m_resource_bundle_control__to_resource_name.borrow_args(2)
  args.set_string(0, bundle_name)
  args.set_string(1, suffix)
  let value = m_resource_bundle_control__to_resource_name.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_resource_bundle_control__to_resource_name.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ResourceBundle_Control::cast(
  obj : T,
) -> ResourceBundle_Control? {
  @JniRuntime.cast(obj.as_jobject())
}
