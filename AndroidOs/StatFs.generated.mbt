///|
/// Retrieve overall information about the space on a filesystem.
/// Docs: <https://developer.android.com/reference/android/os/StatFs>
/// java: android.os.StatFs
pub struct StatFs(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StatFs with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StatFs with fn from_jobject(obj) {
  StatFs(obj)
}

///|
pub impl @JniRuntime.JavaObject for StatFs with fn static_class_name() {
  Some(b"android/os/StatFs")
}

///|
pub impl Eq for StatFs with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StatFs with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StatFs with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StatFs with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StatFs with Eq::{equal, not_equal}

///|
pub extend StatFs with Hash::{hash_combine, hash}

///|
pub extend StatFs with Show::{output, to_string}

///|
pub impl @debug.Debug for StatFs with fn to_repr(self) {
  @debug.Repr::opaque_("StatFs", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StatFs with @debug.Debug::{to_repr}

///|
pub(open) trait IsStatFs {
  fn as_stat_fs(Self) -> StatFs
}

///|
pub impl IsStatFs for StatFs with fn as_stat_fs(self) {
  self
}

///|
pub extend StatFs with IsStatFs::{as_stat_fs}

///|
pub impl @JavaLang.IsObject for StatFs with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StatFs with @JavaLang.IsObject::{as_object}

///|
let m_stat_fs__available_blocks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"getAvailableBlocks", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/StatFs#getAvailableBlocks()>
pub fn StatFs::available_blocks(self : StatFs) -> Int32 {
  let value = m_stat_fs__available_blocks.invoke_i32_0(self.0)
  value
}

///|
let m_stat_fs__available_blocks_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"getAvailableBlocksLong", b"()J", false,
)

///|
/// The number of blocks that are free on the file system and available to applications.
/// Docs: <https://developer.android.com/reference/android/os/StatFs#getAvailableBlocksLong()>
pub fn StatFs::available_blocks_long(self : StatFs) -> Int64 {
  let value = m_stat_fs__available_blocks_long.invoke_i64_0(self.0)
  value
}

///|
let m_stat_fs__available_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"getAvailableBytes", b"()J", false,
)

///|
/// The number of bytes that are free on the file system and available to applications.
/// Docs: <https://developer.android.com/reference/android/os/StatFs#getAvailableBytes()>
pub fn StatFs::available_bytes(self : StatFs) -> Int64 {
  let value = m_stat_fs__available_bytes.invoke_i64_0(self.0)
  value
}

///|
let m_stat_fs__block_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"getBlockCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/StatFs#getBlockCount()>
pub fn StatFs::block_count(self : StatFs) -> Int32 {
  let value = m_stat_fs__block_count.invoke_i32_0(self.0)
  value
}

///|
let m_stat_fs__block_count_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"getBlockCountLong", b"()J", false,
)

///|
/// The total number of blocks on the file system.
/// Docs: <https://developer.android.com/reference/android/os/StatFs#getBlockCountLong()>
pub fn StatFs::block_count_long(self : StatFs) -> Int64 {
  let value = m_stat_fs__block_count_long.invoke_i64_0(self.0)
  value
}

///|
let m_stat_fs__block_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"getBlockSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/StatFs#getBlockSize()>
pub fn StatFs::block_size(self : StatFs) -> Int32 {
  let value = m_stat_fs__block_size.invoke_i32_0(self.0)
  value
}

///|
let m_stat_fs__block_size_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"getBlockSizeLong", b"()J", false,
)

///|
/// The size, in bytes, of a block on the file system.
/// Docs: <https://developer.android.com/reference/android/os/StatFs#getBlockSizeLong()>
pub fn StatFs::block_size_long(self : StatFs) -> Int64 {
  let value = m_stat_fs__block_size_long.invoke_i64_0(self.0)
  value
}

///|
let m_stat_fs__free_blocks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"getFreeBlocks", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/StatFs#getFreeBlocks()>
pub fn StatFs::free_blocks(self : StatFs) -> Int32 {
  let value = m_stat_fs__free_blocks.invoke_i32_0(self.0)
  value
}

///|
let m_stat_fs__free_blocks_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"getFreeBlocksLong", b"()J", false,
)

///|
/// The total number of blocks that are free on the file system, including reserved blocks (that are not available to normal applications).
/// Docs: <https://developer.android.com/reference/android/os/StatFs#getFreeBlocksLong()>
pub fn StatFs::free_blocks_long(self : StatFs) -> Int64 {
  let value = m_stat_fs__free_blocks_long.invoke_i64_0(self.0)
  value
}

///|
let m_stat_fs__free_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"getFreeBytes", b"()J", false,
)

///|
/// The number of bytes that are free on the file system, including reserved blocks (that are not available to normal applications).
/// Docs: <https://developer.android.com/reference/android/os/StatFs#getFreeBytes()>
pub fn StatFs::free_bytes(self : StatFs) -> Int64 {
  let value = m_stat_fs__free_bytes.invoke_i64_0(self.0)
  value
}

///|
let m_stat_fs__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Construct a new StatFs for looking at the stats of the filesystem at `path`.
/// Docs: <https://developer.android.com/reference/android/os/StatFs#StatFs(java.lang.String)>
pub fn StatFs::new(path : String) -> StatFs {
  let args = m_stat_fs__new.borrow_args(1)
  args.set_string(0, path)
  let made = m_stat_fs__new.invoke_new(args)
  args.drop_locals()
  m_stat_fs__new.release_args()
  match made {
    Some(obj) => StatFs::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StatFs::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_stat_fs__restat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"restat", b"(Ljava/lang/String;)V", false,
)

///|
/// Perform a restat of the file system referenced by this object.
/// Docs: <https://developer.android.com/reference/android/os/StatFs#restat(java.lang.String)>
pub fn StatFs::restat(self : StatFs, path : String) -> Unit {
  let args = m_stat_fs__restat.borrow_args(1)
  args.set_string(0, path)
  m_stat_fs__restat.invoke_void(self.0, args)
  args.drop_locals()
  m_stat_fs__restat.release_args()
}

///|
let m_stat_fs__total_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/StatFs", b"getTotalBytes", b"()J", false,
)

///|
/// The total number of bytes supported by the file system.
/// Docs: <https://developer.android.com/reference/android/os/StatFs#getTotalBytes()>
pub fn StatFs::total_bytes(self : StatFs) -> Int64 {
  let value = m_stat_fs__total_bytes.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StatFs::cast(obj : T) -> StatFs? {
  @JniRuntime.cast(obj.as_jobject())
}
