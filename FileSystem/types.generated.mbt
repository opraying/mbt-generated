// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for FileSystem. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type ByteSize

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type DirectoryEntry

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type ExcludeRule

///|
/// Read the `_tag` field of `ExcludeRule`.
///
/// - **Upstream**: `effect/PathFilter.ExcludeRule._tag`
/// - **TS Signature**: `_tag: "Exclude"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#ExcludeRule
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PathFilter.ts#L119
pub fn ExcludeRule::tag(self : ExcludeRule) -> String {
  ffi_get_exclude_rule_tag(self)
}

///|
/// Read the `directoryOnly` field of `ExcludeRule`.
///
/// - **Upstream**: `effect/PathFilter.ExcludeRule.directoryOnly`
/// - **TS Signature**: `directoryOnly: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#ExcludeRule
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PathFilter.ts#L121
pub fn ExcludeRule::directory_only(self : ExcludeRule) -> Bool {
  @ffi.ffi_to_bool(ffi_get_exclude_rule_directory_only(self))
}

///|
/// Read the `scope` field of `ExcludeRule`.
///
/// - **Upstream**: `effect/PathFilter.ExcludeRule.scope`
/// - **TS Signature**: `scope: readonly string[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#ExcludeRule
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PathFilter.ts#L122
pub fn ExcludeRule::scope(self : ExcludeRule) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_exclude_rule_scope(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `subtree` field of `ExcludeRule`.
///
/// - **Upstream**: `effect/PathFilter.ExcludeRule.subtree`
/// - **TS Signature**: `subtree: "barrier" | "inherit" | "self"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#ExcludeRule
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PathFilter.ts#L123
pub fn ExcludeRule::subtree(self : ExcludeRule) -> String {
  ffi_get_exclude_rule_subtree(self)
}

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type File

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type FileInfo

///|
/// Read the `type` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`type: Type`).
pub fn FileInfo::type_(self : FileInfo) -> Type {
  Type::from_string(ffi_get_file_info_type_(self).cast()).unwrap_or(
    Type::Unknown,
  )
}

///|
/// Read the `mtime` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`mtime: Option<Date>`).
pub fn FileInfo::mtime(self : FileInfo) -> Double? {
  let _jo0 = ffi_get_file_info_mtime(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(ffi_gen_date_to_ms(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// Read the `atime` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`atime: Option<Date>`).
pub fn FileInfo::atime(self : FileInfo) -> Double? {
  let _jo0 = ffi_get_file_info_atime(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(ffi_gen_date_to_ms(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// Read the `birthtime` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`birthtime: Option<Date>`).
pub fn FileInfo::birthtime(self : FileInfo) -> Double? {
  let _jo0 = ffi_get_file_info_birthtime(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(ffi_gen_date_to_ms(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// Read the `dev` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`dev: bigint`).
pub fn FileInfo::dev(self : FileInfo) -> Int64 {
  @ffi.ffi_to_i64(ffi_get_file_info_dev(self))
}

///|
/// Read the `ino` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`ino: Option<bigint>`).
pub fn FileInfo::ino(self : FileInfo) -> Int64? {
  let _jo0 = ffi_get_file_info_ino(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_to_i64(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// Read the `mode` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`mode: number`).
pub fn FileInfo::mode(self : FileInfo) -> Int32 {
  @ffi.ffi_to_int32(ffi_get_file_info_mode(self))
}

///|
/// Read the `nlink` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`nlink: Option<bigint>`).
pub fn FileInfo::nlink(self : FileInfo) -> Int64? {
  let _jo0 = ffi_get_file_info_nlink(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_to_i64(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// Read the `uid` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`uid: Option<number>`).
pub fn FileInfo::uid(self : FileInfo) -> Int32? {
  let _jo0 = ffi_get_file_info_uid(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_to_int32(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// Read the `gid` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`gid: Option<number>`).
pub fn FileInfo::gid(self : FileInfo) -> Int32? {
  let _jo0 = ffi_get_file_info_gid(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_to_int32(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// Read the `rdev` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`rdev: Option<bigint>`).
pub fn FileInfo::rdev(self : FileInfo) -> Int64? {
  let _jo0 = ffi_get_file_info_rdev(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_to_i64(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// Read the `blksize` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`blksize: Option<ByteSize>`).
pub fn FileInfo::blksize(self : FileInfo) -> ByteSize? {
  let _jo0 = ffi_get_file_info_blksize(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_option_value(_jo0).cast())
  } else {
    None
  }
}

///|
/// Read the `blocks` field of `FileInfo`.
///
/// - **Extension**: Generated data-record field getter for `effect/FileSystem.FileSystem.lstat` (`blocks: Option<bigint>`).
pub fn FileInfo::blocks(self : FileInfo) -> Int64? {
  let _jo0 = ffi_get_file_info_blocks(self)
  if @ffi.ffi_option_is_some(_jo0) {
    Some(@ffi.ffi_to_i64(@ffi.ffi_option_value(_jo0)))
  } else {
    None
  }
}

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type FileSystemFileSystem

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type FileSystemImpl

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type FormatOptions

///|
/// Construct a `FormatOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn FormatOptions::from_json(json : Json) -> FormatOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type IncludeRule

///|
/// Read the `_tag` field of `IncludeRule`.
///
/// - **Upstream**: `effect/PathFilter.IncludeRule._tag`
/// - **TS Signature**: `_tag: "Include"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#IncludeRule
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PathFilter.ts#L119
pub fn IncludeRule::tag(self : IncludeRule) -> String {
  ffi_get_include_rule_tag(self)
}

///|
/// Read the `directoryOnly` field of `IncludeRule`.
///
/// - **Upstream**: `effect/PathFilter.IncludeRule.directoryOnly`
/// - **TS Signature**: `directoryOnly: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#IncludeRule
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PathFilter.ts#L121
pub fn IncludeRule::directory_only(self : IncludeRule) -> Bool {
  @ffi.ffi_to_bool(ffi_get_include_rule_directory_only(self))
}

///|
/// Read the `scope` field of `IncludeRule`.
///
/// - **Upstream**: `effect/PathFilter.IncludeRule.scope`
/// - **TS Signature**: `scope: readonly string[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#IncludeRule
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PathFilter.ts#L122
pub fn IncludeRule::scope(self : IncludeRule) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_include_rule_scope(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `subtree` field of `IncludeRule`.
///
/// - **Upstream**: `effect/PathFilter.IncludeRule.subtree`
/// - **TS Signature**: `subtree: "inherit" | "self"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#IncludeRule
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PathFilter.ts#L123
pub fn IncludeRule::subtree(self : IncludeRule) -> String {
  ffi_get_include_rule_subtree(self)
}

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type Input

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type Match

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type ParseError

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type PathFilter

///|
/// Read the `rules` field of `PathFilter`.
///
/// - **Upstream**: `effect/PathFilter.PathFilter.rules`
/// - **TS Signature**: `rules: readonly Rule[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#PathFilter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PathFilter.ts#L70
pub fn PathFilter::rules(self : PathFilter) -> Array[Rule] {
  let _ja0 : FixedArray[Rule] = ffi_get_path_filter_rules(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `default` field of `PathFilter`.
///
/// - **Upstream**: `effect/PathFilter.PathFilter.default`
/// - **TS Signature**: `default: "exclude" | "include"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#PathFilter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PathFilter.ts#L72
pub fn PathFilter::default_(self : PathFilter) -> String {
  ffi_get_path_filter_default_(self)
}

///|
/// Read the `restrictions` field of `PathFilter`.
///
/// - **Upstream**: `effect/PathFilter.PathFilter.restrictions`
/// - **TS Signature**: `restrictions: readonly PathFilter[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/PathFilter#PathFilter
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/PathFilter.ts#L74
pub fn PathFilter::restrictions(self : PathFilter) -> Array[PathFilter] {
  let _ja0 : FixedArray[PathFilter] = ffi_get_path_filter_restrictions(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type PathFilterRules

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type Rule

///|
/// - **Extension**: Generated opaque handle for `FileSystem`.
#external
pub type WatchEvent

///|
/// String-literal union `OpenFlag` from `effect/FileSystem`.
///
/// - **Extension**: Generated named string-union enum for `FileSystem`.
#derive(Eq, @debug.Debug)
pub(all) enum OpenFlag {
  A
  APlus
  Ax
  AxPlus
  R
  RPlus
  W
  WPlus
  Wx
  WxPlus
}

///|
pub extend OpenFlag with Eq::{equal, not_equal}

///|
pub extend OpenFlag with @debug.Debug::{to_repr}

///|
pub impl Show for OpenFlag with fn output(self, logger) {
  let s = match self {
    A => "a"
    APlus => "a+"
    Ax => "ax"
    AxPlus => "ax+"
    R => "r"
    RPlus => "r+"
    W => "w"
    WPlus => "w+"
    Wx => "wx"
    WxPlus => "wx+"
  }
  logger.write_string(s)
}

///|
pub extend OpenFlag with Show::{to_string, output}

///|
/// Parse an upstream string literal into `OpenFlag`.
///
/// - **Extension**: Generated enum string parser.
pub fn OpenFlag::from_string(s : String) -> OpenFlag? {
  match s {
    "a" => Some(A)
    "a+" => Some(APlus)
    "ax" => Some(Ax)
    "ax+" => Some(AxPlus)
    "r" => Some(R)
    "r+" => Some(RPlus)
    "w" => Some(W)
    "w+" => Some(WPlus)
    "wx" => Some(Wx)
    "wx+" => Some(WxPlus)
    _ => None
  }
}

///|
/// String-literal union `Type` from `effect/FileSystem`.
///
/// - **Extension**: Generated named string-union enum for `FileSystem`.
#derive(Eq, @debug.Debug)
pub(all) enum Type {
  BlockDevice
  CharacterDevice
  Directory
  FIFO
  File
  Socket
  SymbolicLink
  Unknown
}

///|
pub extend Type with Eq::{equal, not_equal}

///|
pub extend Type with @debug.Debug::{to_repr}

///|
pub impl Show for Type with fn output(self, logger) {
  let s = match self {
    BlockDevice => "BlockDevice"
    CharacterDevice => "CharacterDevice"
    Directory => "Directory"
    FIFO => "FIFO"
    File => "File"
    Socket => "Socket"
    SymbolicLink => "SymbolicLink"
    Unknown => "Unknown"
  }
  logger.write_string(s)
}

///|
pub extend Type with Show::{to_string, output}

///|
/// Parse an upstream string literal into `Type`.
///
/// - **Extension**: Generated enum string parser.
pub fn Type::from_string(s : String) -> Type? {
  match s {
    "BlockDevice" => Some(BlockDevice)
    "CharacterDevice" => Some(CharacterDevice)
    "Directory" => Some(Directory)
    "FIFO" => Some(FIFO)
    "File" => Some(File)
    "Socket" => Some(Socket)
    "SymbolicLink" => Some(SymbolicLink)
    "Unknown" => Some(Unknown)
    _ => None
  }
}
