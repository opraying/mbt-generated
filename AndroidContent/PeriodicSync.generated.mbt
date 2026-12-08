///|
/// Value type that contains information about a periodic sync.
/// Docs: <https://developer.android.com/reference/android/content/PeriodicSync>
/// java: android.content.PeriodicSync
pub struct PeriodicSync(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PeriodicSync with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PeriodicSync with fn from_jobject(obj) {
  PeriodicSync(obj)
}

///|
pub impl @JniRuntime.JavaObject for PeriodicSync with fn static_class_name() {
  Some(b"android/content/PeriodicSync")
}

///|
pub impl Eq for PeriodicSync with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PeriodicSync with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PeriodicSync with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PeriodicSync with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PeriodicSync with Eq::{equal, not_equal}

///|
pub extend PeriodicSync with Hash::{hash_combine, hash}

///|
pub extend PeriodicSync with Show::{output, to_string}

///|
pub impl @debug.Debug for PeriodicSync with fn to_repr(self) {
  @debug.Repr::opaque_("PeriodicSync", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PeriodicSync with @debug.Debug::{to_repr}

///|
pub(open) trait IsPeriodicSync {
  fn as_periodic_sync(Self) -> PeriodicSync
}

///|
pub impl IsPeriodicSync for PeriodicSync with fn as_periodic_sync(self) {
  self
}

///|
pub extend PeriodicSync with IsPeriodicSync::{as_periodic_sync}

///|
pub impl @AndroidOs.IsParcelable for PeriodicSync with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend PeriodicSync with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for PeriodicSync with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PeriodicSync with @JavaLang.IsObject::{as_object}

///|
let f_periodic_sync__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/PeriodicSync", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/PeriodicSync;>;
/// Docs: <https://developer.android.com/reference/android/content/PeriodicSync#CREATOR>
pub fn PeriodicSync::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_periodic_sync__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let f_periodic_sync__account : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/PeriodicSync", b"account", b"Landroid/accounts/Account;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/PeriodicSync#account>
pub fn PeriodicSync::get_account(
  self : PeriodicSync,
) -> @AndroidAccounts.Account? {
  match f_periodic_sync__account.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidAccounts.Account::from_jobject(obj))
  }
}

///|
let f_periodic_sync__authority : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/PeriodicSync", b"authority", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/PeriodicSync#authority>
pub fn PeriodicSync::get_authority(self : PeriodicSync) -> String? {
  match f_periodic_sync__authority.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
let f_periodic_sync__extras : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/PeriodicSync", b"extras", b"Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/PeriodicSync#extras>
pub fn PeriodicSync::get_extras(self : PeriodicSync) -> @AndroidOs.Bundle? {
  match f_periodic_sync__extras.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let f_periodic_sync__period : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/PeriodicSync", b"period", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/PeriodicSync#period>
pub fn PeriodicSync::get_period(self : PeriodicSync) -> Int64 {
  f_periodic_sync__period.get_i64(self.0)
}

///|
let m_periodic_sync__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/PeriodicSync", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/PeriodicSync#describeContents()>
pub fn PeriodicSync::describe_contents(self : PeriodicSync) -> Int32 {
  let value = m_periodic_sync__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_periodic_sync__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/PeriodicSync", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/PeriodicSync#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] PeriodicSync::equals(
  self : PeriodicSync,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_periodic_sync__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_periodic_sync__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/PeriodicSync", b"<init>", b"(Landroid/accounts/Account;Ljava/lang/String;Landroid/os/Bundle;J)V",
  false,
)

///|
/// Creates a new PeriodicSync, copying the Bundle.
/// Docs: <https://developer.android.com/reference/android/content/PeriodicSync#PeriodicSync(android.accounts.Account,%20java.lang.String,%20android.os.Bundle,%20long)>
pub fn[T0 : @AndroidAccounts.IsAccount, T2 : @AndroidOs.IsBundle] PeriodicSync::new(
  account : T0,
  authority : String,
  extras : T2,
  period_in_seconds : Int64,
) -> PeriodicSync {
  let args = m_periodic_sync__new.borrow_args(4)
  let held0 = account.as_account().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, authority)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  args.set_i64(3, period_in_seconds)
  let made = m_periodic_sync__new.invoke_new(args)
  args.drop_locals()
  m_periodic_sync__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => PeriodicSync::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PeriodicSync::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_periodic_sync__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/PeriodicSync", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/PeriodicSync#toString()>
pub fn PeriodicSync::to_string_(self : PeriodicSync) -> String? {
  let value = m_periodic_sync__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_periodic_sync__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/PeriodicSync", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/PeriodicSync#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] PeriodicSync::write_to_parcel(
  self : PeriodicSync,
  dest : T,
  flags : Int32,
) -> Unit {
  m_periodic_sync__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] PeriodicSync::cast(obj : T) -> PeriodicSync? {
  @JniRuntime.cast(obj.as_jobject())
}
