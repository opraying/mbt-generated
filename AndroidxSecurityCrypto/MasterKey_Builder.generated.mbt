///|
/// Builder for generating a `MasterKey`.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.Builder>
/// java: androidx.security.crypto.MasterKey$Builder
pub struct MasterKey_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MasterKey_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MasterKey_Builder with fn from_jobject(obj) {
  MasterKey_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MasterKey_Builder with fn static_class_name() {
  Some(b"androidx/security/crypto/MasterKey$Builder")
}

///|
pub impl Eq for MasterKey_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MasterKey_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MasterKey_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MasterKey_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MasterKey_Builder with Eq::{equal, not_equal}

///|
pub extend MasterKey_Builder with Hash::{hash_combine, hash}

///|
pub extend MasterKey_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for MasterKey_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MasterKey_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MasterKey_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMasterKey_Builder {
  fn as_master_key_builder(Self) -> MasterKey_Builder
}

///|
pub impl IsMasterKey_Builder for MasterKey_Builder with fn as_master_key_builder(
  self,
) {
  self
}

///|
pub extend MasterKey_Builder with IsMasterKey_Builder::{as_master_key_builder}

///|
pub impl @JavaLang.IsObject for MasterKey_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MasterKey_Builder with @JavaLang.IsObject::{as_object}

///|
let m_master_key_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey$Builder", b"build", b"()Landroidx/security/crypto/MasterKey;",
  false,
)

///|
/// Builds a `MasterKey` from this builder.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.Builder#build()>
pub fn MasterKey_Builder::build(
  self : MasterKey_Builder,
) -> MasterKey raise @JniRuntime.JniError {
  let value = m_master_key_builder__build.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      MasterKey::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MasterKey::from_jobject(obj)
  }
}

///|
let m_master_key_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey$Builder", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Creates a builder for a `MasterKey` using the default alias of `#DEFAULT_MASTER_KEY_ALIAS`.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.Builder#Builder(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MasterKey_Builder::new(
  context : T,
) -> MasterKey_Builder {
  let made = m_master_key_builder__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => MasterKey_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MasterKey_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_master_key_builder__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey$Builder", b"<init>", b"(Landroid/content/Context;Ljava/lang/String;)V",
  false,
)

///|
/// Creates a builder for a `MasterKey`.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.Builder#Builder(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] MasterKey_Builder::new_string(
  context : T,
  key_alias : String,
) -> MasterKey_Builder {
  let args = m_master_key_builder__new_string.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, key_alias)
  let made = m_master_key_builder__new_string.invoke_new(args)
  args.drop_locals()
  m_master_key_builder__new_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => MasterKey_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MasterKey_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_master_key_builder__set_key_gen_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey$Builder", b"setKeyGenParameterSpec", b"(Landroid/security/keystore/KeyGenParameterSpec;)Landroidx/security/crypto/MasterKey$Builder;",
  false,
)

///|
/// Sets a custom `KeyGenParameterSpec` to use as the basis of the master key.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.Builder#setKeyGenParameterSpec(android.security.keystore.KeyGenParameterSpec)>
pub fn[T : @AndroidSecurityKeystore.IsKeyGenParameterSpec] MasterKey_Builder::set_key_gen_parameter_spec(
  self : MasterKey_Builder,
  key_gen_parameter_spec : T,
) -> MasterKey_Builder {
  let value = m_master_key_builder__set_key_gen_parameter_spec.invoke_obj_obj(
    self.0,
    key_gen_parameter_spec.as_key_gen_parameter_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MasterKey_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MasterKey_Builder::from_jobject(obj)
  }
}

///|
let m_master_key_builder__set_key_scheme : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey$Builder", b"setKeyScheme", b"(Landroidx/security/crypto/MasterKey$KeyScheme;)Landroidx/security/crypto/MasterKey$Builder;",
  false,
)

///|
/// Sets a `KeyScheme` to be used for the master key.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.Builder#setKeyScheme(androidx.security.crypto.MasterKey.KeyScheme)>
pub fn[T : IsMasterKey_KeyScheme] MasterKey_Builder::set_key_scheme(
  self : MasterKey_Builder,
  key_scheme : T,
) -> MasterKey_Builder {
  let value = m_master_key_builder__set_key_scheme.invoke_obj_obj(
    self.0,
    key_scheme.as_master_key_key_scheme().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      MasterKey_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MasterKey_Builder::from_jobject(obj)
  }
}

///|
let m_master_key_builder__set_request_strong_box_backed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey$Builder", b"setRequestStrongBoxBacked", b"(Z)Landroidx/security/crypto/MasterKey$Builder;",
  false,
)

///|
/// Sets whether or not to request this key is strong box backed.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.Builder#setRequestStrongBoxBacked(boolean)>
pub fn MasterKey_Builder::set_request_strong_box_backed(
  self : MasterKey_Builder,
  request_strong_box_backed : Bool,
) -> MasterKey_Builder {
  let args = m_master_key_builder__set_request_strong_box_backed.borrow_args(1)
  args.set_bool(0, request_strong_box_backed)
  let value = m_master_key_builder__set_request_strong_box_backed.invoke_obj(
    self.0,
    args,
  )
  m_master_key_builder__set_request_strong_box_backed.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MasterKey_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MasterKey_Builder::from_jobject(obj)
  }
}

///|
let m_master_key_builder__set_user_authentication_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey$Builder", b"setUserAuthenticationRequired",
  b"(Z)Landroidx/security/crypto/MasterKey$Builder;", false,
)

///|
/// When used with `#setKeyScheme(KeyScheme)`, sets that the built master key should require the user to authenticate before it's unlocked, probably using the androidx.biometric library.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.Builder#setUserAuthenticationRequired(boolean)>
pub fn MasterKey_Builder::set_user_authentication_required(
  self : MasterKey_Builder,
  authentication_required : Bool,
) -> MasterKey_Builder {
  let args = m_master_key_builder__set_user_authentication_required.borrow_args(
    1,
  )
  args.set_bool(0, authentication_required)
  let value = m_master_key_builder__set_user_authentication_required.invoke_obj(
    self.0,
    args,
  )
  m_master_key_builder__set_user_authentication_required.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MasterKey_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MasterKey_Builder::from_jobject(obj)
  }
}

///|
let m_master_key_builder__set_user_authentication_required_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey$Builder", b"setUserAuthenticationRequired",
  b"(ZI)Landroidx/security/crypto/MasterKey$Builder;", false,
)

///|
/// When used with `#setKeyScheme(KeyScheme)`, sets that the built master key should require the user to authenticate before it's unlocked, probably using the androidx.biometric library,
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey.Builder#setUserAuthenticationRequired(boolean,%20int)>
pub fn MasterKey_Builder::set_user_authentication_required_int(
  self : MasterKey_Builder,
  authentication_required : Bool,
  user_authentication_validity_duration_seconds : Int32,
) -> MasterKey_Builder {
  let args = m_master_key_builder__set_user_authentication_required_int.borrow_args(
    2,
  )
  args.set_bool(0, authentication_required)
  args.set_i32(1, user_authentication_validity_duration_seconds)
  let value = m_master_key_builder__set_user_authentication_required_int.invoke_obj(
    self.0,
    args,
  )
  m_master_key_builder__set_user_authentication_required_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MasterKey_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MasterKey_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MasterKey_Builder::cast(
  obj : T,
) -> MasterKey_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
