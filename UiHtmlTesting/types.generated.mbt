// Generated auxiliary types and named string-union enums by scripts/gen-ui.mjs for UiHtmlTesting. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type Case

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type Element

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type HtmlPlay

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type Locator

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type Members

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type Node

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type PickOptions

///|
/// Read the `accept` field of `PickOptions`.
///
/// - **Upstream**: `effect/ui/html/HtmlFiles.PickOptions.accept`
/// - **TS Signature**: `accept?: readonly string[] | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlFiles#PickOptions
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlFiles.ts#L141
pub fn PickOptions::accept(self : PickOptions) -> Array[String]? {
  let _jo0 = ffi_get_pick_options_accept(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(
      {
        let _ja1 : FixedArray[String] = _jo0.cast()
        Array::from_fixed_array(_ja1)
      },
    )
  }
}

///|
/// Read the `multiple` field of `PickOptions`.
///
/// - **Upstream**: `effect/ui/html/HtmlFiles.PickOptions.multiple`
/// - **TS Signature**: `multiple?: boolean | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlFiles#PickOptions
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlFiles.ts#L142
pub fn PickOptions::multiple(self : PickOptions) -> Bool? {
  let _jb0 = ffi_get_pick_options_multiple(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `capture` field of `PickOptions`.
///
/// - **Upstream**: `effect/ui/html/HtmlFiles.PickOptions.capture`
/// - **TS Signature**: `capture?: "environment" | "user" | undefined`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/HtmlFiles#PickOptions
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/HtmlFiles.ts#L143
pub fn PickOptions::capture(self : PickOptions) -> String? {
  let _jo0 = ffi_get_pick_options_capture(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type PropsInput

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type Ssr

///|
/// Read the `html` field of `Ssr`.
///
/// - **Upstream**: `effect/ui/html/testing/Ssr.Ssr.html`
/// - **TS Signature**: `html: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/testing/Ssr#Ssr
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/testing/Ssr.ts#L103
pub fn Ssr::html(self : Ssr) -> String {
  ffi_get_ssr_html(self)
}

///|
/// Read the `document` field of `Ssr`.
///
/// - **Upstream**: `effect/ui/html/testing/Ssr.Ssr.document`
/// - **TS Signature**: `document: Document`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/testing/Ssr#Ssr
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/testing/Ssr.ts#L107
pub fn Ssr::document(self : Ssr) -> @UiHtml.DomDocument {
  ffi_get_ssr_document(self).cast()
}

///|
/// Read the `container` field of `Ssr`.
///
/// - **Upstream**: `effect/ui/html/testing/Ssr.Ssr.container`
/// - **TS Signature**: `container: Element`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/testing/Ssr#Ssr
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/testing/Ssr.ts#L108
pub fn Ssr::container(self : Ssr) -> Element {
  ffi_get_ssr_container(self)
}

///|
/// Read the `adopted` field of `Ssr`.
///
/// - **Upstream**: `effect/ui/html/testing/Ssr.Ssr.adopted`
/// - **TS Signature**: `adopted: readonly string[]`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/html/testing/Ssr#Ssr
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/html/testing/Ssr.ts#L110
pub fn Ssr::adopted(self : Ssr) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_ssr_adopted(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type TestAnimationFramesMakeOut

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type TestElement

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type TestFilesMakeOut

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type TestGlobalEventsMakeOut

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type TestGlobalEventsPayload

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type TestHtmlHostMakeOut

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type TestHtmlHostOverrides

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type TestImagesMakeOut

///|
/// - **Extension**: Generated opaque handle for `UiHtmlTesting`.
#external
pub type TestMediaQueriesMakeOut
