///|
/// Description of an app-op that was noted for the current process.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/SyncNotedAppOp>
/// java: android.app.SyncNotedAppOp
pub struct SyncNotedAppOp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncNotedAppOp with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncNotedAppOp with fn from_jobject(obj) {
  SyncNotedAppOp(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncNotedAppOp with fn static_class_name() {
  Some(b"android/app/SyncNotedAppOp")
}

///|
pub impl Eq for SyncNotedAppOp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncNotedAppOp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncNotedAppOp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncNotedAppOp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncNotedAppOp with Eq::{equal, not_equal}

///|
pub extend SyncNotedAppOp with Hash::{hash_combine, hash}

///|
pub extend SyncNotedAppOp with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncNotedAppOp with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SyncNotedAppOp",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SyncNotedAppOp with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncNotedAppOp {
  fn as_sync_noted_app_op(Self) -> SyncNotedAppOp
}

///|
pub impl IsSyncNotedAppOp for SyncNotedAppOp with fn as_sync_noted_app_op(self) {
  self
}

///|
pub extend SyncNotedAppOp with IsSyncNotedAppOp::{as_sync_noted_app_op}

///|
pub impl @AndroidOs.IsParcelable for SyncNotedAppOp with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SyncNotedAppOp with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SyncNotedAppOp with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncNotedAppOp with @JavaLang.IsObject::{as_object}

///|
let f_sync_noted_app_op__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/SyncNotedAppOp", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/SyncNotedAppOp;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/SyncNotedAppOp#CREATOR>
pub fn SyncNotedAppOp::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_sync_noted_app_op__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn SyncNotedAppOp::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sync_noted_app_op__attribution_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SyncNotedAppOp", b"getAttributionTag", b"()Ljava/lang/String;", false,
)

///|
/// attributionTag of synchronous appop noted
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/SyncNotedAppOp#getAttributionTag()>
pub fn SyncNotedAppOp::attribution_tag(
  self : SyncNotedAppOp,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_sync_noted_app_op__attribution_tag.invoke_string_0(self.0)
  value
}

///|
pub fn SyncNotedAppOp::attribution_tag_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sync_noted_app_op__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SyncNotedAppOp", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/SyncNotedAppOp#describeContents()>
pub fn SyncNotedAppOp::describe_contents(
  self : SyncNotedAppOp,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_sync_noted_app_op__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn SyncNotedAppOp::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sync_noted_app_op__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SyncNotedAppOp", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/SyncNotedAppOp#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SyncNotedAppOp::equals(
  self : SyncNotedAppOp,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_sync_noted_app_op__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn SyncNotedAppOp::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sync_noted_app_op__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SyncNotedAppOp", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/SyncNotedAppOp#hashCode()>
pub fn SyncNotedAppOp::hash_code(
  self : SyncNotedAppOp,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_sync_noted_app_op__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn SyncNotedAppOp::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sync_noted_app_op__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SyncNotedAppOp", b"<init>", b"(ILjava/lang/String;)V", false,
)

///|
/// Creates a new SyncNotedAppOp.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/SyncNotedAppOp#SyncNotedAppOp(int,%20java.lang.String)>
pub fn SyncNotedAppOp::new(
  op_code : Int32,
  attribution_tag : String?,
) -> SyncNotedAppOp raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_sync_noted_app_op__new.borrow_args(2)
  args.set_i32(0, op_code)
  args.set_string_opt(1, attribution_tag)
  let made = m_sync_noted_app_op__new.invoke_new(args)
  args.drop_locals()
  m_sync_noted_app_op__new.release_args()
  match made {
    Some(obj) => SyncNotedAppOp::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncNotedAppOp::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SyncNotedAppOp::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sync_noted_app_op__op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SyncNotedAppOp", b"getOp", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/SyncNotedAppOp#getOp()>
pub fn SyncNotedAppOp::op(
  self : SyncNotedAppOp,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_sync_noted_app_op__op.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn SyncNotedAppOp::op_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sync_noted_app_op__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SyncNotedAppOp", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/SyncNotedAppOp#toString()>
pub fn SyncNotedAppOp::to_string_(
  self : SyncNotedAppOp,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_sync_noted_app_op__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn SyncNotedAppOp::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_sync_noted_app_op__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/SyncNotedAppOp", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/SyncNotedAppOp#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SyncNotedAppOp::write_to_parcel(
  self : SyncNotedAppOp,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_sync_noted_app_op__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn SyncNotedAppOp::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncNotedAppOp::cast(
  obj : T,
) -> SyncNotedAppOp? {
  @JniRuntime.cast(obj.as_jobject())
}
