///|
/// A single entry retrieved from the drop box.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry>
/// java: android.os.DropBoxManager$Entry
pub struct DropBoxManager_Entry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DropBoxManager_Entry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DropBoxManager_Entry with fn from_jobject(
  obj,
) {
  DropBoxManager_Entry(obj)
}

///|
pub impl @JniRuntime.JavaObject for DropBoxManager_Entry with fn static_class_name() {
  Some(b"android/os/DropBoxManager$Entry")
}

///|
pub impl Eq for DropBoxManager_Entry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DropBoxManager_Entry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DropBoxManager_Entry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DropBoxManager_Entry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DropBoxManager_Entry with Eq::{equal, not_equal}

///|
pub extend DropBoxManager_Entry with Hash::{hash_combine, hash}

///|
pub extend DropBoxManager_Entry with Show::{output, to_string}

///|
pub impl @debug.Debug for DropBoxManager_Entry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DropBoxManager_Entry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DropBoxManager_Entry with @debug.Debug::{to_repr}

///|
pub(open) trait IsDropBoxManager_Entry {
  fn as_drop_box_manager_entry(Self) -> DropBoxManager_Entry
}

///|
pub impl IsDropBoxManager_Entry for DropBoxManager_Entry with fn as_drop_box_manager_entry(
  self,
) {
  self
}

///|
pub extend DropBoxManager_Entry with IsDropBoxManager_Entry::{
  as_drop_box_manager_entry,
}

///|
pub impl IsParcelable for DropBoxManager_Entry with fn as_parcelable(self) {
  Parcelable::from_jobject(self.0)
}

///|
pub extend DropBoxManager_Entry with IsParcelable::{as_parcelable}

///|
pub impl @JavaIo.IsCloseable for DropBoxManager_Entry with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend DropBoxManager_Entry with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for DropBoxManager_Entry with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend DropBoxManager_Entry with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for DropBoxManager_Entry with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DropBoxManager_Entry with @JavaLang.IsObject::{as_object}

///|
let f_drop_box_manager_entry__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/os/DropBoxManager$Entry", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/os/DropBoxManager$Entry;>;
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#CREATOR>
pub fn DropBoxManager_Entry::get_creator() -> Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_drop_box_manager_entry__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_drop_box_manager_entry__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"close", b"()V", false,
)

///|
/// Close the input stream associated with this entry.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#close()>
pub fn DropBoxManager_Entry::close(self : DropBoxManager_Entry) -> Unit {
  m_drop_box_manager_entry__close.invoke_void_0(self.0)
}

