///|
/// Scheme initialization data.
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData.SchemeInitData>
/// java: android.media.DrmInitData$SchemeInitData
pub struct DrmInitData_SchemeInitData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DrmInitData_SchemeInitData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DrmInitData_SchemeInitData with fn from_jobject(
  obj,
) {
  DrmInitData_SchemeInitData(obj)
}

///|
pub impl @JniRuntime.JavaObject for DrmInitData_SchemeInitData with fn static_class_name() {
  Some(b"android/media/DrmInitData$SchemeInitData")
}

///|
pub impl Eq for DrmInitData_SchemeInitData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DrmInitData_SchemeInitData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DrmInitData_SchemeInitData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DrmInitData_SchemeInitData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DrmInitData_SchemeInitData with Eq::{equal, not_equal}

///|
pub extend DrmInitData_SchemeInitData with Hash::{hash_combine, hash}

///|
pub extend DrmInitData_SchemeInitData with Show::{output, to_string}

///|
pub impl @debug.Debug for DrmInitData_SchemeInitData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DrmInitData_SchemeInitData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DrmInitData_SchemeInitData with @debug.Debug::{to_repr}

///|
pub(open) trait IsDrmInitData_SchemeInitData {
  fn as_drm_init_data_scheme_init_data(Self) -> DrmInitData_SchemeInitData
}

///|
pub impl IsDrmInitData_SchemeInitData for DrmInitData_SchemeInitData with fn as_drm_init_data_scheme_init_data(
  self,
) {
  self
}

///|
pub extend DrmInitData_SchemeInitData with IsDrmInitData_SchemeInitData::{
  as_drm_init_data_scheme_init_data,
}

///|
pub impl @JavaLang.IsObject for DrmInitData_SchemeInitData with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DrmInitData_SchemeInitData with @JavaLang.IsObject::{as_object}

///|
let f_drm_init_data_scheme_init_data__uuid_nil : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/DrmInitData$SchemeInitData", b"UUID_NIL", b"Ljava/util/UUID;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData.SchemeInitData#UUID_NIL>
pub fn DrmInitData_SchemeInitData::get_uuid_nil() -> @JavaUtil.UUID raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_drm_init_data_scheme_init_data__uuid_nil.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.UUID::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.UUID::from_jobject(obj)
  }
}

///|
pub fn DrmInitData_SchemeInitData::uuid_nil_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_drm_init_data_scheme_init_data__data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/DrmInitData$SchemeInitData", b"data", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData.SchemeInitData#data>
pub fn DrmInitData_SchemeInitData::get_data(
  self : DrmInitData_SchemeInitData,
) -> @JniRuntime.JByteArray? {
  match f_drm_init_data_scheme_init_data__data.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let f_drm_init_data_scheme_init_data__mime_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/DrmInitData$SchemeInitData", b"mimeType", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData.SchemeInitData#mimeType>
pub fn DrmInitData_SchemeInitData::get_mime_type(
  self : DrmInitData_SchemeInitData,
) -> String? {
  match f_drm_init_data_scheme_init_data__mime_type.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_drm_init_data_scheme_init_data__uuid : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/DrmInitData$SchemeInitData", b"uuid", b"Ljava/util/UUID;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData.SchemeInitData#uuid>
pub fn DrmInitData_SchemeInitData::get_uuid(
  self : DrmInitData_SchemeInitData,
) -> @JavaUtil.UUID raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_drm_init_data_scheme_init_data__uuid.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.UUID::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.UUID::from_jobject(obj)
  }
}

///|
pub fn DrmInitData_SchemeInitData::uuid_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_drm_init_data_scheme_init_data__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/DrmInitData$SchemeInitData", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData.SchemeInitData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DrmInitData_SchemeInitData::equals(
  self : DrmInitData_SchemeInitData,
  obj : T,
) -> Bool {
  let value = m_drm_init_data_scheme_init_data__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_drm_init_data_scheme_init_data__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/DrmInitData$SchemeInitData", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData.SchemeInitData#hashCode()>
pub fn DrmInitData_SchemeInitData::hash_code(
  self : DrmInitData_SchemeInitData,
) -> Int32 {
  let value = m_drm_init_data_scheme_init_data__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_drm_init_data_scheme_init_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/DrmInitData$SchemeInitData", b"<init>", b"(Ljava/util/UUID;Ljava/lang/String;[B)V",
  false,
)

///|
/// Creates a new instance with the given values.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/DrmInitData.SchemeInitData#SchemeInitData(java.util.UUID,%20java.lang.String,%20byte[])>
pub fn[T : @JavaUtil.IsUUID] DrmInitData_SchemeInitData::new(
  uuid : T,
  mime_type : String,
  data : @JniRuntime.JByteArray,
) -> DrmInitData_SchemeInitData raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_drm_init_data_scheme_init_data__new.borrow_args(3)
  let held0 = uuid.as_uuid().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, mime_type)
  let held2 = data.as_jobject()
  args.set_obj(2, held2)
  let made = m_drm_init_data_scheme_init_data__new.invoke_new(args)
  args.drop_locals()
  m_drm_init_data_scheme_init_data__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => DrmInitData_SchemeInitData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DrmInitData_SchemeInitData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DrmInitData_SchemeInitData::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] DrmInitData_SchemeInitData::cast(
  obj : T,
) -> DrmInitData_SchemeInitData? {
  @JniRuntime.cast(obj.as_jobject())
}
