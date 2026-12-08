///|
/// Value type that represents a SyncAdapterType.
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType>
/// java: android.content.SyncAdapterType
pub struct SyncAdapterType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncAdapterType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncAdapterType with fn from_jobject(obj) {
  SyncAdapterType(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncAdapterType with fn static_class_name() {
  Some(b"android/content/SyncAdapterType")
}

///|
pub impl Eq for SyncAdapterType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncAdapterType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncAdapterType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncAdapterType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncAdapterType with Eq::{equal, not_equal}

///|
pub extend SyncAdapterType with Hash::{hash_combine, hash}

///|
pub extend SyncAdapterType with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncAdapterType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SyncAdapterType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SyncAdapterType with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncAdapterType {
  fn as_sync_adapter_type(Self) -> SyncAdapterType
}

///|
pub impl IsSyncAdapterType for SyncAdapterType with fn as_sync_adapter_type(
  self,
) {
  self
}

///|
pub extend SyncAdapterType with IsSyncAdapterType::{as_sync_adapter_type}

///|
pub impl @AndroidOs.IsParcelable for SyncAdapterType with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend SyncAdapterType with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for SyncAdapterType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncAdapterType with @JavaLang.IsObject::{as_object}

///|
let f_sync_adapter_type__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncAdapterType", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/SyncAdapterType;>;
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#CREATOR>
pub fn SyncAdapterType::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_sync_adapter_type__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_sync_adapter_type__account_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncAdapterType", b"accountType", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#accountType>
pub fn SyncAdapterType::get_account_type(self : SyncAdapterType) -> String? {
  match f_sync_adapter_type__account_type.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_sync_adapter_type__authority : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncAdapterType", b"authority", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#authority>
pub fn SyncAdapterType::get_authority(self : SyncAdapterType) -> String? {
  match f_sync_adapter_type__authority.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_sync_adapter_type__is_key : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/SyncAdapterType", b"isKey", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#isKey>
pub fn SyncAdapterType::get_is_key(self : SyncAdapterType) -> Bool {
  f_sync_adapter_type__is_key.get_bool(self.0)
}

///|
let m_sync_adapter_type__allow_parallel_syncs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"allowParallelSyncs", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#allowParallelSyncs()>
pub fn SyncAdapterType::allow_parallel_syncs(self : SyncAdapterType) -> Bool {
  let value = m_sync_adapter_type__allow_parallel_syncs.invoke_bool_0(self.0)
  value
}

///|
let m_sync_adapter_type__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#describeContents()>
pub fn SyncAdapterType::describe_contents(self : SyncAdapterType) -> Int32 {
  let value = m_sync_adapter_type__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_sync_adapter_type__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SyncAdapterType::equals(
  self : SyncAdapterType,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_sync_adapter_type__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_sync_adapter_type__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#hashCode()>
pub fn SyncAdapterType::hash_code(self : SyncAdapterType) -> Int32 {
  let value = m_sync_adapter_type__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_sync_adapter_type__is_always_syncable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"isAlwaysSyncable", b"()Z", false,
)

///|
/// If true then the SyncManager will never issue an initialization sync to the SyncAdapter and will instead automatically call `ContentResolver#setIsSyncable(android.accounts.Account, String, int)`
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#isAlwaysSyncable()>
pub fn SyncAdapterType::is_always_syncable(self : SyncAdapterType) -> Bool {
  let value = m_sync_adapter_type__is_always_syncable.invoke_bool_0(self.0)
  value
}

///|
let m_sync_adapter_type__is_user_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"isUserVisible", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#isUserVisible()>
pub fn SyncAdapterType::is_user_visible(self : SyncAdapterType) -> Bool {
  let value = m_sync_adapter_type__is_user_visible.invoke_bool_0(self.0)
  value
}

///|
let m_sync_adapter_type__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"<init>", b"(Landroid/os/Parcel;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#SyncAdapterType(android.os.Parcel)>
pub fn[T : @AndroidOs.IsParcel] SyncAdapterType::new(
  source : T,
) -> SyncAdapterType {
  let made = m_sync_adapter_type__new.invoke_new_obj(
    source.as_parcel().as_jobject(),
  )
  match made {
    Some(obj) => SyncAdapterType::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncAdapterType::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sync_adapter_type__new_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"newKey", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SyncAdapterType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#newKey(java.lang.String,%20java.lang.String)>
pub fn SyncAdapterType::new_key(
  authority : String,
  account_type : String,
) -> SyncAdapterType? {
  let args = m_sync_adapter_type__new_key.borrow_args(2)
  args.set_string(0, authority)
  args.set_string(1, account_type)
  let value = m_sync_adapter_type__new_key.invoke_static_obj(args)
  args.drop_locals()
  m_sync_adapter_type__new_key.release_args()
  match value {
    None => None
    Some(obj) => Some(SyncAdapterType::from_jobject(obj))
  }
}

///|
let m_sync_adapter_type__new_string_string_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;ZZ)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#SyncAdapterType(java.lang.String,%20java.lang.String,%20boolean,%20boolean)>
pub fn SyncAdapterType::new_string_string_bool_bool(
  authority : String,
  account_type : String,
  user_visible : Bool,
  supports_uploading : Bool,
) -> SyncAdapterType {
  let args = m_sync_adapter_type__new_string_string_bool_bool.borrow_args(4)
  args.set_string(0, authority)
  args.set_string(1, account_type)
  args.set_bool(2, user_visible)
  args.set_bool(3, supports_uploading)
  let made = m_sync_adapter_type__new_string_string_bool_bool.invoke_new(args)
  args.drop_locals()
  m_sync_adapter_type__new_string_string_bool_bool.release_args()
  match made {
    Some(obj) => SyncAdapterType::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncAdapterType::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sync_adapter_type__settings_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"getSettingsActivity", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#getSettingsActivity()>
pub fn SyncAdapterType::settings_activity(self : SyncAdapterType) -> String? {
  let value = m_sync_adapter_type__settings_activity.invoke_string_0(self.0)
  value
}

///|
let m_sync_adapter_type__supports_uploading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"supportsUploading", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#supportsUploading()>
pub fn SyncAdapterType::supports_uploading(self : SyncAdapterType) -> Bool {
  let value = m_sync_adapter_type__supports_uploading.invoke_bool_0(self.0)
  value
}

///|
let m_sync_adapter_type__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#toString()>
pub fn SyncAdapterType::to_string_(self : SyncAdapterType) -> String? {
  let value = m_sync_adapter_type__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_sync_adapter_type__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncAdapterType", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncAdapterType#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] SyncAdapterType::write_to_parcel(
  self : SyncAdapterType,
  dest : T,
  flags : Int32,
) -> Unit {
  m_sync_adapter_type__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncAdapterType::cast(
  obj : T,
) -> SyncAdapterType? {
  @JniRuntime.cast(obj.as_jobject())
}
