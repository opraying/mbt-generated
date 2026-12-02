/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder>
/// java: androidx.appcompat.app.AlertDialog$Builder
pub struct AlertDialog_Builder(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AlertDialog_Builder with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AlertDialog_Builder with from_jobject(obj) {
  AlertDialog_Builder(obj)
}

pub impl @JniRuntime.JavaObject for AlertDialog_Builder with static_class_name() {
  Some(b"androidx/appcompat/app/AlertDialog$Builder")
}

pub impl Eq for AlertDialog_Builder with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AlertDialog_Builder with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AlertDialog_Builder with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AlertDialog_Builder with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AlertDialog_Builder with Eq::{equal, not_equal}

pub extend AlertDialog_Builder with Hash::{hash_combine, hash}

pub extend AlertDialog_Builder with Show::{output, to_string}

pub impl @debug.Debug for AlertDialog_Builder with to_repr(self) {
  @debug.Repr::opaque_("AlertDialog_Builder", @debug.Repr::literal(self.0.to_string()))
}

pub extend AlertDialog_Builder with @debug.Debug::{to_repr}

pub(open) trait IsAlertDialog_Builder {
  as_alert_dialog_builder(Self) -> AlertDialog_Builder
}

pub impl IsAlertDialog_Builder for AlertDialog_Builder with as_alert_dialog_builder(self) {
  self
}

pub extend AlertDialog_Builder with IsAlertDialog_Builder::{as_alert_dialog_builder}

pub impl @JavaLang.IsObject for AlertDialog_Builder with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend AlertDialog_Builder with @JavaLang.IsObject::{as_object}

let m_alert_dialog_builder__context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"getContext", b"()Landroid/content/Context;", false)
/// Returns a `Context` with the appropriate theme for dialogs created by this Builder.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#getContext()>
pub fn AlertDialog_Builder::context(self : AlertDialog_Builder) -> @AndroidContent.Context {
  let value = m_alert_dialog_builder__context.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Context::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Context::from_jobject(obj)
  }
}

let m_alert_dialog_builder__create : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"create", b"()Landroidx/appcompat/app/AlertDialog;", false)
/// Creates an `AlertDialog` with the arguments supplied to this builder.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#create()>
pub fn AlertDialog_Builder::create(self : AlertDialog_Builder) -> AlertDialog {
  let value = m_alert_dialog_builder__create.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog::from_jobject(obj)
  }
}

let m_alert_dialog_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"<init>", b"(Landroid/content/Context;)V", false)
/// Creates a builder for an alert dialog that uses the default alert dialog theme.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#Builder(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] AlertDialog_Builder::new(context : T) -> AlertDialog_Builder {
  let made = m_alert_dialog_builder__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_alert_dialog_builder__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"<init>", b"(Landroid/content/Context;I)V", false)
