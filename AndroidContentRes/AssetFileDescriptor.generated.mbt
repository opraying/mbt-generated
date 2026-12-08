///|
/// File descriptor of an entry in the AssetManager.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor>
/// java: android.content.res.AssetFileDescriptor
pub struct AssetFileDescriptor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AssetFileDescriptor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AssetFileDescriptor with fn from_jobject(
  obj,
) {
  AssetFileDescriptor(obj)
}

///|
pub impl @JniRuntime.JavaObject for AssetFileDescriptor with fn static_class_name() {
  Some(b"android/content/res/AssetFileDescriptor")
}

///|
pub impl Eq for AssetFileDescriptor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AssetFileDescriptor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AssetFileDescriptor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AssetFileDescriptor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AssetFileDescriptor with Eq::{equal, not_equal}

///|
pub extend AssetFileDescriptor with Hash::{hash_combine, hash}

///|
pub extend AssetFileDescriptor with Show::{output, to_string}

///|
pub impl @debug.Debug for AssetFileDescriptor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AssetFileDescriptor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AssetFileDescriptor with @debug.Debug::{to_repr}

///|
pub(open) trait IsAssetFileDescriptor {
  fn as_asset_file_descriptor(Self) -> AssetFileDescriptor
}

///|
pub impl IsAssetFileDescriptor for AssetFileDescriptor with fn as_asset_file_descriptor(
  self,
) {
  self
}

///|
pub extend AssetFileDescriptor with IsAssetFileDescriptor::{
  as_asset_file_descriptor,
}

///|
pub impl @AndroidOs.IsParcelable for AssetFileDescriptor with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaIo.IsCloseable for AssetFileDescriptor with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for AssetFileDescriptor with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for AssetFileDescriptor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor with @JavaLang.IsObject::{as_object}

///|
let f_asset_file_descriptor__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/res/AssetFileDescriptor", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/content/res/AssetFileDescriptor;>;
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#CREATOR>
pub fn AssetFileDescriptor::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_asset_file_descriptor__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#UNKNOWN_LENGTH>
pub const AssetFileDescriptor_UNKNOWN_LENGTH : Int64 = -1L

///|
let m_asset_file_descriptor__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"close", b"()V", false,
)

///|
/// Convenience for calling getParcelFileDescriptor().close().
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#close()>
pub fn AssetFileDescriptor::close(
  self : AssetFileDescriptor,
) -> Unit raise @JniRuntime.JniError {
  m_asset_file_descriptor__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_asset_file_descriptor__create_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"createInputStream", b"()Ljava/io/FileInputStream;",
  false,
)

///|
/// Create and return a new auto-close input stream for this asset.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#createInputStream()>
pub fn AssetFileDescriptor::create_input_stream(
  self : AssetFileDescriptor,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  let value = m_asset_file_descriptor__create_input_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileInputStream::from_jobject(obj))
  }
}

///|
let m_asset_file_descriptor__create_output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"createOutputStream", b"()Ljava/io/FileOutputStream;",
  false,
)

///|
/// Create and return a new auto-close output stream for this asset.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#createOutputStream()>
pub fn AssetFileDescriptor::create_output_stream(
  self : AssetFileDescriptor,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  let value = m_asset_file_descriptor__create_output_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileOutputStream::from_jobject(obj))
  }
}

///|
let m_asset_file_descriptor__declared_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"getDeclaredLength", b"()J", false,
)

///|
/// Return the actual number of bytes that were declared when the AssetFileDescriptor was constructed.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#getDeclaredLength()>
pub fn AssetFileDescriptor::declared_length(
  self : AssetFileDescriptor,
) -> Int64 {
  let value = m_asset_file_descriptor__declared_length.invoke_i64_0(self.0)
  value
}

