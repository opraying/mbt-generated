// Generated auxiliary types and named string-union enums by scripts/gen-ui.mjs for Ui. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Args

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Child

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Command

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type CommandF

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type CommandSelf

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type CommandSpan

///|
/// Construct a `CommandSpan` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `CommandSpan`.
pub fn CommandSpan::make(
  trace_id~ : String,
  span_id~ : String,
  sampled~ : Bool,
) -> CommandSpan {
  ffi_make_command_span(@ffi.js(trace_id), @ffi.js(span_id), @ffi.js(sampled)).cast()
}

///|
/// Construct a `CommandSpan` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn CommandSpan::from_json(json : Json) -> CommandSpan {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type ComponentLoad

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type ComponentOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Conflict

///|
/// Read the `_tag` field of `Conflict`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/Head.conflict` (`_tag: "HeadConflict"`).
pub fn Conflict::tag(self : Conflict) -> String {
  ffi_get_conflict_tag(self)
}

///|
/// Read the `message` field of `Conflict`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/Head.conflict` (`message: string`).
pub fn Conflict::message(self : Conflict) -> String {
  ffi_get_conflict_message(self)
}

///|
/// Read the `slot` field of `Conflict`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/Head.conflict` (`slot: string`).
pub fn Conflict::slot(self : Conflict) -> String {
  ffi_get_conflict_slot(self)
}

