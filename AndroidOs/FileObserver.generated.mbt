///|
/// Monitors files (using inotify) to fire an event after files are accessed or changed by any process on the device (including this one).
/// Docs: <https://developer.android.com/reference/android/os/FileObserver>
/// java: android.os.FileObserver
pub struct FileObserver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FileObserver with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FileObserver with fn from_jobject(obj) {
  FileObserver(obj)
}

///|
pub impl @JniRuntime.JavaObject for FileObserver with fn static_class_name() {
  Some(b"android/os/FileObserver")
}

///|
pub impl Eq for FileObserver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FileObserver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FileObserver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FileObserver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FileObserver with Eq::{equal, not_equal}

///|
pub extend FileObserver with Hash::{hash_combine, hash}

///|
pub extend FileObserver with Show::{output, to_string}

///|
pub impl @debug.Debug for FileObserver with fn to_repr(self) {
  @debug.Repr::opaque_("FileObserver", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FileObserver with @debug.Debug::{to_repr}

///|
pub(open) trait IsFileObserver {
  fn as_file_observer(Self) -> FileObserver
}

///|
pub impl IsFileObserver for FileObserver with fn as_file_observer(self) {
  self
}

///|
pub extend FileObserver with IsFileObserver::{as_file_observer}

///|
pub impl @JavaLang.IsObject for FileObserver with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FileObserver with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#ACCESS>
pub const FileObserver_ACCESS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#ALL_EVENTS>
pub const FileObserver_ALL_EVENTS : Int32 = 4095

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#ATTRIB>
pub const FileObserver_ATTRIB : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#CLOSE_NOWRITE>
pub const FileObserver_CLOSE_NOWRITE : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#CLOSE_WRITE>
pub const FileObserver_CLOSE_WRITE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#CREATE>
pub const FileObserver_CREATE : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#DELETE>
pub const FileObserver_DELETE : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#DELETE_SELF>
pub const FileObserver_DELETE_SELF : Int32 = 1024

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#MODIFY>
pub const FileObserver_MODIFY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#MOVED_FROM>
pub const FileObserver_MOVED_FROM : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#MOVED_TO>
pub const FileObserver_MOVED_TO : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#MOVE_SELF>
pub const FileObserver_MOVE_SELF : Int32 = 2048

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#OPEN>
pub const FileObserver_OPEN : Int32 = 32

///|
let m_file_observer__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileObserver", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#finalize()>
pub fn FileObserver::finalize(self : FileObserver) -> Unit {
  m_file_observer__finalize.invoke_void_0(self.0)
}

///|
let m_file_observer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileObserver", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Equivalent to FileObserver(path, FileObserver.ALL_EVENTS).
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#FileObserver(java.lang.String)>
pub fn FileObserver::new(path : String) -> FileObserver {
  let args = m_file_observer__new.borrow_args(1)
  args.set_string(0, path)
  let made = m_file_observer__new.invoke_new(args)
  args.drop_locals()
  m_file_observer__new.release_args()
  match made {
    Some(obj) => FileObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_observer__new_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileObserver", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Equivalent to FileObserver(file, FileObserver.ALL_EVENTS).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#FileObserver(java.io.File)>
pub fn[T : @JavaIo.IsFile] FileObserver::new_file(
  file : T,
) -> FileObserver raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_file_observer__new_file.invoke_new_obj(
    file.as_file().as_jobject(),
  )
  match made {
    Some(obj) => FileObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn FileObserver::new_file_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_file_observer__new_file_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileObserver", b"<init>", b"(Ljava/io/File;I)V", false,
)

///|
/// Create a new file observer for a certain file or directory.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#FileObserver(java.io.File,%20int)>
pub fn[T : @JavaIo.IsFile] FileObserver::new_file_int(
  file : T,
  mask : Int32,
) -> FileObserver raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_file_observer__new_file_int.borrow_args(2)
  let held0 = file.as_file().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mask)
  let made = m_file_observer__new_file_int.invoke_new(args)
  m_file_observer__new_file_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => FileObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn FileObserver::new_file_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_file_observer__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileObserver", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Create a new file observer for a certain file or directory.
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#FileObserver(java.lang.String,%20int)>
pub fn FileObserver::new_int(path : String, mask : Int32) -> FileObserver {
  let args = m_file_observer__new_int.borrow_args(2)
  args.set_string(0, path)
  args.set_i32(1, mask)
  let made = m_file_observer__new_int.invoke_new(args)
  args.drop_locals()
  m_file_observer__new_int.release_args()
  match made {
    Some(obj) => FileObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_file_observer__new_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileObserver", b"<init>", b"(Ljava/util/List;)V", false,
)

///|
/// Equivalent to FileObserver(paths, FileObserver.ALL_EVENTS).
/// signature: (Ljava/util/List<Ljava/io/File;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#FileObserver(java.util.List)>
pub fn[T : @JavaUtil.IsList] FileObserver::new_list(
  files : T,
) -> FileObserver raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_file_observer__new_list.invoke_new_obj(
    files.as_list().as_jobject(),
  )
  match made {
    Some(obj) => FileObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn FileObserver::new_list_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_file_observer__new_list_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileObserver", b"<init>", b"(Ljava/util/List;I)V", false,
)

///|
/// Version of `#FileObserver(File, int)` that allows callers to monitor multiple files or directories.
/// signature: (Ljava/util/List<Ljava/io/File;>;I)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#FileObserver(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] FileObserver::new_list_int(
  files : T,
  mask : Int32,
) -> FileObserver raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_file_observer__new_list_int.borrow_args(2)
  let held0 = files.as_list().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, mask)
  let made = m_file_observer__new_list_int.invoke_new(args)
  m_file_observer__new_list_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => FileObserver::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FileObserver::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn FileObserver::new_list_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_file_observer__on_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileObserver", b"onEvent", b"(ILjava/lang/String;)V", false,
)

///|
/// The event handler, which must be implemented by subclasses.
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#onEvent(int,%20java.lang.String)>
pub fn FileObserver::on_event(
  self : FileObserver,
  event : Int32,
  path : String?,
) -> Unit {
  let args = m_file_observer__on_event.borrow_args(2)
  args.set_i32(0, event)
  args.set_string_opt(1, path)
  m_file_observer__on_event.invoke_void(self.0, args)
  args.drop_locals()
  m_file_observer__on_event.release_args()
}

///|
let m_file_observer__start_watching : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileObserver", b"startWatching", b"()V", false,
)

///|
/// Start watching for events.
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#startWatching()>
pub fn FileObserver::start_watching(self : FileObserver) -> Unit {
  m_file_observer__start_watching.invoke_void_0(self.0)
}

///|
let m_file_observer__stop_watching : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/FileObserver", b"stopWatching", b"()V", false,
)

///|
/// Stop watching for events.
/// Docs: <https://developer.android.com/reference/android/os/FileObserver#stopWatching()>
pub fn FileObserver::stop_watching(self : FileObserver) -> Unit {
  m_file_observer__stop_watching.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] FileObserver::cast(obj : T) -> FileObserver? {
  @JniRuntime.cast(obj.as_jobject())
}
