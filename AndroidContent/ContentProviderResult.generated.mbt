///|
/// Contains the result of the application of a `ContentProviderOperation`.
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult>
/// java: android.content.ContentProviderResult
pub struct ContentProviderResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentProviderResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentProviderResult with fn from_jobject(
  obj,
) {
  ContentProviderResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentProviderResult with fn static_class_name() {
  Some(b"android/content/ContentProviderResult")
}

///|
pub impl Eq for ContentProviderResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentProviderResult with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentProviderResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentProviderResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentProviderResult with Eq::{equal, not_equal}

///|
pub extend ContentProviderResult with Hash::{hash_combine, hash}

///|
pub extend ContentProviderResult with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentProviderResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentProviderResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentProviderResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentProviderResult {
  fn as_content_provider_result(Self) -> ContentProviderResult
}

///|
pub impl IsContentProviderResult for ContentProviderResult with fn as_content_provider_result(
  self,
) {
  self
}

///|
pub extend ContentProviderResult with IsContentProviderResult::{
  as_content_provider_result,
}

///|
pub impl @AndroidOs.IsParcelable for ContentProviderResult with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ContentProviderResult with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for ContentProviderResult with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentProviderResult with @JavaLang.IsObject::{as_object}

///|
let f_content_provider_result__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/ContentProviderResult", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/ContentProviderResult;>;
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#CREATOR>
pub fn ContentProviderResult::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_content_provider_result__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_content_provider_result__count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/ContentProviderResult", b"count", b"Ljava/lang/Integer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#count>
pub fn ContentProviderResult::get_count(
  self : ContentProviderResult,
) -> @JavaLang.Integer? {
  match f_content_provider_result__count.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Integer::from_jobject(obj))
  }
}

///|
let f_content_provider_result__exception : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/ContentProviderResult", b"exception", b"Ljava/lang/Throwable;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#exception>
pub fn ContentProviderResult::get_exception(
  self : ContentProviderResult,
) -> @JavaLang.Throwable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_content_provider_result__exception.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Throwable::from_jobject(obj))
  }
}

///|
pub fn ContentProviderResult::exception_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_content_provider_result__extras : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/ContentProviderResult", b"extras", b"Landroid/os/Bundle;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#extras>
pub fn ContentProviderResult::get_extras(
  self : ContentProviderResult,
) -> @AndroidOs.Bundle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_content_provider_result__extras.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
pub fn ContentProviderResult::extras_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_content_provider_result__uri : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/ContentProviderResult", b"uri", b"Landroid/net/Uri;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#uri>
pub fn ContentProviderResult::get_uri(
  self : ContentProviderResult,
) -> @AndroidNet.Uri? {
  match f_content_provider_result__uri.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_content_provider_result__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderResult", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#describeContents()>
pub fn ContentProviderResult::describe_contents(
  self : ContentProviderResult,
) -> Int32 {
  let value = m_content_provider_result__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_content_provider_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderResult", b"<init>", b"(Landroid/net/Uri;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#ContentProviderResult(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] ContentProviderResult::new(
  uri : T,
) -> ContentProviderResult {
  let made = m_content_provider_result__new.invoke_new_obj(
    uri.as_uri().as_jobject(),
  )
  match made {
    Some(obj) => ContentProviderResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentProviderResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_provider_result__new_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderResult", b"<init>", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#ContentProviderResult(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] ContentProviderResult::new_bundle(
  extras : T,
) -> ContentProviderResult raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_content_provider_result__new_bundle.invoke_new_obj(
    extras.as_bundle().as_jobject(),
  )
  match made {
    Some(obj) => ContentProviderResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentProviderResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ContentProviderResult::new_bundle_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_result__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderResult", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#ContentProviderResult(int)>
pub fn ContentProviderResult::new_int(count : Int32) -> ContentProviderResult {
  let made = m_content_provider_result__new_int.invoke_new_i32(count)
  match made {
    Some(obj) => ContentProviderResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentProviderResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_provider_result__new_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderResult", b"<init>", b"(Landroid/os/Parcel;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#ContentProviderResult(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] ContentProviderResult::new_parcel(
  source : T,
) -> ContentProviderResult {
  let made = m_content_provider_result__new_parcel.invoke_new_obj(
    source.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => ContentProviderResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentProviderResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_content_provider_result__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderResult", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#ContentProviderResult(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ContentProviderResult::new_throwable(
  exception : T,
) -> ContentProviderResult raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_content_provider_result__new_throwable.invoke_new_obj(
    exception.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => ContentProviderResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ContentProviderResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ContentProviderResult::new_throwable_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_content_provider_result__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderResult", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#toString()>
pub fn ContentProviderResult::to_string_(
  self : ContentProviderResult,
) -> String? {
  let value = m_content_provider_result__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_content_provider_result__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ContentProviderResult", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ContentProviderResult#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ContentProviderResult::write_to_parcel(
  self : ContentProviderResult,
  dest : T,
  flags : Int32,
) -> Unit {
  m_content_provider_result__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentProviderResult::cast(
  obj : T,
) -> ContentProviderResult? {
  @JniRuntime.cast(obj.as_jobject())
}
