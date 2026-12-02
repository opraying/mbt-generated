// Generated auxiliary types and named string-union enums by scripts/gen-agent.mjs for AgentPrReview. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AgentPrReview`.
#external
pub type ReviewerOptions

///|
/// - **Extension**: Generated opaque handle for `AgentPrReview`.
#external
pub type ReviewFileList

///|
/// Read the `paths` field of `ReviewFileList`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-pr-review/review-repository.ReviewRepository.findFiles` (`paths: readonly string[]`).
pub fn ReviewFileList::paths(self : ReviewFileList) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_review_file_list_paths(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `truncated` field of `ReviewFileList`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-pr-review/review-repository.ReviewRepository.findFiles` (`truncated: boolean`).
pub fn ReviewFileList::truncated(self : ReviewFileList) -> Bool {
  @ffi.ffi_to_bool(ffi_get_review_file_list_truncated(self))
}

///|
/// - **Extension**: Generated opaque handle for `AgentPrReview`.
#external
pub type ReviewMakeReviewerOut

///|
/// - **Extension**: Generated opaque handle for `AgentPrReview`.
#external
pub type ReviewSearchResult

///|
/// Read the `nextCursor` field of `ReviewSearchResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-pr-review/review-repository.ReviewRepository.searchCode` (`nextCursor?: number | undefined`).
pub fn ReviewSearchResult::next_cursor(self : ReviewSearchResult) -> Double? {
  let _jo0 = ffi_get_review_search_result_next_cursor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `truncated` field of `ReviewSearchResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-pr-review/review-repository.ReviewRepository.searchCode` (`truncated: boolean`).
pub fn ReviewSearchResult::truncated(self : ReviewSearchResult) -> Bool {
  @ffi.ffi_to_bool(ffi_get_review_search_result_truncated(self))
}

///|
/// Read the `unreadablePaths` field of `ReviewSearchResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-pr-review/review-repository.ReviewRepository.searchCode` (`unreadablePaths: readonly string[]`).
pub fn ReviewSearchResult::unreadable_paths(
  self : ReviewSearchResult,
) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_review_search_result_unreadable_paths(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPrReview`.
#external
pub type ReviewSource

///|
/// Read the `source` field of `ReviewSource`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-pr-review/review-repository.ReviewRepository.readFile` (`source?: string | undefined`).
pub fn ReviewSource::source(self : ReviewSource) -> String? {
  let _jo0 = ffi_get_review_source_source(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `path` field of `ReviewSource`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-pr-review/review-repository.ReviewRepository.readFile` (`path: string`).
pub fn ReviewSource::path(self : ReviewSource) -> String {
  ffi_get_review_source_path(self)
}

///|
/// Read the `revision` field of `ReviewSource`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-pr-review/review-repository.ReviewRepository.readFile` (`revision: "base" | "head"`).
pub fn ReviewSource::revision(self : ReviewSource) -> String {
  ffi_get_review_source_revision(self)
}

///|
/// Read the `startLine` field of `ReviewSource`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-pr-review/review-repository.ReviewRepository.readFile` (`startLine: number`).
pub fn ReviewSource::start_line(self : ReviewSource) -> Double {
  ffi_get_review_source_start_line(self)
}

///|
/// Read the `totalLines` field of `ReviewSource`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-pr-review/review-repository.ReviewRepository.readFile` (`totalLines: number`).
pub fn ReviewSource::total_lines(self : ReviewSource) -> Double {
  ffi_get_review_source_total_lines(self)
}

///|
/// Read the `content` field of `ReviewSource`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-pr-review/review-repository.ReviewRepository.readFile` (`content: string`).
pub fn ReviewSource::content(self : ReviewSource) -> String {
  ffi_get_review_source_content(self)
}
