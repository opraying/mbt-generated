// Generated FFI declarations by scripts/gen-agent.mjs for AgentPrReview. Do not edit.

///|
#module("@yielded/agent-pr-review/review")
extern "js" fn ffi_review_is_commentable_line(
  patch : String,
  line : Double,
) -> Bool = "isCommentableLine"

///|
#module("@yielded/agent-pr-review/review")
extern "js" fn ffi_review_make_reviewer(
  options : ReviewerOptions,
) -> ReviewMakeReviewerOut = "makeReviewer"

///|
extern "js" fn ffi_opts_review_repository_input(
  source : @ffi.Js,
  path : @ffi.Js,
  revision : @ffi.Js,
  start_line : @ffi.Js,
  line_count : @ffi.Js,
) -> @ffi.Js =
  #| (source, path, revision, startLine, lineCount) => {
  #|   const _o = {};
  #|   if (source !== undefined) _o["source"] = source;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (revision !== undefined) _o["revision"] = revision;
  #|   if (startLine !== undefined) _o["startLine"] = startLine;
  #|   if (lineCount !== undefined) _o["lineCount"] = lineCount;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_review_repository_read_file(
  self_ : ReviewRepository,
  input : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input) => self_.readFile(input)

///|
extern "js" fn ffi_opts_review_repository_input_2(
  source : @ffi.Js,
  query : @ffi.Js,
  revision : @ffi.Js,
) -> @ffi.Js =
  #| (source, query, revision) => {
  #|   const _o = {};
  #|   if (source !== undefined) _o["source"] = source;
  #|   if (query !== undefined) _o["query"] = query;
  #|   if (revision !== undefined) _o["revision"] = revision;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_review_repository_find_files(
  self_ : ReviewRepository,
  input : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input) => self_.findFiles(input)

///|
extern "js" fn ffi_opts_review_repository_input_3(
  source : @ffi.Js,
  query : @ffi.Js,
  path : @ffi.Js,
  revision : @ffi.Js,
  cursor : @ffi.Js,
) -> @ffi.Js =
  #| (source, query, path, revision, cursor) => {
  #|   const _o = {};
  #|   if (source !== undefined) _o["source"] = source;
  #|   if (query !== undefined) _o["query"] = query;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (revision !== undefined) _o["revision"] = revision;
  #|   if (cursor !== undefined) _o["cursor"] = cursor;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_review_repository_search_code(
  self_ : ReviewRepository,
  input : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input) => self_.searchCode(input)

///|
extern "js" fn ffi_get_review_file_list_paths(
  self_ : ReviewFileList,
) -> @ffi.Js =
  #| (self_) => self_.paths

///|
extern "js" fn ffi_get_review_file_list_truncated(
  self_ : ReviewFileList,
) -> @ffi.Js =
  #| (self_) => self_.truncated

///|
extern "js" fn ffi_get_review_search_result_next_cursor(
  self_ : ReviewSearchResult,
) -> @ffi.Js =
  #| (self_) => self_.nextCursor

///|
extern "js" fn ffi_get_review_search_result_truncated(
  self_ : ReviewSearchResult,
) -> @ffi.Js =
  #| (self_) => self_.truncated

///|
extern "js" fn ffi_get_review_search_result_unreadable_paths(
  self_ : ReviewSearchResult,
) -> @ffi.Js =
  #| (self_) => self_.unreadablePaths

///|
extern "js" fn ffi_get_review_source_source(self_ : ReviewSource) -> @ffi.Js =
  #| (self_) => self_.source

///|
extern "js" fn ffi_get_review_source_path(self_ : ReviewSource) -> String =
  #| (self_) => self_.path

///|
extern "js" fn ffi_get_review_source_revision(self_ : ReviewSource) -> String =
  #| (self_) => self_.revision

///|
extern "js" fn ffi_get_review_source_start_line(self_ : ReviewSource) -> Double =
  #| (self_) => self_.startLine

///|
extern "js" fn ffi_get_review_source_total_lines(
  self_ : ReviewSource,
) -> Double =
  #| (self_) => self_.totalLines

///|
extern "js" fn ffi_get_review_source_content(self_ : ReviewSource) -> String =
  #| (self_) => self_.content