/// Creates a builder for an alert dialog that uses an explicit theme resource.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#Builder(android.content.Context,%20int)>
pub fn[T : @AndroidContent.IsContext] AlertDialog_Builder::new_int(context : T, theme_res_id : Int) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__new_int.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, theme_res_id)
  let made = m_alert_dialog_builder__new_int.invoke_new(args)
  m_alert_dialog_builder__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_alert_dialog_builder__set_adapter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setAdapter", b"(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a list of items, which are supplied by the given `ListAdapter`, to be displayed in the dialog as the content, you will be notified of the selected item via the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setAdapter(android.widget.ListAdapter,%20android.content.DialogInterface.OnClickListener)>
pub fn[T0 : @AndroidWidget.IsListAdapter, T1 : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_adapter(self : AlertDialog_Builder, adapter : T0, listener : T1) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_adapter.borrow_args(2)
  let held0 = adapter.as_list_adapter().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_alert_dialog_builder__set_adapter.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_adapter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_cancelable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setCancelable", b"(Z)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Sets whether the dialog is cancelable or not.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setCancelable(boolean)>
pub fn AlertDialog_Builder::set_cancelable(self : AlertDialog_Builder, cancelable : Bool) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_cancelable.borrow_args(1)
  args.set_bool(0, cancelable)
  let value = m_alert_dialog_builder__set_cancelable.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_cancelable.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_cursor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setCursor", b"(Landroid/database/Cursor;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a list of items, which are supplied by the given `Cursor`, to be displayed in the dialog as the content, you will be notified of the selected item via the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setCursor(android.database.Cursor,%20android.content.DialogInterface.OnClickListener,%20java.lang.String)>
pub fn[T0 : @AndroidDatabase.IsCursor, T1 : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_cursor(self : AlertDialog_Builder, cursor : T0, listener : T1, label_column : String) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_cursor.borrow_args(3)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, label_column)
  let value = m_alert_dialog_builder__set_cursor.invoke_obj(self.0, args)
  args.drop_locals()
  m_alert_dialog_builder__set_cursor.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_custom_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setCustomTitle", b"(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set the title using the custom view `customTitleView`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setCustomTitle(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertDialog_Builder::set_custom_title(self : AlertDialog_Builder, custom_title_view : T?) -> AlertDialog_Builder {
  let held0 = match custom_title_view {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_view().as_jobject()
  }
  let value = m_alert_dialog_builder__set_custom_title.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setIcon", b"(Landroid/graphics/drawable/Drawable;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set the `Drawable` to be used in the title.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertDialog_Builder::set_icon(self : AlertDialog_Builder, icon : T?) -> AlertDialog_Builder {
  let held0 = match icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_drawable().as_jobject()
  }
  let value = m_alert_dialog_builder__set_icon.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_icon_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setIconAttribute", b"(I)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set an icon as supplied by a theme attribute.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setIconAttribute(int)>
pub fn AlertDialog_Builder::set_icon_attribute(self : AlertDialog_Builder, attr_id : Int) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_icon_attribute.invoke_obj_i32(self.0, attr_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_icon_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setIcon", b"(I)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set the resource id of the `Drawable` to be used in the title.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setIcon(int)>
pub fn AlertDialog_Builder::set_icon_int(self : AlertDialog_Builder, icon_id : Int) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_icon_int.invoke_obj_i32(self.0, icon_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_inverse_background_forced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setInverseBackgroundForced", b"(Z)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Sets the Dialog to use the inverse background, regardless of what the contents is.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setInverseBackgroundForced(boolean)>
pub fn AlertDialog_Builder::set_inverse_background_forced(self : AlertDialog_Builder, use_inverse_background : Bool) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_inverse_background_forced.borrow_args(1)
  args.set_bool(0, use_inverse_background)
  let value = m_alert_dialog_builder__set_inverse_background_forced.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_inverse_background_forced.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setItems", b"([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a list of items to be displayed in the dialog as the content, you will be notified of the selected item via the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setItems(java.lang.CharSequence[],%20android.content.DialogInterface.OnClickListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_items(self : AlertDialog_Builder, items : @JniRuntime.JObjectArray[@JavaLang.CharSequence], listener : T) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_items.borrow_args(2)
  let held0 = items.as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_alert_dialog_builder__set_items.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_items.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_items_int_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setItems", b"(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a list of items to be displayed in the dialog as the content, you will be notified of the selected item via the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setItems(int,%20android.content.DialogInterface.OnClickListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_items_int_on_click_listener(self : AlertDialog_Builder, items_id : Int, listener : T) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_items_int_on_click_listener.borrow_args(2)
  args.set_i32(0, items_id)
  let held1 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_alert_dialog_builder__set_items_int_on_click_listener.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_items_int_on_click_listener.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setMessage", b"(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set the message to display.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setMessage(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AlertDialog_Builder::set_message(self : AlertDialog_Builder, message : T) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_message.invoke_obj_obj(self.0, message.to_char_sequence())
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_message_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setMessage", b"(I)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set the message to display using the given resource id.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setMessage(int)>
pub fn AlertDialog_Builder::set_message_int(self : AlertDialog_Builder, message_id : Int) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_message_int.invoke_obj_i32(self.0, message_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_multi_choice_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setMultiChoiceItems", b"([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a list of items to be displayed in the dialog as the content, you will be notified of the selected item via the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setMultiChoiceItems(java.lang.CharSequence[],%20boolean[],%20android.content.DialogInterface.OnMultiChoiceClickListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnMultiChoiceClickListener] AlertDialog_Builder::set_multi_choice_items(self : AlertDialog_Builder, items : @JniRuntime.JObjectArray[@JavaLang.CharSequence], checked_items : @JniRuntime.JBooleanArray, listener : T) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_multi_choice_items.borrow_args(3)
  let held0 = items.as_jobject()
  args.set_obj(0, held0)
  let held1 = checked_items.as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_dialog_interface_on_multi_choice_click_listener().as_jobject()
  args.set_obj(2, held2)
  let value = m_alert_dialog_builder__set_multi_choice_items.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_multi_choice_items.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_multi_choice_items_cursor_string_string_on_multi_choice_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setMultiChoiceItems", b"(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a list of items to be displayed in the dialog as the content, you will be notified of the selected item via the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setMultiChoiceItems(android.database.Cursor,%20java.lang.String,%20java.lang.String,%20android.content.DialogInterface.OnMultiChoiceClickListener)>
pub fn[T0 : @AndroidDatabase.IsCursor, T3 : @AndroidContent.IsDialogInterface_OnMultiChoiceClickListener] AlertDialog_Builder::set_multi_choice_items_cursor_string_string_on_multi_choice_click_listener(self : AlertDialog_Builder, cursor : T0, is_checked_column : String, label_column : String, listener : T3) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_multi_choice_items_cursor_string_string_on_multi_choice_click_listener.borrow_args(4)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, is_checked_column)
  args.set_string(2, label_column)
  let held3 = listener.as_dialog_interface_on_multi_choice_click_listener().as_jobject()
  args.set_obj(3, held3)
  let value = m_alert_dialog_builder__set_multi_choice_items_cursor_string_string_on_multi_choice_click_listener.invoke_obj(self.0, args)
  args.drop_locals()
  m_alert_dialog_builder__set_multi_choice_items_cursor_string_string_on_multi_choice_click_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_multi_choice_items_int_array_bool_on_multi_choice_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setMultiChoiceItems", b"(I[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a list of items to be displayed in the dialog as the content, you will be notified of the selected item via the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setMultiChoiceItems(int,%20boolean[],%20android.content.DialogInterface.OnMultiChoiceClickListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnMultiChoiceClickListener] AlertDialog_Builder::set_multi_choice_items_int_array_bool_on_multi_choice_click_listener(self : AlertDialog_Builder, items_id : Int, checked_items : @JniRuntime.JBooleanArray, listener : T) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_multi_choice_items_int_array_bool_on_multi_choice_click_listener.borrow_args(3)
  args.set_i32(0, items_id)
  let held1 = checked_items.as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_dialog_interface_on_multi_choice_click_listener().as_jobject()
  args.set_obj(2, held2)
  let value = m_alert_dialog_builder__set_multi_choice_items_int_array_bool_on_multi_choice_click_listener.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_multi_choice_items_int_array_bool_on_multi_choice_click_listener.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_negative_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setNegativeButton", b"(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a listener to be invoked when the negative button of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setNegativeButton(java.lang.CharSequence,%20android.content.DialogInterface.OnClickListener)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_negative_button(self : AlertDialog_Builder, text : T0, listener : T1) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_negative_button.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_alert_dialog_builder__set_negative_button.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_negative_button.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_negative_button_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setNegativeButtonIcon", b"(Landroid/graphics/drawable/Drawable;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set an icon to be displayed for the negative button.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setNegativeButtonIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertDialog_Builder::set_negative_button_icon(self : AlertDialog_Builder, icon : T) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_negative_button_icon.invoke_obj_obj(self.0, icon.as_drawable().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_negative_button_int_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setNegativeButton", b"(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a listener to be invoked when the negative button of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setNegativeButton(int,%20android.content.DialogInterface.OnClickListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_negative_button_int_on_click_listener(self : AlertDialog_Builder, text_id : Int, listener : T) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_negative_button_int_on_click_listener.borrow_args(2)
  args.set_i32(0, text_id)
  let held1 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_alert_dialog_builder__set_negative_button_int_on_click_listener.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_negative_button_int_on_click_listener.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_neutral_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setNeutralButton", b"(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a listener to be invoked when the neutral button of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setNeutralButton(java.lang.CharSequence,%20android.content.DialogInterface.OnClickListener)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_neutral_button(self : AlertDialog_Builder, text : T0, listener : T1) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_neutral_button.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_alert_dialog_builder__set_neutral_button.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_neutral_button.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_neutral_button_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setNeutralButtonIcon", b"(Landroid/graphics/drawable/Drawable;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set an icon to be displayed for the neutral button.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setNeutralButtonIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertDialog_Builder::set_neutral_button_icon(self : AlertDialog_Builder, icon : T) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_neutral_button_icon.invoke_obj_obj(self.0, icon.as_drawable().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_neutral_button_int_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setNeutralButton", b"(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a listener to be invoked when the neutral button of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setNeutralButton(int,%20android.content.DialogInterface.OnClickListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_neutral_button_int_on_click_listener(self : AlertDialog_Builder, text_id : Int, listener : T) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_neutral_button_int_on_click_listener.borrow_args(2)
  args.set_i32(0, text_id)
  let held1 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_alert_dialog_builder__set_neutral_button_int_on_click_listener.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_neutral_button_int_on_click_listener.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_on_cancel_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setOnCancelListener", b"(Landroid/content/DialogInterface$OnCancelListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Sets the callback that will be called if the dialog is canceled.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setOnCancelListener(android.content.DialogInterface.OnCancelListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnCancelListener] AlertDialog_Builder::set_on_cancel_listener(self : AlertDialog_Builder, on_cancel_listener : T) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_on_cancel_listener.invoke_obj_obj(self.0, on_cancel_listener.as_dialog_interface_on_cancel_listener().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_on_dismiss_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setOnDismissListener", b"(Landroid/content/DialogInterface$OnDismissListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Sets the callback that will be called when the dialog is dismissed for any reason.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setOnDismissListener(android.content.DialogInterface.OnDismissListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnDismissListener] AlertDialog_Builder::set_on_dismiss_listener(self : AlertDialog_Builder, on_dismiss_listener : T) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_on_dismiss_listener.invoke_obj_obj(self.0, on_dismiss_listener.as_dialog_interface_on_dismiss_listener().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_on_item_selected_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setOnItemSelectedListener", b"(Landroid/widget/AdapterView$OnItemSelectedListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Sets a listener to be invoked when an item in the list is selected.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setOnItemSelectedListener(android.widget.AdapterView.OnItemSelectedListener)>
pub fn[T : @AndroidWidget.IsAdapterView_OnItemSelectedListener] AlertDialog_Builder::set_on_item_selected_listener(self : AlertDialog_Builder, listener : T) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_on_item_selected_listener.invoke_obj_obj(self.0, listener.as_adapter_view_on_item_selected_listener().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_on_key_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setOnKeyListener", b"(Landroid/content/DialogInterface$OnKeyListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Sets the callback that will be called if a key is dispatched to the dialog.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setOnKeyListener(android.content.DialogInterface.OnKeyListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnKeyListener] AlertDialog_Builder::set_on_key_listener(self : AlertDialog_Builder, on_key_listener : T) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_on_key_listener.invoke_obj_obj(self.0, on_key_listener.as_dialog_interface_on_key_listener().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_positive_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setPositiveButton", b"(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a listener to be invoked when the positive button of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setPositiveButton(java.lang.CharSequence,%20android.content.DialogInterface.OnClickListener)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_positive_button(self : AlertDialog_Builder, text : T0, listener : T1) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_positive_button.borrow_args(2)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_alert_dialog_builder__set_positive_button.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_positive_button.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_positive_button_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setPositiveButtonIcon", b"(Landroid/graphics/drawable/Drawable;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set an icon to be displayed for the positive button.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setPositiveButtonIcon(android.graphics.drawable.Drawable)>
pub fn[T : @AndroidGraphicsDrawable.IsDrawable] AlertDialog_Builder::set_positive_button_icon(self : AlertDialog_Builder, icon : T) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_positive_button_icon.invoke_obj_obj(self.0, icon.as_drawable().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_positive_button_int_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setPositiveButton", b"(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a listener to be invoked when the positive button of the dialog is pressed.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setPositiveButton(int,%20android.content.DialogInterface.OnClickListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_positive_button_int_on_click_listener(self : AlertDialog_Builder, text_id : Int, listener : T) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_positive_button_int_on_click_listener.borrow_args(2)
  args.set_i32(0, text_id)
  let held1 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(1, held1)
  let value = m_alert_dialog_builder__set_positive_button_int_on_click_listener.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_positive_button_int_on_click_listener.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_recycle_on_measure_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setRecycleOnMeasureEnabled", b"(Z)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setRecycleOnMeasureEnabled(boolean)>
pub fn AlertDialog_Builder::set_recycle_on_measure_enabled(self : AlertDialog_Builder, enabled : Bool) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_recycle_on_measure_enabled.borrow_args(1)
  args.set_bool(0, enabled)
  let value = m_alert_dialog_builder__set_recycle_on_measure_enabled.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_recycle_on_measure_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_single_choice_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setSingleChoiceItems", b"(Landroid/widget/ListAdapter;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a list of items to be displayed in the dialog as the content, you will be notified of the selected item via the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setSingleChoiceItems(android.widget.ListAdapter,%20int,%20android.content.DialogInterface.OnClickListener)>
pub fn[T0 : @AndroidWidget.IsListAdapter, T2 : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_single_choice_items(self : AlertDialog_Builder, adapter : T0, checked_item : Int, listener : T2) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_single_choice_items.borrow_args(3)
  let held0 = adapter.as_list_adapter().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, checked_item)
  let held2 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(2, held2)
  let value = m_alert_dialog_builder__set_single_choice_items.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_single_choice_items.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_single_choice_items_array_char_sequence_int_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setSingleChoiceItems", b"([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a list of items to be displayed in the dialog as the content, you will be notified of the selected item via the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setSingleChoiceItems(java.lang.CharSequence[],%20int,%20android.content.DialogInterface.OnClickListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_single_choice_items_array_char_sequence_int_on_click_listener(self : AlertDialog_Builder, items : @JniRuntime.JObjectArray[@JavaLang.CharSequence], checked_item : Int, listener : T) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_single_choice_items_array_char_sequence_int_on_click_listener.borrow_args(3)
  let held0 = items.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, checked_item)
  let held2 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(2, held2)
  let value = m_alert_dialog_builder__set_single_choice_items_array_char_sequence_int_on_click_listener.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_single_choice_items_array_char_sequence_int_on_click_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_single_choice_items_cursor_int_string_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setSingleChoiceItems", b"(Landroid/database/Cursor;ILjava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a list of items to be displayed in the dialog as the content, you will be notified of the selected item via the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setSingleChoiceItems(android.database.Cursor,%20int,%20java.lang.String,%20android.content.DialogInterface.OnClickListener)>
pub fn[T0 : @AndroidDatabase.IsCursor, T3 : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_single_choice_items_cursor_int_string_on_click_listener(self : AlertDialog_Builder, cursor : T0, checked_item : Int, label_column : String, listener : T3) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_single_choice_items_cursor_int_string_on_click_listener.borrow_args(4)
  let held0 = cursor.as_cursor().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, checked_item)
  args.set_string(2, label_column)
  let held3 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(3, held3)
  let value = m_alert_dialog_builder__set_single_choice_items_cursor_int_string_on_click_listener.invoke_obj(self.0, args)
  args.drop_locals()
  m_alert_dialog_builder__set_single_choice_items_cursor_int_string_on_click_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_single_choice_items_int_int_on_click_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setSingleChoiceItems", b"(IILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a list of items to be displayed in the dialog as the content, you will be notified of the selected item via the supplied listener.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setSingleChoiceItems(int,%20int,%20android.content.DialogInterface.OnClickListener)>
pub fn[T : @AndroidContent.IsDialogInterface_OnClickListener] AlertDialog_Builder::set_single_choice_items_int_int_on_click_listener(self : AlertDialog_Builder, items_id : Int, checked_item : Int, listener : T) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_single_choice_items_int_int_on_click_listener.borrow_args(3)
  args.set_i32(0, items_id)
  args.set_i32(1, checked_item)
  let held2 = listener.as_dialog_interface_on_click_listener().as_jobject()
  args.set_obj(2, held2)
  let value = m_alert_dialog_builder__set_single_choice_items_int_int_on_click_listener.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_single_choice_items_int_int_on_click_listener.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setTitle", b"(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set the title displayed in the `Dialog`.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setTitle(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] AlertDialog_Builder::set_title(self : AlertDialog_Builder, title : T) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_title.invoke_obj_obj(self.0, title.to_char_sequence())
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_title_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setTitle", b"(I)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set the title using the given resource id.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setTitle(int)>
pub fn AlertDialog_Builder::set_title_int(self : AlertDialog_Builder, title_id : Int) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_title_int.invoke_obj_i32(self.0, title_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setView", b"(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Sets a custom view to be the contents of the alert dialog.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setView(android.view.View)>
pub fn[T : @AndroidView.IsView] AlertDialog_Builder::set_view(self : AlertDialog_Builder, view : T) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_view.invoke_obj_obj(self.0, view.as_view().as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_view_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setView", b"(I)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Inflates a custom view resource inside the dialog, below the message and above the buttons.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setView(int)>
pub fn AlertDialog_Builder::set_view_int(self : AlertDialog_Builder, layout_res_id : Int) -> AlertDialog_Builder {
  let value = m_alert_dialog_builder__set_view_int.invoke_obj_i32(self.0, layout_res_id)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__set_view_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"setView", b"(Landroid/view/View;IIII)Landroidx/appcompat/app/AlertDialog$Builder;", false)
/// Set a custom view to be the contents of the Dialog, specifying the spacing to appear around that view.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#setView(android.view.View,%20int,%20int,%20int,%20int)>
pub fn[T : @AndroidView.IsView] AlertDialog_Builder::set_view_int_int_int_int(self : AlertDialog_Builder, view : T, view_spacing_left : Int, view_spacing_top : Int, view_spacing_right : Int, view_spacing_bottom : Int) -> AlertDialog_Builder {
  let args = m_alert_dialog_builder__set_view_int_int_int_int.borrow_args(5)
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, view_spacing_left)
  args.set_i32(2, view_spacing_top)
  args.set_i32(3, view_spacing_right)
  args.set_i32(4, view_spacing_bottom)
  let value = m_alert_dialog_builder__set_view_int_int_int_int.invoke_obj(self.0, args)
  m_alert_dialog_builder__set_view_int_int_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      AlertDialog_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AlertDialog_Builder::from_jobject(obj)
  }
}

let m_alert_dialog_builder__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"androidx/appcompat/app/AlertDialog$Builder", b"show", b"()Landroidx/appcompat/app/AlertDialog;", false)
/// Creates an `AlertDialog` with the arguments supplied to this builder and immediately displays the dialog.
/// Docs: <https://developer.android.com/reference/androidx/appcompat/app/AlertDialog.Builder#show()>
pub fn AlertDialog_Builder::show(self : AlertDialog_Builder) -> AlertDialog? {
  let value = m_alert_dialog_builder__show.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AlertDialog::from_jobject(obj))
  }
}

pub fn[T : @JniRuntime.JavaObject] AlertDialog_Builder::cast(obj : T) -> AlertDialog_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