///|
/// Read the `paths` field of `Conflict`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/Head.conflict` (`paths: readonly string[]`).
pub fn Conflict::paths(self : Conflict) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_conflict_paths(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Define

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Deps

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Element

///|
/// Read the `_tag` field of `Element`.
///
/// - **Upstream**: `effect/ui/View.Element._tag`
/// - **TS Signature**: `_tag: "Element"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/View#Element
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/View.ts#L82
pub fn Element::tag(self : Element) -> String {
  ffi_get_element_tag(self)
}

///|
/// Read the `elementKey` field of `Element`.
///
/// - **Upstream**: `effect/ui/View.Element.elementKey`
/// - **TS Signature**: `elementKey?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/View#Element
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/View.ts#L245
pub fn Element::element_key(self : Element) -> String? {
  let _jo0 = ffi_get_element_element_key(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `refKey` field of `Element`.
///
/// - **Upstream**: `effect/ui/View.Element.refKey`
/// - **TS Signature**: `refKey?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/View#Element
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/View.ts#L186
pub fn Element::ref_key(self : Element) -> String? {
  let _jo0 = ffi_get_element_ref_key(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type ElementBuilder

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Encoder

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Entry

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type EvolveFields

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Factory

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Generator

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Head

///|
/// Read the `title` field of `Head`.
///
/// - **Upstream**: `effect/ui/Head.Head.title`
/// - **TS Signature**: `title?: string | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/Head#Head
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/Head.ts#L178
pub fn Head::title(self : Head) -> String? {
  let _jo0 = ffi_get_head_title(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type HeadNode

///|
/// Construct a `HeadNode` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn HeadNode::from_json(json : Json) -> HeadNode {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type HelperBase

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Host

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Input

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Instance

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Issued

///|
/// Read the `name` field of `Issued`.
///
/// - **Upstream**: `effect/ui/Mount.Issued.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/Mount#Issued
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/Mount.ts#L143
pub fn Issued::name(self : Issued) -> String {
  ffi_get_issued_name(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Lazy

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Location

///|
/// Read the `url` field of `Location`.
///
/// - **Upstream**: `effect/ui/Router.Location.url`
/// - **TS Signature**: `url: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/Router#Location
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/Router.ts#L122
pub fn Location::url(self : Location) -> String {
  ffi_get_location_url(self)
}

///|
/// Read the `hash` field of `Location`.
///
/// - **Upstream**: `effect/ui/Router.Location.hash`
/// - **TS Signature**: `hash: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/Router#Location
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/Router.ts#L123
pub fn Location::hash(self : Location) -> String {
  ffi_get_location_hash(self)
}

///|
/// Read the `action` field of `Location`.
///
/// - **Upstream**: `effect/ui/Router.Location.action`
/// - **TS Signature**: `action: Action`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/Router#Location
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/Router.ts#L124
pub fn Location::action(self : Location) -> String {
  ffi_get_location_action(self)
}

///|
/// Read the `seq` field of `Location`.
///
/// - **Upstream**: `effect/ui/Router.Location.seq`
/// - **TS Signature**: `seq: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/Router#Location
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/Router.ts#L126
pub fn Location::seq(self : Location) -> Double {
  ffi_get_location_seq(self)
}

///|
/// Read the `index` field of `Location`.
///
/// - **Upstream**: `effect/ui/Router.Location.index`
/// - **TS Signature**: `index: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/Router#Location
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/Router.ts#L131
pub fn Location::index(self : Location) -> Double {
  ffi_get_location_index(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Mapped

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Members

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Memory

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Message

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type MessageLogEncodeCommandOut

///|
/// Read the `_tag` field of `MessageLogEncodeCommandOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/MessageLog.encodeCommand` (`_tag: "Effect" | "Interrupt" | "Stream"`).
pub fn MessageLogEncodeCommandOut::tag(
  self : MessageLogEncodeCommandOut,
) -> String {
  ffi_get_message_log_encode_command_out_tag(self)
}

///|
/// Read the `name` field of `MessageLogEncodeCommandOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/MessageLog.encodeCommand` (`name: string`).
pub fn MessageLogEncodeCommandOut::name(
  self : MessageLogEncodeCommandOut,
) -> String {
  ffi_get_message_log_encode_command_out_name(self)
}

///|
/// Read the `group` field of `MessageLogEncodeCommandOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/MessageLog.encodeCommand` (`group: string | null`).
pub fn MessageLogEncodeCommandOut::group(
  self : MessageLogEncodeCommandOut,
) -> String? {
  let _jo0 = ffi_get_message_log_encode_command_out_group(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `args` field of `MessageLogEncodeCommandOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/MessageLog.encodeCommand` (`args: Json`).
pub fn MessageLogEncodeCommandOut::args(
  self : MessageLogEncodeCommandOut,
) -> UiJson? {
  let _jo0 = ffi_get_message_log_encode_command_out_args(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type MessageLogEncodeSendOut

///|
/// Read the `owner` field of `MessageLogEncodeSendOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/MessageLog.encodeSend` (`owner: string`).
pub fn MessageLogEncodeSendOut::owner(self : MessageLogEncodeSendOut) -> String {
  ffi_get_message_log_encode_send_out_owner(self)
}

///|
/// Read the `message` field of `MessageLogEncodeSendOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/MessageLog.encodeSend` (`message: Json`).
pub fn MessageLogEncodeSendOut::message(
  self : MessageLogEncodeSendOut,
) -> UiJson? {
  let _jo0 = ffi_get_message_log_encode_send_out_message(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type MountOptionsHandle

///|
/// Construct a `MountOptionsHandle` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `MountOptionsHandle`.
pub fn MountOptionsHandle::make(
  paint? : (Node, View) -> Unit,
) -> MountOptionsHandle {
  ffi_make_mount_options_handle(
    match paint {
      Some(_cb) =>
        @ffi.js(fn(_fx0 : @ffi.Js, _fx1 : @ffi.Js) -> @ffi.Js {
          _cb(_fx0.cast(), _fx1.cast())
          @ffi.ffi_undefined()
        })
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type MountRun

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Navigable

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Navigation

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Node

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Patch

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Prerendered

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type PropsInput

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type QueryInfiniteServiceOut

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type QueryRun

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Redirect

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Reduce

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Root

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type RouterAttempt

///|
/// Construct a `RouterAttempt` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn RouterAttempt::from_json(json : Json) -> RouterAttempt {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type RouterF

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type RouterMemoryHistoryOut

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type RouterOnAttempt

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type RouterOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type RouterPatch

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type RouterPropsResult

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type RouterStackOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type RouterStackPropsResult

///|
/// Read the `stack` field of `RouterStackPropsResult`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/RouterStack.props` (`stack: readonly [Entry<U["Type"]>, ...Entry<U["Type"]>[]]`).
pub fn RouterStackPropsResult::stack(
  self : RouterStackPropsResult,
) -> Array[Entry] {
  let _ja0 : FixedArray[Entry] = ffi_get_router_stack_props_result_stack(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type RouteTo

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type ScreensOptions

///|
/// Construct a `ScreensOptions` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `ScreensOptions`.
pub fn ScreensOptions::make(
  entries~ : ArrayView[Entry],
  screen~ : (HelperBase, Entry) -> @Schema.Unknown,
) -> ScreensOptions {
  ffi_make_screens_options(@ffi.js(FixedArray::from_array(entries)), fn(
    _fx0,
    _fx1,
  ) {
    @ffi.js(screen(_fx0.cast(), _fx1.cast()))
  }).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type SearchPatch

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Send

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type SharedKey

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Shorthand

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Struct

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type SubscriptionAttach

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Success

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Tag

///|
/// Read the `_tag` field of `Tag`.
///
/// - **Upstream**: `effect/ui/Query.Tag._tag`
/// - **TS Signature**: `_tag: "Tag"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/Query#Tag
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/Query.ts#L1455
pub fn Tag::tag(self : Tag) -> String {
  ffi_get_tag_tag(self)
}

///|
/// Read the `name` field of `Tag`.
///
/// - **Upstream**: `effect/ui/Query.Tag.name`
/// - **TS Signature**: `name: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/Query#Tag
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/Query.ts#L1456
pub fn Tag::name(self : Tag) -> String {
  ffi_get_tag_name(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type TaggedEnum

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Title

///|
/// Read the `_tag` field of `Title`.
///
/// - **Upstream**: `effect/ui/Head.Title._tag`
/// - **TS Signature**: `_tag: "Title"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/Head#Title
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/Head.ts#L73
pub fn Title::tag(self : Title) -> String {
  ffi_get_title_tag(self)
}

///|
/// Read the `text` field of `Title`.
///
/// - **Upstream**: `effect/ui/Head.Title.text`
/// - **TS Signature**: `text: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/Head#Title
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/Head.ts#L74
pub fn Title::text(self : Title) -> String {
  ffi_get_title_text(self)
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type TitleTemplate

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Top

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Tree

///|
/// Construct a `Tree` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `Tree`.
pub fn Tree::make(
  path? : String,
  entries~ : ArrayView[@Schema.Unknown],
  children~ : ArrayView[Tree],
) -> Tree {
  ffi_make_tree(
    match path {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    @ffi.js(FixedArray::from_array(entries)),
    @ffi.js(FixedArray::from_array(children)),
  ).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type UiAny

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type UiJson

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type UiSchemaCasesByTag

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Union

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Updated

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type View

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type ViewWrapPartOut

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type VirtualizerB

///|
/// Construct a `VirtualizerB` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `VirtualizerB`.
pub fn VirtualizerB::make(
  offset~ : Double,
  height~ : Double,
  length~ : Double,
) -> VirtualizerB {
  ffi_opts_virtualizer_a(@ffi.js(offset), @ffi.js(height), @ffi.js(length)).cast()
}

///|
/// Construct a `VirtualizerB` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn VirtualizerB::from_json(json : Json) -> VirtualizerB {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type VirtualizerFreshOfOut

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type VirtualizerMessage

///|
/// Construct a `VirtualizerMessage` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn VirtualizerMessage::from_json(json : Json) -> VirtualizerMessage {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type VirtualizerModel

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type VirtualizerProps

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type VirtualizerStored

///|
/// Construct a `VirtualizerStored` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `VirtualizerStored`.
pub fn VirtualizerStored::make(
  position~ : Json,
  height~ : Double,
  at_start~ : Bool,
  at_end~ : Bool,
  overflowing~ : Bool,
  lanes~ : Double,
  gap~ : Double,
  width~ : Double,
  sizes~ : Json,
  dataset~ : String,
  epoch~ : Double,
  focused~ : Json,
  scroll~ : Json,
  offset~ : Double,
  length~ : Double,
  scrolling~ : Bool,
  announced~ : Json,
  lead~ : Double,
) -> VirtualizerStored {
  ffi_make_virtualizer_stored(
    @ffi.ffi_json_to_js(position),
    @ffi.js(height),
    @ffi.js(at_start),
    @ffi.js(at_end),
    @ffi.js(overflowing),
    @ffi.js(lanes),
    @ffi.js(gap),
    @ffi.js(width),
    @ffi.ffi_json_to_js(sizes),
    @ffi.js(dataset),
    @ffi.js(epoch),
    @ffi.ffi_json_to_js(focused),
    @ffi.ffi_json_to_js(scroll),
    @ffi.js(offset),
    @ffi.js(length),
    @ffi.js(scrolling),
    @ffi.ffi_json_to_js(announced),
    @ffi.js(lead),
  ).cast()
}

///|
/// Construct a `VirtualizerStored` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn VirtualizerStored::from_json(json : Json) -> VirtualizerStored {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type VirtualizerWaitingOfOut

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type Vocabulary

///|
/// - **Extension**: Generated opaque handle for `Ui`.
#external
pub type WireEntry
