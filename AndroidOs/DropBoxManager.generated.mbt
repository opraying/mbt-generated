///|
/// Enqueues chunks of data (from various sources -- application crashes, kernel log records, etc.).
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager>
/// java: android.os.DropBoxManager
pub struct DropBoxManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DropBoxManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DropBoxManager with fn from_jobject(obj) {
  DropBoxManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for DropBoxManager with fn static_class_name() {
  Some(b"android/os/DropBoxManager")
}

///|
pub impl Eq for DropBoxManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DropBoxManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DropBoxManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DropBoxManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DropBoxManager with Eq::{equal, not_equal}

///|
pub extend DropBoxManager with Hash::{hash_combine, hash}

///|
pub extend DropBoxManager with Show::{output, to_string}

///|
pub impl @debug.Debug for DropBoxManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DropBoxManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DropBoxManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsDropBoxManager {
  fn as_drop_box_manager(Self) -> DropBoxManager
}

///|
pub impl IsDropBoxManager for DropBoxManager with fn as_drop_box_manager(self) {
  self
}

///|
pub extend DropBoxManager with IsDropBoxManager::{as_drop_box_manager}

///|
pub impl @JavaLang.IsObject for DropBoxManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DropBoxManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#ACTION_DROPBOX_ENTRY_ADDED>
pub const DropBoxManager_ACTION_DROPBOX_ENTRY_ADDED : String = "android.intent.action.DROPBOX_ENTRY_ADDED"

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#EXTRA_DROPPED_COUNT>
pub const DropBoxManager_EXTRA_DROPPED_COUNT : String = "android.os.extra.DROPPED_COUNT"

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#EXTRA_TAG>
pub const DropBoxManager_EXTRA_TAG : String = "tag"

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#EXTRA_TIME>
pub const DropBoxManager_EXTRA_TIME : String = "time"

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#IS_EMPTY>
pub const DropBoxManager_IS_EMPTY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#IS_GZIPPED>
pub const DropBoxManager_IS_GZIPPED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#IS_TEXT>
pub const DropBoxManager_IS_TEXT : Int32 = 2

///|
let m_drop_box_manager__add_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager", b"addData", b"(Ljava/lang/String;[BI)V", false,
)

///|
/// Stores binary data, which may be ignored or discarded as with `#addText`.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#addData(java.lang.String,%20byte[],%20int)>
pub fn DropBoxManager::add_data(
  self : DropBoxManager,
  tag : String,
  data : @JniRuntime.JByteArray?,
  flags : Int32,
) -> Unit {
  let args = m_drop_box_manager__add_data.borrow_args(3)
  args.set_string(0, tag)
  let held1 = match data {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_drop_box_manager__add_data.invoke_void(self.0, args)
  args.drop_locals()
  m_drop_box_manager__add_data.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_drop_box_manager__add_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager", b"addFile", b"(Ljava/lang/String;Ljava/io/File;I)V",
  false,
)

///|
/// Stores the contents of a file, which may be ignored or discarded as with `#addText`.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#addFile(java.lang.String,%20java.io.File,%20int)>
pub fn[T : @JavaIo.IsFile] DropBoxManager::add_file(
  self : DropBoxManager,
  tag : String,
  file : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_drop_box_manager__add_file.borrow_args(3)
  args.set_string(0, tag)
  let held1 = file.as_file().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, flags)
  m_drop_box_manager__add_file.invoke_void(self.0, args)
  args.drop_locals()
  m_drop_box_manager__add_file.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

///|
let m_drop_box_manager__add_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager", b"addText", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Stores human-readable text.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#addText(java.lang.String,%20java.lang.String)>
pub fn DropBoxManager::add_text(
  self : DropBoxManager,
  tag : String,
  data : String,
) -> Unit {
  let args = m_drop_box_manager__add_text.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, data)
  m_drop_box_manager__add_text.invoke_void(self.0, args)
  args.drop_locals()
  m_drop_box_manager__add_text.release_args()
}

///|
let m_drop_box_manager__get_next_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager", b"getNextEntry", b"(Ljava/lang/String;J)Landroid/os/DropBoxManager$Entry;",
  false,
)

///|
/// Gets the next entry from the drop box after the specified time.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#getNextEntry(java.lang.String,%20long)>
pub fn DropBoxManager::get_next_entry(
  self : DropBoxManager,
  tag : String,
  msec : Int64,
) -> DropBoxManager_Entry? {
  let args = m_drop_box_manager__get_next_entry.borrow_args(2)
  args.set_string(0, tag)
  args.set_i64(1, msec)
  let value = m_drop_box_manager__get_next_entry.invoke_obj(self.0, args)
  args.drop_locals()
  m_drop_box_manager__get_next_entry.release_args()
  match value {
    None => None
    Some(obj) => Some(DropBoxManager_Entry::from_jobject(obj))
  }
}

///|
let m_drop_box_manager__is_tag_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager", b"isTagEnabled", b"(Ljava/lang/String;)Z", false,
)

///|
/// Checks any denylists (set in system settings) to see whether a certain tag is allowed.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#isTagEnabled(java.lang.String)>
pub fn DropBoxManager::is_tag_enabled(
  self : DropBoxManager,
  tag : String,
) -> Bool {
  let args = m_drop_box_manager__is_tag_enabled.borrow_args(1)
  args.set_string(0, tag)
  let value = m_drop_box_manager__is_tag_enabled.invoke_bool(self.0, args)
  args.drop_locals()
  m_drop_box_manager__is_tag_enabled.release_args()
  value
}

///|
let m_drop_box_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DropBoxManager", b"<init>", b"()V", false,
)

///|
/// Create an instance for testing.
/// Docs: <https://developer.android.com/reference/android/os/DropBoxManager#DropBoxManager()>
pub fn DropBoxManager::new() -> DropBoxManager {
  let made = m_drop_box_manager__new.invoke_new_0()
  match made {
    Some(obj) => DropBoxManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DropBoxManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DropBoxManager::cast(
  obj : T,
) -> DropBoxManager? {
  @JniRuntime.cast(obj.as_jobject())
}
