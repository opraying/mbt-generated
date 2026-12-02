// Generated FFI declarations by scripts/gen-effect.mjs for Config. Do not edit.

///|
#module("effect/Config")
extern "js" fn ffi_is_config(u : @ffi.Js) -> Bool = "isConfig"

///|
#module("effect/Config")
extern "js" fn ffi_config_handle_map_effect(
  self_ : ConfigHandle,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "mapEffect"

///|
#module("effect/Config")
extern "js" fn ffi_unwrap(wrapped : Wrap) -> @ffi.Js = "unwrap"

///|
#module("effect/Config")
extern "js" fn ffi_byte_size(name : @ffi.Js) -> @ffi.Js = "ByteSize"

///|
#module("effect/Config")
extern "js" fn ffi_log_level(name : @ffi.Js) -> @ffi.Js = "LogLevel"

///|
#module("effect/Config")
extern "js" fn ffi_redacted(name : @ffi.Js) -> @ffi.Js = "Redacted"

///|
#module("effect/Config")
extern "js" fn ffi_url(name : @ffi.Js) -> @ffi.Js = "URL"

///|
#module("effect/Config")
extern "js" fn ffi_date(name : @ffi.Js) -> @ffi.Js = "Date"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_make_value(value : String) -> Node = "makeValue"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_make_record(
  keys : @ffi.Js,
  value : @ffi.Js,
) -> Node = "makeRecord"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_make_array(length : Int32, value : @ffi.Js) -> Node = "makeArray"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_config_provider_make(
  get : ConfigProviderGet,
) -> ConfigProvider = "make"

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_config_provider_map_input(
  self_ : ConfigProvider,
  f : (@ffi.Js) -> @ffi.Js,
) -> ConfigProvider = "mapInput"

///|
extern "js" fn ffi_opts_config_provider_options(
  path : @ffi.Js,
  expand_variables : @ffi.Js,
  preserve_empty_strings : @ffi.Js,
) -> @ffi.Js =
  #| (path, expandVariables, preserveEmptyStrings) => {
  #|   const _o = {};
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (expandVariables !== undefined) _o["expandVariables"] = expandVariables;
  #|   if (preserveEmptyStrings !== undefined) _o["preserveEmptyStrings"] = preserveEmptyStrings;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_from_dot_env(options : @ffi.Js) -> @ffi.Js = "fromDotEnv"

///|
extern "js" fn ffi_opts_config_provider_options_2(
  root_path : @ffi.Js,
  preserve_empty_strings : @ffi.Js,
) -> @ffi.Js =
  #| (rootPath, preserveEmptyStrings) => {
  #|   const _o = {};
  #|   if (rootPath !== undefined) _o["rootPath"] = rootPath;
  #|   if (preserveEmptyStrings !== undefined) _o["preserveEmptyStrings"] = preserveEmptyStrings;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ConfigProvider")
extern "js" fn ffi_provider_from_dir(options : @ffi.Js) -> @ffi.Js = "fromDir"
