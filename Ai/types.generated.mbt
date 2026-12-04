// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for Ai. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type Agent

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type AgUiFromStreamPartsElem

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type AgUiInput

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type AgUiSelf

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type AgUiServerAgentHandlerResult

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type AgUiServerOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type AgUiServerRun

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type AgUiServerT0

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type AgUiWithRunLifecycleElem

///|
/// Combined services provided by `effect/ai/Model`.
///
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type AiModel

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type AnyPart

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type DecideOptions

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type DecideResponse

///|
/// Read the `id` field of `DecideResponse`.
///
/// - **Upstream**: `effect/ai/DecisionModel.DecideResponse.id`
/// - **TS Signature**: `id?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/DecisionModel#DecideResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/DecisionModel.ts#L136
pub fn DecideResponse::id(self : DecideResponse) -> String? {
  let _jo0 = ffi_get_decide_response_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `modelId` field of `DecideResponse`.
///
/// - **Upstream**: `effect/ai/DecisionModel.DecideResponse.modelId`
/// - **TS Signature**: `modelId?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/DecisionModel#DecideResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/DecisionModel.ts#L143
pub fn DecideResponse::model_id(self : DecideResponse) -> String? {
  let _jo0 = ffi_get_decide_response_model_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type DecideSettledResponse

///|
/// Read the `id` field of `DecideSettledResponse`.
///
/// - **Upstream**: `effect/ai/DecisionModel.DecideSettledResponse.id`
/// - **TS Signature**: `id?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/DecisionModel#DecideSettledResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/DecisionModel.ts#L136
pub fn DecideSettledResponse::id(self : DecideSettledResponse) -> String? {
  let _jo0 = ffi_get_decide_settled_response_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `modelId` field of `DecideSettledResponse`.
///
/// - **Upstream**: `effect/ai/DecisionModel.DecideSettledResponse.modelId`
/// - **TS Signature**: `modelId?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/DecisionModel#DecideSettledResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/DecisionModel.ts#L143
pub fn DecideSettledResponse::model_id(self : DecideSettledResponse) -> String? {
  let _jo0 = ffi_get_decide_settled_response_model_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type DecisionModelParams

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type Definition

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type Dynamic

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type FilePart

///|
/// Read the `mediaType` field of `FilePart`.
///
/// - **Upstream**: `effect/ai/Prompt.FilePart.mediaType`
/// - **TS Signature**: `mediaType: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#FilePart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L440
pub fn FilePart::media_type(self : FilePart) -> String {
  ffi_get_file_part_media_type(self)
}

///|
/// Read the `fileName` field of `FilePart`.
///
/// - **Upstream**: `effect/ai/Prompt.FilePart.fileName`
/// - **TS Signature**: `fileName?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#FilePart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L444
pub fn FilePart::file_name(self : FilePart) -> String? {
  let _jo0 = ffi_get_file_part_file_name(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `type` field of `FilePart`.
///
/// - **Upstream**: `effect/ai/Prompt.FilePart.type`
/// - **TS Signature**: `type: "file"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#FilePart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L127
pub fn FilePart::type_(self : FilePart) -> String {
  ffi_get_file_part_type_(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type HttpApiEndpoint

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type IdGeneratorMakeResult

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type JsonSchema

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type LanguageModelDefaultCodecTransformerOut

///|
/// Read the `codec` field of `LanguageModelDefaultCodecTransformerOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ai/LanguageModel.defaultCodecTransformer` (`codec: ConstraintCodec<T, unknown, RD, RE>`).
pub fn LanguageModelDefaultCodecTransformerOut::codec(
  self : LanguageModelDefaultCodecTransformerOut,
) -> @Schema.Schema[@Schema.Unknown, @Schema.Unknown] {
  ffi_get_language_model_default_codec_transformer_out_codec(self).cast()
}

///|
/// Read the `jsonSchema` field of `LanguageModelDefaultCodecTransformerOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ai/LanguageModel.defaultCodecTransformer` (`jsonSchema: JsonSchema`).
pub fn LanguageModelDefaultCodecTransformerOut::json_schema(
  self : LanguageModelDefaultCodecTransformerOut,
) -> JsonSchema {
  ffi_get_language_model_default_codec_transformer_out_json_schema(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type Message

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type MessageConstructorParams

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type Persisted

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type PromptMakeMessageOut

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type PromptMakePartOut

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type PromptParams

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type Provider

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type ProviderResponse

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type Provides

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type ReasoningPart

///|
/// Read the `text` field of `ReasoningPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ReasoningPart.text`
/// - **TS Signature**: `text: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ReasoningPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L251
pub fn ReasoningPart::text(self : ReasoningPart) -> String {
  ffi_get_reasoning_part_text(self)
}

///|
/// Read the `type` field of `ReasoningPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ReasoningPart.type`
/// - **TS Signature**: `type: "reasoning"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ReasoningPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L127
pub fn ReasoningPart::type_(self : ReasoningPart) -> String {
  ffi_get_reasoning_part_type_(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type Requires

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type SegmentUpdate

///|
/// Read the `_tag` field of `SegmentUpdate`.
///
/// - **Upstream**: `effect/ai/TranscriptionModel.SegmentUpdate._tag`
/// - **TS Signature**: `_tag: "SegmentUpdate"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/TranscriptionModel#SegmentUpdate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/TranscriptionModel.ts#L260
pub fn SegmentUpdate::tag(self : SegmentUpdate) -> String {
  ffi_get_segment_update_tag(self)
}

///|
/// Read the `id` field of `SegmentUpdate`.
///
/// - **Upstream**: `effect/ai/TranscriptionModel.SegmentUpdate.id`
/// - **TS Signature**: `id: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/TranscriptionModel#SegmentUpdate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/TranscriptionModel.ts#L261
pub fn SegmentUpdate::id(self : SegmentUpdate) -> String {
  ffi_get_segment_update_id(self)
}

///|
/// Read the `text` field of `SegmentUpdate`.
///
/// - **Upstream**: `effect/ai/TranscriptionModel.SegmentUpdate.text`
/// - **TS Signature**: `text: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/TranscriptionModel#SegmentUpdate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/TranscriptionModel.ts#L124
pub fn SegmentUpdate::text(self : SegmentUpdate) -> String {
  ffi_get_segment_update_text(self)
}

///|
/// Read the `final` field of `SegmentUpdate`.
///
/// - **Upstream**: `effect/ai/TranscriptionModel.SegmentUpdate.final`
/// - **TS Signature**: `final: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/TranscriptionModel#SegmentUpdate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/TranscriptionModel.ts#L263
pub fn SegmentUpdate::final_(self : SegmentUpdate) -> Bool {
  @ffi.ffi_to_bool(ffi_get_segment_update_final_(self))
}

///|
/// Read the `start` field of `SegmentUpdate`.
///
/// - **Upstream**: `effect/ai/TranscriptionModel.SegmentUpdate.start`
/// - **TS Signature**: `start?: Duration | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/TranscriptionModel#SegmentUpdate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/TranscriptionModel.ts#L125
pub fn SegmentUpdate::start(self : SegmentUpdate) -> @Effect.Duration? {
  let _jo0 = ffi_get_segment_update_start(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `end` field of `SegmentUpdate`.
///
/// - **Upstream**: `effect/ai/TranscriptionModel.SegmentUpdate.end`
/// - **TS Signature**: `end?: Duration | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/TranscriptionModel#SegmentUpdate
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/TranscriptionModel.ts#L126
pub fn SegmentUpdate::end(self : SegmentUpdate) -> @Effect.Duration? {
  let _jo0 = ffi_get_segment_update_end(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type Service

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type Skill

///|
/// Read the `instructions` field of `Skill`.
///
/// - **Upstream**: `effect/ai/Skill.Skill.instructions`
/// - **TS Signature**: `instructions: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Skill#Skill
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Skill.ts
pub fn Skill::instructions(self : Skill) -> String {
  ffi_get_skill_instructions(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type SkillToFilesOut

///|
/// Read the `SKILL.md` field of `SkillToFilesOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ai/Skill.toFiles` (`SKILL.md: string`).
pub fn SkillToFilesOut::skill_md(self : SkillToFilesOut) -> String {
  ffi_get_skill_to_files_out_skill_md(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type TelemetryAddSpanAttributesOut

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type ToolApprovalRequestPart

///|
/// Read the `approvalId` field of `ToolApprovalRequestPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolApprovalRequestPart.approvalId`
/// - **TS Signature**: `approvalId: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolApprovalRequestPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L940
pub fn ToolApprovalRequestPart::approval_id(
  self : ToolApprovalRequestPart,
) -> String {
  ffi_get_tool_approval_request_part_approval_id(self)
}

///|
/// Read the `toolCallId` field of `ToolApprovalRequestPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolApprovalRequestPart.toolCallId`
/// - **TS Signature**: `toolCallId: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolApprovalRequestPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L1063
pub fn ToolApprovalRequestPart::tool_call_id(
  self : ToolApprovalRequestPart,
) -> String {
  ffi_get_tool_approval_request_part_tool_call_id(self)
}

///|
/// Read the `type` field of `ToolApprovalRequestPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolApprovalRequestPart.type`
/// - **TS Signature**: `type: "tool-approval-request"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolApprovalRequestPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L127
pub fn ToolApprovalRequestPart::type_(self : ToolApprovalRequestPart) -> String {
  ffi_get_tool_approval_request_part_type_(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type ToolApprovalResponsePart

///|
/// Read the `approvalId` field of `ToolApprovalResponsePart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolApprovalResponsePart.approvalId`
/// - **TS Signature**: `approvalId: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolApprovalResponsePart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L940
pub fn ToolApprovalResponsePart::approval_id(
  self : ToolApprovalResponsePart,
) -> String {
  ffi_get_tool_approval_response_part_approval_id(self)
}

///|
/// Read the `approved` field of `ToolApprovalResponsePart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolApprovalResponsePart.approved`
/// - **TS Signature**: `approved: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolApprovalResponsePart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L944
pub fn ToolApprovalResponsePart::approved(
  self : ToolApprovalResponsePart,
) -> Bool {
  @ffi.ffi_to_bool(ffi_get_tool_approval_response_part_approved(self))
}

///|
/// Read the `reason` field of `ToolApprovalResponsePart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolApprovalResponsePart.reason`
/// - **TS Signature**: `reason?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolApprovalResponsePart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L948
pub fn ToolApprovalResponsePart::reason(
  self : ToolApprovalResponsePart,
) -> String? {
  let _jo0 = ffi_get_tool_approval_response_part_reason(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `type` field of `ToolApprovalResponsePart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolApprovalResponsePart.type`
/// - **TS Signature**: `type: "tool-approval-response"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolApprovalResponsePart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L127
pub fn ToolApprovalResponsePart::type_(
  self : ToolApprovalResponsePart,
) -> String {
  ffi_get_tool_approval_response_part_type_(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type ToolCallPart

///|
/// Read the `id` field of `ToolCallPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolCallPart.id`
/// - **TS Signature**: `id: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolCallPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L603
pub fn ToolCallPart::id(self : ToolCallPart) -> String {
  ffi_get_tool_call_part_id(self)
}

///|
/// Read the `name` field of `ToolCallPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolCallPart.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolCallPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L607
pub fn ToolCallPart::name(self : ToolCallPart) -> String {
  ffi_get_tool_call_part_name(self)
}

///|
/// Read the `providerExecuted` field of `ToolCallPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolCallPart.providerExecuted`
/// - **TS Signature**: `providerExecuted: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolCallPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L615
pub fn ToolCallPart::provider_executed(self : ToolCallPart) -> Bool {
  @ffi.ffi_to_bool(ffi_get_tool_call_part_provider_executed(self))
}

///|
/// Read the `type` field of `ToolCallPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolCallPart.type`
/// - **TS Signature**: `type: "tool-call"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolCallPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L127
pub fn ToolCallPart::type_(self : ToolCallPart) -> String {
  ffi_get_tool_call_part_type_(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type ToolMessage

///|
/// Read the `role` field of `ToolMessage`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolMessage.role`
/// - **TS Signature**: `role: "tool"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolMessage
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L1191
pub fn ToolMessage::role(self : ToolMessage) -> String {
  ffi_get_tool_message_role(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type ToolModelOutputPart

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type ToolOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type ToolProviderDefinedOut

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type ToolResultPart

///|
/// Read the `id` field of `ToolResultPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolResultPart.id`
/// - **TS Signature**: `id: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolResultPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L603
pub fn ToolResultPart::id(self : ToolResultPart) -> String {
  ffi_get_tool_result_part_id(self)
}

///|
/// Read the `name` field of `ToolResultPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolResultPart.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolResultPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L607
pub fn ToolResultPart::name(self : ToolResultPart) -> String {
  ffi_get_tool_result_part_name(self)
}

///|
/// Read the `isFailure` field of `ToolResultPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolResultPart.isFailure`
/// - **TS Signature**: `isFailure: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolResultPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L789
pub fn ToolResultPart::is_failure(self : ToolResultPart) -> Bool {
  @ffi.ffi_to_bool(ffi_get_tool_result_part_is_failure(self))
}

///|
/// Read the `modelOutput` field of `ToolResultPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolResultPart.modelOutput`
/// - **TS Signature**: `modelOutput?: readonly ToolModelOutputPart[] | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolResultPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L799
pub fn ToolResultPart::model_output(
  self : ToolResultPart,
) -> Array[ToolModelOutputPart]? {
  let _jo0 = ffi_get_tool_result_part_model_output(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(
      {
        let _ja1 : FixedArray[ToolModelOutputPart] = _jo0.cast()
        Array::from_fixed_array(_ja1)
      },
    )
  }
}

///|
/// Read the `providerExecuted` field of `ToolResultPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolResultPart.providerExecuted`
/// - **TS Signature**: `providerExecuted: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolResultPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L615
pub fn ToolResultPart::provider_executed(self : ToolResultPart) -> Bool {
  @ffi.ffi_to_bool(ffi_get_tool_result_part_provider_executed(self))
}

///|
/// Read the `type` field of `ToolResultPart`.
///
/// - **Upstream**: `effect/ai/Prompt.ToolResultPart.type`
/// - **TS Signature**: `type: "tool-result"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/Prompt#ToolResultPart
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/Prompt.ts#L127
pub fn ToolResultPart::type_(self : ToolResultPart) -> String {
  ffi_get_tool_result_part_type_(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type TranscribeOptions

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type TranscribeResponse

///|
/// Read the `text` field of `TranscribeResponse`.
///
/// - **Upstream**: `effect/ai/TranscriptionModel.TranscribeResponse.text`
/// - **TS Signature**: `text: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/TranscriptionModel#TranscribeResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/TranscriptionModel.ts#L124
pub fn TranscribeResponse::text(self : TranscribeResponse) -> String {
  ffi_get_transcribe_response_text(self)
}

///|
/// Read the `language` field of `TranscribeResponse`.
///
/// - **Upstream**: `effect/ai/TranscriptionModel.TranscribeResponse.language`
/// - **TS Signature**: `language?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/TranscriptionModel#TranscribeResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/TranscriptionModel.ts#L112
pub fn TranscribeResponse::language(self : TranscribeResponse) -> String? {
  let _jo0 = ffi_get_transcribe_response_language(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `duration` field of `TranscribeResponse`.
///
/// - **Upstream**: `effect/ai/TranscriptionModel.TranscribeResponse.duration`
/// - **TS Signature**: `duration?: Duration | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ai/TranscriptionModel#TranscribeResponse
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ai/TranscriptionModel.ts#L159
pub fn TranscribeResponse::duration(
  self : TranscribeResponse,
) -> @Effect.Duration? {
  let _jo0 = ffi_get_transcribe_response_duration(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type TranscriptionModelOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type TranscriptionModelParams

///|
/// Construct a `TranscriptionModelParams` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `TranscriptionModelParams`.
pub fn TranscriptionModelParams::make(
  transcribe~ : (TranscribeOptions) -> @Effect.Effect[
    ProviderResponse,
    AiError,
    @Effect.NoEnv,
  ],
) -> TranscriptionModelParams {
  ffi_make_transcription_model_params(fn(_fx) {
    @ffi.js(transcribe(_fx.cast()))
  }).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type TranscriptionModelTranscribeLiveBufferedElem

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type Union

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type WithHeaders

///|
/// - **Extension**: Generated opaque handle for `Ai`.
#external
pub type WorkloadIdentityMakeResult

///|
/// String-literal union `Execution` from `effect/ai/Tool`.
///
/// - **Extension**: Generated named string-union enum for `Ai`.
#derive(Eq, @debug.Debug)
pub(all) enum Execution {
  Client
  Server
}

///|
pub extend Execution with Eq::{equal, not_equal}

///|
pub extend Execution with @debug.Debug::{to_repr}

///|
pub impl Show for Execution with fn output(self, logger) {
  let s = match self {
    Client => "client"
    Server => "server"
  }
  logger.write_string(s)
}

///|
pub extend Execution with Show::{to_string, output}

///|
/// Parse an upstream string literal into `Execution`.
///
/// - **Extension**: Generated enum string parser.
pub fn Execution::from_string(s : String) -> Execution? {
  match s {
    "client" => Some(Client)
    "server" => Some(Server)
    _ => None
  }
}

///|
/// String-literal union `FailureMode` from `effect/ai/Tool`.
///
/// - **Extension**: Generated named string-union enum for `Ai`.
#derive(Eq, @debug.Debug)
pub(all) enum FailureMode {
  Error_
  Return
}

///|
pub extend FailureMode with Eq::{equal, not_equal}

///|
pub extend FailureMode with @debug.Debug::{to_repr}

///|
pub impl Show for FailureMode with fn output(self, logger) {
  let s = match self {
    Error_ => "error"
    Return => "return"
  }
  logger.write_string(s)
}

///|
pub extend FailureMode with Show::{to_string, output}

///|
/// Parse an upstream string literal into `FailureMode`.
///
/// - **Extension**: Generated enum string parser.
pub fn FailureMode::from_string(s : String) -> FailureMode? {
  match s {
    "error" => Some(Error_)
    "return" => Some(Return)
    _ => None
  }
}
