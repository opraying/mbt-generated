///|
/// This class represents a single algorithm that can be used by an `IpSecTransform`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm>
/// java: android.net.IpSecAlgorithm
pub struct IpSecAlgorithm(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpSecAlgorithm with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpSecAlgorithm with fn from_jobject(obj) {
  IpSecAlgorithm(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpSecAlgorithm with fn static_class_name() {
  Some(b"android/net/IpSecAlgorithm")
}

///|
pub impl Eq for IpSecAlgorithm with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpSecAlgorithm with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpSecAlgorithm with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpSecAlgorithm with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpSecAlgorithm with Eq::{equal, not_equal}

///|
pub extend IpSecAlgorithm with Hash::{hash_combine, hash}

///|
pub extend IpSecAlgorithm with Show::{output, to_string}

///|
pub impl @debug.Debug for IpSecAlgorithm with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IpSecAlgorithm",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IpSecAlgorithm with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpSecAlgorithm {
  fn as_ip_sec_algorithm(Self) -> IpSecAlgorithm
}

///|
pub impl IsIpSecAlgorithm for IpSecAlgorithm with fn as_ip_sec_algorithm(self) {
  self
}

///|
pub extend IpSecAlgorithm with IsIpSecAlgorithm::{as_ip_sec_algorithm}

///|
pub impl @AndroidOs.IsParcelable for IpSecAlgorithm with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend IpSecAlgorithm with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for IpSecAlgorithm with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpSecAlgorithm with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#AUTH_AES_CMAC>
pub const IpSecAlgorithm_AUTH_AES_CMAC : String = "cmac(aes)"

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#AUTH_AES_XCBC>
pub const IpSecAlgorithm_AUTH_AES_XCBC : String = "xcbc(aes)"

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#AUTH_CRYPT_AES_GCM>
pub const IpSecAlgorithm_AUTH_CRYPT_AES_GCM : String = "rfc4106(gcm(aes))"

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#AUTH_CRYPT_CHACHA20_POLY1305>
pub const IpSecAlgorithm_AUTH_CRYPT_CHACHA20_POLY1305 : String = "rfc7539esp(chacha20,poly1305)"

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#AUTH_HMAC_MD5>
pub const IpSecAlgorithm_AUTH_HMAC_MD5 : String = "hmac(md5)"

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#AUTH_HMAC_SHA1>
pub const IpSecAlgorithm_AUTH_HMAC_SHA1 : String = "hmac(sha1)"

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#AUTH_HMAC_SHA256>
pub const IpSecAlgorithm_AUTH_HMAC_SHA256 : String = "hmac(sha256)"

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#AUTH_HMAC_SHA384>
pub const IpSecAlgorithm_AUTH_HMAC_SHA384 : String = "hmac(sha384)"

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#AUTH_HMAC_SHA512>
pub const IpSecAlgorithm_AUTH_HMAC_SHA512 : String = "hmac(sha512)"

///|
let f_ip_sec_algorithm__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/IpSecAlgorithm", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/IpSecAlgorithm;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#CREATOR>
pub fn IpSecAlgorithm::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_ip_sec_algorithm__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn IpSecAlgorithm::creator_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#CRYPT_AES_CBC>
pub const IpSecAlgorithm_CRYPT_AES_CBC : String = "cbc(aes)"

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#CRYPT_AES_CTR>
pub const IpSecAlgorithm_CRYPT_AES_CTR : String = "rfc3686(ctr(aes))"

///|
let m_ip_sec_algorithm__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecAlgorithm", b"describeContents", b"()I", false,
)

///|
/// Parcelable Implementation
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#describeContents()>
pub fn IpSecAlgorithm::describe_contents(
  self : IpSecAlgorithm,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_algorithm__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn IpSecAlgorithm::describe_contents_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_algorithm__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecAlgorithm", b"getKey", b"()[B", false,
)

///|
/// Get the key for this algorithm
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#getKey()>
pub fn IpSecAlgorithm::key(
  self : IpSecAlgorithm,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_algorithm__key.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn IpSecAlgorithm::key_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_algorithm__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecAlgorithm", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Get the algorithm name
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#getName()>
pub fn IpSecAlgorithm::name(
  self : IpSecAlgorithm,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_algorithm__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn IpSecAlgorithm::name_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_algorithm__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecAlgorithm", b"<init>", b"(Ljava/lang/String;[B)V", false,
)

///|
/// Creates an IpSecAlgorithm of one of the supported types.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#IpSecAlgorithm(java.lang.String,%20byte[])>
pub fn IpSecAlgorithm::new(
  algorithm : String,
  key : @JniRuntime.JByteArray,
) -> IpSecAlgorithm raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ip_sec_algorithm__new.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = key.as_jobject()
  args.set_obj(1, held1)
  let made = m_ip_sec_algorithm__new.invoke_new(args)
  args.drop_locals()
  m_ip_sec_algorithm__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => IpSecAlgorithm::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IpSecAlgorithm::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn IpSecAlgorithm::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_algorithm__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecAlgorithm", b"<init>", b"(Ljava/lang/String;[BI)V", false,
)

///|
/// Creates an IpSecAlgorithm of one of the supported types.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#IpSecAlgorithm(java.lang.String,%20byte[],%20int)>
pub fn IpSecAlgorithm::new_int(
  algorithm : String,
  key : @JniRuntime.JByteArray,
  trunc_len_bits : Int32,
) -> IpSecAlgorithm raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ip_sec_algorithm__new_int.borrow_args(3)
  args.set_string(0, algorithm)
  let held1 = key.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, trunc_len_bits)
  let made = m_ip_sec_algorithm__new_int.invoke_new(args)
  args.drop_locals()
  m_ip_sec_algorithm__new_int.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => IpSecAlgorithm::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IpSecAlgorithm::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn IpSecAlgorithm::new_int_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_algorithm__supported_algorithms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecAlgorithm", b"getSupportedAlgorithms", b"()Ljava/util/Set;",
  true,
)

///|
/// Returns supported IPsec algorithms for the current device.
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#getSupportedAlgorithms()>
pub fn IpSecAlgorithm::supported_algorithms() -> @JavaUtil.Set[
  @JavaLang.JString,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_ip_sec_algorithm__supported_algorithms.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn IpSecAlgorithm::supported_algorithms_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_ip_sec_algorithm__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecAlgorithm", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#toString()>
pub fn IpSecAlgorithm::to_string_(
  self : IpSecAlgorithm,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_algorithm__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn IpSecAlgorithm::to_string__available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_algorithm__truncation_length_bits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecAlgorithm", b"getTruncationLengthBits", b"()I", false,
)

///|
/// Get the truncation length of this algorithm, in bits
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#getTruncationLengthBits()>
pub fn IpSecAlgorithm::truncation_length_bits(
  self : IpSecAlgorithm,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_algorithm__truncation_length_bits.invoke_i32_0(self.0)
  value
}

///|
pub fn IpSecAlgorithm::truncation_length_bits_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_algorithm__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecAlgorithm", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Write to parcel
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecAlgorithm#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] IpSecAlgorithm::write_to_parcel(
  self : IpSecAlgorithm,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ip_sec_algorithm__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn IpSecAlgorithm::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] IpSecAlgorithm::cast(
  obj : T,
) -> IpSecAlgorithm? {
  @JniRuntime.cast(obj.as_jobject())
}
