///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompatParcelizer>
/// java: androidx.core.app.RemoteActionCompatParcelizer
pub struct RemoteActionCompatParcelizer(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteActionCompatParcelizer with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteActionCompatParcelizer with fn from_jobject(
  obj,
) {
  RemoteActionCompatParcelizer(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteActionCompatParcelizer with fn static_class_name() {
  Some(b"androidx/core/app/RemoteActionCompatParcelizer")
}

///|
pub impl Eq for RemoteActionCompatParcelizer with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteActionCompatParcelizer with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteActionCompatParcelizer with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteActionCompatParcelizer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteActionCompatParcelizer with Eq::{equal, not_equal}

///|
pub extend RemoteActionCompatParcelizer with Hash::{hash_combine, hash}

///|
pub extend RemoteActionCompatParcelizer with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteActionCompatParcelizer with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteActionCompatParcelizer",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteActionCompatParcelizer with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteActionCompatParcelizer {
  fn as_remote_action_compat_parcelizer(Self) -> RemoteActionCompatParcelizer
}

///|
pub impl IsRemoteActionCompatParcelizer for RemoteActionCompatParcelizer with fn as_remote_action_compat_parcelizer(
  self,
) {
  self
}

///|
pub extend RemoteActionCompatParcelizer with IsRemoteActionCompatParcelizer::{
  as_remote_action_compat_parcelizer,
}

///|
pub impl @JavaLang.IsObject for RemoteActionCompatParcelizer with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteActionCompatParcelizer with @JavaLang.IsObject::{as_object}

///|
let m_remote_action_compat_parcelizer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompatParcelizer", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompatParcelizer#RemoteActionCompatParcelizer()>
pub fn RemoteActionCompatParcelizer::new() -> RemoteActionCompatParcelizer {
  let made = m_remote_action_compat_parcelizer__new.invoke_new_0()
  match made {
    Some(obj) => RemoteActionCompatParcelizer::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteActionCompatParcelizer::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_action_compat_parcelizer__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompatParcelizer", b"read", b"(Landroidx/versionedparcelable/VersionedParcel;)Landroidx/core/app/RemoteActionCompat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompatParcelizer#read(androidx.versionedparcelable.VersionedParcel)>
pub fn[T : @AndroidxVersionedparcelable.IsVersionedParcel] RemoteActionCompatParcelizer::read(
  parcel : T,
) -> RemoteActionCompat? {
  let value = m_remote_action_compat_parcelizer__read.invoke_static_obj_obj(
    parcel.as_versioned_parcel().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(RemoteActionCompat::from_jobject(obj))
  }
}

///|
let m_remote_action_compat_parcelizer__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/RemoteActionCompatParcelizer", b"write", b"(Landroidx/core/app/RemoteActionCompat;Landroidx/versionedparcelable/VersionedParcel;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/RemoteActionCompatParcelizer#write(androidx.core.app.RemoteActionCompat,%20androidx.versionedparcelable.VersionedParcel)>
pub fn[
  T0 : IsRemoteActionCompat,
  T1 : @AndroidxVersionedparcelable.IsVersionedParcel,
] RemoteActionCompatParcelizer::write(
  obj : T0,
  parcel : T1,
) -> Unit {
  let args = m_remote_action_compat_parcelizer__write.borrow_args(2)
  let held0 = obj.as_remote_action_compat().as_jobject()
  args.set_obj(0, held0)
  let held1 = parcel.as_versioned_parcel().as_jobject()
  args.set_obj(1, held1)
  m_remote_action_compat_parcelizer__write.invoke_static_void(args)
  m_remote_action_compat_parcelizer__write.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteActionCompatParcelizer::cast(
  obj : T,
) -> RemoteActionCompatParcelizer? {
  @JniRuntime.cast(obj.as_jobject())
}
