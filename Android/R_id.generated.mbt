/// Docs: <https://developer.android.com/reference/android/R.id>
/// java: android.R$id
pub struct R_id(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for R_id with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for R_id with from_jobject(obj) {
  R_id(obj)
}

pub impl @JniRuntime.JavaObject for R_id with static_class_name() {
  Some(b"android/R$id")
}

pub impl Eq for R_id with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for R_id with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for R_id with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend R_id with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend R_id with Eq::{equal, not_equal}

pub extend R_id with Hash::{hash_combine, hash}

pub extend R_id with Show::{output, to_string}

pub impl @debug.Debug for R_id with to_repr(self) {
  @debug.Repr::opaque_("R_id", @debug.Repr::literal(self.0.to_string()))
}

pub extend R_id with @debug.Debug::{to_repr}

pub(open) trait IsR_id {
  as_r_id(Self) -> R_id
}

pub impl IsR_id for R_id with as_r_id(self) {
  self
}

pub extend R_id with IsR_id::{as_r_id}

pub impl @JavaLang.IsObject for R_id with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend R_id with @JavaLang.IsObject::{as_object}

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionContextClick>
pub const R_id_accessibilityActionContextClick : Int = 16908348

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionDragCancel>
pub const R_id_accessibilityActionDragCancel : Int = 16908375

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionDragDrop>
pub const R_id_accessibilityActionDragDrop : Int = 16908374

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionDragStart>
pub const R_id_accessibilityActionDragStart : Int = 16908373

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionHideTooltip>
pub const R_id_accessibilityActionHideTooltip : Int = 16908357

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionImeEnter>
pub const R_id_accessibilityActionImeEnter : Int = 16908372

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionMoveWindow>
pub const R_id_accessibilityActionMoveWindow : Int = 16908354

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionPageDown>
pub const R_id_accessibilityActionPageDown : Int = 16908359

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionPageLeft>
pub const R_id_accessibilityActionPageLeft : Int = 16908360

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionPageRight>
pub const R_id_accessibilityActionPageRight : Int = 16908361

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionPageUp>
pub const R_id_accessibilityActionPageUp : Int = 16908358

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionPressAndHold>
pub const R_id_accessibilityActionPressAndHold : Int = 16908362

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionScrollDown>
pub const R_id_accessibilityActionScrollDown : Int = 16908346

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionScrollInDirection>
pub const R_id_accessibilityActionScrollInDirection : Int = 16908382

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionScrollLeft>
pub const R_id_accessibilityActionScrollLeft : Int = 16908345

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionScrollRight>
pub const R_id_accessibilityActionScrollRight : Int = 16908347

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionScrollToPosition>
pub const R_id_accessibilityActionScrollToPosition : Int = 16908343

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionScrollUp>
pub const R_id_accessibilityActionScrollUp : Int = 16908344

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionSetProgress>
pub const R_id_accessibilityActionSetProgress : Int = 16908349

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionShowOnScreen>
pub const R_id_accessibilityActionShowOnScreen : Int = 16908342

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionShowTextSuggestions>
pub const R_id_accessibilityActionShowTextSuggestions : Int = 16908376

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilityActionShowTooltip>
pub const R_id_accessibilityActionShowTooltip : Int = 16908356

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilitySystemActionBack>
pub const R_id_accessibilitySystemActionBack : Int = 16908363

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilitySystemActionHome>
pub const R_id_accessibilitySystemActionHome : Int = 16908364

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilitySystemActionLockScreen>
pub const R_id_accessibilitySystemActionLockScreen : Int = 16908370

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilitySystemActionNotifications>
pub const R_id_accessibilitySystemActionNotifications : Int = 16908366

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilitySystemActionPowerDialog>
pub const R_id_accessibilitySystemActionPowerDialog : Int = 16908368

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilitySystemActionQuickSettings>
pub const R_id_accessibilitySystemActionQuickSettings : Int = 16908367

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilitySystemActionRecents>
pub const R_id_accessibilitySystemActionRecents : Int = 16908365

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilitySystemActionTakeScreenshot>
pub const R_id_accessibilitySystemActionTakeScreenshot : Int = 16908371

/// Docs: <https://developer.android.com/reference/android/R.id#accessibilitySystemActionToggleSplitScreen>
pub const R_id_accessibilitySystemActionToggleSplitScreen : Int = 16908369

/// Docs: <https://developer.android.com/reference/android/R.id#addToDictionary>
pub const R_id_addToDictionary : Int = 16908330

/// Docs: <https://developer.android.com/reference/android/R.id#autofill>
pub const R_id_autofill : Int = 16908355

/// Docs: <https://developer.android.com/reference/android/R.id#background>
pub const R_id_background : Int = 16908288

/// Docs: <https://developer.android.com/reference/android/R.id#bold>
pub const R_id_bold : Int = 16908379

/// Docs: <https://developer.android.com/reference/android/R.id#button1>
pub const R_id_button1 : Int = 16908313

/// Docs: <https://developer.android.com/reference/android/R.id#button2>
pub const R_id_button2 : Int = 16908314

/// Docs: <https://developer.android.com/reference/android/R.id#button3>
pub const R_id_button3 : Int = 16908315

/// Docs: <https://developer.android.com/reference/android/R.id#candidatesArea>
pub const R_id_candidatesArea : Int = 16908317

/// Docs: <https://developer.android.com/reference/android/R.id#checkbox>
pub const R_id_checkbox : Int = 16908289

/// Docs: <https://developer.android.com/reference/android/R.id#closeButton>
pub const R_id_closeButton : Int = 16908327

/// Docs: <https://developer.android.com/reference/android/R.id#content>
pub const R_id_content : Int = 16908290

/// Docs: <https://developer.android.com/reference/android/R.id#copy>
pub const R_id_copy : Int = 16908321

/// Docs: <https://developer.android.com/reference/android/R.id#copyUrl>
pub const R_id_copyUrl : Int = 16908323

/// Docs: <https://developer.android.com/reference/android/R.id#custom>
pub const R_id_custom : Int = 16908331

/// Docs: <https://developer.android.com/reference/android/R.id#cut>
pub const R_id_cut : Int = 16908320

/// Docs: <https://developer.android.com/reference/android/R.id#edit>
pub const R_id_edit : Int = 16908291

/// Docs: <https://developer.android.com/reference/android/R.id#empty>
pub const R_id_empty : Int = 16908292

/// Docs: <https://developer.android.com/reference/android/R.id#extractArea>
pub const R_id_extractArea : Int = 16908316

/// Docs: <https://developer.android.com/reference/android/R.id#hint>
pub const R_id_hint : Int = 16908293

/// Docs: <https://developer.android.com/reference/android/R.id#home>
pub const R_id_home : Int = 16908332

/// Docs: <https://developer.android.com/reference/android/R.id#icon>
pub const R_id_icon : Int = 16908294

/// Docs: <https://developer.android.com/reference/android/R.id#icon1>
pub const R_id_icon1 : Int = 16908295

/// Docs: <https://developer.android.com/reference/android/R.id#icon2>
pub const R_id_icon2 : Int = 16908296

/// Docs: <https://developer.android.com/reference/android/R.id#icon_frame>
pub const R_id_icon_frame : Int = 16908350

/// Docs: <https://developer.android.com/reference/android/R.id#input>
pub const R_id_input : Int = 16908297

/// Docs: <https://developer.android.com/reference/android/R.id#inputArea>
pub const R_id_inputArea : Int = 16908318

/// Docs: <https://developer.android.com/reference/android/R.id#inputExtractAccessories>
pub const R_id_inputExtractAccessories : Int = 16908378

/// Docs: <https://developer.android.com/reference/android/R.id#inputExtractAction>
pub const R_id_inputExtractAction : Int = 16908377

/// Docs: <https://developer.android.com/reference/android/R.id#inputExtractEditText>
pub const R_id_inputExtractEditText : Int = 16908325

/// Docs: <https://developer.android.com/reference/android/R.id#italic>
pub const R_id_italic : Int = 16908380

/// Docs: <https://developer.android.com/reference/android/R.id#keyboardView>
pub const R_id_keyboardView : Int = 16908326

/// Docs: <https://developer.android.com/reference/android/R.id#list>
pub const R_id_list : Int = 16908298

/// Docs: <https://developer.android.com/reference/android/R.id#list_container>
pub const R_id_list_container : Int = 16908351

/// Docs: <https://developer.android.com/reference/android/R.id#mask>
pub const R_id_mask : Int = 16908334

/// Docs: <https://developer.android.com/reference/android/R.id#message>
pub const R_id_message : Int = 16908299

/// Docs: <https://developer.android.com/reference/android/R.id#navigationBarBackground>
pub const R_id_navigationBarBackground : Int = 16908336

/// Docs: <https://developer.android.com/reference/android/R.id#paste>
pub const R_id_paste : Int = 16908322

/// Docs: <https://developer.android.com/reference/android/R.id#pasteAsPlainText>
pub const R_id_pasteAsPlainText : Int = 16908337

/// Docs: <https://developer.android.com/reference/android/R.id#primary>
pub const R_id_primary : Int = 16908300

/// Docs: <https://developer.android.com/reference/android/R.id#progress>
pub const R_id_progress : Int = 16908301

/// Docs: <https://developer.android.com/reference/android/R.id#redo>
pub const R_id_redo : Int = 16908339

/// Docs: <https://developer.android.com/reference/android/R.id#replaceText>
pub const R_id_replaceText : Int = 16908340

/// Docs: <https://developer.android.com/reference/android/R.id#secondaryProgress>
pub const R_id_secondaryProgress : Int = 16908303

/// Docs: <https://developer.android.com/reference/android/R.id#selectAll>
pub const R_id_selectAll : Int = 16908319

/// Docs: <https://developer.android.com/reference/android/R.id#selectTextMode>
pub const R_id_selectTextMode : Int = 16908333

/// Docs: <https://developer.android.com/reference/android/R.id#selectedIcon>
pub const R_id_selectedIcon : Int = 16908302

/// Docs: <https://developer.android.com/reference/android/R.id#shareText>
pub const R_id_shareText : Int = 16908341

/// Docs: <https://developer.android.com/reference/android/R.id#startSelectingText>
pub const R_id_startSelectingText : Int = 16908328

/// Docs: <https://developer.android.com/reference/android/R.id#statusBarBackground>
pub const R_id_statusBarBackground : Int = 16908335

/// Docs: <https://developer.android.com/reference/android/R.id#stopSelectingText>
pub const R_id_stopSelectingText : Int = 16908329

/// Docs: <https://developer.android.com/reference/android/R.id#summary>
pub const R_id_summary : Int = 16908304

/// Docs: <https://developer.android.com/reference/android/R.id#switchInputMethod>
pub const R_id_switchInputMethod : Int = 16908324

/// Docs: <https://developer.android.com/reference/android/R.id#switch_widget>
pub const R_id_switch_widget : Int = 16908352

/// Docs: <https://developer.android.com/reference/android/R.id#tabcontent>
pub const R_id_tabcontent : Int = 16908305

/// Docs: <https://developer.android.com/reference/android/R.id#tabhost>
pub const R_id_tabhost : Int = 16908306

/// Docs: <https://developer.android.com/reference/android/R.id#tabs>
pub const R_id_tabs : Int = 16908307

/// Docs: <https://developer.android.com/reference/android/R.id#text1>
pub const R_id_text1 : Int = 16908308

/// Docs: <https://developer.android.com/reference/android/R.id#text2>
pub const R_id_text2 : Int = 16908309

/// Docs: <https://developer.android.com/reference/android/R.id#textAssist>
pub const R_id_textAssist : Int = 16908353

/// Docs: <https://developer.android.com/reference/android/R.id#title>
pub const R_id_title : Int = 16908310

/// Docs: <https://developer.android.com/reference/android/R.id#toggle>
pub const R_id_toggle : Int = 16908311

/// Docs: <https://developer.android.com/reference/android/R.id#underline>
pub const R_id_underline : Int = 16908381

/// Docs: <https://developer.android.com/reference/android/R.id#undo>
pub const R_id_undo : Int = 16908338

/// Docs: <https://developer.android.com/reference/android/R.id#widget_frame>
pub const R_id_widget_frame : Int = 16908312

let m_r_id__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/R$id", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/android/R.id#id()>
pub fn R_id::new() -> R_id {
  let made = m_r_id__new.invoke_new_0()
  match made {
    Some(obj) => R_id::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      R_id::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] R_id::cast(obj : T) -> R_id? {
  @JniRuntime.cast(obj.as_jobject())
}

