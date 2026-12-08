///|
/// Encapsulates initialization data required by a `MediaDrm` instance.
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData>
/// java: android.media.DrmInitData
pub struct DrmInitData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrmInitData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrmInitData with fn from_jobject(obj) {
  DrmInitData(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrmInitData with fn static_class_name() {
  Some(b"android/media/DrmInitData")
}

///|
pub impl Eq for DrmInitData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrmInitData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrmInitData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrmInitData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrmInitData with Eq::{equal, not_equal}

///|
pub extend DrmInitData with Hash::{hash_combine, hash}

///|
pub extend DrmInitData with Show::{output, to_string}

///|
pub impl @debug.Debug for DrmInitData with fn to_repr(self) {
  @debug.Repr::opaque_("DrmInitData", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DrmInitData with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrmInitData {
  fn as_drm_init_data(Self) -> DrmInitData
}

///|
pub impl IsDrmInitData for DrmInitData with fn as_drm_init_data(self) {
  self
}

///|
pub extend DrmInitData with IsDrmInitData::{as_drm_init_data}

///|
pub impl @JavaLang.IsObject for DrmInitData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DrmInitData with @JavaLang.IsObject::{as_object}

///|
let m_drm_init_data__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/DrmInitData", b"get", b"(Ljava/util/UUID;)Landroid/media/DrmInitData$SchemeInitData;",
  false,
)

///|
/// Retrieves initialization data for a given DRM scheme, specified by its UUID.
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData#get(java.util.UUID)>
pub fn[T : @JavaUtil.IsUUID] DrmInitData::get(
  self : DrmInitData,
  scheme_uuid : T,
) -> DrmInitData_SchemeInitData? {
  let value = m_drm_init_data__get.invoke_obj_obj(
    self.0,
    scheme_uuid.as_uuid().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DrmInitData_SchemeInitData::from_jobject(obj))
  }
}

///|
let m_drm_init_data__get_scheme_init_data_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/DrmInitData", b"getSchemeInitDataAt", b"(I)Landroid/media/DrmInitData$SchemeInitData;",
  false,
)

///|
/// Returns the `SchemeInitData` with the given `index`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData#getSchemeInitDataAt(int)>
pub fn DrmInitData::get_scheme_init_data_at(
  self : DrmInitData,
  index : Int32,
) -> DrmInitData_SchemeInitData raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_drm_init_data__get_scheme_init_data_at.invoke_obj_i32(
    self.0,
    index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DrmInitData_SchemeInitData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DrmInitData_SchemeInitData::from_jobject(obj)
  }
}

///|
pub fn DrmInitData::get_scheme_init_data_at_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_drm_init_data__scheme_init_data_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/DrmInitData", b"getSchemeInitDataCount", b"()I", false,
)

///|
/// Returns the number of `SchemeInitData` elements available through #getSchemeInitDataAt}.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData#getSchemeInitDataCount()>
pub fn DrmInitData::scheme_init_data_count(
  self : DrmInitData,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_drm_init_data__scheme_init_data_count.invoke_i32_0(self.0)
  value
}

///|
pub fn DrmInitData::scheme_init_data_count_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] DrmInitData::cast(obj : T) -> DrmInitData? {
  @JniRuntime.cast(obj.as_jobject())
}
