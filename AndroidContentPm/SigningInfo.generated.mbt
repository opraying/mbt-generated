///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo>
/// java: android.content.pm.SigningInfo
pub struct SigningInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SigningInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SigningInfo with fn from_jobject(obj) {
  SigningInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for SigningInfo with fn static_class_name() {
  Some(b"android/content/pm/SigningInfo")
}

///|
pub impl Eq for SigningInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SigningInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SigningInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SigningInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SigningInfo with Eq::{equal, not_equal}

///|
pub extend SigningInfo with Hash::{hash_combine, hash}

///|
pub extend SigningInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for SigningInfo with fn to_repr(self) {
  @debug.Repr::opaque_("SigningInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SigningInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsSigningInfo {
  fn as_signing_info(Self) -> SigningInfo
}

///|
pub impl IsSigningInfo for SigningInfo with fn as_signing_info(self) {
  self
}

///|
pub extend SigningInfo with IsSigningInfo::{as_signing_info}

///|
pub impl @AndroidOs.IsParcelable for SigningInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SigningInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SigningInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SigningInfo with @JavaLang.IsObject::{as_object}

///|
let f_signing_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/SigningInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/pm/SigningInfo;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#CREATOR>
pub fn SigningInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_signing_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn SigningInfo::creator_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_signing_info__apk_contents_signers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SigningInfo", b"getApkContentsSigners", b"()[Landroid/content/pm/Signature;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#getApkContentsSigners()>
pub fn SigningInfo::apk_contents_signers(
  self : SigningInfo,
) -> @JniRuntime.JObjectArray[Signature]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_signing_info__apk_contents_signers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn SigningInfo::apk_contents_signers_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_signing_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SigningInfo", b"describeContents", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#describeContents()>
pub fn SigningInfo::describe_contents(
  self : SigningInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_signing_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn SigningInfo::describe_contents_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_signing_info__has_multiple_signers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SigningInfo", b"hasMultipleSigners", b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#hasMultipleSigners()>
pub fn SigningInfo::has_multiple_signers(
  self : SigningInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_signing_info__has_multiple_signers.invoke_bool_0(self.0)
  value
}

///|
pub fn SigningInfo::has_multiple_signers_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_signing_info__has_past_signing_certificates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SigningInfo", b"hasPastSigningCertificates", b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#hasPastSigningCertificates()>
pub fn SigningInfo::has_past_signing_certificates(
  self : SigningInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_signing_info__has_past_signing_certificates.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn SigningInfo::has_past_signing_certificates_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_signing_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SigningInfo", b"<init>", b"()V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#SigningInfo()>
pub fn SigningInfo::new() -> SigningInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_signing_info__new.invoke_new_0()
  match made {
    Some(obj) => SigningInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SigningInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SigningInfo::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_signing_info__new_int_collection_collection_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SigningInfo", b"<init>", b"(ILjava/util/Collection;Ljava/util/Collection;Ljava/util/Collection;)V",
  false,
)

///|
/// signature: (ILjava/util/Collection<Landroid/content/pm/Signature;>;Ljava/util/Collection<Ljava/security/PublicKey;>;Ljava/util/Collection<Landroid/content/pm/Signature;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#SigningInfo(int,%20java.util.Collection,%20java.util.Collection,%20java.util.Collection)>
pub fn[
  T1 : @JavaUtil.IsCollection,
  T2 : @JavaUtil.IsCollection,
  T3 : @JavaUtil.IsCollection,
] SigningInfo::new_int_collection_collection_collection(
  scheme_version : Int32,
  apk_contents_signers : T1?,
  public_keys : T2?,
  signing_certificate_history : T3?,
) -> SigningInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_signing_info__new_int_collection_collection_collection.borrow_args(
    4,
  )
  args.set_i32(0, scheme_version)
  let held1 = match apk_contents_signers {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_collection().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match public_keys {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_collection().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match signing_certificate_history {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_collection().as_jobject()
  }
  args.set_obj(3, held3)
  let made = m_signing_info__new_int_collection_collection_collection.invoke_new(
    args,
  )
  m_signing_info__new_int_collection_collection_collection.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => SigningInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SigningInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SigningInfo::new_int_collection_collection_collection_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_signing_info__new_signing_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SigningInfo", b"<init>", b"(Landroid/content/pm/SigningInfo;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#SigningInfo(android.content.pm.SigningInfo)>
pub fn[T : IsSigningInfo] SigningInfo::new_signing_info(
  orig : T,
) -> SigningInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_signing_info__new_signing_info.invoke_new_obj(
    orig.as_signing_info().as_jobject(),
  )
  match made {
    Some(obj) => SigningInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SigningInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SigningInfo::new_signing_info_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_signing_info__public_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SigningInfo", b"getPublicKeys", b"()Ljava/util/Collection;",
  false,
)

///|
/// signature: ()Ljava/util/Collection<Ljava/security/PublicKey;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#getPublicKeys()>
pub fn SigningInfo::public_keys(
  self : SigningInfo,
) -> @JavaUtil.Collection[@JavaSecurity.PublicKey] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_signing_info__public_keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
pub fn SigningInfo::public_keys_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_signing_info__scheme_version : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SigningInfo", b"getSchemeVersion", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#getSchemeVersion()>
pub fn SigningInfo::scheme_version(
  self : SigningInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_signing_info__scheme_version.invoke_i32_0(self.0)
  value
}

///|
pub fn SigningInfo::scheme_version_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_signing_info__signing_certificate_history : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SigningInfo", b"getSigningCertificateHistory", b"()[Landroid/content/pm/Signature;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#getSigningCertificateHistory()>
pub fn SigningInfo::signing_certificate_history(
  self : SigningInfo,
) -> @JniRuntime.JObjectArray[Signature]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_signing_info__signing_certificate_history.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn SigningInfo::signing_certificate_history_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_signing_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/SigningInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/pm/SigningInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SigningInfo::write_to_parcel(
  self : SigningInfo,
  dest : T,
  parcelable_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_signing_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    parcelable_flags,
  )
}

///|
pub fn SigningInfo::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] SigningInfo::cast(obj : T) -> SigningInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
