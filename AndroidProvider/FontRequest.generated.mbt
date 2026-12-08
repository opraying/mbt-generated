///|
/// Information about a font request that may be sent to a Font Provider.
/// Docs: <https://developer.android.com/reference/android/provider/FontRequest>
/// java: android.provider.FontRequest
pub struct FontRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FontRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FontRequest with fn from_jobject(obj) {
  FontRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for FontRequest with fn static_class_name() {
  Some(b"android/provider/FontRequest")
}

///|
pub impl Eq for FontRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FontRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FontRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FontRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FontRequest with Eq::{equal, not_equal}

///|
pub extend FontRequest with Hash::{hash_combine, hash}

///|
pub extend FontRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for FontRequest with fn to_repr(self) {
  @debug.Repr::opaque_("FontRequest", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FontRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsFontRequest {
  fn as_font_request(Self) -> FontRequest
}

///|
pub impl IsFontRequest for FontRequest with fn as_font_request(self) {
  self
}

///|
pub extend FontRequest with IsFontRequest::{as_font_request}

///|
pub impl @JavaLang.IsObject for FontRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FontRequest with @JavaLang.IsObject::{as_object}

///|
let m_font_request__certificates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontRequest", b"getCertificates", b"()Ljava/util/List;", false,
)

///|
/// Returns the list of certificate sets given for this provider.
/// signature: ()Ljava/util/List<Ljava/util/List<[B>;>;
/// Docs: <https://developer.android.com/reference/android/provider/FontRequest#getCertificates()>
pub fn FontRequest::certificates(
  self : FontRequest,
) -> @JavaUtil.List[@JavaUtil.List[@JniRuntime.JObject]]? {
  let value = m_font_request__certificates.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_font_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontRequest", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontRequest#FontRequest(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn FontRequest::new(
  provider_authority : String,
  provider_package : String,
  query : String,
) -> FontRequest {
  let args = m_font_request__new.borrow_args(3)
  args.set_string(0, provider_authority)
  args.set_string(1, provider_package)
  args.set_string(2, query)
  let made = m_font_request__new.invoke_new(args)
  args.drop_locals()
  m_font_request__new.release_args()
  match made {
    Some(obj) => FontRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FontRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_font_request__new_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontRequest", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List<Ljava/util/List<[B>;>;)V
/// Docs: <https://developer.android.com/reference/android/provider/FontRequest#FontRequest(java.lang.String,%20java.lang.String,%20java.lang.String,%20java.util.List)>
pub fn[T : @JavaUtil.IsList] FontRequest::new_list(
  provider_authority : String,
  provider_package : String,
  query : String,
  certificates : T,
) -> FontRequest {
  let args = m_font_request__new_list.borrow_args(4)
  args.set_string(0, provider_authority)
  args.set_string(1, provider_package)
  args.set_string(2, query)
  let held3 = certificates.as_list().as_jobject()
  args.set_obj(3, held3)
  let made = m_font_request__new_list.invoke_new(args)
  args.drop_locals()
  m_font_request__new_list.release_args()
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => FontRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FontRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_font_request__provider_authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontRequest", b"getProviderAuthority", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the selected font provider's authority.
/// Docs: <https://developer.android.com/reference/android/provider/FontRequest#getProviderAuthority()>
pub fn FontRequest::provider_authority(self : FontRequest) -> String? {
  let value = m_font_request__provider_authority.invoke_string_0(self.0)
  value
}

///|
let m_font_request__provider_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontRequest", b"getProviderPackage", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the selected font provider's package.
/// Docs: <https://developer.android.com/reference/android/provider/FontRequest#getProviderPackage()>
pub fn FontRequest::provider_package(self : FontRequest) -> String? {
  let value = m_font_request__provider_package.invoke_string_0(self.0)
  value
}

///|
let m_font_request__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontRequest", b"getQuery", b"()Ljava/lang/String;", false,
)

///|
/// Returns the query string.
/// Docs: <https://developer.android.com/reference/android/provider/FontRequest#getQuery()>
pub fn FontRequest::query(self : FontRequest) -> String? {
  let value = m_font_request__query.invoke_string_0(self.0)
  value
}

///|
let m_font_request__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/FontRequest", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/FontRequest#toString()>
pub fn FontRequest::to_string_(self : FontRequest) -> String? {
  let value = m_font_request__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FontRequest::cast(obj : T) -> FontRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
