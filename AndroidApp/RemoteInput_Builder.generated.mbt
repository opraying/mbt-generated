///|
/// Builder class for `RemoteInput` objects.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput.Builder>
/// java: android.app.RemoteInput$Builder
pub struct RemoteInput_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteInput_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteInput_Builder with fn from_jobject(
  obj,
) {
  RemoteInput_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteInput_Builder with fn static_class_name() {
  Some(b"android/app/RemoteInput$Builder")
}

///|
pub impl Eq for RemoteInput_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteInput_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteInput_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteInput_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteInput_Builder with Eq::{equal, not_equal}

///|
pub extend RemoteInput_Builder with Hash::{hash_combine, hash}

///|
pub extend RemoteInput_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteInput_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteInput_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteInput_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteInput_Builder {
  fn as_remote_input_builder(Self) -> RemoteInput_Builder
}

///|
pub impl IsRemoteInput_Builder for RemoteInput_Builder with fn as_remote_input_builder(
  self,
) {
  self
}

///|
pub extend RemoteInput_Builder with IsRemoteInput_Builder::{
  as_remote_input_builder,
}

///|
pub impl @JavaLang.IsObject for RemoteInput_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteInput_Builder with @JavaLang.IsObject::{as_object}

///|
let m_remote_input_builder__add_extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput$Builder", b"addExtras", b"(Landroid/os/Bundle;)Landroid/app/RemoteInput$Builder;",
  false,
)

///|
/// Merge additional metadata into this builder.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput.Builder#addExtras(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] RemoteInput_Builder::add_extras(
  self : RemoteInput_Builder,
  extras : T,
) -> RemoteInput_Builder {
  let value = m_remote_input_builder__add_extras.invoke_obj_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteInput_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteInput_Builder::from_jobject(obj)
  }
}

///|
let m_remote_input_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput$Builder", b"build", b"()Landroid/app/RemoteInput;", false,
)

///|
/// Combine all of the options that have been set and return a new `RemoteInput` object.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput.Builder#build()>
pub fn RemoteInput_Builder::build(self : RemoteInput_Builder) -> RemoteInput {
  let value = m_remote_input_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteInput::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteInput::from_jobject(obj)
  }
}

///|
let m_remote_input_builder__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput$Builder", b"getExtras", b"()Landroid/os/Bundle;", false,
)

///|
/// Get the metadata Bundle used by this Builder.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput.Builder#getExtras()>
pub fn RemoteInput_Builder::extras(
  self : RemoteInput_Builder,
) -> @AndroidOs.Bundle {
  let value = m_remote_input_builder__extras.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_remote_input_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput$Builder", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Create a builder object for `RemoteInput` objects.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput.Builder#Builder(java.lang.String)>
pub fn RemoteInput_Builder::new(result_key : String) -> RemoteInput_Builder {
  let args = m_remote_input_builder__new.borrow_args(1)
  args.set_string(0, result_key)
  let made = m_remote_input_builder__new.invoke_new(args)
  args.drop_locals()
  m_remote_input_builder__new.release_args()
  match made {
    Some(obj) => RemoteInput_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteInput_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_input_builder__set_allow_data_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput$Builder", b"setAllowDataType", b"(Ljava/lang/String;Z)Landroid/app/RemoteInput$Builder;",
  false,
)

///|
/// Specifies whether the user can provide arbitrary values.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput.Builder#setAllowDataType(java.lang.String,%20boolean)>
pub fn RemoteInput_Builder::set_allow_data_type(
  self : RemoteInput_Builder,
  mime_type : String,
  do_allow : Bool,
) -> RemoteInput_Builder {
  let args = m_remote_input_builder__set_allow_data_type.borrow_args(2)
  args.set_string(0, mime_type)
  args.set_bool(1, do_allow)
  let value = m_remote_input_builder__set_allow_data_type.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_remote_input_builder__set_allow_data_type.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteInput_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteInput_Builder::from_jobject(obj)
  }
}

///|
let m_remote_input_builder__set_allow_free_form_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput$Builder", b"setAllowFreeFormInput", b"(Z)Landroid/app/RemoteInput$Builder;",
  false,
)

///|
/// Specifies whether the user can provide arbitrary text values.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput.Builder#setAllowFreeFormInput(boolean)>
pub fn RemoteInput_Builder::set_allow_free_form_input(
  self : RemoteInput_Builder,
  allow_free_form_text_input : Bool,
) -> RemoteInput_Builder {
  let args = m_remote_input_builder__set_allow_free_form_input.borrow_args(1)
  args.set_bool(0, allow_free_form_text_input)
  let value = m_remote_input_builder__set_allow_free_form_input.invoke_obj(
    self.0,
    args,
  )
  m_remote_input_builder__set_allow_free_form_input.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteInput_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteInput_Builder::from_jobject(obj)
  }
}

///|
let m_remote_input_builder__set_choices : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput$Builder", b"setChoices", b"([Ljava/lang/CharSequence;)Landroid/app/RemoteInput$Builder;",
  false,
)

///|
/// Specifies choices available to the user to satisfy this input.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput.Builder#setChoices(java.lang.CharSequence[])>
pub fn RemoteInput_Builder::set_choices(
  self : RemoteInput_Builder,
  choices : @JniRuntime.JObjectArray[@JavaLang.CharSequence]?,
) -> RemoteInput_Builder {
  let held0 = match choices {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_remote_input_builder__set_choices.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteInput_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteInput_Builder::from_jobject(obj)
  }
}

///|
let m_remote_input_builder__set_edit_choices_before_sending : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput$Builder", b"setEditChoicesBeforeSending", b"(I)Landroid/app/RemoteInput$Builder;",
  false,
)

///|
/// Specifies whether tapping on a choice should let the user edit the input before it is sent to the app.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput.Builder#setEditChoicesBeforeSending(int)>
pub fn RemoteInput_Builder::set_edit_choices_before_sending(
  self : RemoteInput_Builder,
  edit_choices_before_sending : Int32,
) -> RemoteInput_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_remote_input_builder__set_edit_choices_before_sending.invoke_obj_i32(
    self.0,
    edit_choices_before_sending,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteInput_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteInput_Builder::from_jobject(obj)
  }
}

///|
pub fn RemoteInput_Builder::set_edit_choices_before_sending_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_remote_input_builder__set_label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/RemoteInput$Builder", b"setLabel", b"(Ljava/lang/CharSequence;)Landroid/app/RemoteInput$Builder;",
  false,
)

///|
/// Set a label to be displayed to the user when collecting this input.
/// Docs: <https://developer.android.com/reference/android/app/RemoteInput.Builder#setLabel(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] RemoteInput_Builder::set_label(
  self : RemoteInput_Builder,
  label : T,
) -> RemoteInput_Builder {
  let value = m_remote_input_builder__set_label.invoke_obj_obj(
    self.0,
    label.to_char_sequence(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      RemoteInput_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => RemoteInput_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteInput_Builder::cast(
  obj : T,
) -> RemoteInput_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
