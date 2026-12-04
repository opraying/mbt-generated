// Generated FFI declarations by scripts/gen-effect.mjs for Encoding. Do not edit.

///|
#module("effect/encoding/Base64")
extern "js" fn ffi_base64_encode_unpadded(input : String) -> String = "encodeUnpadded"

///|
#module("effect/encoding/Base64")
extern "js" fn ffi_base64_decode_lenient(str : String) -> @ffi.Js = "decodeLenient"

///|
#module("effect/encoding/Base64Url")
extern "js" fn ffi_base64_url_encode_padded(input : String) -> String = "encodePadded"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_is_csv_error(u : @ffi.Js) -> Bool = "isCsvError"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_decode(options : CsvOptions) -> @ffi.Js = "decode"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_decode_schema_channel(
  schema : @ffi.Js,
) -> CsvDecodeSchemaOut = "decodeSchema"

///|
extern "js" fn ffi_opts_csv_options(
  delimiter : @ffi.Js,
  newline : @ffi.Js,
  columns : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (delimiter, newline, columns, headers) => {
  #|   const _o = {};
  #|   if (delimiter !== undefined) _o["delimiter"] = delimiter;
  #|   if (newline !== undefined) _o["newline"] = newline;
  #|   if (columns !== undefined) _o["columns"] = columns;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return _o;
  #| }

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_encode(options : @ffi.Js) -> @ffi.Js = "encode"

///|
#module("effect/encoding/Csv")
extern "js" fn ffi_csv_encode_schema_channel(
  schema : @ffi.Js,
) -> CsvEncodeSchemaOut = "encodeSchema"

///|
#module("effect/encoding/Hex")
extern "js" fn ffi_hex_random(length : Int32) -> String = "random"

///|
#module("effect/encoding/Hex")
extern "js" fn ffi_hex_decode_string(str : String) -> @ffi.Js = "decodeString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_is_json_array_error(u : @ffi.Js) -> Bool = "isJsonArrayError"

///|
extern "js" fn ffi_opts_json_array_options(
  pointer : @ffi.Js,
  max_depth : @ffi.Js,
  max_element_size : @ffi.Js,
) -> @ffi.Js =
  #| (pointer, maxDepth, maxElementSize) => {
  #|   const _o = {};
  #|   if (pointer !== undefined) _o["pointer"] = pointer;
  #|   if (maxDepth !== undefined) _o["maxDepth"] = maxDepth;
  #|   if (maxElementSize !== undefined) _o["maxElementSize"] = maxElementSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_decode_string(options : @ffi.Js) -> @ffi.Js = "decodeString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_decode_schema_string(
  schema : @ffi.Js,
) -> JsonArrayDecodeSchemaStringOut = "decodeSchemaString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_decode_schema(
  schema : @ffi.Js,
) -> JsonArrayDecodeSchemaOut = "decodeSchema"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_encode_string() -> @ffi.Js = "encodeString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_encode_schema_string(
  schema : @ffi.Js,
) -> JsonArrayEncodeSchemaStringOut = "encodeSchemaString"

///|
#module("effect/encoding/JsonArray")
extern "js" fn ffi_json_array_encode_schema(
  schema : @ffi.Js,
) -> JsonArrayEncodeSchemaOut = "encodeSchema"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_is_ndjson_error(u : @ffi.Js) -> Bool = "isNdjsonError"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_encode_string() -> @ffi.Js = "encodeString"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_encode_bytes() -> @ffi.Js = "encode"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_encode_schema(
  schema : @ffi.Js,
) -> NdjsonEncodeSchemaOut = "encodeSchema"

///|
extern "js" fn ffi_opts_ndjson_options(ignore_empty_lines : @ffi.Js) -> @ffi.Js =
  #| (ignoreEmptyLines) => {
  #|   const _o = {};
  #|   if (ignoreEmptyLines !== undefined) _o["ignoreEmptyLines"] = ignoreEmptyLines;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_decode_string(options : @ffi.Js) -> @ffi.Js = "decodeString"