///|
let m_asset_file_descriptor__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#describeContents()>
pub fn AssetFileDescriptor::describe_contents(
  self : AssetFileDescriptor,
) -> Int32 {
  let value = m_asset_file_descriptor__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_asset_file_descriptor__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Returns any additional details that can be used to interpret the underlying file descriptor.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#getExtras()>
pub fn AssetFileDescriptor::extras(
  self : AssetFileDescriptor,
) -> @AndroidOs.Bundle? {
  let value = m_asset_file_descriptor__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_asset_file_descriptor__file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"getFileDescriptor", b"()Ljava/io/FileDescriptor;",
  false,
)

///|
/// Returns the FileDescriptor that can be used to read the data in the file.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#getFileDescriptor()>
pub fn AssetFileDescriptor::file_descriptor(
  self : AssetFileDescriptor,
) -> @JavaIo.FileDescriptor? {
  let value = m_asset_file_descriptor__file_descriptor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileDescriptor::from_jobject(obj))
  }
}

///|
let m_asset_file_descriptor__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"getLength", b"()J", false,
)

///|
/// Returns the total number of bytes of this asset entry's data.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#getLength()>
pub fn AssetFileDescriptor::length(self : AssetFileDescriptor) -> Int64 {
  let value = m_asset_file_descriptor__length.invoke_i64_0(self.0)
  value
}

///|
let m_asset_file_descriptor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"<init>", b"(Landroid/os/ParcelFileDescriptor;JJ)V",
  false,
)

///|
/// Create a new AssetFileDescriptor from the given values.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#AssetFileDescriptor(android.os.ParcelFileDescriptor,%20long,%20long)>
pub fn[T : @AndroidOs.IsParcelFileDescriptor] AssetFileDescriptor::new(
  fd : T,
  start_offset : Int64,
  length : Int64,
) -> AssetFileDescriptor {
  let args = m_asset_file_descriptor__new.borrow_args(3)
  let held0 = fd.as_parcel_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, start_offset)
  args.set_i64(2, length)
  let made = m_asset_file_descriptor__new.invoke_new(args)
  m_asset_file_descriptor__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => AssetFileDescriptor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AssetFileDescriptor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_asset_file_descriptor__new_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"<init>", b"(Landroid/os/ParcelFileDescriptor;JJLandroid/os/Bundle;)V",
  false,
)

///|
/// Create a new AssetFileDescriptor from the given values.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#AssetFileDescriptor(android.os.ParcelFileDescriptor,%20long,%20long,%20android.os.Bundle)>
pub fn[T0 : @AndroidOs.IsParcelFileDescriptor, T3 : @AndroidOs.IsBundle] AssetFileDescriptor::new_bundle(
  fd : T0,
  start_offset : Int64,
  length : Int64,
  extras : T3,
) -> AssetFileDescriptor {
  let args = m_asset_file_descriptor__new_bundle.borrow_args(4)
  let held0 = fd.as_parcel_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, start_offset)
  args.set_i64(2, length)
  let held3 = extras.as_bundle().as_jobject()
  args.set_obj(3, held3)
  let made = m_asset_file_descriptor__new_bundle.invoke_new(args)
  m_asset_file_descriptor__new_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => AssetFileDescriptor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AssetFileDescriptor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_asset_file_descriptor__parcel_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"getParcelFileDescriptor", b"()Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// The AssetFileDescriptor contains its own ParcelFileDescriptor, which in addition to the normal FileDescriptor object also allows you to close the descriptor when you are done with it.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#getParcelFileDescriptor()>
pub fn AssetFileDescriptor::parcel_file_descriptor(
  self : AssetFileDescriptor,
) -> @AndroidOs.ParcelFileDescriptor? {
  let value = m_asset_file_descriptor__parcel_file_descriptor.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_asset_file_descriptor__start_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"getStartOffset", b"()J", false,
)

///|
/// Returns the byte offset where this asset entry's data starts.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#getStartOffset()>
pub fn AssetFileDescriptor::start_offset(self : AssetFileDescriptor) -> Int64 {
  let value = m_asset_file_descriptor__start_offset.invoke_i64_0(self.0)
  value
}

///|
let m_asset_file_descriptor__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#toString()>
pub fn AssetFileDescriptor::to_string_(self : AssetFileDescriptor) -> String? {
  let value = m_asset_file_descriptor__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_asset_file_descriptor__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AssetFileDescriptor::write_to_parcel(
  self : AssetFileDescriptor,
  out : T,
  flags : Int32,
) -> Unit {
  m_asset_file_descriptor__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AssetFileDescriptor::cast(
  obj : T,
) -> AssetFileDescriptor? {
  @JniRuntime.cast(obj.as_jobject())
}
