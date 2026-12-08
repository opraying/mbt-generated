///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView.Builder>
/// java: android.hardware.biometrics.PromptVerticalListContentView$Builder
pub struct PromptVerticalListContentView_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PromptVerticalListContentView_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PromptVerticalListContentView_Builder with fn from_jobject(
  obj,
) {
  PromptVerticalListContentView_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for PromptVerticalListContentView_Builder with fn static_class_name() {
  Some(b"android/hardware/biometrics/PromptVerticalListContentView$Builder")
}

///|
pub impl Eq for PromptVerticalListContentView_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PromptVerticalListContentView_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PromptVerticalListContentView_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PromptVerticalListContentView_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PromptVerticalListContentView_Builder with Eq::{equal, not_equal}

///|
pub extend PromptVerticalListContentView_Builder with Hash::{hash_combine, hash}

///|
pub extend PromptVerticalListContentView_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for PromptVerticalListContentView_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PromptVerticalListContentView_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PromptVerticalListContentView_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsPromptVerticalListContentView_Builder {
  fn as_prompt_vertical_list_content_view_builder(Self) -> PromptVerticalListContentView_Builder
}

///|
pub impl IsPromptVerticalListContentView_Builder for PromptVerticalListContentView_Builder with fn as_prompt_vertical_list_content_view_builder(
  self,
) {
  self
}

///|
pub extend PromptVerticalListContentView_Builder with IsPromptVerticalListContentView_Builder::{
  as_prompt_vertical_list_content_view_builder,
}

///|
pub impl @JavaLang.IsObject for PromptVerticalListContentView_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PromptVerticalListContentView_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_prompt_vertical_list_content_view_builder__add_list_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView$Builder", b"addListItem",
  b"(Landroid/hardware/biometrics/PromptContentItem;)Landroid/hardware/biometrics/PromptVerticalListContentView$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView.Builder#addListItem(android.hardware.biometrics.PromptContentItem)>
pub fn[T : IsPromptContentItem] PromptVerticalListContentView_Builder::add_list_item(
  self : PromptVerticalListContentView_Builder,
  list_item : T,
) -> PromptVerticalListContentView_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_vertical_list_content_view_builder__add_list_item.invoke_obj_obj(
    self.0,
    list_item.as_prompt_content_item().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PromptVerticalListContentView_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PromptVerticalListContentView_Builder::from_jobject(obj)
  }
}

///|
pub fn PromptVerticalListContentView_Builder::add_list_item_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_vertical_list_content_view_builder__add_list_item_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView$Builder", b"addListItem",
  b"(Landroid/hardware/biometrics/PromptContentItem;I)Landroid/hardware/biometrics/PromptVerticalListContentView$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView.Builder#addListItem(android.hardware.biometrics.PromptContentItem,%20int)>
pub fn[T : IsPromptContentItem] PromptVerticalListContentView_Builder::add_list_item_int(
  self : PromptVerticalListContentView_Builder,
  list_item : T,
  index : Int32,
) -> PromptVerticalListContentView_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_prompt_vertical_list_content_view_builder__add_list_item_int.borrow_args(
    2,
  )
  let held0 = list_item.as_prompt_content_item().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, index)
  let value = m_prompt_vertical_list_content_view_builder__add_list_item_int.invoke_obj(
    self.0,
    args,
  )
  m_prompt_vertical_list_content_view_builder__add_list_item_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      PromptVerticalListContentView_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PromptVerticalListContentView_Builder::from_jobject(obj)
  }
}

///|
pub fn PromptVerticalListContentView_Builder::add_list_item_int_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_vertical_list_content_view_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView$Builder", b"build",
  b"()Landroid/hardware/biometrics/PromptVerticalListContentView;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView.Builder#build()>
pub fn PromptVerticalListContentView_Builder::build(
  self : PromptVerticalListContentView_Builder,
) -> PromptVerticalListContentView raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_prompt_vertical_list_content_view_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PromptVerticalListContentView::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PromptVerticalListContentView::from_jobject(obj)
  }
}

///|
pub fn PromptVerticalListContentView_Builder::build_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_vertical_list_content_view_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView$Builder", b"<init>",
  b"()V", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView.Builder#Builder()>
pub fn PromptVerticalListContentView_Builder::new() -> PromptVerticalListContentView_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let made = m_prompt_vertical_list_content_view_builder__new.invoke_new_0()
  match made {
    Some(obj) => PromptVerticalListContentView_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PromptVerticalListContentView_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn PromptVerticalListContentView_Builder::new_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_prompt_vertical_list_content_view_builder__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/PromptVerticalListContentView$Builder", b"setDescription",
  b"(Ljava/lang/String;)Landroid/hardware/biometrics/PromptVerticalListContentView$Builder;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/PromptVerticalListContentView.Builder#setDescription(java.lang.String)>
pub fn PromptVerticalListContentView_Builder::set_description(
  self : PromptVerticalListContentView_Builder,
  description : String,
) -> PromptVerticalListContentView_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_prompt_vertical_list_content_view_builder__set_description.borrow_args(
    1,
  )
  args.set_string(0, description)
  let value = m_prompt_vertical_list_content_view_builder__set_description.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_prompt_vertical_list_content_view_builder__set_description.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      PromptVerticalListContentView_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => PromptVerticalListContentView_Builder::from_jobject(obj)
  }
}

///|
pub fn PromptVerticalListContentView_Builder::set_description_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] PromptVerticalListContentView_Builder::cast(
  obj : T,
) -> PromptVerticalListContentView_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