///|
extern "js" fn ffi_opts_ndjson_options_2(
  ignore_empty_lines : @ffi.Js,
  max_line_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (ignoreEmptyLines, maxLineBytes) => {
  #|   const _o = {};
  #|   if (ignoreEmptyLines !== undefined) _o["ignoreEmptyLines"] = ignoreEmptyLines;
  #|   if (maxLineBytes !== undefined) _o["maxLineBytes"] = maxLineBytes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_decode_bytes(options : @ffi.Js) -> @ffi.Js = "decode"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_decode_schema(
  schema : @ffi.Js,
) -> NdjsonDecodeSchemaOut = "decodeSchema"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_duplex(self_ : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "duplex"

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_duplex_string(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "duplexString"

///|
extern "js" fn ffi_opts_ndjson_options_3(
  input_schema : @ffi.Js,
  output_schema : @ffi.Js,
  ignore_empty_lines : @ffi.Js,
  max_line_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (inputSchema, outputSchema, ignoreEmptyLines, maxLineBytes) => {
  #|   const _o = {};
  #|   if (inputSchema !== undefined) _o["inputSchema"] = inputSchema;
  #|   if (outputSchema !== undefined) _o["outputSchema"] = outputSchema;
  #|   if (ignoreEmptyLines !== undefined) _o["ignoreEmptyLines"] = ignoreEmptyLines;
  #|   if (maxLineBytes !== undefined) _o["maxLineBytes"] = maxLineBytes;
  #|   return _o;
  #| }

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_duplex_schema(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "duplexSchema"

///|
extern "js" fn ffi_opts_ndjson_options_4(
  input_schema : @ffi.Js,
  output_schema : @ffi.Js,
  ignore_empty_lines : @ffi.Js,
) -> @ffi.Js =
  #| (inputSchema, outputSchema, ignoreEmptyLines) => {
  #|   const _o = {};
  #|   if (inputSchema !== undefined) _o["inputSchema"] = inputSchema;
  #|   if (outputSchema !== undefined) _o["outputSchema"] = outputSchema;
  #|   if (ignoreEmptyLines !== undefined) _o["ignoreEmptyLines"] = ignoreEmptyLines;
  #|   return _o;
  #| }

///|
#module("effect/encoding/Ndjson")
extern "js" fn ffi_ndjson_duplex_schema_string(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "duplexSchemaString"

///|
extern "js" fn ffi_opts_schema_binary_options(fingerprint : @ffi.Js) -> @ffi.Js =
  #| (fingerprint) => {
  #|   const _o = {};
  #|   if (fingerprint !== undefined) _o["fingerprint"] = fingerprint;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_to_codec(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> ToCodec = "toCodec"

///|
extern "js" fn ffi_opts_schema_binary_options_2(
  errors : @ffi.Js,
  on_excess_property : @ffi.Js,
  disable_checks : @ffi.Js,
  concurrency : @ffi.Js,
  report_input : @ffi.Js,
  fingerprint : @ffi.Js,
  dictionary : @ffi.Js,
  max_frame_size : @ffi.Js,
) -> @ffi.Js =
  #| (errors, onExcessProperty, disableChecks, concurrency, reportInput, fingerprint, dictionary, maxFrameSize) => {
  #|   const _o = {};
  #|   if (errors !== undefined) _o["errors"] = errors;
  #|   if (onExcessProperty !== undefined) _o["onExcessProperty"] = onExcessProperty;
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   if (fingerprint !== undefined) _o["fingerprint"] = fingerprint;
  #|   if (dictionary !== undefined) _o["dictionary"] = dictionary;
  #|   if (maxFrameSize !== undefined) _o["maxFrameSize"] = maxFrameSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_parser(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> Parser = "parser"

///|
extern "js" fn ffi_opts_schema_binary_options_3(
  errors : @ffi.Js,
  on_excess_property : @ffi.Js,
  disable_checks : @ffi.Js,
  concurrency : @ffi.Js,
  report_input : @ffi.Js,
  fingerprint : @ffi.Js,
  dictionary : @ffi.Js,
) -> @ffi.Js =
  #| (errors, onExcessProperty, disableChecks, concurrency, reportInput, fingerprint, dictionary) => {
  #|   const _o = {};
  #|   if (errors !== undefined) _o["errors"] = errors;
  #|   if (onExcessProperty !== undefined) _o["onExcessProperty"] = onExcessProperty;
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   if (fingerprint !== undefined) _o["fingerprint"] = fingerprint;
  #|   if (dictionary !== undefined) _o["dictionary"] = dictionary;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_encoder(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> Encoder = "encoder"

///|
extern "js" fn ffi_opts_schema_binary_options_4(
  errors : @ffi.Js,
  on_excess_property : @ffi.Js,
  disable_checks : @ffi.Js,
  concurrency : @ffi.Js,
  report_input : @ffi.Js,
  fingerprint : @ffi.Js,
  input_schema : @ffi.Js,
  output_schema : @ffi.Js,
  max_frame_size : @ffi.Js,
) -> @ffi.Js =
  #| (errors, onExcessProperty, disableChecks, concurrency, reportInput, fingerprint, inputSchema, outputSchema, maxFrameSize) => {
  #|   const _o = {};
  #|   if (errors !== undefined) _o["errors"] = errors;
  #|   if (onExcessProperty !== undefined) _o["onExcessProperty"] = onExcessProperty;
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   if (fingerprint !== undefined) _o["fingerprint"] = fingerprint;
  #|   if (inputSchema !== undefined) _o["inputSchema"] = inputSchema;
  #|   if (outputSchema !== undefined) _o["outputSchema"] = outputSchema;
  #|   if (maxFrameSize !== undefined) _o["maxFrameSize"] = maxFrameSize;
  #|   return _o;
  #| }

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_duplex(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "duplex"

///|
#module("effect/encoding/SchemaBinary")
extern "js" fn ffi_schema_binary_field_id(id : Int32) -> SchemaBinaryFieldIdOut = "fieldId"

///|
extern "js" fn ffi_opts_sse_options(
  max_event_size : @ffi.Js,
  dispatch_empty_named_events : @ffi.Js,
) -> @ffi.Js =
  #| (maxEventSize, dispatchEmptyNamedEvents) => {
  #|   const _o = {};
  #|   if (maxEventSize !== undefined) _o["maxEventSize"] = maxEventSize;
  #|   if (dispatchEmptyNamedEvents !== undefined) _o["dispatchEmptyNamedEvents"] = dispatchEmptyNamedEvents;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_decode(options : @ffi.Js) -> @ffi.Js = "decode"

///|
extern "js" fn ffi_opts_sse_parse_options(
  errors : @ffi.Js,
  on_excess_property : @ffi.Js,
  disable_checks : @ffi.Js,
  concurrency : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (errors, onExcessProperty, disableChecks, concurrency, reportInput) => {
  #|   const _o = {};
  #|   if (errors !== undefined) _o["errors"] = errors;
  #|   if (onExcessProperty !== undefined) _o["onExcessProperty"] = onExcessProperty;
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_decode_schema(
  schema : @ffi.Js,
  options : @ffi.Js,
  parse_options : @ffi.Js,
) -> @ffi.Js = "decodeSchema"

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_decode_data_schema(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeDataSchema"

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_encode() -> @ffi.Js = "encode"

///|
#module("effect/encoding/Sse")
extern "js" fn ffi_sse_encode_schema(schema : @ffi.Js) -> @ffi.Js = "encodeSchema"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_is_tar_error(u : @ffi.Js) -> Bool = "isTarError"

///|
extern "js" fn ffi_opts_tar_options(
  mode : @ffi.Js,
  uid : @ffi.Js,
  gid : @ffi.Js,
  uname : @ffi.Js,
  gname : @ffi.Js,
  mtime : @ffi.Js,
  pax : @ffi.Js,
) -> @ffi.Js =
  #| (mode, uid, gid, uname, gname, mtime, pax) => {
  #|   const _o = {};
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (uid !== undefined) _o["uid"] = uid;
  #|   if (gid !== undefined) _o["gid"] = gid;
  #|   if (uname !== undefined) _o["uname"] = uname;
  #|   if (gname !== undefined) _o["gname"] = gname;
  #|   if (mtime !== undefined) _o["mtime"] = mtime;
  #|   if (pax !== undefined) _o["pax"] = pax;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_gen_date_from_ms(ms : Double) -> @ffi.Js =
  #| (ms) => new Date(ms)

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_file(
  path : String,
  content : String,
  options : @ffi.Js,
) -> Entry = "file"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_file_stream(
  path : String,
  size : Double,
  body : @ffi.Js,
  options : @ffi.Js,
) -> Entry = "fileStream"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_directory(path : String, options : @ffi.Js) -> Entry = "directory"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_symlink(
  path : String,
  target : String,
  options : @ffi.Js,
) -> Entry = "symlink"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_hardlink(
  path : String,
  target : String,
  options : @ffi.Js,
) -> Entry = "hardlink"

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_decode() -> @ffi.Js = "decode"

///|
extern "js" fn ffi_opts_tar_options_2(omit_end_of_archive : @ffi.Js) -> @ffi.Js =
  #| (omitEndOfArchive) => {
  #|   const _o = {};
  #|   if (omitEndOfArchive !== undefined) _o["omitEndOfArchive"] = omitEndOfArchive;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Tar")
extern "js" fn ffi_tar_encode(options : @ffi.Js) -> @ffi.Js = "encode"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_is_xml_error(u : @ffi.Js) -> Bool = "isXmlError"

///|
extern "js" fn ffi_opts_xml_options(
  max_token_size : @ffi.Js,
  max_depth : @ffi.Js,
  positions : @ffi.Js,
  namespaces : @ffi.Js,
) -> @ffi.Js =
  #| (maxTokenSize, maxDepth, positions, namespaces) => {
  #|   const _o = {};
  #|   if (maxTokenSize !== undefined) _o["maxTokenSize"] = maxTokenSize;
  #|   if (maxDepth !== undefined) _o["maxDepth"] = maxDepth;
  #|   if (positions !== undefined) _o["positions"] = positions;
  #|   if (namespaces !== undefined) _o["namespaces"] = namespaces;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_decode_string(options : @ffi.Js) -> @ffi.Js = "decodeString"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_decode(options : @ffi.Js) -> @ffi.Js = "decode"

///|
extern "js" fn ffi_opts_xml_options_2(max_element_size : @ffi.Js) -> @ffi.Js =
  #| (maxElementSize) => {
  #|   const _o = {};
  #|   if (maxElementSize !== undefined) _o["maxElementSize"] = maxElementSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_elements(path : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "elements"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_encode_string() -> @ffi.Js = "encodeString"

///|
#module("effect/encoding/Xml")
extern "js" fn ffi_xml_to_events(element : Element) -> @ffi.Js = "toEvents"

///|
#module("effect/encoding/Yaml")
extern "js" fn ffi_yaml_parse_all(input : String) -> @ffi.Js = "parseAll"

///|
extern "js" fn ffi_opts_yaml_options(indent : @ffi.Js) -> @ffi.Js =
  #| (indent) => {
  #|   const _o = {};
  #|   if (indent !== undefined) _o["indent"] = indent;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Yaml")
extern "js" fn ffi_yaml_stringify(
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "stringify"

///|
#module("effect/encoding/Yaml")
extern "js" fn ffi_yaml_stringify_all(
  values : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "stringifyAll"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_is_zip_error(u : @ffi.Js) -> Bool = "isZipError"

///|
extern "js" fn ffi_opts_zip_options(
  method_ : @ffi.Js,
  mtime : @ffi.Js,
  mode : @ffi.Js,
) -> @ffi.Js =
  #| (opt_method, mtime, mode) => {
  #|   const _o = {};
  #|   if (opt_method !== undefined) _o["method"] = opt_method;
  #|   if (mtime !== undefined) _o["mtime"] = mtime;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_file(
  path : String,
  content : String,
  options : @ffi.Js,
) -> ContentEntry = "file"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_file_stream(
  path : String,
  body : @ffi.Js,
  options : @ffi.Js,
) -> Entry = "fileStream"

///|
extern "js" fn ffi_opts_zip_options_2(
  mtime : @ffi.Js,
  mode : @ffi.Js,
) -> @ffi.Js =
  #| (mtime, mode) => {
  #|   const _o = {};
  #|   if (mtime !== undefined) _o["mtime"] = mtime;
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_directory(
  path : String,
  options : @ffi.Js,
) -> ContentEntry = "directory"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_decode() -> @ffi.Js = "decode"

///|
#module("effect/encoding/Zip")
extern "js" fn ffi_zip_encode() -> @ffi.Js = "encode"

///|
extern "js" fn ffi_get_content_entry_content(self_ : ContentEntry) -> Bytes =
  #| (self_) => self_.content
