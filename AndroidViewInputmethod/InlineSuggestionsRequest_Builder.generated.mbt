///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest.Builder>
/// java: android.view.inputmethod.InlineSuggestionsRequest$Builder
pub struct InlineSuggestionsRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionsRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionsRequest_Builder with fn from_jobject(
  obj,
) {
  InlineSuggestionsRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for InlineSuggestionsRequest_Builder with fn static_class_name() {
  Some(b"android/view/inputmethod/InlineSuggestionsRequest$Builder")
}

///|
pub impl Eq for InlineSuggestionsRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InlineSuggestionsRequest_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InlineSuggestionsRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InlineSuggestionsRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InlineSuggestionsRequest_Builder with Eq::{equal, not_equal}

///|
pub extend InlineSuggestionsRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend InlineSuggestionsRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for InlineSuggestionsRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InlineSuggestionsRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InlineSuggestionsRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsInlineSuggestionsRequest_Builder {
  fn as_inline_suggestions_request_builder(Self) -> InlineSuggestionsRequest_Builder
}

///|
pub impl IsInlineSuggestionsRequest_Builder for InlineSuggestionsRequest_Builder with fn as_inline_suggestions_request_builder(
  self,
) {
  self
}

///|
pub extend InlineSuggestionsRequest_Builder with IsInlineSuggestionsRequest_Builder::{
  as_inline_suggestions_request_builder,
}

///|
pub impl @JavaLang.IsObject for InlineSuggestionsRequest_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InlineSuggestionsRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_inline_suggestions_request_builder__add_inline_presentation_specs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest$Builder", b"addInlinePresentationSpecs",
  b"(Landroid/widget/inline/InlinePresentationSpec;)Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest.Builder#addInlinePresentationSpecs(android.widget.inline.InlinePresentationSpec)>
pub fn[T : @AndroidWidgetInline.IsInlinePresentationSpec] InlineSuggestionsRequest_Builder::add_inline_presentation_specs(
  self : InlineSuggestionsRequest_Builder,
  value : T,
) -> InlineSuggestionsRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request_builder__add_inline_presentation_specs.invoke_obj_obj(
    self.0,
    value.as_inline_presentation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InlineSuggestionsRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InlineSuggestionsRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsRequest_Builder::add_inline_presentation_specs_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest$Builder", b"build", b"()Landroid/view/inputmethod/InlineSuggestionsRequest;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest.Builder#build()>
pub fn InlineSuggestionsRequest_Builder::build(
  self : InlineSuggestionsRequest_Builder,
) -> InlineSuggestionsRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      InlineSuggestionsRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InlineSuggestionsRequest::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsRequest_Builder::build_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest$Builder", b"<init>", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/widget/inline/InlinePresentationSpec;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest.Builder#Builder(java.util.List)>
pub fn[T : @JavaUtil.IsList] InlineSuggestionsRequest_Builder::new(
  inline_presentation_specs : T,
) -> InlineSuggestionsRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_inline_suggestions_request_builder__new.invoke_new_obj(
    inline_presentation_specs.as_list().as_jobject(),
  )
  match made {
    Some(obj) => InlineSuggestionsRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InlineSuggestionsRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn InlineSuggestionsRequest_Builder::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request_builder__set_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest$Builder", b"setExtras", b"(Landroid/os/Bundle;)Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest.Builder#setExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] InlineSuggestionsRequest_Builder::set_extras(
  self : InlineSuggestionsRequest_Builder,
  value : T,
) -> InlineSuggestionsRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request_builder__set_extras.invoke_obj_obj(
    self.0,
    value.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InlineSuggestionsRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InlineSuggestionsRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsRequest_Builder::set_extras_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request_builder__set_inline_presentation_specs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest$Builder", b"setInlinePresentationSpecs",
  b"(Ljava/util/List;)Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/widget/inline/InlinePresentationSpec;>;)Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest.Builder#setInlinePresentationSpecs(java.util.List)>
pub fn[T : @JavaUtil.IsList] InlineSuggestionsRequest_Builder::set_inline_presentation_specs(
  self : InlineSuggestionsRequest_Builder,
  value : T,
) -> InlineSuggestionsRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request_builder__set_inline_presentation_specs.invoke_obj_obj(
    self.0,
    value.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InlineSuggestionsRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InlineSuggestionsRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsRequest_Builder::set_inline_presentation_specs_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request_builder__set_inline_tooltip_presentation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest$Builder", b"setInlineTooltipPresentationSpec",
  b"(Landroid/widget/inline/InlinePresentationSpec;)Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest.Builder#setInlineTooltipPresentationSpec(android.widget.inline.InlinePresentationSpec)>
pub fn[T : @AndroidWidgetInline.IsInlinePresentationSpec] InlineSuggestionsRequest_Builder::set_inline_tooltip_presentation_spec(
  self : InlineSuggestionsRequest_Builder,
  value : T,
) -> InlineSuggestionsRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_inline_suggestions_request_builder__set_inline_tooltip_presentation_spec.invoke_obj_obj(
    self.0,
    value.as_inline_presentation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InlineSuggestionsRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InlineSuggestionsRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsRequest_Builder::set_inline_tooltip_presentation_spec_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_inline_suggestions_request_builder__set_max_suggestion_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest$Builder", b"setMaxSuggestionCount",
  b"(I)Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest.Builder#setMaxSuggestionCount(int)>
pub fn InlineSuggestionsRequest_Builder::set_max_suggestion_count(
  self : InlineSuggestionsRequest_Builder,
  value : Int32,
) -> InlineSuggestionsRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request_builder__set_max_suggestion_count.invoke_obj_i32(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InlineSuggestionsRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InlineSuggestionsRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsRequest_Builder::set_max_suggestion_count_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_inline_suggestions_request_builder__set_supported_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InlineSuggestionsRequest$Builder", b"setSupportedLocales",
  b"(Landroid/os/LocaleList;)Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InlineSuggestionsRequest.Builder#setSupportedLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] InlineSuggestionsRequest_Builder::set_supported_locales(
  self : InlineSuggestionsRequest_Builder,
  value : T,
) -> InlineSuggestionsRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_inline_suggestions_request_builder__set_supported_locales.invoke_obj_obj(
    self.0,
    value.as_locale_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      InlineSuggestionsRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InlineSuggestionsRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn InlineSuggestionsRequest_Builder::set_supported_locales_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] InlineSuggestionsRequest_Builder::cast(
  obj : T,
) -> InlineSuggestionsRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
