///|
/// Callback indicating that a ParcelFileDescriptor has been closed.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.OnCloseListener>
/// java: android.os.ParcelFileDescriptor$OnCloseListener
pub struct ParcelFileDescriptor_OnCloseListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_OnCloseListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_OnCloseListener with fn from_jobject(
  obj,
) {
  ParcelFileDescriptor_OnCloseListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_OnCloseListener with fn static_class_name() {
  Some(b"android/os/ParcelFileDescriptor$OnCloseListener")
}

///|
pub impl Eq for ParcelFileDescriptor_OnCloseListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelFileDescriptor_OnCloseListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelFileDescriptor_OnCloseListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelFileDescriptor_OnCloseListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelFileDescriptor_OnCloseListener with Eq::{equal, not_equal}

///|
pub extend ParcelFileDescriptor_OnCloseListener with Hash::{hash_combine, hash}

///|
pub extend ParcelFileDescriptor_OnCloseListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ParcelFileDescriptor_OnCloseListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ParcelFileDescriptor_OnCloseListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParcelFileDescriptor_OnCloseListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsParcelFileDescriptor_OnCloseListener {
  fn as_parcel_file_descriptor_on_close_listener(Self) -> ParcelFileDescriptor_OnCloseListener
}

///|
pub impl IsParcelFileDescriptor_OnCloseListener for ParcelFileDescriptor_OnCloseListener with fn as_parcel_file_descriptor_on_close_listener(
  self,
) {
  self
}

///|
pub extend ParcelFileDescriptor_OnCloseListener with IsParcelFileDescriptor_OnCloseListener::{
  as_parcel_file_descriptor_on_close_listener,
}

///|
pub impl @JavaLang.IsObject for ParcelFileDescriptor_OnCloseListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_OnCloseListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_parcel_file_descriptor_on_close_listener__on_close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor$OnCloseListener", b"onClose", b"(Ljava/io/IOException;)V",
  false,
)

///|
/// Event indicating the ParcelFileDescriptor to which this listener was attached has been closed.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.OnCloseListener#onClose(java.io.IOException)>
pub fn[T : @JavaIo.IsIOException] ParcelFileDescriptor_OnCloseListener::on_close(
  self : ParcelFileDescriptor_OnCloseListener,
  e : T,
) -> Unit {
  m_parcel_file_descriptor_on_close_listener__on_close.invoke_void_obj(
    self.0,
    e.as_io_exception().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelFileDescriptor_OnCloseListener::cast(
  obj : T,
) -> ParcelFileDescriptor_OnCloseListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.ParcelFileDescriptor$OnCloseListener.onClose`.
pub fn ParcelFileDescriptor_OnCloseListener::implement(
  on_close : (@JavaIo.IOException?) -> Unit raise?,
) -> ParcelFileDescriptor_OnCloseListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/os/ParcelFileDescriptor$OnCloseListener"],
    (__sig, __args) => {
      if __sig == "onClose(Ljava/io/IOException;)V" && __args.length() >= 1 {
        let __a0 : @JavaIo.IOException? = match __args[0] {
          None => None
          Some(obj) => Some(@JavaIo.IOException::from_jobject(obj))
        }
        on_close(__a0)
        None
      } else {
        None
      }
    },
  )
  ParcelFileDescriptor_OnCloseListener::from_jobject(__proxy)
}
