///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyStoreBuilderParameters>
/// java: javax.net.ssl.KeyStoreBuilderParameters
pub struct KeyStoreBuilderParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyStoreBuilderParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyStoreBuilderParameters with fn from_jobject(
  obj,
) {
  KeyStoreBuilderParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyStoreBuilderParameters with fn static_class_name() {
  Some(b"javax/net/ssl/KeyStoreBuilderParameters")
}

///|
pub impl Eq for KeyStoreBuilderParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyStoreBuilderParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyStoreBuilderParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyStoreBuilderParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyStoreBuilderParameters with Eq::{equal, not_equal}

///|
pub extend KeyStoreBuilderParameters with Hash::{hash_combine, hash}

///|
pub extend KeyStoreBuilderParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyStoreBuilderParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyStoreBuilderParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyStoreBuilderParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyStoreBuilderParameters {
  fn as_key_store_builder_parameters(Self) -> KeyStoreBuilderParameters
}

///|
pub impl IsKeyStoreBuilderParameters for KeyStoreBuilderParameters with fn as_key_store_builder_parameters(
  self,
) {
  self
}

///|
pub extend KeyStoreBuilderParameters with IsKeyStoreBuilderParameters::{
  as_key_store_builder_parameters,
}

///|
pub impl @JavaLang.IsObject for KeyStoreBuilderParameters with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyStoreBuilderParameters with @JavaLang.IsObject::{as_object}

///|
pub impl IsManagerFactoryParameters for KeyStoreBuilderParameters with fn as_manager_factory_parameters(
  self,
) {
  ManagerFactoryParameters::from_jobject(self.0)
}

///|
pub extend KeyStoreBuilderParameters with IsManagerFactoryParameters::{
  as_manager_factory_parameters,
}

///|
let m_key_store_builder_parameters__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyStoreBuilderParameters", b"<init>", b"(Ljava/security/KeyStore$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyStoreBuilderParameters#KeyStoreBuilderParameters(java.security.KeyStore.Builder)>
pub fn[T : @JavaSecurity.IsKeyStore_Builder] KeyStoreBuilderParameters::new(
  builder : T,
) -> KeyStoreBuilderParameters {
  let made = m_key_store_builder_parameters__new.invoke_new_obj(
    builder.as_key_store_builder().as_jobject(),
  )
  match made {
    Some(obj) => KeyStoreBuilderParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStoreBuilderParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_builder_parameters__new_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyStoreBuilderParameters", b"<init>", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/security/KeyStore$Builder;>;)V
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyStoreBuilderParameters#KeyStoreBuilderParameters(java.util.List)>
pub fn[T : @JavaUtil.IsList] KeyStoreBuilderParameters::new_list(
  parameters : T,
) -> KeyStoreBuilderParameters {
  let made = m_key_store_builder_parameters__new_list.invoke_new_obj(
    parameters.as_list().as_jobject(),
  )
  match made {
    Some(obj) => KeyStoreBuilderParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyStoreBuilderParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_store_builder_parameters__parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/KeyStoreBuilderParameters", b"getParameters", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/security/KeyStore$Builder;>;
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyStoreBuilderParameters#getParameters()>
pub fn KeyStoreBuilderParameters::parameters(
  self : KeyStoreBuilderParameters,
) -> @JavaUtil.List[@JavaSecurity.KeyStore_Builder]? {
  let value = m_key_store_builder_parameters__parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyStoreBuilderParameters::cast(
  obj : T,
) -> KeyStoreBuilderParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