///|
let m_drop_box_manager_entry__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#describeContents()>
pub fn DropBoxManager_Entry::describe_contents(
  self : DropBoxManager_Entry,
) -> Int32 {
  let value = m_drop_box_manager_entry__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_drop_box_manager_entry__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"getFlags", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#getFlags()>
pub fn DropBoxManager_Entry::flags(self : DropBoxManager_Entry) -> Int32 {
  let value = m_drop_box_manager_entry__flags.invoke_i32_0(self.0)
  value
}

///|
let m_drop_box_manager_entry__get_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"getText", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#getText(int)>
pub fn DropBoxManager_Entry::get_text(
  self : DropBoxManager_Entry,
  max_bytes : Int32,
) -> String? {
  let value = m_drop_box_manager_entry__get_text.invoke_string_i32(
    self.0,
    max_bytes,
  )
  value
}

///|
let m_drop_box_manager_entry__input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"getInputStream", b"()Ljava/io/InputStream;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#getInputStream()>
pub fn DropBoxManager_Entry::input_stream(
  self : DropBoxManager_Entry,
) -> @JavaIo.InputStream? raise @JniRuntime.JniError {
  let value = m_drop_box_manager_entry__input_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_drop_box_manager_entry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"<init>", b"(Ljava/lang/String;J)V", false,
)

///|
/// Create a new empty Entry with no contents.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#Entry(java.lang.String,%20long)>
pub fn DropBoxManager_Entry::new(
  tag : String,
  millis : Int64,
) -> DropBoxManager_Entry {
  let args = m_drop_box_manager_entry__new.borrow_args(2)
  args.set_string(0, tag)
  args.set_i64(1, millis)
  let made = m_drop_box_manager_entry__new.invoke_new(args)
  args.drop_locals()
  m_drop_box_manager_entry__new.release_args()
  match made {
    Some(obj) => DropBoxManager_Entry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DropBoxManager_Entry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drop_box_manager_entry__new_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"<init>", b"(Ljava/lang/String;J[BI)V", false,
)

///|
/// Create a new Entry with byte array contents.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#Entry(java.lang.String,%20long,%20byte[],%20int)>
pub fn DropBoxManager_Entry::new_array_byte_int(
  tag : String,
  millis : Int64,
  data : @JniRuntime.JByteArray?,
  flags : Int32,
) -> DropBoxManager_Entry {
  let args = m_drop_box_manager_entry__new_array_byte_int.borrow_args(4)
  args.set_string(0, tag)
  args.set_i64(1, millis)
  let held2 = match data {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let made = m_drop_box_manager_entry__new_array_byte_int.invoke_new(args)
  args.drop_locals()
  m_drop_box_manager_entry__new_array_byte_int.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => DropBoxManager_Entry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DropBoxManager_Entry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drop_box_manager_entry__new_file_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"<init>", b"(Ljava/lang/String;JLjava/io/File;I)V",
  false,
)

///|
/// Create a new Entry with the contents read from a file.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#Entry(java.lang.String,%20long,%20java.io.File,%20int)>
pub fn[T : @JavaIo.IsFile] DropBoxManager_Entry::new_file_int(
  tag : String,
  millis : Int64,
  data : T,
  flags : Int32,
) -> DropBoxManager_Entry raise @JniRuntime.JniError {
  let args = m_drop_box_manager_entry__new_file_int.borrow_args(4)
  args.set_string(0, tag)
  args.set_i64(1, millis)
  let held2 = data.as_file().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let made = m_drop_box_manager_entry__new_file_int.invoke_new(args)
  args.drop_locals()
  m_drop_box_manager_entry__new_file_int.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => DropBoxManager_Entry::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_drop_box_manager_entry__new_parcel_file_descriptor_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"<init>", b"(Ljava/lang/String;JLandroid/os/ParcelFileDescriptor;I)V",
  false,
)

///|
/// Create a new Entry with streaming data contents.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#Entry(java.lang.String,%20long,%20android.os.ParcelFileDescriptor,%20int)>
pub fn[T : IsParcelFileDescriptor] DropBoxManager_Entry::new_parcel_file_descriptor_int(
  tag : String,
  millis : Int64,
  data : T?,
  flags : Int32,
) -> DropBoxManager_Entry {
  let args = m_drop_box_manager_entry__new_parcel_file_descriptor_int.borrow_args(
    4,
  )
  args.set_string(0, tag)
  args.set_i64(1, millis)
  let held2 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_parcel_file_descriptor().as_jobject()
  }
  args.set_obj(2, held2)
  args.set_i32(3, flags)
  let made = m_drop_box_manager_entry__new_parcel_file_descriptor_int.invoke_new(
    args,
  )
  args.drop_locals()
  m_drop_box_manager_entry__new_parcel_file_descriptor_int.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => DropBoxManager_Entry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DropBoxManager_Entry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drop_box_manager_entry__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"<init>", b"(Ljava/lang/String;JLjava/lang/String;)V",
  false,
)

///|
/// Create a new Entry with plain text contents.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#Entry(java.lang.String,%20long,%20java.lang.String)>
pub fn DropBoxManager_Entry::new_string(
  tag : String,
  millis : Int64,
  text : String,
) -> DropBoxManager_Entry {
  let args = m_drop_box_manager_entry__new_string.borrow_args(3)
  args.set_string(0, tag)
  args.set_i64(1, millis)
  args.set_string(2, text)
  let made = m_drop_box_manager_entry__new_string.invoke_new(args)
  args.drop_locals()
  m_drop_box_manager_entry__new_string.release_args()
  match made {
    Some(obj) => DropBoxManager_Entry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DropBoxManager_Entry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_drop_box_manager_entry__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"getTag", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#getTag()>
pub fn DropBoxManager_Entry::tag(self : DropBoxManager_Entry) -> String {
  let value = m_drop_box_manager_entry__tag.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_drop_box_manager_entry__time_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"getTimeMillis", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#getTimeMillis()>
pub fn DropBoxManager_Entry::time_millis(self : DropBoxManager_Entry) -> Int64 {
  let value = m_drop_box_manager_entry__time_millis.invoke_i64_0(self.0)
  value
}

///|
let m_drop_box_manager_entry__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager$Entry", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager.Entry#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : IsParcel] DropBoxManager_Entry::write_to_parcel(
  self : DropBoxManager_Entry,
  out : T,
  flags : Int32,
) -> Unit {
  m_drop_box_manager_entry__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DropBoxManager_Entry::cast(
  obj : T,
) -> DropBoxManager_Entry? {
  @JniRuntime.cast(obj.as_jobject())
}
