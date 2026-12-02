/// This class is used by AppCompat to automatically "substitute" all usages of core Android widgets inflated from layout files by the AppCompat extensions of those widgets.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater>
/// java: androidx.appcompat.app.AppCompatViewInflater
pub struct AppCompatViewInflater(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AppCompatViewInflater with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AppCompatViewInflater with from_jobject(obj) {
  AppCompatViewInflater(obj)
}

pub impl @JniRuntime.JavaObject for AppCompatViewInflater with static_class_name() {
  Some(b"androidx/appcompat/app/AppCompatViewInflater")
}

pub impl Eq for AppCompatViewInflater with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AppCompatViewInflater with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AppCompatViewInflater with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AppCompatViewInflater with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AppCompatViewInflater with Eq::{equal, not_equal}

pub extend AppCompatViewInflater with Hash::{hash_combine, hash}

pub extend AppCompatViewInflater with Show::{output, to_string}

pub impl @debug.Debug for AppCompatViewInflater with to_repr(self) {
  @debug.Repr::opaque_("AppCompatViewInflater", @debug.Repr::literal(self.0.to_string()))
}

pub extend AppCompatViewInflater with @debug.Debug::{to_repr}

pub(open) trait IsAppCompatViewInflater {
  as_app_compat_view_inflater(Self) -> AppCompatViewInflater
}

pub impl IsAppCompatViewInflater for AppCompatViewInflater with as_app_compat_view_inflater(self) {
  self
}

pub extend AppCompatViewInflater with IsAppCompatViewInflater::{as_app_compat_view_inflater}

pub impl @JavaLang.IsObject for AppCompatViewInflater with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend AppCompatViewInflater with @JavaLang.IsObject::{as_object}

let m_app_compat_view_inflater__create_auto_complete_text_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createAutoCompleteTextView", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createAutoCompleteTextView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_auto_complete_text_view(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatAutoCompleteTextView {
  let args = m_app_compat_view_inflater__create_auto_complete_text_view.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_auto_complete_text_view.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_auto_complete_text_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatAutoCompleteTextView::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatAutoCompleteTextView::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createButton", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatButton;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createButton(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_button(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatButton {
  let args = m_app_compat_view_inflater__create_button.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_button.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_button.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatButton::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatButton::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_check_box : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createCheckBox", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatCheckBox;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createCheckBox(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_check_box(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatCheckBox {
  let args = m_app_compat_view_inflater__create_check_box.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_check_box.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_check_box.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatCheckBox::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatCheckBox::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_checked_text_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createCheckedTextView", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatCheckedTextView;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createCheckedTextView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_checked_text_view(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatCheckedTextView {
  let args = m_app_compat_view_inflater__create_checked_text_view.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_checked_text_view.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_checked_text_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatCheckedTextView::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatCheckedTextView::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_edit_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createEditText", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatEditText;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createEditText(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_edit_text(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatEditText {
  let args = m_app_compat_view_inflater__create_edit_text.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_edit_text.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_edit_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatEditText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatEditText::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_image_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createImageButton", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatImageButton;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createImageButton(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_image_button(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatImageButton {
  let args = m_app_compat_view_inflater__create_image_button.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_image_button.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_image_button.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatImageButton::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatImageButton::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_image_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createImageView", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatImageView;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createImageView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_image_view(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatImageView {
  let args = m_app_compat_view_inflater__create_image_view.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_image_view.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_image_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatImageView::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatImageView::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_multi_auto_complete_text_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createMultiAutoCompleteTextView", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatMultiAutoCompleteTextView;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createMultiAutoCompleteTextView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_multi_auto_complete_text_view(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatMultiAutoCompleteTextView {
  let args = m_app_compat_view_inflater__create_multi_auto_complete_text_view.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_multi_auto_complete_text_view.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_multi_auto_complete_text_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatMultiAutoCompleteTextView::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatMultiAutoCompleteTextView::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_radio_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createRadioButton", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatRadioButton;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createRadioButton(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_radio_button(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatRadioButton {
  let args = m_app_compat_view_inflater__create_radio_button.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_radio_button.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_radio_button.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatRadioButton::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatRadioButton::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_rating_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createRatingBar", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatRatingBar;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createRatingBar(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_rating_bar(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatRatingBar {
  let args = m_app_compat_view_inflater__create_rating_bar.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_rating_bar.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_rating_bar.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatRatingBar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatRatingBar::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_seek_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createSeekBar", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatSeekBar;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createSeekBar(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_seek_bar(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatSeekBar {
  let args = m_app_compat_view_inflater__create_seek_bar.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_seek_bar.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_seek_bar.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatSeekBar::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatSeekBar::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_spinner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createSpinner", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatSpinner;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createSpinner(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_spinner(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatSpinner {
  let args = m_app_compat_view_inflater__create_spinner.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_spinner.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_spinner.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatSpinner::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatSpinner::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_text_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createTextView", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatTextView;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createTextView(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_text_view(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatTextView {
  let args = m_app_compat_view_inflater__create_text_view.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_text_view.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_text_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatTextView::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatTextView::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_toggle_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createToggleButton", b"(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatToggleButton;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createToggleButton(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_toggle_button(self : AppCompatViewInflater, context : T0, attrs : T1) -> @AndroidxAppcompatWidget.AppCompatToggleButton {
  let args = m_app_compat_view_inflater__create_toggle_button.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let value = m_app_compat_view_inflater__create_toggle_button.invoke_obj(self.0, args)
  m_app_compat_view_inflater__create_toggle_button.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxAppcompatWidget.AppCompatToggleButton::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxAppcompatWidget.AppCompatToggleButton::from_jobject(obj)
  }
}

let m_app_compat_view_inflater__create_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createView", b"(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;)Landroid/view/View;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createView(android.content.Context,%20java.lang.String,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T2 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_view(self : AppCompatViewInflater, context : T0, name : String, attrs : T2) -> @AndroidView.View? {
  let args = m_app_compat_view_inflater__create_view.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let held2 = attrs.as_attribute_set().as_jobject()
  args.set_obj(2, held2)
  let value = m_app_compat_view_inflater__create_view.invoke_obj(self.0, args)
  args.drop_locals()
  m_app_compat_view_inflater__create_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

let m_app_compat_view_inflater__create_view_view_string_context_attribute_set_bool_bool_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"createView", b"(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;ZZZZ)Landroid/view/View;", false)
/// Creates an AppCompat-compatible widget by automatically "substituting" all usages of core Android widgets with the AppCompat extensions of those widgets.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#createView(android.view.View,%20java.lang.String,%20android.content.Context,%20android.util.AttributeSet,%20boolean,%20boolean,%20boolean,%20boolean)>
pub fn[T0 : @AndroidView.IsView, T2 : @AndroidContent.IsContext, T3 : @AndroidUtil.IsAttributeSet] AppCompatViewInflater::create_view_view_string_context_attribute_set_bool_bool_bool_bool(self : AppCompatViewInflater, parent : T0?, name : String, context : T2, attrs : T3, inherit_context : Bool, read_android_theme : Bool, read_app_theme : Bool, wrap_context : Bool) -> @AndroidView.View? {
  let args = m_app_compat_view_inflater__create_view_view_string_context_attribute_set_bool_bool_bool_bool.borrow_args(8)
  let held0 = match parent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string(1, name)
  let held2 = context.as_context().as_jobject()
  args.set_obj(2, held2)
  let held3 = attrs.as_attribute_set().as_jobject()
  args.set_obj(3, held3)
  args.set_bool(4, inherit_context)
  args.set_bool(5, read_android_theme)
  args.set_bool(6, read_app_theme)
  args.set_bool(7, wrap_context)
  let value = m_app_compat_view_inflater__create_view_view_string_context_attribute_set_bool_bool_bool_bool.invoke_obj(self.0, args)
  args.drop_locals()
  m_app_compat_view_inflater__create_view_view_string_context_attribute_set_bool_bool_bool_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

let m_app_compat_view_inflater__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AppCompatViewInflater", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AppCompatViewInflater#AppCompatViewInflater()>
pub fn AppCompatViewInflater::new() -> AppCompatViewInflater {
  let made = m_app_compat_view_inflater__new.invoke_new_0()
  match made {
    Some(obj) => AppCompatViewInflater::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppCompatViewInflater::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] AppCompatViewInflater::cast(obj : T) -> AppCompatViewInflater? {
  @JniRuntime.cast(obj.as_jobject())
}

