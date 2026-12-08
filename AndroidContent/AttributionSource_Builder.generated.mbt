///|
/// A builder for `AttributionSource`
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource.Builder>
/// java: android.content.AttributionSource$Builder
pub struct AttributionSource_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AttributionSource_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AttributionSource_Builder with fn from_jobject(
  obj,
) {
  AttributionSource_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AttributionSource_Builder with fn static_class_name() {
  Some(b"android/content/AttributionSource$Builder")
}

///|
pub impl Eq for AttributionSource_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AttributionSource_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AttributionSource_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AttributionSource_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AttributionSource_Builder with Eq::{equal, not_equal}

///|
pub extend AttributionSource_Builder with Hash::{hash_combine, hash}

///|
pub extend AttributionSource_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for AttributionSource_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AttributionSource_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AttributionSource_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsAttributionSource_Builder {
  fn as_attribution_source_builder(Self) -> AttributionSource_Builder
}

///|
pub impl IsAttributionSource_Builder for AttributionSource_Builder with fn as_attribution_source_builder(
  self,
) {
  self
}

///|
pub extend AttributionSource_Builder with IsAttributionSource_Builder::{
  as_attribution_source_builder,
}

///|
pub impl @JavaLang.IsObject for AttributionSource_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AttributionSource_Builder with @JavaLang.IsObject::{as_object}

///|
let m_attribution_source_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource$Builder", b"build", b"()Landroid/content/AttributionSource;",
  false,
)

///|
/// Builds the instance.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource.Builder#build()>
pub fn AttributionSource_Builder::build(
  self : AttributionSource_Builder,
) -> AttributionSource raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_attribution_source_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AttributionSource::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AttributionSource::from_jobject(obj)
  }
}

///|
pub fn AttributionSource_Builder::build_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource$Builder", b"<init>", b"(I)V", false,
)

///|
/// Creates a new Builder.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource.Builder#Builder(int)>
pub fn AttributionSource_Builder::new(
  uid : Int32,
) -> AttributionSource_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_attribution_source_builder__new.invoke_new_i32(uid)
  match made {
    Some(obj) => AttributionSource_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AttributionSource_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AttributionSource_Builder::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source_builder__new_attribution_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource$Builder", b"<init>", b"(Landroid/content/AttributionSource;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource.Builder#Builder(android.content.AttributionSource)>
pub fn[T : IsAttributionSource] AttributionSource_Builder::new_attribution_source(
  current : T,
) -> AttributionSource_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_attribution_source_builder__new_attribution_source.invoke_new_obj(
    current.as_attribution_source().as_jobject(),
  )
  match made {
    Some(obj) => AttributionSource_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AttributionSource_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AttributionSource_Builder::new_attribution_source_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_attribution_source_builder__set_attribution_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource$Builder", b"setAttributionTag", b"(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;",
  false,
)

///|
/// The attribution tag of the app accessing the permission protected data.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource.Builder#setAttributionTag(java.lang.String)>
pub fn AttributionSource_Builder::set_attribution_tag(
  self : AttributionSource_Builder,
  value : String?,
) -> AttributionSource_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_attribution_source_builder__set_attribution_tag.borrow_args(1)
  args.set_string_opt(0, value)
  let value = m_attribution_source_builder__set_attribution_tag.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_attribution_source_builder__set_attribution_tag.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AttributionSource_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AttributionSource_Builder::from_jobject(obj)
  }
}

///|
pub fn AttributionSource_Builder::set_attribution_tag_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source_builder__set_device_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource$Builder", b"setDeviceId", b"(I)Landroid/content/AttributionSource$Builder;",
  false,
)

///|
/// Set the device ID for this attribution source, permission check would happen against this device ID.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource.Builder#setDeviceId(int)>
pub fn AttributionSource_Builder::set_device_id(
  self : AttributionSource_Builder,
  device_id : Int32,
) -> AttributionSource_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_attribution_source_builder__set_device_id.invoke_obj_i32(
    self.0,
    device_id,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AttributionSource_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AttributionSource_Builder::from_jobject(obj)
  }
}

///|
pub fn AttributionSource_Builder::set_device_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_attribution_source_builder__set_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource$Builder", b"setNext", b"(Landroid/content/AttributionSource;)Landroid/content/AttributionSource$Builder;",
  false,
)

///|
/// The next app to receive the permission protected data.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource.Builder#setNext(android.content.AttributionSource)>
pub fn[T : IsAttributionSource] AttributionSource_Builder::set_next(
  self : AttributionSource_Builder,
  value : T?,
) -> AttributionSource_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_attribution_source().as_jobject()
  }
  let value = m_attribution_source_builder__set_next.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AttributionSource_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AttributionSource_Builder::from_jobject(obj)
  }
}

///|
pub fn AttributionSource_Builder::set_next_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source_builder__set_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource$Builder", b"setPackageName", b"(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;",
  false,
)

///|
/// The package that is accessing the permission protected data.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource.Builder#setPackageName(java.lang.String)>
pub fn AttributionSource_Builder::set_package_name(
  self : AttributionSource_Builder,
  value : String?,
) -> AttributionSource_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_attribution_source_builder__set_package_name.borrow_args(1)
  args.set_string_opt(0, value)
  let value = m_attribution_source_builder__set_package_name.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_attribution_source_builder__set_package_name.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AttributionSource_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AttributionSource_Builder::from_jobject(obj)
  }
}

///|
pub fn AttributionSource_Builder::set_package_name_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_attribution_source_builder__set_pid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/AttributionSource$Builder", b"setPid", b"(I)Landroid/content/AttributionSource$Builder;",
  false,
)

///|
/// The PID of the process that is accessing the permission protected data.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/AttributionSource.Builder#setPid(int)>
pub fn AttributionSource_Builder::set_pid(
  self : AttributionSource_Builder,
  value : Int32,
) -> AttributionSource_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_attribution_source_builder__set_pid.invoke_obj_i32(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AttributionSource_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AttributionSource_Builder::from_jobject(obj)
  }
}

///|
pub fn AttributionSource_Builder::set_pid_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] AttributionSource_Builder::cast(
  obj : T,
) -> AttributionSource_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
